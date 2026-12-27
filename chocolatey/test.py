"""Compares the Windows program with the Python version of the same tool."""
import os
import subprocess
import sys

EXE = os.path.abspath(sys.argv[1])
SAME = ['bed 2.4 1.2 30 --bag 50', 'round 1.5 5', 'pot 30 22 28 --quantity 6 --bag 40', 'covers 1000 5', 'bed 2,4 1,2 30 --extra 10', 'pot 10 8 9']
WRONG = ['bed 1 2', 'cone 1 2 3', 'bed 1 1 -5']


def run(command):
    r = subprocess.run(command, capture_output=True, text=True, encoding="utf-8")
    return r.returncode, r.stdout


for line in SAME:
    ours = run([EXE, *line.split()])
    python = run([sys.executable, "-m", "garden_volume.cli", *line.split()])
    assert ours == python and ours[0] == 0, (line, ours, python)
for line in WRONG:
    ours = run([EXE, *line.split()])
    assert ours == (2, ""), (line, ours)
assert run([EXE, "--version"]) == (0, "1.0.0\n")
assert "usage:" in run([EXE, "--help"])[1]
print(len(SAME) + len(WRONG) + 2, "checks passed")
