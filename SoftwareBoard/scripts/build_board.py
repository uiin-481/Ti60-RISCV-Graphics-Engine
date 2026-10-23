"""Use the shared Efinity build and source/timing gates for this board."""
from pathlib import Path
import sys
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT.parent/'Engine/scripts'))
import importlib.util
spec=importlib.util.spec_from_file_location('shared_board_builder',ROOT.parent/'Engine/scripts/build_board.py')
builder=importlib.util.module_from_spec(spec);spec.loader.exec_module(builder)
builder.ROOT=ROOT
if __name__=='__main__':builder.main()
