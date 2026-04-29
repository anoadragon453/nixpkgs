{
  lib,
  stdenv,
  fetchFromGitLab,
  autoreconfHook,
  versionCheckHook,
  nix-update-script,
  bzip2,
  db,
  gpgme,
  libarchive,
  xz,
  zlib,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "reprepro";
  version = "5.3.1";

  src = fetchFromGitLab {
    domain = "salsa.debian.org";
    owner = "debian";
    repo = "reprepro";
    tag = "reprepro-${finalAttrs.version}";
    hash = "sha256-DS4mAjWRFNsv9Vg3uf26WE25ldEg7ywDU6Ty8Ns45xc=";
  };

  buildInputs = [
    bzip2
    db
    gpgme
    libarchive
    xz
    zlib
  ];

  nativeBuildInputs = [
    autoreconfHook
    versionCheckHook
  ];

  doInstallCheck = true;
  passthru.updateScript = nix-update-script { };

  meta = {
    homepage = "https://salsa.debian.org/debian/reprepro/";
    description = "Debian package repository producer";
    license = lib.licenses.gpl2;
    maintainers = with lib.maintainers; [ baloo ];
    platforms = lib.platforms.all;
    mainProgram = "reprepro";
  };
})
