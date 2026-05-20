# Documentación Técnica: Desarrollo y Diseño de los Niveles

Esta sección describe la arquitectura estructural de los niveles del videojuego, enfocándose en la mecánica central del intercambio dimensional y en las zonas de control físico del entorno.

## 1. La Mecánica del Intercambio de Dimensiones

La lógica del nivel gira en torno a la existencia simultánea de dos planos geométricos independientes dentro de la misma escena. Estos planos se definen mediante nodos de agrupación (`Node2D`) en el editor de mapas.

### Estructura de Organización Requerida en cada Nivel:
* **Nodo Raíz (`PrimerNivel`)**: Punto de entrada del mapa.
* **EscenarioNegro (`Node2D`)**: Contenedor de todas las plataformas colisionables de color negro.
* **EscenarioBlanco (`Node2D`)**: Contenedor de todas las plataformas colisionables de color blanco.
* **LevelDoor**: Zona geométrica de fin de nivel.

---

## 2. Desactivación de Colisiones en Tiempo de Ejecución

Para desactivar no solo los gráficos, sino las **físicas** del escenario inactivo, Godot 4 manipula la propiedad `process_mode` de los nodos contenedores. Cuando un nodo pasa a `PROCESS_MODE_DISABLED`, el motor pausa automáticamente el procesamiento de todos sus hijos (incluyendo `StaticBody2D` o `TileMapLayer`).

```gdscript
func alternar_nodo(nodo: Node2D, activar: bool):
    nodo.visible = activar
    nodo.process_mode = PROCESS_MODE_INHERIT if activar else PROCESS_MODE_DISABLED
```

# Capturas de pantalla

**Primer nivel**
![](../images/primernivel.jpg)

**Segundo nivel**
![](../images/segundonivel.jpg)

**Tercer nivel**
![](../images/tercernivel.jpg)