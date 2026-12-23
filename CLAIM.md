claimed: 2026-12-23T10:48:43Z by worker 99-U8
what: offE Otzaria_Offline_update#435 smart search re-asked after damaged drive file
wip: wip/fix-offE (none yet)
instructions: WORKER.md + FIX.md + notes/off23.md (general + offE)
next: clone Otzaria_Offline_update main, failing tests

update 2026-12-23T10:52:44Z:
done so far: clone Otzaria_Offline_update main 3dd8c81 in /tmp/w/off, flutter 3.47.2; finding: install() already deletes a drive file that fails sha256 (9c4985d/8fecce9, in v0.30.0); peekPending checks sizes only
next: test damaged-base -> install -> peekPending -> sync, on main and v0.30.0; check launcher plan for semantic-only + ask preference

done: prbody/offE-fix b237b6f (NOT READY: main ok + test patch; v0.30 fleet gap fixed on main by d8d70ac; 8.12 run cancelled -> reporter)
