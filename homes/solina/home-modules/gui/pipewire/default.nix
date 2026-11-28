{
	userParams,
	...
}: {
	imports = [
		"${userParams.solina.home-modules}/gui/pipewire/filtered-mic"
		"${userParams.solina.home-modules}/gui/pipewire/output-loopbacks"
	];
}

