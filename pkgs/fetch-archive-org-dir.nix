# Assemble a directory from several files under one path of an archive.org
# item, for tables that sit inside a larger zip. `files` maps each path
# relative to `dir` to its hash; the result keeps those relative paths.
{ lib, linkFarm, fetchFromArchiveOrg }:

{ item, dir, files }:

linkFarm (lib.strings.sanitizeDerivationName (baseNameOf dir))
  (lib.mapAttrs
    (path: hash: fetchFromArchiveOrg { inherit item hash; file = "${dir}/${path}"; })
    files)
