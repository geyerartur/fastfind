import std/os
import std/envvars

proc getRootDirectory(): string =
  let localAppData = getEnv("LOCALAPPDATA")
  let rootPath = localAppData / ".fastfind"

  if dirExists(rootPath):
    return rootPath

  createDir(rootPath)
  return rootPath

proc getFastfindConfig*(): string =
  let localAppData = getEnv("LOCALAPPDATA")
  let configPath = getRootDirectory() / ".config"

  if fileExists(configPath):
    return readFile(configPath)

  return ""

proc getDatabaseFile*(): string =
  return getRootDirectory() / "fastfind.db"
