<p align="center"><img src="keshiki.png" width="339"></p>

<p align="center">un gestor de fondos de pantalla animados liviano para Linux escrito en Bash.</p>

<p align="center">Version<b> 1.1.7 <b></p>

# Keshiki ー景色ー

Si te gusta mi proyecto, ¡por favor no olvides hacer clic en el botón de estrella! 🌟 ¡Tu apoyo es muy valioso!

[![GitHub estrellas](https://img.shields.io/github/stars/Konqi0139/Keshiki?style=flat-square)](https://github.com/Konqi0139/Keshiki/stargazers)
[![GitHub observadores](https://img.shields.io/github/watchers/Konqi0139/Keshiki?style=flat-square)](https://github.com/Konqi0139/Keshiki/watchers)
[![GitHub licencia](https://img.shields.io/github/license/Konqi0139/Keshiki?style=flat-square)](https://github.com/Konqi0139/Keshiki)
[![GitHub último commit](https://img.shields.io/github/last-commit/Konqi0139/Keshiki?style=flat-square)](https://github.com/Konqi0139/Keshiki/commits)

---

## Características 🔥

Keshiki es una alternativa liviana en Bash para fondos animados en Linux:

- **100% Bash:** Bajo impacto en el sistema e inicio rápido.
- **Haikei:** Renderizado nativo detrás de ventanas e íconos con soporte multi-monitor.
- **mpv & Yad:** Reproducción fluida y GUI intuitiva.
- **Auto-pausa:** Detección de ventanas maximizadas y pantalla completa con bajo consumo de CPU.
- **Control CLI & Systray:** Gestión mediante sockets IPC (`keshiki-cli`) y bandeja del sistema.

<sup>**1**</sup> Pausa automáticamente la reproducción del video de fondo al detectar ventanas maximizadas (horizontal + vertical) o juegos en pantalla completa para priorizar los recursos de hardware (Solo en X11).

<sup>**2**</sup> Utiliza `socat` para enviar comandos limpios a `mpv` (como pausar/reproducir, o cerrar), evitando matar procesos a la fuerza y previniendo conflictos si estás reproduciendo otro video de forma externa.

<sup>**3**</sup> Utiliza `ffmpeg` o `ffmpegthumbnailer` para extraer fotogramas exactos y `imagemagick` para el reescalado óptimo dentro de la interfaz gráfica.

---

## Instalación ⏬

Keshiki incluye un script que verificará automáticamente que tengas todas las dependencias necesarias instaladas en tu distribución y configurará el lanzador global junto al acceso directo en tu menú de aplicaciones:

### Instrucciones de consola

```bash
# 1. Clonar el repositorio
git clone https://github.com/Konqi0139/Keshiki.git
cd Keshiki

# 2. Otorgar permisos y ejecutar el instalador
chmod +x install.sh
sudo ./install.sh
```

### Tabla de Dependencias Verificadas

| Herramienta | Función en Keshiki | Estado en el instalador |
| :--- | :--- | :---: |
| `bash` | Intérprete principal del script | Requerido |
| `yad` | Ventanas de interfaz y menú en barra de tareas | Requerido |
| `mpv` | Renderizado multimedia fluido | Requerido |
| `haikei` | Dibujado de video en la Root Window (X11) | Requerido |
| `socat` | Sockets de comunicación IPC con mpv | Requerido |
| `xdotool` / `wmctrl` | Monitoreo y detección de estado de ventanas | Opcional |
| `Koma` | Iconos sobre el live wallpaper | Opcional |
| `ffmpeg` | Captura de fotogramas para las miniaturas | Requerido |
| `imagemagick` | redimensión de miniaturas | Requerido |

---
### Instalación rápida de `haikei` (Si no está en tus repositorios)

Para **Debian / Ubuntu / Linux Mint** (compilando lo):
```bash
sudo apt install git build-essential libx11-dev libxext-dev libxrender-dev libxrandr-dev
git clone https://github.com/Konqi0139/haikei.git
cd haikei && make && sudo make install
```

> **💡 Nota para soporte de YouTube:** Para agregar enlaces o directos de YouTube, asegurate de tener instalado `yt-dlp` junto con un motor de JavaScript ligero como: `deno`, `quickjs` o `nodejs`.

### Desinstalación 🗑️

Si deseas desinstalar Keshiki por completo de tu sistema, simplemente ejecuta el mismo instalador con el parámetro `--remove`:

```bash
sudo ./install.sh --remove
```

> **Nota:** Esto eliminará los archivos del programa en `/opt/keshiki`, el acceso directo del menú y el lanzador global. Si también quieres borrar tus configuraciones y miniaturas guardadas, elimina la carpeta `~/.config/keshiki`.

## Screenshots 📸

| Interfaz Principal | Selección de Wallpapers |
| :---: | :---: |
| ![Keshiki GUI](screenshots/preview.png)  ![Selector de archivos](screenshots/file-selector.png) |

| Bandeja del Sistema (Systray) | Opciones y Configuración |
| :---: | :---: |
| ![Keshiki Systray](screenshots/system-tray.png) | ![Configuración de Opacidad](screenshots/dialog-options.png) |

---

## ¡Por favor! 🙏

¡La colaboración es más que bienvenida! Hagamos este projecto cada vez mejor y más optimizado. 

Si encontrás algún error, tenés sugerencias sobre el consumo de recursos o querés proponer una nueva característica, sentite libre de abrir un **Issue** o enviar un **Pull Request** 🤗

###  Proyectos mencionados
[Koma](https://github.com/Konqi0139/Koma)
[Haikei](https://github.com/Konqi0139/haikei) 

### Contribuidores ✨

* **S.Konqi0139** (Creador y desarrollador principal)
* **Monstercat Guy Ü** (Arte de icono)
