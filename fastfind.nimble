# Package
version = "0.1.0"
author = "Geyer Artúr"
description = "A cli-first file and directory browser built for Windows 10."
license = "MIT"
srcDir = "src"
binDir = "build"
bin = @["fastfind"]

# Dependencies
requires "nim >= 2.2.6"
requires "db_connector >= 0.1.0"

task test, "Run unit tests":
  exec "nim c -r --outdir:build/tests tests/test_index.nim"
