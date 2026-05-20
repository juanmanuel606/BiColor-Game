# Documentación Técnica: Elemento Manejable (Jugador)

Esta sección documenta la implementación física, visual y lógica del personaje principal controlado por el usuario, el cual interactúa bajo la arquitectura de físicas bidimensionales de Godot 4.

## 1. Composición de Nodos del Objeto `Jugador`

El personaje está construido utilizando el nodo especializado **`CharacterBody2D`**, ideal para avatares de plataformas debido a su control granular sobre las detecciones de colisión y vectores de movimiento deslizante.

### Estructura interna de nodos del objeto Jugador:
* **Jugador (`CharacterBody2D`)**: Nodo raíz que contiene las propiedades físicas generales y el controlador de scripts.
* **spriteW (`AnimatedSprite2D`)**: Contenedor de animaciones del personaje para el estado cromático blanco.
* **spriteB (`AnimatedSprite2D`)**: Contenedor de animaciones del personaje para el estado cromático negro.
* **CollisionShape2D**: Define el volumen geométrico del jugador para resolver obstrucciones físicas con los escenarios.
* **Run (`AudioStreamPlayer`)**: Nodo encargado de reproducir los efectos de sonido de pasos en bucle controlado.
* **Jump (`AudioStreamPlayer`)**: Nodo encargado de reproducir el efecto sonoro de impulso vertical.

---

## 2. Máquina de Estados de Animación y Assets

Los recursos gráficos consisten en hojas de sprites (*spritesheets*) pixel art divididas en tres estados fundamentales idénticos para ambos contenedores visuales (`spriteW` y `spriteB`):
1.  **`idle`**: Animación cíclica estática de espera.
2.  **`run`**: Animación de desplazamiento lateral continuo.
3.  **`jump`**: Fotograma estático o animación corta de elevación/caída.

El intercambio visual entre dimensiones se procesa externamente mediante el gestor del juego, invocando la función `cambiar_color_jugador`:

```gdscript
func cambiar_color_jugador(dimension_blanca: bool):
    var mirando_izquierda = sprite_activo.flip_h
    
    if dimension_blanca:
        _sprite_w.visible = true
        _sprite_b.visible = false
        sprite_activo = _sprite_w
    else:
        _sprite_w.visible = false
        _sprite_b.visible = true
        sprite_activo = _sprite_b
        
    sprite_activo.flip_h = mirando_izquierda
    sprite_activo.play(current_animation)