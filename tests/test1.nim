
import std/[unittest, tables]

import pyenum

type Status = distinct int
GenIntEnumMeth(Status)

suite "pyenum":
  test "IntEnum member registration and aliasing":
    let ok = Status.add_member("OK", 1)
    let alias = Status.add_member("SUCCESS", 1)
    let failed = Status.add_member("FAILED", 2)

    check Status.len == 2
    check `[]`(Status, "OK") == ok
    check `[]`(Status, "SUCCESS") == ok
    check alias == ok
    check failed != ok
    check ok.name == "SUCCESS"
    check failed.name == "FAILED"
    check $ok == "Status.SUCCESS"
