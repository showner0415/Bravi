# 계획 100b2 보고서 — 자노비의 허리띠를 허리선으로 · 오른 베기 예비의 어깨 끝

- 계획: `docs/plans/100b2-zanobi-belt-shoulder.md`. 검토 1회 — tech APPROVE · design APPROVE(차단 0, 비차단 둘: `z_r2`가 타격 포즈를 함께 씀 / 띠 줄 조임 1~2px 허락).
- 날짜: 2026-12-15. 작업 폴더 `C:\godot\bravi-arttools`, 가지 `art-100b2`(`art-101b2` 9df0f3c에서 냄). 결정 8185~8197(+ 8197a~j), 새 테스트 ID 없음.
- 커밋: C0 `affb23c`(계획) · C1 `8dd1cfe`(띠) · C2 `5179eba`(어깨 · 골든) · C3(문서).

## 1. 한 일

- **띠**(`assets/art/opponents/zanobi/torso.png`, sha256 `8cc60a27…70bb`, 옛 `085bf51b…3b87f`): 옛 띠가 오른쪽이 약 22px 높게 기울어 있어 통째 올림이 자 ②를 못 넘었다 → 폭 5~8열 조각 85개에 `Move`의 Dy를 달리 준 **세로 전단**으로 윗선을 모든 열에서 y 351(`C_end` 343 + 8)로. 버클은 바이트 같음. 자 ①~⑧ 통과, 명세 손질 0회, 생성 0장.
- **어깨**: `data/opponents/opponent_15.tres`의 `pose_cut_right_tell` · `pose_cut_right_strike`에 `shoulder = Vector2(9, 0)`(길 ㄱ · Δ = 9). 예비 · 버팀의 튀어나옴 P 10 → 1. 타격 포즈는 다 연 어깨 갈래 `z_r2`도 함께 쓰므로 같이 옮김.
- **이벤트 골든**: `tests/golden/event_digest.txt` 57~60행 넷째 칸만.
- **테스트**: T800 넓힘(`tests/fifteenth_opponent_tests.gd` — "칼띠의 줄").
- 기록: basis `docs/style/basis/zanobi-torso-100b.png`(옛 `torso.png` 사본), 명세 `docs/style/samples/100b2-zanobi-torso-belt.psd1`, `docs/style/tools/cutparts-zanobi.psd1` 머리 주석, `assets/MANIFEST.md` 382행, basis README, tools README, `docs/style/STYLE_SPEC.md` 205행 한 구절.
- 문서: `docs/DECISIONS.md`(계획 100b2 절), `docs/BACKLOG.md`(100b-1 · 2 · 3 닫음 · 100b-5 덧말 · 100b2-1~8), `docs/HANDOFF_BOARDS.md`(판 100b 닫음 · 판 100b2), `docs/PROGRESS.md`, `docs/HANDOFF.md`, `docs/HANDOFF_HISTORY.md`, 이 보고서.
- `scripts/` · `data/`(위 두 줄 제외) · 의뢰 · 일정 0줄.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

- V1a `check` OK(k1-b0947c6). V3 `check -Full` OK(k1-76fc2cf — fast A 115 · B 118 · C 130 · D 94 + stats 9 ALL PASS, 스모크 OK, 카운터 23, 걷기 골든 42 · 100, 상대 57, 패턴 154, UI 185).
- 자: 띠 ①~⑧ 통과, 어깨 모형 IoU 0.9956 · 합성 시험 좋은 쪽 / 나쁜 쪽이 갈림. ⑭′ 고치기 전 HEAD가 100b S4의 수를 차 0.0으로 다시 냄, 고친 뒤 ⓐ ⓑ ⓔ 글자까지 같음(오른 베기 예비 주먹 x +7.7px).
- 이벤트 골든 `OK 68`, 자노비 판정 칸 같음. 찍기 98장: 바뀐 화소가 띠 영역 · 오른 베기 팔 영역 안, 벗어난 장 0.
- 눈 판정(블라인드): 띠 새 쪽 "수평 · 허리에 조여 맨", 옛 쪽 "기운 · 걸친 끈". 어깨 세 짝 모두 새 쪽이 나음.
- 확인 못 한 것: **손맛**(연습에서 15 자노비 쳐 보기 — 사용자), 창의 움직임(예비 → 타격 사이 어깨의 미끄러짐은 정지 장으로만), ⓓ를 고친 뒤 다시 재기, `-Long` · 봇 · playtester(판정 0줄이라 안 돌림).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **통째 올림 대신 세로 전단**(8197a): 옛 띠가 23px 기울어 있었고 오른쪽이 망토 구역으로 잘렸다. 자 ②는 원래 정의 그대로, ④는 열 다섯의 높이로 넓혔다(거친 시험 단계에서만).
- 옛 자리 채움은 Shapes 평칠 대신 같은 열 위쪽 더블릿 줄의 `Move`, 띠 칠은 명세 hex 대신 옛 그림의 실제 칠, 조임은 안 함.
- 타격 포즈에도 `shoulder`를 넣음(안 넣으면 타격 · 회수 P 11), 그 갈래 `z_r2`가 함께 옮는다.
- "몸통의 가장 좁은 줄"은 계획 8187의 말(옛 띠 바로 위)과 달리 망토 끝 바로 아래(y 345)였다 — 허리선의 정의는 `C_end` 기준이라 영향 없음.
- 한 번 `check`가 백그라운드로 넘어가 꺼져 사용자의 "계속" 뒤 전경으로 마쳤다.

## 4. 사용자가 결정해야 할 것

판 100b2(`%TEMP%\bravi-100b2\board-100b2.html`, 막지 않음 — 답이 없으면 기본값):

1. **띠의 자리**(기본 받음): 받음 / 더 올림(망토 뒤로 — 망토가 띠 아래로 내려옴) / 덜 올림 / 버클도 수평으로(BACKLOG 100b2-1).
2. **어깨 끝**(기본 받음): 받음 / 더 넣음(Δ 12 — 튀어나옴 0) / 덜 넣음(7) / 팔 그림의 어깨 끝을 둥글게(0장, 100b2-4).
3. **나이 다시 물음**(기본 그대로): 그대로 / 머리만 다시 그림(생성 1장 — 114b의 몫에서 빌림 · 덧계획 100b3). 눈 판정에서도 망토가 "옷의 오른쪽 판"으로 읽혔다(100b-5).

## 5. 다음 작업 제안

- 결정 8151의 차례대로 **104b2**: 결정 8149에 따라 판 104b의 ④ **표찰을 키운다**(얼굴은 다시 그리지 않는다 — ①②③은 그대로, ⑤는 열린 채). `/clear` 뒤 "곁 계획 계속해줘", planner부터, 결정 8198부터. 그다음 109b3.
- 판 100b2에 답이 오면 작은 덧계획으로.

## 검토 라운드

- 검토 1회 — tech APPROVE · design APPROVE
