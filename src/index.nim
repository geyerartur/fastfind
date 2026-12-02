import std/os
import ./util/db

proc indexPath*(path: string): bool =
  if len(path) == 0:
    return false

  if not dirExists(path):
    return false

  for kind, filePath in walkDir(path):
    case kind
    of pcDir:
      discard indexPath(filePath)
    of pcFile:
      echo(filePath)
      saveIndexedFiles()
    else:
      discard

  return true
