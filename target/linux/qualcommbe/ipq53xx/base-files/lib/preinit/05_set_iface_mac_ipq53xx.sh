. /lib/functions/system.sh

preinit_set_mac_address() {
	local base_mac

	case $(board_name) in
	cudy,ap11000)
		base_mac=$(get_mac_binary "$(find_mtd_chardev bdinfo)" 0xde00)
		[ -n "$base_mac" ] && {
			ip link set dev lan address "$base_mac"
			ip link set dev sfp address "$(macaddr_add "$base_mac" 1)"
		}
		;;
	esac
}

boot_hook_add preinit_main preinit_set_mac_address
