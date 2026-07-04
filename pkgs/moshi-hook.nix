{ fetchurl, lib, stdenv }:

let
  version = "0.2.37";

  sources = {
    x86_64-linux = {
      url = "https://cdn.getmoshi.app/hook/v${version}/moshi-hook_Linux_x86_64.tar.gz";
      hash = "sha256-ORqmgT8EFmgxa36cCOSe7a5xSy3EJ4k6dr5LjxekLjg=";
    };
    aarch64-linux = {
      url = "https://cdn.getmoshi.app/hook/v${version}/moshi-hook_Linux_arm64.tar.gz";
      hash = "sha256-ASFeLcNSsJ0dsT7pkMSrNq3qpF/63xw7xWisbb+QYRE=";
    };
  };

  source =
    sources.${stdenv.hostPlatform.system}
      or (throw "moshi-hook is not packaged for ${stdenv.hostPlatform.system}");
in
stdenv.mkDerivation {
  pname = "moshi-hook";
  inherit version;

  src = fetchurl source;
  sourceRoot = ".";

  installPhase = ''
    runHook preInstall

    install -Dm755 moshi-hook $out/bin/moshi-hook
    ln -s moshi-hook $out/bin/moshi

    runHook postInstall
  '';

  meta = {
    description = "Portable daemon and CLI that bridges AI coding agents to the Moshi mobile app";
    homepage = "https://getmoshi.app";
    mainProgram = "moshi-hook";
    platforms = lib.attrNames sources;
  };
}
