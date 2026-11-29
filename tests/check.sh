#!/bin/sh
# Runs every check: unit tests, type check, manifest lint and the battery
# reader's doctests. Exits non-zero if any of them fails.
set -u
cd "$(dirname "$0")/.."
status=0
luau tests/run.luau || status=1
luau-analyze lib/*.luau tests/*.luau || status=1
noctalia plugins lint . || status=1
# Without this, importing the reader writes bin/__pycache__.
PYTHONDONTWRITEBYTECODE=1 python3 -c '
import doctest, sys, importlib.machinery as m, importlib.util as u
l = m.SourceFileLoader("reader", "bin/aerox5-battery")
s = u.spec_from_loader("reader", l)
mod = u.module_from_spec(s)
l.exec_module(mod)
r = doctest.testmod(mod)
print(r)
sys.exit(1 if r.failed else 0)
' || status=1
# The community store rejects translation keys that aren't one lowercase
# segment (a-z, 0-9, "-", non-leading "_"). The lint above doesn't check this.
python3 -c '
import json, re, sys
bad = []
def walk(node, path):
    for key, value in node.items():
        if not re.fullmatch(r"[a-z0-9-][a-z0-9_-]*", key):
            bad.append(path + key)
        if isinstance(value, dict):
            walk(value, path + key + ".")
walk(json.load(open("translations/en.json")), "")
for key in bad:
    print("bad translation key:", repr(key))
sys.exit(1 if bad else 0)
' || status=1
exit $status
