{
  lib,
  fetchFromGitHub,
  libcosmicAppHook,
  rustPlatform,
  just,
  pciutils,
  stdenv,
  usbutils,
  util-linux,
  nix-update-script,
}:

rustPlatform.buildRustPackage {
  pname = "examine";
  version = "3.0.0-unstable-2026-12-19";

  src = fetchFromGitHub {
    owner = "cosmic-utils";
    repo = "examine";
    rev = "70b03cf85503a5df2351c4cddeb57b3813251a17";
    hash = "sha256-2+gMjnnv/O6n3oePG3GCkvQYxkfOY+rtuGvnGZ2nUTY=";
  };

  useFetchCargoVendor = true;
  cargoHash = "sha256-SqFOHiRaZNVUdYFCtZX+Yle1pjfKK8uD7oh+e4kgmgk=";

  nativeBuildInputs = [
    libcosmicAppHook
    just
  ];

  dontUseJustBuild = true;
  dontUseJustCheck = true;

  justFlags = [
    "--set"
    "prefix"
    (placeholder "out")
    "--set"
    "bin-src"
    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/examine"
  ];

  postInstall = ''
    libcosmicAppWrapperArgs+=(--prefix PATH : ${
      lib.makeBinPath [
        pciutils
        usbutils
        util-linux
      ]
    })
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    homepage = "https://github.com/cosmic-utils/examine";
    description = "System information viewer for the COSMIC Desktop Environment";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [
      # lilyinstarlight
    ];
    platforms = lib.platforms.linux;
    mainProgram = "examine";
  };
}
