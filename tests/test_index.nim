import std/unittest
import std/os
import ../src/index

suite "indexPath":
  test "rejects empty paths":
    check indexPath("") == false

  test "rejects nonexistent directories":
    check indexPath("this_directory_does_not_exist") == false

  test "accepts existing directories":
    check indexPath(getCurrentDir()) == true
