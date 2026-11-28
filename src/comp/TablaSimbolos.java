package comp;

import java.util.HashMap;
import java.util.Map;

public class TablaSimbolos {
    // Usamos un Mapa para buscar rápidamente las variables por su nombre
    private Map<String, Simbolo> tabla = new HashMap<>();
    private Map<String, String> locales;
    private String ambito;

    public void abrirPista(String id) {
        if (locales != null) throw new IllegalStateException("No se permiten pistas anidadas.");
        locales = new HashMap<>();
        ambito = id;
    }
    public void cerrarPista() { locales = null; ambito = null; }
    public String direccion(String nombre) {
        return locales != null && locales.containsKey(nombre) ? locales.get(nombre) : nombre;
    }

    // Intentar agregar una variable
    public boolean insertar(String nombre, String tipo, int linea, int columna) {
        if (locales != null) {
            if (locales.containsKey(nombre)) return false;
            // '$' cannot occur in a source identifier, so local names cannot alias user globals.
            String direccion = ambito + "$" + nombre;
            locales.put(nombre, direccion);
            tabla.put(direccion, new Simbolo(nombre, tipo, linea, columna));
            return true;
        }
        if (tabla.containsKey(nombre)) {
            return false; // Error: Ya existe
        }
        tabla.put(nombre, new Simbolo(nombre, tipo, linea, columna));
        return true;     // Éxito
    }

    // Buscar una variable
    public Simbolo buscar(String nombre) {
        return tabla.get(direccion(nombre));
    }
    
    // Verificar si existe
    public boolean existe(String nombre) {
        return buscar(nombre) != null;
    }
}
