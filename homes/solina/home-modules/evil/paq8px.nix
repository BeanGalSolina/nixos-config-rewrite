{
	fetchFromGitHub,
	stdenv,
	cmake,
	zlib
}:

stdenv.mkDerivation rec {
	pname = "paq8px";
	version = "218";
	src = fetchFromGitHub {
		owner = "hxim";
		repo = pname;
		rev = "v${version}";
		hash = "sha256-SWs70nqvbCPDPyDDx5XQ/RLV2V2LNasu71NyZBt1sFk=";
	};

	nativeBuildInputs = [ cmake ];
	buildInputs = [ zlib ];

	installPhase = ''
		runHook preInstall
		mkdir -p $out/bin
		cp paq8px $out/bin/
		runHook postInstall
	'';
}

