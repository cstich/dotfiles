{ lib, rustPlatform, fetchFromGitHub }:

let
  src = fetchFromGitHub {
    owner = "arkriny";
    repo = "chroma-ls";
    rev = "59ef82a0ee321b36fbbe232aa4b5be1110c9ae9c";
    hash = "sha256-eu6Bq3cbpKcJefSb/pSIIwWCjXMAumtzFWNv5lyu5B0=";
  };
in
rustPlatform.buildRustPackage {
  pname = "chroma-ls";
  version = "2.0.0";

  inherit src;

  cargoLock.lockFile = "${src}/Cargo.lock";

  meta = {
    description = "Language server for highlighting color literals";
    homepage = "https://github.com/arkriny/chroma-ls";
    license = lib.licenses.unlicense;
    mainProgram = "chroma-ls";
  };
}
