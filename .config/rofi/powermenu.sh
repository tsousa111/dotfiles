#!/usr/bin/env bash
## Power menu com o mesmo tema do drun por defeito

theme="$HOME/.config/rofi/powermenu.rasi"

prompt="$(hostname)"
mesg="Uptime: $(uptime -p | sed -e 's/up //g')"

lock=$'  Lock'
logout=$'  Logout'
suspend=$'  Suspend'
hibernate=$'  Hibernate'
reboot=$'  Reboot'
shutdown=$'  Shutdown'
yes=$'  Yes'
no=$'  No'

rofi_cmd() {
	rofi -dmenu -i -no-custom \
		-p "$prompt" \
		-mesg "$mesg" \
		-theme "$theme"
}

confirm_cmd() {
	rofi -dmenu -no-custom \
		-theme-str 'window {width: 250px;}' \
		-theme-str 'mainbox {children: [ "message", "listview" ];}' \
		-theme-str 'listview {columns: 2; lines: 1;}' \
		-theme-str 'element-text {horizontal-align: 0.5;}' \
		-theme-str 'textbox {horizontal-align: 0.5;}' \
		-mesg "$1?" \
		-theme "$theme"
}

confirm_run() {
	selected="$(printf '%s\n%s\n' "$yes" "$no" | confirm_cmd "$1")"
	[[ "$selected" == "$yes" ]] && shift && "$@"
}

chosen="$(printf '%s\n' "$lock" "$logout" "$suspend" "$hibernate" "$reboot" "$shutdown" | rofi_cmd)"
case "$chosen" in
	"$lock")      loginctl lock-session ;;
	"$logout")    confirm_run "Logout"    i3-msg exit ;;
	"$suspend")   confirm_run "Suspend"   systemctl suspend ;;
	"$hibernate") confirm_run "Hibernate" systemctl hibernate ;;
	"$reboot")    confirm_run "Reboot"    systemctl reboot ;;
	"$shutdown")  confirm_run "Shutdown"  systemctl poweroff ;;
esac
