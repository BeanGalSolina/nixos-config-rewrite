{
	pkgs,
	...
}: {
	home.packages = with pkgs; [
		recaf-launcher
		bubblewrap
		ghidra

		(pkgs.writeShellApplication {
			name = "sandbox";
			runtimeInputs = [ pkgs.bubblewrap ];
			text = builtins.readFile ./sandbox.sh;
		})
	];
}

