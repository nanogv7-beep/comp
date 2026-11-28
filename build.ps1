param(
    [switch]$Run,
    [switch]$Check,
    [switch]$Generate
)
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    foreach ($dependency in (Get-Content -LiteralPath 'lib/dependencies.json' -Raw | ConvertFrom-Json)) {
        $dependencyPath = Join-Path 'lib' $dependency.file
        if (!(Test-Path -LiteralPath $dependencyPath)) { throw "Falta la dependencia $dependencyPath. Consulta README.md." }
        if ((Get-FileHash -LiteralPath $dependencyPath -Algorithm SHA256).Hash -ne $dependency.sha256) {
            throw "La dependencia $dependencyPath no coincide con el SHA-256 registrado."
        }
    }
    if ($Generate) {
        & java -cp 'lib/*' src/comp/RutaLexer.java
        if ($LASTEXITCODE -ne 0) { throw 'Falló la regeneración JFlex/CUP.' }
    }
    New-Item -ItemType Directory -Path 'out/classes', 'out/lib' -Force | Out-Null
    $sourceFiles = @(Get-ChildItem -LiteralPath 'src/comp' -Filter '*.java' | ForEach-Object FullName)
    & javac -encoding UTF-8 --release 21 -cp 'lib/*' -d 'out/classes' $sourceFiles
    if ($LASTEXITCODE -ne 0) { throw 'Falló la compilación. Se requiere JDK 21 o superior.' }
    $sourceRoot = (Resolve-Path 'src').Path
    foreach ($resource in (Get-ChildItem -LiteralPath 'src' -File -Recurse | Where-Object Extension -NotIn '.java', '.form')) {
        $relative = $resource.FullName.Substring($sourceRoot.Length + 1)
        $destination = Join-Path 'out/classes' $relative
        New-Item -ItemType Directory -Path (Split-Path $destination) -Force | Out-Null
        Copy-Item -LiteralPath $resource.FullName -Destination $destination -Force
    }
    Copy-Item -Path 'lib/*.jar' -Destination 'out/lib' -Force
    $jarFiles = @(Get-ChildItem -LiteralPath 'lib' -Filter '*.jar' | Sort-Object Name)
    $runtimePath = ($jarFiles | ForEach-Object { 'lib/' + $_.Name }) -join ' '
    $manifestText = "Manifest-Version: 1.0`r`nMain-Class: comp.IDE`r`nClass-Path: $runtimePath`r`n`r`n"
    [IO.File]::WriteAllText((Join-Path $PSScriptRoot 'out/manifest.mf'), $manifestText, [Text.UTF8Encoding]::new($false))
    & jar --create --file out/comp.jar --manifest out/manifest.mf -C out/classes .
    if ($LASTEXITCODE -ne 0) { throw 'No se pudo empaquetar comp.jar.' }
    if ($Check) {
        New-Item -ItemType Directory -Path '.validation/tests' -Force | Out-Null
        $testFiles = @(Get-ChildItem -LiteralPath 'tests' -Filter '*.java' | ForEach-Object FullName)
        & javac -encoding UTF-8 -cp 'out/classes;lib/*' -d '.validation/tests' $testFiles
        if ($LASTEXITCODE -ne 0) { throw 'Falló la compilación de las comprobaciones.' }
        & java '-Djava.awt.headless=true' -cp '.validation/tests;out/classes;lib/*' comp.EditorChecks
        if ($LASTEXITCODE -ne 0) { throw 'Fallaron las comprobaciones del editor.' }
        & java '-Djava.awt.headless=true' -cp '.validation/tests;out/classes;lib/*' comp.CompilerRegression .validation/current
        if ($LASTEXITCODE -ne 0) { throw 'Falló la comprobación del compilador.' }
        & java '-Djava.awt.headless=true' -cp '.validation/tests;out/classes;lib/*' comp.MidiChecks
        if ($LASTEXITCODE -ne 0) { throw 'Fallaron las comprobaciones MIDI.' }
        & java '-Djava.awt.headless=true' -cp '.validation/tests;out/classes;lib/*' comp.RitmoChecks
        if ($LASTEXITCODE -ne 0) { throw 'Fallaron las comprobaciones de ritmo.' }
        & java '-Djava.awt.headless=true' -cp '.validation/tests;out/classes;lib/*' comp.MultipistaChecks
        if ($LASTEXITCODE -ne 0) { throw 'Fallaron las comprobaciones multipista.' }
    }
    Write-Output 'Compilación correcta: out/comp.jar (distribuir junto con out/lib).'
    if ($Run) { & java -jar out/comp.jar }
} finally {
    Pop-Location
}
