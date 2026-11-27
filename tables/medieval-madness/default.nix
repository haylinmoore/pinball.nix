{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "medieval-madness";
  version = "1.0.1";
  title = "Medieval Madness";
  author = "VPW";
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "Medieval Madness (Williams 1997).zip";
    hash = "sha256-PLbKpwxE4rchx+Dh1LcSmqMvJQkFCgKBFVALI03tx4g=";
  };
}
