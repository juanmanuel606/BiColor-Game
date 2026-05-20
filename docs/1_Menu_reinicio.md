# Documentación Técnica: Menú de Carga y Reinicio

Este documento detalla la arquitectura, el flujo lógico y la implementación del sistema central de persistencia, carga de niveles y reinicio de la aplicación dentro del motor de juego Godot 4.

## 1. Arquitectura del Gestor Global (`Juego.gd`)

El sistema utiliza un patrón de arquitectura centralizada donde un nodo raíz denominado `Juego` (de tipo `Node2D`) actúa como el núcleo de la aplicación, controlando el ciclo de vida de las escenas de los niveles. Este nodo contiene un contenedor intermedio (`ContenedorNivel`) encargado de instanciar y liberar dinámicamente los mapas del juego.

### Elementos Participantes en la Escena Principal:
* **Juego (`Node2D`)**: Nodo raíz global que aloja el script principal del ciclo del juego, controlando la música, los efectos de transición dimensional y el historial de puntuación.
* **ContenedorNivel (`Node2D`)**: Nodo pivote cuya única función es servir de ancla para añadir los niveles instanciados mediante código.
* **AudioStreamPlayers**: Nodos de audio integrados en el gestor (`MusicaFondo`, `CambiarDimension`, `CambiarNivel`) para garantizar la continuidad sonora independientemente de los cambios de escena en los subniveles.

---

## 2. Lógica de Instanciación y Carga Dinámica

Los niveles se cargan instantaneamente tras pasar por los portalitos. #NoALasPantallasDeCarga

```gdscript
func cargar_nivel(indice: int):
    # 1. Gestión de memoria: Eliminación segura del nivel previo
    if nodo_nivel_actual != null:
        nodo_nivel_actual.queue_free()
    
    # 2. Carga en tiempo de ejecución del recurso de escena (.tscn)
    var ruta_nivel = niveles[indice]
    var escena_precargada = load(ruta_nivel)
    
    # 3. Instanciación e inclusión en el árbol de nodos activo
    nodo_nivel_actual = escena_precargada.instantiate()
    contenedor_nivel.add_child(nodo_nivel_actual)
    
    # 4. Sincronización de estados iniciales
    dimension_blanca = true
    actualizar_dimension_en_nivel()
    puntos_actuales = PUNTOS_MAXIMOS # Reinicio de contador para el nuevo mapa