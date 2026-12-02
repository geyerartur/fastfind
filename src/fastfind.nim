import std/cmdline
import ./index

proc printHelp() =
  echo("TODO: implement help message")

proc main() =
  when declared(commandLineParams):
    let args = commandLineParams()

    if args.len == 0:
      printHelp()
      return

    case args[0]
    of "index":
      if args.len < 2:
        echo("Error: index requires a path")
        printHelp()
        return

      discard indexPath(args[1])
    else:
      echo("Unknown command: " & args[0])
      printHelp()
  else:
    printHelp()

when isMainModule:
  main()
