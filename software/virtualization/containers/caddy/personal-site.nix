{
  stdenv,
  fetchzip
}:
stdenv.mkDerivation {
  pname = "personal-site";
  version = "2026-12-10";
  src = fetchzip {
    url = "https://github.com/elianora/personal-site/releases/download/2026-12-10/personal-site-2026-12-10.tar.gz";
    sha256 = "sha256-VedJsk6KNVesnBcOp9qlZPOSTpMhF86ut4O8QjQwfjc=";
  };

  installPhase = ''
    mkdir -p $out
    mv ./* $out/
  '';
}
