#!/bin/bash
# Script generador de paquete .deb para Keshiki
# Autor: S.Konqi0139

set -e

PKG_NAME="keshiki"
VERSION="1.1.6"
ARCH="all"
BUILD_DIR="build_${PKG_NAME}_${VERSION}_${ARCH}"
HERE="$(dirname "$(readlink -f "${0}")")"

echo "Limpiando compilaciones anteriores..."
rm -rf "$BUILD_DIR" "${PKG_NAME}_${VERSION}_${ARCH}.deb"

echo "Creando estructura de directorios..."
mkdir -p "${BUILD_DIR}/DEBIAN"
mkdir -p "${BUILD_DIR}/opt/keshiki/bin"
mkdir -p "${BUILD_DIR}/usr/local/bin"
mkdir -p "${BUILD_DIR}/usr/share/applications"
mkdir -p "${BUILD_DIR}/usr/share/icons/hicolor/512x512/apps"

echo "Copiando archivos de Keshiki..."
cp "${HERE}/keshiki.bash" "${BUILD_DIR}/opt/keshiki/"
cp "${HERE}/keshiki-"* "${BUILD_DIR}/opt/keshiki/"
cp "${HERE}/keshiki.png" "${BUILD_DIR}/opt/keshiki/"
cp "${HERE}/about-keshiki.png" "${BUILD_DIR}/opt/keshiki/"

chmod 755 "${BUILD_DIR}/opt/keshiki/keshiki.bash"
chmod 755 "${BUILD_DIR}/opt/keshiki/keshiki-"*

SIZE=$(du -sk --exclude="${BUILD_DIR}/DEBIAN" "${BUILD_DIR}" | cut -f1)

# Enlaces simbólicos globales
ln -sf "/opt/keshiki/keshiki.bash" "${BUILD_DIR}/usr/local/bin/keshiki"
ln -sf "/opt/keshiki/keshiki-cli" "${BUILD_DIR}/usr/local/bin/keshiki-cli"
ln -sf "/opt/keshiki/keshiki.png" "${BUILD_DIR}/usr/share/icons/hicolor/512x512/apps/keshiki.png"

# Acceso directo del menú de aplicaciones
cat <<EOF > "${BUILD_DIR}/usr/share/applications/keshiki.desktop"
[Desktop Entry]
Version=1.5
Name=Keshiki
Comment=Gestor de Live Wallpapers para compositores basados en X11
Exec=/opt/keshiki/keshiki.bash
Icon=keshiki
Type=Application
Categories=AudioVideo;Video;GTK;Utility;
Terminal=false
StartupNotify=false
StartupWMClass=Keshiki
Keywords=wallpaper;utility;live;background;
EOF

# Metadatos del paquete (DEBIAN/control)
cat <<EOF > "${BUILD_DIR}/DEBIAN/control"
Package: ${PKG_NAME}
Version: ${VERSION}
Section: utils
Priority: optional
Architecture: ${ARCH}
Installed-Size: ${SIZE}
Depends: bash, yad, mpv, socat, ffmpeg, imagemagick
Recommends: yt-dlp, ffmpegthumbnailer, xdotool, wmctrl
Maintainer: S.Konqi0139 <https://github.com/Konqi0139>
Description: Gestor de fondos de pantalla animados liviano para X11
 Keshiki es una alternativa liviana en Bash para fondos animados en Linux
 con soporte multi-monitor mediante Haikei, auto-pausa IPC, control por CLI
 y bandeja del sistema.
EOF

# Script post-instalación (crea enlaces internos de yad y actualiza cachés)
cat <<'EOF' > "${BUILD_DIR}/DEBIAN/postinst"
#!/bin/bash
set -e

YAD_BIN=$(which yad || true)
if [ -n "$YAD_BIN" ]; then
    ln -sf "$YAD_BIN" /opt/keshiki/bin/keshiki
    ln -sf "$YAD_BIN" /opt/keshiki/bin/yadsystray
fi

exit 0
EOF
chmod 755 "${BUILD_DIR}/DEBIAN/postinst"

# Script pre-desinstalación (limpia enlaces generados en postinst)
cat <<'EOF' > "${BUILD_DIR}/DEBIAN/prerm"
#!/bin/bash
set -e

rm -f /opt/keshiki/bin/keshiki /opt/keshiki/bin/yadsystray
exit 0
EOF
chmod 755 "${BUILD_DIR}/DEBIAN/prerm"

# Construir el paquete .deb
dpkg-deb --build --root-owner-group "$BUILD_DIR"

# Limpiar carpeta temporal
rm -rf "$BUILD_DIR"

echo "¡Paquete generado con éxito: ${PKG_NAME}_${VERSION}_${ARCH}.deb!"
