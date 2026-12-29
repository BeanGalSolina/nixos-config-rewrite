{
	pkgs,
	...
}: {
	home.packages = with pkgs; [
		lua
		beets
		sqlite
		opustags
		opus-tools
		cdparanoia
	];
}

