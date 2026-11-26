{ lib, stdenv, fetchurl, unzip, autoPatchelfHook, makeWrapper
, bzip2, xz, zlib, libdrm, libxcb, systemd
, libGL, libxkbfile, libx11, libxext, libxcursor, libxi, libxrandr, libxfixes
, libxscrnsaver, libxkbcommon, wayland, libdecor, alsa-lib, libpulseaudio
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "visual-pinball-x";
  version = "10.8.0-2052";

  src = fetchurl {
    url = "https://github.com/vpinball/vpinball/releases/download/v10.8.0-2051-28dd6c3/VPinballX_GL-10.8.0-2052-5a81d4e-Release-linux-x64.zip";
    hash = "sha256-oZz1BnOmiV0N3G0s4EA51afkYaODbzSg0ML9bwdYNBQ=";
  };

  sourceRoot = ".";
  nativeBuildInputs = [ unzip autoPatchelfHook makeWrapper ];
  buildInputs = [
    stdenv.cc.cc.lib bzip2 xz zlib libdrm libxcb systemd
  ];
  runtimeLibraries = [
    libGL libxkbfile libx11 libxext libxcursor libxi libxrandr libxfixes
    libxscrnsaver libxkbcommon wayland libdecor alsa-lib libpulseaudio systemd
  ];

  installPhase = ''
    runHook preInstall
    app="$out/libexec/visual-pinball-x"
    mkdir -p "$app" "$out/bin"
    tar -xf VPinballX_GL-*-Release-linux-x64.tar.gz -C "$app"
    ln -s ${lib.getLib bzip2}/lib/libbz2.so.1 "$app/libbz2.so.1.0"
    makeWrapper "$app/VPinballX_GL" "$out/bin/visual-pinball-x" \
      --prefix LD_LIBRARY_PATH : "$app:/run/opengl-driver/lib:${lib.makeLibraryPath finalAttrs.runtimeLibraries}"
    runHook postInstall
  '';

  meta = {
    description = "Visual Pinball X Standalone simulator";
    homepage = "https://github.com/vpinball/vpinball";
    mainProgram = "visual-pinball-x";
    platforms = [ "x86_64-linux" ];
  };
})
