# Menú Clásico para LXPanel

Plugin nativo de LXPanel que agrega un botón de inicio estilo Windows XP/7 al panel de LXDE. Hecho para tener un lanzador familiar, funcional y liviano, sin depender de menús externos ni frameworks pesados. Escrito en C puro con GTK3.

---

## Características

### Apariencia
- Botón en el panel con el ícono `start-here` del tema activo, o uno personalizado (PNG, SVG, XPM)
- Ventana emergente con el fondo del tema GTK3, esquinas redondeadas y área izquierda en tono ligeramente distinto
- Se adapta automáticamente a temas claros y oscuros

### Abrir y cerrar el menú
- **Clic** en el botón del panel abre y cierra el menú
- **Tecla Super (⊞)** también abre y cierra (activable/desactivable en ajustes)
- **Escape** cierra el menú desde el teclado

### Organización
- Columna izquierda: categorías (Internet, Multimedia, Oficina, Gráficos, etc.) con sus íconos
- **Pasar el mouse** sobre una categoría muestra sus aplicaciones a la derecha sin necesidad de hacer clic
- Al pasar el mouse sobre una app, se resalta para indicar cuál vas a abrir
- Al mover el mouse fuera del área, el panel derecho vuelve a los accesos directos automáticamente
- Botón **Todas las apps** para ver la lista completa en orden alfabético
- Columna derecha: botón **Favoritos** arriba y accesos directos a carpetas debajo

### Se actualiza solo
- Si instalás o desinstalás un programa, el menú lo detecta automáticamente y se actualiza en segundos, sin necesidad de reiniciar el panel

### Descripción de aplicaciones
- Al mantener el mouse sobre una aplicación se muestra su descripción en un tooltip

### Buscador
- Campo de búsqueda en la parte superior, filtra por nombre y descripción en tiempo real
- **Enter** lanza la primera coincidencia · **↓** y **↑** para navegar resultados

### Favoritos
- Botón **Favoritos** en la parte superior de la columna derecha
- Pasar el mouse sobre el botón muestra la lista sin necesidad de hacer clic
- Clic derecho sobre cualquier aplicación para agregarla o quitarla de favoritos

### Clic derecho en cualquier aplicación
Muestra tres opciones:
1. **Propiedades** — información del archivo .desktop vía PCManFM
2. **Añadir al escritorio** — crea un acceso directo en el Escritorio
3. **Agregar / Quitar de favoritos**

### Ejecutar
- Botón **Ejecutar...** en el pie del menú, a la izquierda
- Abre un diálogo para escribir y ejecutar cualquier comando

### Ajustes
Clic derecho en el botón del panel → **Configurar**:
- Cambiar el ícono del botón del panel
- Activar o desactivar el atajo de teclado con la tecla Super

---

## Archivo de configuración

Los ajustes (ícono del panel, atajo de teclado) y los favoritos se guardan en:

```
~/.config/classic-menu/config.ini
~/.config/classic-menu/favorites.txt
~/.config/classic-menu/usage.ini
```

Es decir, en `/home/<usuario>/.config/classic-menu/`. Se crea automáticamente la primera vez que se abre el menú.

---

## Idioma

La interfaz del menú soporta **español e inglés** y cambia automáticamente según el idioma configurado en el sistema. Los nombres y descripciones de las aplicaciones también se muestran en el idioma del sistema, igual que los nombres de las categorías.

---

## Instalación (precompilado)

Copiar `classic-menu.so` al directorio de plugins de LXPanel.

**En sistemas x86_64 (64 bits):**
```bash
sudo cp classic-menu.so /usr/lib/x86_64-linux-gnu/lxpanel/plugins/
```

**En sistemas i386 (32 bits):**
```bash
sudo cp classic-menu.so /usr/lib/i386-linux-gnu/lxpanel/plugins/
```

Si tenés `pkg-config` podés detectar la ruta automáticamente:
```bash
sudo cp classic-menu.so $(pkg-config --variable=pluginsdir lxpanel)
```

Reiniciar el panel para que detecte el plugin:

```bash
killall lxpanel; lxpanel --profile LXDE &
```

Luego agregar el plugin desde la interfaz:

1. Click derecho en cualquier parte vacía del panel
2. **Agregar / Quitar elementos del panel**
3. Click en **Agregar**
4. Seleccionar **Menú Clásico** de la lista
5. Click **Agregar** → **Cerrar**

Para cambiar la posición del botón en el panel, en ese mismo diálogo seleccionar **Menú Clásico** y usar los botones **↑ Subir** y **↓ Bajar** para acomodarlo donde se quiera.

---

## Compilar desde código fuente

El código fuente es compatible con arquitecturas **amd64 y i386** (32 bits).

### Dependencias

Se necesitan estos paquetes:

| Paquete | Disponible en repos |
|---|---|
| `build-essential` | Sí |
| `libgtk-3-dev` | Sí |
| `libfm-dev` | Sí (dep transitiva de lxpanel) |
| `libfm-gtk3-dev` | Sí |
| `lxpanel-dev` | **No** — incluido en `deps/` |

**En amd64** — los paquetes ya están en `deps/`:

```bash
sudo dpkg -i deps/*.deb
sudo apt-get install -f
```

**En i386 (32 bits)** — instalar desde repos y compilar `lxpanel-dev` desde fuente:

```bash
sudo apt install build-essential pkg-config libgtk-3-dev libfm-dev libfm-gtk3-dev
sudo apt build-dep lxpanel
mkdir -p ~/build/lxpanel && cd ~/build/lxpanel
apt-get source lxpanel
cd lxpanel-*/
dpkg-buildpackage -b -uc -us
sudo dpkg -i ../lxpanel-dev_*.deb
```

### Compilar e instalar

```bash
make
sudo make install
```

### Desinstalar

```bash
sudo rm $(pkg-config --variable=pluginsdir lxpanel)/classic-menu.so
```

Quitar también el bloque `Plugin { type = classic-menu ... }` del archivo de configuración del panel.
