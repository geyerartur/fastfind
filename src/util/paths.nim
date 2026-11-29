import std/os
import std/envvars

proc getFastfindConfig(): string =
  let localAppData = getEnv("LOCALAPPDATA")
  let configPath = localAppData / "fastfind" / ".config"

  if fileExists(configPath):
    return readFile(configPath)

  return ""
