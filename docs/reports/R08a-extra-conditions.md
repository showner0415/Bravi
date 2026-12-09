# 계획 R08a 보고 — 덧조건 틀 + 금지 둘 (2026-12-09)

계획 `docs/plans/R08a-extra-conditions.md` v2 · 결정 5000~5010 · 새 테스트 T507~T512 · 가지 `R08a-extra-conditions`(작업 폴더 `C:\godot\bravi-r02b`).
검토: design 1회 REVISE(D1 — 물러섬 금지 판에서 뛰어들기 귀띔이 금지된 답을 권함) → v2 APPROVE · tech 1회 REVISE(T1 `modscore,` 줄의 거름 세 층 · T2 T117의 번호 견줌) → v2 APPROVE. 라운드 2, 최종 판정 둘 다 APPROVE.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `0ebb97c` | 계획 v2 |
| `ef59433` C1 | 덧조건 틀 — `scripts/commission/commission.gd`(`modifiers` 칸 · `evaluate` · `describe` · `explain` · `forbids_retreat`) · `commission_condition.gd`(가상 함수 넷, 기본값) · 새 `forbid_condition.gd`(찌르기 · 멀리로 물러섬 · 맞음) · `tests/duel_stats.gd`(점수 셈을 `Commission.evaluate`로 · `modscore,` 줄) · `tests/run_duel_stats.ps1` · `verify.ps1` · `check.ps1`(거름에 `modscore`) · `_combo_key` 세 벌(`chain_tests` · `chapter_tests` · `sequel_tests`) · 새 `tests/modifier_tests.gd`(T507~T509) · `run_tests.gd` · `impact.psd1` |
| `756039f` C2 | 새 `data/trials/r08a_no_thrust.tres`(의사 타데오 × 마르치아) · `r08a_no_retreat.tres`(퇴역병 브루노 × 로렌초) · `scripts/commission/commission_select.gd`(연습 목록 맨 앞의 시험 의뢰, 머리말 "시험 · ") · `scripts/duel/duel_hud.gd`(조준 덧말의 경고 · 최근 사건의 어김 줄) · `duel_scene.gd`(어김 글 · 귀띔 플래그) · `opponent_view.gd`(`tell_texts` 셋째 인자 · `set_retreat_forbidden`) · `tests/modifier_tests.gd`(T510 · T512) · `practice_screen_tests.gd`(T117 고리 둘 · T511) · `score_script_tests.gd`(T490 55줄 · 종류 7) · `verify.ps1`(걸음 `r08athrust` · `r08aretreat`) · `impact.psd1`(규칙 `trials`) |
| C3 | 창 확인 뒤의 글 고침 둘(`forbid_condition.gd` 결과 줄의 곱하기를 'x'로 · `duel_hud.gd` 최근 사건 줄을 "금지 어김: …"으로 · `modifier_tests.gd`의 그 글) + 문서 — `docs/DECISIONS.md`(계획 R08a 절) · `docs/rules/commissions.md`(덧조건 단락) · `CLAUDE.md` 4장 한 구절 · 9장 · `docs/BACKLOG.md`(R08a-1~5) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md` · 이 보고서 |

기존 의뢰 124 · 상대 · 날 · 일정 · 골든 · 판정(`duel_core.gd`) · 뇌는 0줄이다.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것(모두 `tests/check.ps1 -Turn r08a -Budget 450`, 메인이 전경으로):

- **작업 0**: 고치기 전 봇 다섯 걸음(`spar` · `court` · `hold` · `market` · `father4`)의 줄을 바탕으로 떠 둠.
- **C1**(트리 `95f3049`): `CHECK: OK` — 테스트 네 조각(79 · 88 · 86 · 89) · 통계 층 9 · 스모크 · counter · 걷기 골든 42 · 100 · 상대 57 · 패턴 125 · UI 152. `-Base 12818c0`로 견줘 **모두 R06 바탕과 같음**(새 테스트 파일 하나만 n/a). 봇 다섯 걸음은 바탕과 같음(`score,` 줄 글자까지) — 덧조건 없는 의뢰의 셈이 그대로라는 근거. `git diff --stat 12818c0 -- data` 빈 줄.
- **C2**(트리 `041de00`): `CHECK: OK` — 테스트 79 · 89 · 86 · 91(T510~T512 · T511 · T490 포함) · 스모크 · 걷기 골든 · 상대 · 패턴이 바탕과 같음. **UI는 `select` 한 장만 다름**(연습 목록 첫 쪽의 시험 두 줄). 봇 `r08athrust` · `r08aretreat`: `modscore,` 줄이 서고 본 조건 평균 100.0 · 덧조건 감점 판당 100.00 · 감점이 든 판 60 · `score,` 평균 충족도 0.0 — 감점이 `score,` 줄에 든다(봇은 금지를 모르고 쳐서 60판 모두 바닥).
- **끝**(C3 트리 `0a5eee1` + 이 보고서): `check.ps1 -Full` → `CHECK: OK`(테스트 79 · 89 · 86 · 91 · 통계 층 9 · 스모크 · counter · 걷기 골든 42 · 100 · 상대 · 패턴 · UI 152 — 모두 C2 바탕과 같음).
- **창 확인**(playtester, 커밋 `756039f`, 캡처 `%TEMP%\bravi-r08a-pt\`): P1 목록 맨 위에 시험 두 줄 · 카드의 사연 · 조건 · 덧조건 줄이 잘리지 않음. P2 가운데 열에서 "찌르기 금지 -25"가 서고 옆 열에서 사라짐, 멀리 · 런지 때도 붙음. P3 누르면 상대 곁 글 · 최근 사건의 어김 줄 · 판이 이어짐 · 결과 줄. P4 교전 덧말 "뒤로 물러서면 -25" · 밀착에서 없음 · 교전 → 멀리의 어김 글과 결과 줄. P5 조건 글이 패널 안, 깨진 글자 없음. 게임 로그 ERROR · WARNING 0.

확인 못 한 것:

- 창에서: 해낸 판의 75점(playtester가 손으로 마르치아를 이기지 못함), 밀착 → 교전의 무감점, 물러섬 금지 판의 뛰어들기 귀띔 "막아라"와 덧조건 없는 판의 "멀리 물러서거나 막아라"(예비 동작 순간을 잡지 못함). 셋 다 테스트가 글자 · 셈으로 지킨다(T490 · T508 · T509 · T512 ⑦ ⑧) — BACKLOG R08a-3, 판 R8에서 사용자가 함께 본다.
- 금지를 **지키는** 손의 판 길이 · 해낼 수 있는 비율(봇이 금지를 모른다 — BACKLOG R08a-4).
- 창 확인 뒤의 글 고침 둘("x" · "금지 어김: …")은 테스트의 글자로만 확인했다(창에서 다시 보지 않음).
- `select` 한 장의 눈 판정을 따로 하지 않았다(playtester P1이 같은 화면을 창에서 봄).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- 감점 글의 빼기를 '−'(U+2212)에서 '-'로: 게임 글꼴에 그 글자가 없다(T75가 잡음).
- 어김 글은 "멀리로 물러섬 — -25"(계획은 "물러섬 — -25") — 조건 글 "멀리로 물러서기 금지"와 낱말을 맞춤.
- 결과 줄의 곱하기는 'x'(계획은 '×') — 기존 조건 글("머리 스침 %d회 — -%d x %d")의 꼴. 최근 사건 줄은 "금지 어김: 찌르기 — -25"(계획은 "금지 어김 — …") — 줄표가 둘 겹쳐 읽혔다(창 확인).
- 새 봇 걸음 둘은 `verify.ps1`의 걸음 표에만 두고 `-Stats` 목록에 넣지 않았다(`check.ps1 -Bots r08athrust,r08aretreat`로만 돈다) — 계획의 "`-Bots`로만"의 뜻.
- T512 ⑥은 "자유 결투의 조준 글에 금지 · 물러서면이 없다"로 — 교전의 조준 글은 한 줄이라 계획의 "두 줄 그대로"가 맞지 않았다. T512 ③은 교전을 직접 세운다(로렌초의 판은 멀리에서 시작한다).
- 연습 목록의 시험 두 줄은 파일 이름 차례(물러섬 → 찌르기)로 선다(계획의 예시는 찌르기 먼저 — 차례를 정한 결정은 없다).
- 위험 R5(연습 화면 막는 법 칸)의 되돌림은 쓰지 않았다: 창 확인이 "헷갈린다"고 했으나, 상대 칸은 의뢰를 따라 바뀌지 않아 로렌초 줄을 직접 골라야만 겹친다. 판 R8의 물음으로 넘김(결정 5010 · BACKLOG R08a-1).

## 4. 사용자가 결정해야 할 것

지금은 없다. 판 R8(R08d 뒤, 사용자가 직접)에 붙일 물음이 BACKLOG R08a-1 · R08a-2에 쌓였다: 막는 법 칸과 금지 카드의 겹침, 막힌 · 헛친 찌르기와 런지도 세는 엄격함, 덧말이 오갈 때 패널의 오르내림, 늘 서 있는 물러섬 경고, 감점 25.

## 5. 다음 작업 제안

- **R08b 차례 맞히기**(로드맵 245행): 새 본 조건 `SequenceCondition`, 시험 의뢰 둘(`data/trials/r08b_*`), 게이지가 지금 단계를 말함. 연습 화면은 R08a의 자리를 그대로 쓴다(UI 0줄).
- R08c(시간 창)나 판 R8 앞에 금지를 지키는 손(베기만 쓰는 봇)의 판 길이를 한 번 잰다(R08a-4).

## 스토리 갈래에 알릴 파일

`docs/HANDOFF.md`의 "스토리 갈래에게 — 2026-12-09: R08a" 줄이 원본이다. 요점: 연습 화면의 진짜 데이터 목록에서 `CommissionPick` 번호가 시험 의뢰 수만큼 밀린다, T490은 55줄 · 종류 7 위에서 더한다, 날 · 이야기 · 일정은 `data/trials/`를 가리키지 않는다(T510 ⑥), 감점 글에 '−'를 쓰지 않는다.
