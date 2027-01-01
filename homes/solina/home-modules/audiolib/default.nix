{
	pkgs,
	...
}: {
	home.packages = with pkgs; [
		lua
		beets
		sqlite
		opustags
		playerctl
		opus-tools
		cdparanoia
	];
}

