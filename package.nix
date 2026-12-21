{
  lib,
  stdenv,
  autoPatchelfHook,
  makeWrapper,
  alsa-lib,
  libxcb,
  libxkbcommon,
  vulkan-loader,
  libGL,
  wayland,
  fontconfig,
  version,
  src,
}:

stdenv.mkDerivation {
  pname = "asyncgame";
  inherit version src;

  sourceRoot = ".";

  nativeBuildInputs = [
    autoPatchelfHook
    makeWrapper
  ];

  buildInputs = [
    stdenv.cc.cc.lib
    libxcb
    libxkbcommon
  ];

  installPhase = ''
    runHook preInstall
    install -D --mode 755 bin/asyncgame $out/bin/asyncgame
    cp --recursive share $out/share
    runHook postInstall
  '';

  postFixup = ''
    wrapProgram $out/bin/asyncgame \
      --prefix LD_LIBRARY_PATH : ${
        lib.makeLibraryPath [
          vulkan-loader
          libGL
          wayland
          fontconfig
          alsa-lib
        ]
      }
  '';

  meta = {
    description = "Board and card games with friends or new opponents, one turn at a time";
    homepage = "https://async.game";
    license = lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "asyncgame";
  };
}
