# Credits
This was imported from https://gitlab.com/AnddyCort/classic-menu. All credits to AnddyCort (Andres Cortez) on gitlab.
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
- Elegir idioma: **Automático** (según el sistema), **Español** o **English** — útil si la detección automática queda pegada en un idioma; se aplica al instante, sin reiniciar el panel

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

Si la detección automática falla (queda pegada en un idioma que no es el del sistema), se puede forzar manualmente desde **Configurar → Idioma / Language**.

---

## Instalación (precompilado)

Hay un `.so` precompilado para cada arquitectura — **no son intercambiables** (`classic-menu.so` es un binario ELF de 64 bits; copiarlo tal cual en un sistema i386 falla al cargar el plugin, aunque el archivo se llame igual). Verificar antes con `file classic-menu.so` si hay dudas.

**En sistemas x86_64 (64 bits):** copiar `classic-menu.so` como `classic-menu.so` en el directorio de plugins:
```bash
sudo cp classic-menu.so /usr/lib/x86_64-linux-gnu/lxpanel/plugins/
```

**En sistemas i386 (32 bits):** copiar `classic-menu-i386.so`, pero **renombrándolo a `classic-menu.so`** en destino (LXPanel busca ese nombre exacto):
```bash
sudo cp classic-menu-i386.so /usr/lib/i386-linux-gnu/lxpanel/plugins/classic-menu.so
```

Si tenés `pkg-config` podés detectar la ruta automáticamente (usar el archivo correcto según la arquitectura de la máquina destino, no la de donde se compiló):
```bash
sudo cp classic-menu.so $(pkg-config --variable=pluginsdir lxpanel)/classic-menu.so   # 64 bits
sudo cp classic-menu-i386.so $(pkg-config --variable=pluginsdir lxpanel)/classic-menu.so   # 32 bits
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

El código fuente es compatible con arquitecturas **amd64 y i386** (32 bits), sin ningún `#ifdef` de arquitectura — es el mismo `classic-menu.c` para ambas, `make` simplemente usa el `gcc` nativo del sistema.

### Dependencias

```bash
sudo apt install build-essential pkg-config libgtk-3-dev libfm-dev libfm-gtk3-dev lxpanel-dev
```

En los repos de Devuan/Loc-OS (`mirror.hootsoftware.com/devuan/merged excalibur`), `lxpanel-dev` está disponible directo por `apt` para **ambas arquitecturas** (`lxpanel-dev` y `lxpanel-dev:i386`) — no hace falta compilarlo a mano. Si tu distro/mirror no lo trae empaquetado, como alternativa:

```bash
sudo apt install devscripts fakeroot
# apt-get source necesita repos deb-src habilitados — sin esto falla con
# "You must put some 'source' URIs in your sources.list":
sudo sed -i '/^deb /{p;s/^deb /deb-src /}' /etc/apt/sources.list
sudo apt update
sudo apt build-dep lxpanel
mkdir -p ~/build/lxpanel && cd ~/build/lxpanel
apt-get source lxpanel
cd lxpanel-*/
dpkg-buildpackage -b -uc -us
sudo dpkg -i ../lxpanel-dev_*.deb
```

**Para compilar el `.so` de 32 bits desde una máquina amd64** (sin tener una PC i386 real), se puede armar un entorno multiarch: agregar la arquitectura i386 (`sudo dpkg --add-architecture i386 && sudo apt update`), instalar `gcc-multilib` + los mismos paquetes de arriba con sufijo `:i386` (`libgtk-3-dev:i386 libfm-dev:i386 libfm-gtk3-dev:i386 lxpanel-dev:i386`), y compilar así:

```bash
export PKG_CONFIG_LIBDIR=/usr/lib/i386-linux-gnu/pkgconfig:/usr/share/pkgconfig
PKGS="gtk+-3.0 lxpanel libfm-gtk3"
gcc -m32 -Wall -fPIC -shared $(pkg-config --cflags $PKGS) -I$(pkg-config --variable=includedir lxpanel) \
    -o classic-menu-i386.so classic-menu.c $(pkg-config --libs $PKGS) -m32 -lX11
```

Así se generó el `classic-menu-i386.so` ya incluido en este repo.

### Diagnóstico: el ícono elegido en Ajustes no se ve reflejado en la barra

Si al elegir un ícono personalizado el archivo `config.ini` se actualiza bien (ruta correcta) pero el ícono de la barra no cambia — ni al elegirlo ni tras reiniciar el panel — el motivo más común es que a `gdk-pixbuf` le falta o le quedó desactualizado el cache de loaders para esa arquitectura (típico en builds de 32 bits armados a mano). El plugin ya deja un aviso en el log (`journalctl` o consola donde corre `lxpanel`) indicando si falló la carga del ícono. Para confirmar/arreglarlo:

```bash
sudo gdk-pixbuf-query-loaders --update-cache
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
