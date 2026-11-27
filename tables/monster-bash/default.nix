{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "monster-bash";
  version = "2.0";
  title = "Monster Bash";
  author = "Bigus";
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "Monster Bash (Williams 1998).zip";
    hash = "sha256-cyQqfo1FocxSgU7DTLa62FXEukgJwmTTwQufjyNwDqo=";
  };
}
