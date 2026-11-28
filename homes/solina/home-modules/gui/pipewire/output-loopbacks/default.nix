{ pkgs, ... }:
let
json = pkgs.formats.json { };
in
{
	xdg.configFile."pipewire/pipewire.conf.d/99-output-loopbacks.conf".source = json.generate "99-output-loopbacks.conf" {
		"context.objects" = [
			{
				factory = "adapter";
				args = {
					"factory.name" = "support.null-audio-sink";
					"node.name" = "loopback_hub";
					"node.description" = "Loopback Output";
					"media.class" = "Audio/Sink";
					"object.linger" = true;
					"audio.position" = [ "FL" "FR" ];
					"monitor.channel-volumes" = true;
					"monitor.passthrough" = true;
				};
			}
		];
		"context.modules" = [
			{
				name = "libpipewire-module-loopback";
				args = {
					"node.description" = "Loopback to Speakers";
					"audio.position" = [ "FL" "FR" ];
					"capture.props" = {
						"node.name" = "loopback_speakers_in";
						"target.object" = "loopback_hub";
						"stream.capture.sink" = true;
						"node.passive" = true;
					};
					"playback.props" = {
						"node.name" = "loopback_speakers_out";
						"node.passive" = true;
					};
				};
			}
			{
				name = "libpipewire-module-loopback";
				args = {
					"node.description" = "Loopback Virtual Mic";
					"audio.position" = [ "FL" "FR" ];
					"capture.props" = {
						"node.name" = "loopback_mic_in";
						"target.object" = "loopback_hub";
						"stream.capture.sink" = true;
						"node.passive" = true;
					};
					"playback.props" = {
						"node.name" = "loopback_mic_out";
						"node.description" = "Loopback Virtual Mic";
						"media.class" = "Audio/Source";
					};
				};
			}
		];
	};
}

