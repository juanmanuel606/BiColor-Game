# Sistema de Puntos Contrarreloj

El videojuego implementa un sistema de puntuación en el que, A menor tiempo, mayor será la puntuacion.

## 1. Funcionamiento del Sistema de Puntos

Cada nivel se inicia con `15,000.0` puntos. A medida que el tiempo pasa se resta 100 a la puntuacion por cada segundo dentro de un nivel.

### Constantes de Configuración (`game.gd`):
* `PUNTOS_MAXIMOS`: `15000.0` (Valor de inicialización del reloj en cada escenario).
* `DISMINUCION_POR_SEGUNDO`: `100.0` (Rango de devaluación temporal de la puntuación).

---

## 2. Procesamiento en la Interfaz (HUD)

La puntuación se procesa de forma continua dentro de la función de actualización estándar `_process(delta)`. El valor del float se convierte a un tipo entero (`int`) para evitar decimales en el HUD.

```gdscript
func _process(delta):
    if nodo_nivel_actual:
        # Decremento proporcional al tiempo transcurrido en el frame actual
        puntos_actuales -= DISMINUCION_POR_SEGUNDO * delta
        if puntos_actuales < 0: 
            puntos_actuales = 0
        
        # Enrutamiento dinámico hacia el componente HUD del nivel en ejecución
        var label = nodo_nivel_actual.get_node_or_null("CanvasLayer/Puntoslabel")
        if label:
            label.text = "Puntos: " + str(int(puntos_actuales))