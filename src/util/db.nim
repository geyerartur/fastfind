import std/os
import std/strutils
import db_connector/db_sqlite
import db_connector/sqlite3 as sqlite
import ./paths

var db: DbConn

proc getDb(): DbConn =
  if db == nil:
    let dbFilePath = getDatabaseFile()
    db = open(dbFilePath, "", "", "")

  return db

proc initializeDatabase() =
  let db = getDb()
  let version = parseInt(db.getValue(sql"PRAGMA user_version"))

  if version == 0:
    const schema = staticRead("../sql/schema.sql")

    db.exec(sql"PRAGMA foreign_keys = ON")

    db.exec(sql"BEGIN")

    var errorMessage: cstring
    let rc = sqlite.exec(db, schema.cstring, nil, nil, errorMessage)

    if rc != sqlite.SQLITE_OK:
      let message =
        if errorMessage != nil:
          $errorMessage
        else:
          $sqlite.errmsg(db)

      if errorMessage != nil:
        sqlite.free(errorMessage)

      db.exec(sql"ROLLBACK")
      raise newException(DbError, message)

    db.exec(sql"PRAGMA user_version = 1")
    db.exec(sql"COMMIT")

proc saveIndexedFiles*() =
  discard getDb()
  initializeDatabase()
