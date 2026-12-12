{
	pkgs,
	...
}: {
	home.packages = with pkgs; [
		lumafly
		r2modman
		olympus

		(pkgs.symlinkJoin {
			name = "cogfly-min";
			paths = with pkgs; [ cogfly ];
			nativeBuildInputs = [ pkgs.makeWrapper ];
			postBuild = ''
				wrapProgram $out/bin/cogfly \
					--set PATH ${pkgs.lib.makeBinPath [
						temurin-jre-bin-25
						util-linux
						coreutils
						xdg-utils
						file
						bash
					]}
			'';
		})
	];
}

