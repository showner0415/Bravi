# 202b work0b (1)(2) - event golden (nature: run by sonnet, worktree C:\godot\bravi-arttools, branch art-202b)
(1) tests\run_event_digest.ps1 (no -Write): EVENT DIGEST OK 76 skipped 16 / RESULT OK, error lines 0. Log: C:\Users\shown\AppData\Local\Temp\bravi-style\202b\digest-pre.txt
    skipped: opponent_15..18, tier 1|last x first_blood|parry = 16 lines (golden lines 57-72).
    columns 5,6 (events sha, count) equal to golden on lines 57-72: all 16 equal; lines 73-76 (opponent_19): equal; lines 1-76: no col5/6 difference. col4 differs only on 57-72.
(2) -Write (-SkipImport): EVENT DIGEST WRITTEN 76. git diff --stat: 1 file, 16+/16-. Changed lines 57..72, column 4 only. (C:\Users\shown\AppData\Local\Temp\bravi-style\202b\digest-write.txt)
    re-run without -Write: EVENT DIGEST OK 76 skipped 0 / RESULT OK. (C:\Users\shown\AppData\Local\Temp\bravi-style\202b\digest-post.txt)
    git status: only 'M tests/golden/event_digest.txt' (not committed).
