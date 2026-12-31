{
  lib,
  fetchFromGitHub,
  rustPlatform,
  nix-update-script,
}:

rustPlatform.buildRustPackage {
  pname = "cosmic-ext-ctl";
  version = "1.6.1-unstable-2026-12-30";

  src = fetchFromGitHub {
    owner = "cosmic-utils";
    repo = "cosmic-ctl";
    rev = "976ea143033625021f26a0ccec2000b508b23424";
    hash = "sha256-Gx3SuB6NNcQ26ndcUq41ghmzfAfHrdmkOSkWdniBHBc=";
  };

  useFetchCargoVendor = true;
  cargoHash = "sha256-7d8bwBZdk11iPEx4L13IKbcueY8Pt0xMmpsj8f83aRE=";

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "CLI for COSMIC Desktop Environment configuration management";
    homepage = "https://github.com/cosmic-utils/cosmic-ctl";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [
      # lilyinstarlight
    ];
    platforms = lib.platforms.linux;
    mainProgram = "cosmic-ctl";
  };
}
