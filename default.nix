{
  lib,
  rustPlatform,
  pkgs,
}:

rustPlatform.buildRustPackage rec {
  pname = "pyndns";
  version = "0.1.0";

  cargoLock = {
    lockFile = ./Cargo.lock;
  };

  nativeBuildInputs = [
    pkgs.cacert
    pkgs.pkg-config
  ];

  # nixpkgs' cargo setup hook sets AWS_LC_SYS_USE_SYSTEM, so aws-lc-sys (rustls) links the system aws-lc
  buildInputs = [
    pkgs.aws-lc
  ];

  SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";

  src = ./.;

  meta = with lib; {
    description = "Dynamic DNS updater for PowerDNS";
    homepage = "https://github.com/elmarx/pyndns";
    license = with licenses; [
      mit
      asl20
    ];
    mainProgram = "pyndns";
  };
}
