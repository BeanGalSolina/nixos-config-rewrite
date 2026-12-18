{
	pkgs,
	...
}: {
	home.packages = with pkgs; [
		(callPackage ./paq8px.nix {})
	];
}

