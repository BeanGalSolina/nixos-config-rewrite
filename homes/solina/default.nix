{
	userParams,
	isGui,
	isGaming,
	...
}: {
	home.stateVersion = "25.05";
	imports = [
		"${userParams.solina.home-modules}/imagemagick"
		"${userParams.solina.home-modules}/audiolib"
		"${userParams.solina.home-modules}/useless-commands"
		"${userParams.solina.home-modules}/utils"
		"${userParams.solina.home-modules}/fastfetch"
		"${userParams.solina.home-modules}/neovim"
		"${userParams.solina.home-modules}/tmux"
		"${userParams.solina.home-modules}/zsh"
		"${userParams.solina.home-modules}/git"
		"${userParams.solina.home-modules}/jdks"
		"${userParams.solina.home-modules}/C"
		"${userParams.solina.home-modules}/rust"
		"${userParams.solina.home-modules}/evil"
		"${userParams.solina.home-modules}/analysis"
	] ++ (if isGui || isGaming then [
		"${userParams.solina.home-modules}/gui/pipewire"
		"${userParams.solina.home-modules}/gui/tts"
		"${userParams.solina.home-modules}/gui/fonts"
		"${userParams.solina.home-modules}/gui/mimeapps"
		"${userParams.solina.home-modules}/gui/niri"
		"${userParams.solina.home-modules}/gui/display"
		"${userParams.solina.home-modules}/gui/chromium"
		"${userParams.solina.home-modules}/gui/librewolf"
		"${userParams.solina.home-modules}/gui/kitty"
		"${userParams.solina.home-modules}/gui/vencord"
		"${userParams.solina.home-modules}/gui/fluxer"
		"${userParams.solina.home-modules}/gui/stoat"
		"${userParams.solina.home-modules}/gui/creativity-suite"
		"${userParams.solina.home-modules}/gui/midi"
		"${userParams.solina.home-modules}/gui/general"
	] else []) ++ (if isGaming then [
		"${userParams.solina.home-modules}/gaming/prismlauncher"
		"${userParams.solina.home-modules}/gaming/viaproxy"
		"${userParams.solina.home-modules}/gaming/modding"
		"${userParams.solina.home-modules}/gaming/lutris"
	] else []);
}

