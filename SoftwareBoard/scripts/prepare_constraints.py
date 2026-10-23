"""Generate board IO timing and audit the new capture/read CDC endpoints."""
from pathlib import Path
import sys
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT.parent/'Engine/scripts'))
import prepare_board_constraints as shared
shared.ROOT=ROOT;shared.OUT=ROOT/'build/board'
if __name__=='__main__':shared.main()
