{
	pkgs,
	...
}: {
	home.packages = with pkgs; [
		rhvoice
		speechd
	];

	xdg.configFile."speech-dispatcher/speechd.conf".text = ''
		AudioOutputMethod "pipewire"
		AddModule "rhvoice" "${pkgs.rhvoice}/lib/speech-dispatcher-modules/sd_rhvoice" "${pkgs.rhvoice}/etc/speech-dispatcher/modules/rhvoice.conf"
		DefaultModule "rhvoice"
	'';

	systemd.user.services.speech-dispatcher = {
		Unit = {
			Description = "Speech-Dispatcher User Daemon";
			After = [ "pipewire.service" ];
		};

		Service = {
			Environment = [
				"PATH=${pkgs.lib.makeBinPath [ pkgs.speechd pkgs.rhvoice pkgs.pipewire ]}"
					"LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath [ pkgs.speechd pkgs.rhvoice pkgs.pipewire ]}"
			];

			Type = "forking";
			ExecStart = "${pkgs.speechd}/bin/speech-dispatcher -dt 0";
			Restart = "on-failure";
		};

		Install = {
			WantedBy = [ "default.target" ];
		};
	};
}

