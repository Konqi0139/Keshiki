#!/bin/bash
# Realizado por: S.Konqi0139
#
# Eres libre de modificarlo a tu gusto, solo te pido
# nombrarme como autor del script

HERE="$(dirname "$(readlink -f "${0}")")"
INSTALL_DIR="/opt/keshiki"
DESKTOP_FILE="/usr/share/applications/keshiki.desktop"
BIN_LINK="/usr/local/bin/keshiki"
CLI_LINK="/usr/local/bin/keshiki-cli"

CReset='\e[m'
BRed='\e[1;31m' BGreen='\e[1;32m' BYellow='\e[1;33m' BCyan='\e[1;36m'
PRed='\e[5;01m\e[1;31m' PGreen='\e[5;01m\e[1;32m' PYellow='\e[5;01m\e[1;33m'

if [ "$EUID" -ne 0 ]; then
   echo -e "\n${BRed}Error:${CReset} Por favor ejecuta este script como root (usa ${BYellow}sudo ./install.sh${CReset}).\n"
   exit 1
fi

if [[ "$1" == "--remove" ]]; then
   rm -f "$DESKTOP_FILE" "$BIN_LINK" "$CLI_LINK"
   rm -rf "$INSTALL_DIR"
   update-desktop-database /usr/share/applications/ 2>/dev/null
   echo -e "\n${PYellow}Keshiki ha sido removido exitosamente.${CReset}\n"
   exit 0
fi

tput civis
trap "tput cnorm" INT EXIT

# Detectar el HOME del usuario real que ejecutó sudo para revisar binarios locales (~/.local/bin)
REAL_USER="${SUDO_USER:-$USER}"
REAL_HOME=$(getent passwd "$REAL_USER" | cut -d: -f6)
export PATH="${REAL_HOME}/.local/bin:${REAL_HOME}/.deno/bin:${PATH}"

clear
echo -e "${BCyan}Revisando dependencias de Keshiki...${CReset}\n"
sleep 0.3

dep=(yad mpv haikei socat ffmpeg convert)
opt_dep=(maku koma yt-dlp ffmpegthumbnailer xdotool wmctrl)
yt_dep=(deno node qjs)
missing=0
missing_eco=0

for prog in "${dep[@]}"; do
   if which "$prog" >/dev/null 2>&1; then
      echo -e "${PYellow}[*]${CReset} ${BCyan}${prog}${CReset} ${BGreen}Instalado.${CReset}"
   else
      echo -e "${PYellow}[*]${CReset} ${BCyan}${prog}${CReset} ${BRed}No está instalado (Requerido).${CReset}"
      missing=1
   fi
   sleep 0.1
done

echo ""
for prog in "${opt_dep[@]}"; do
   if which "$prog" >/dev/null 2>&1; then
      echo -e "${PYellow}[+]${CReset} ${BCyan}${prog}${CReset} ${BGreen}Instalado (Opcional).${CReset}"
   else
      case "$prog" in
         maku)
            echo -e "${PYellow}[+]${CReset} ${BCyan}${prog}${CReset} ${BYellow}No instalado (Opcional - Motor libmpv sin bordes para videos locales).${CReset}"
            missing_eco=1 ;;
         koma)
            echo -e "${PYellow}[+]${CReset} ${BCyan}${prog}${CReset} ${BYellow}No instalado (Opcional - Gestor de íconos transparentes sobre el fondo).${CReset}"
            missing_eco=1 ;;
         *)
            echo -e "${PYellow}[+]${CReset} ${BCyan}${prog}${CReset} ${BYellow}No instalado (Opcional).${CReset}" ;;
      esac
   fi
   sleep 0.1
done

if which yt-dlp >/dev/null 2>&1; then
   for prog in "${yt_dep[@]}"; do
      if which "$prog" >/dev/null 2>&1; then
         exist+=("$prog") res+=(0)
      else
         res+=(1)
      fi
      sleep 0.1
   done

   printf "${PYellow}[+]${CReset} "

   if [[ ${res[@]} = *0* ]]; then
      echo -e "${BCyan}JS Runtime (${exist[*]}):${CReset} ${BGreen}Instalado (Soporte YouTube completo).${CReset}"
   else
      echo -e "${BCyan}JS Runtime:${CReset} ${BYellow}No detectado (Requerido por yt-dlp para YouTube).${CReset}"
   fi
fi

if [ "$missing_eco" -eq 1 ]; then
   echo -e "\n${BCyan}Tip:${CReset} Puedes obtener ${BCyan}maku${CReset} y ${BCyan}koma${CReset} en: https://github.com/Konqi0139"
fi

if [ "$missing" -eq 1 ]; then
   echo -e "\n${BRed}Aviso:${CReset} Faltan dependencias requeridas. Keshiki podría no funcionar bien hasta que las instales."
fi

echo -e "\n${BCyan}Continuando con la instalación...${CReset}"

rm -rf "$INSTALL_DIR"
mkdir -p "$INSTALL_DIR/bin"

cp -r "${HERE}"/*keshiki* "$INSTALL_DIR/" 2>/dev/null

YAD_BIN=$(which yad 2>/dev/null)

if [ -n "$YAD_BIN" ]; then
   ln -sf "$YAD_BIN" "$INSTALL_DIR/bin/keshiki"
   ln -sf "$YAD_BIN" "$INSTALL_DIR/bin/yadsystray"
fi

chmod +x "$INSTALL_DIR/keshiki.bash" "$INSTALL_DIR/keshiki-"* 2>/dev/null

ln -sf "$INSTALL_DIR/keshiki.bash" "$BIN_LINK"
ln -sf "$INSTALL_DIR/keshiki-cli" "$CLI_LINK"

cat <<EOF > "$DESKTOP_FILE"
[Desktop Entry]
Version=1.5
Name=Keshiki
Comment=Gestor de Live Wallpapers para compositores basados en X11
Exec=$INSTALL_DIR/keshiki.bash
Icon=$INSTALL_DIR/keshiki.png
Type=Application
Categories=AudioVideo;Video;GTK;Utility;
Terminal=false
StartupNotify=false
StartupWMClass=Keshiki
Keywords=wallpaper;utility;live;background;
EOF

update-desktop-database /usr/share/applications/ 2>/dev/null

if [ -d "$INSTALL_DIR" ] && [ -f "$DESKTOP_FILE" ]; then
   echo -e "\n${PGreen}Instalación Completa${CReset}"
   echo -e "Puedes iniciar el programa desde tu menú de aplicaciones o escribiendo ${BCyan}keshiki${CReset} en la terminal.\n"
else
   echo -e "\n${PRed}Instalación Fallida${CReset}\n"
   exit 1
fi
