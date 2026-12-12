{
	pkgs,
	...
}: {
	home.packages = with pkgs; [
		lumafly
		r2modman
		olympus

	] ++ [
		cogfly
		temurin-jre-bin-25
		util-linux
		coreutils
		xdg-utils
		file
		bash
	];
}

