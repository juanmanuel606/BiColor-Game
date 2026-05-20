# Manual de Ingeniería: Adaptación y Exportación a Plataformas Móviles

Este manual técnico especifica las modificaciones de diseño de software, dependencias externas y pasos de compilación requeridos para portar el videojuego hacia dispositivos móviles (Android / iOS).

## 1. Modificaciones Arquitectónicas y de Diseño del Videojuego

### Sistema de Control de Entradas (Input Map)
Los dispositivos móviles carecen de teclados físicos, por lo que el mapeo actual debe complementarse mediante:
1.  **D-Pad / Joystick Virtual**: Implementación de una interfaz gráfica táctil en pantalla utilizando nodos `TouchScreenButton`, vinculando áreas de pulsación táctil con las acciones existentes del mapa de entradas de Godot.
2.  **Controles Gestuales**: Adaptación de la mecánica de salto mediante toques rápidos (*taps*) en cualquier sección de la pantalla del terminal.

### Optimización de Interfaz (UI)
* **Modo de Estirado (Stretch Mode)**: La propiedad `display/window/stretch/mode` debe configurarse en `canvas_items` y el aspecto en `keep` o `expand` para adaptarse de forma uniforme a las relaciones de aspecto de pantallas móviles (16:9, 19.5:9, etc.).
* **Tasa de Refresco**: Limitar los fotogramas por segundo a un estándar móvil estable (`60 FPS`) para mitigar el calentamiento térmico y el gasto excesivo de batería.

---

## 2. Librerías y SDKs Requeridos

### Requisitos Esenciales para Exportación a Android:
1.  **OpenJDK 17**: Kit de desarrollo de Java oficial compatible con Godot 4.
2.  **Android Studio & Android SDK**: Es indispensable descargar las herramientas de línea de comandos, que incluyen:
    * `Android SDK Platform-Tools`
    * `Android SDK Build-Tools`
3.  **Godot Export Templates**: Descargables desde el menú *Editor -> Gestionar plantillas de exportación* con la misma versión exacta del motor.

---

## 3. Proceso de Exportación (Paso a Paso)

1.  Navegar a **Editor -> Ajustes del Editor -> Exportar -> Android** e indicar las rutas absolutas en el disco del `Android Sdk Path` y el archivo `Debug Keystore`.
2.  Dirigirse a **Proyecto -> Exportar...** en la barra superior.
3.  Hacer clic en **Añadir...** y seleccionar la plataforma destino (**Android**).
4.  **Configurar Opciones del Paquete**:
    * *Identificador único*: Formato de dominio inverso (Ejemplo: `com.tuempresa.juegodimensiones`).
    * *Texturas*: Seleccionar compresión `ETC2/ASTC` para GPUs móviles modernos.
5.  Hacer clic en **Exportar Proyecto...** para generar el archivo final ejecutable comprimido en formato `.apk`.
