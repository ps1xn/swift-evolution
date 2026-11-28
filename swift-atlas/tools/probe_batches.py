#!/usr/bin/env python3
import runpy
from pathlib import Path

runpy.run_path(str(Path(__file__).with_name("validate_exact_atlas.py")), run_name="__main__")
