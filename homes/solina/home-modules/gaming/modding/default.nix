{
	pkgs,
	...
}: {
	home.packages = with pkgs; [
		lumafly
		r2modman
		olympus
	];
}

