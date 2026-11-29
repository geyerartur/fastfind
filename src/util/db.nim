import std/os
import db_connector/db_sqlite

var db: DbConn

proc getDb(): DbConn =
  if db == nil:
    db = open("fastfind.db", "", "", "")

  return db

proc initializeDatabase() =
  let schema = readFile("sql/schema.sql")
  getDb().exec(sql(schema))
