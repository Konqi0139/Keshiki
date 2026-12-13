#!/bin/bash
# Realizado por: S.Konqi0139
#
# Eres libre de modificarlo a tu gusto, solo te pido
# nombrarme como autor del script

export HERE="$(dirname "$(readlink -f "${0}")")" DIRCONFIG="$HOME/.config/keshiki/" Color="color='#31E6F0'" sc=${0##*/}
export CONFIG="${DIRCONFIG}keshiki.cfg" PATH="${HERE}/bin:${PATH}" ICON="${HERE}/keshiki.png" script=${sc%.bash}
YAD_VER=$(yad --version | cut -d. -f1)
if [ "$YAD_VER" = "0" ]; then
   export YAD_SEP="--dialog-sep" YAD_IMG_TOP="--image-on-top"
else
   export YAD_SEP="" YAD_IMG_TOP=""
fi

for pid in $(pgrep -f "${sc}"); do
   [ "$pid" != "$$" ] && kill "$pid" 2>/dev/null
done

[ ! -d "${DIRCONFIG}desktops" ] && mkdir -p "${DIRCONFIG}desktops"

if [ -f "$CONFIG" ]; then
   source "$CONFIG"
else
   echo -e "# configuration of keshiki\n\nview=(TRUE )\ndef_resol=720\nmonitors=(Todos)\naudio=(FALSE --no-audio 100)\nsystemtray=TRUE\nbelow_desk=FALSE\nopacity=1" > "$CONFIG"
   source "$CONFIG"
fi

restart(){ 
   kill -USR1 "$YAD_PID"
   "$HERE/${sc}" &
}
export -f restart

if [[ $LANG == es* ]]; then 
   Lan=("Gestor de Live Wallpapers" "Añadir" "Quitar" "Lista de" "Detener" "Opacidad" "Opciones")
else 
   Lan=("Live Wallpaper Manager" "Add" "Remove" "Plist" "Stop" "Opacity" "Options")
fi

keshiki --no-escape "${view[1]}" --center --always-print-result \
--title="Keshiki" --width=970 --height=531 --text-align=center $YAD_SEP \
--window-icon="$ICON" --buttons-layout=center --icons --monitor \
--single-click --item-width=39 --read-dir="${DIRCONFIG}desktops" --borders=10 \
--text="<span font='11' $Color><b><big>${Lan[0]}</big></b></span>" \
--button="<span $Color>${Lan[1]}</span>!gtk-add: $HERE/keshiki-adding" \
--button="<span $Color>${Lan[2]}</span>!gtk-remove: $HERE/keshiki-remove" \
--button="<span $Color>${Lan[3]}</span>!view-media-playlist:$HERE/keshiki-playlist" \
--button="<span $Color>${Lan[4]}</span>!gtk-media-stop:$HERE/keshiki-cli -f" \
--button="<span $Color>${Lan[5]}</span>!edit-opacity:$HERE/keshiki-options -o" \
--button="<span $Color>${Lan[6]}</span>!configure: $HERE/keshiki-options -op" &

if [ "$systemtray" = "TRUE" ]; then 
   pidof yadsystray >/dev/null || "$HERE/keshiki-systray" &
else 
   killall -q yadsystray
fi
