# 보고서 H01: 타격감

- 계획: `docs/plans/H01-hit-feel.md` v2. 검토 2회: 디자인 APPROVE · 기술 APPROVE.
- 근거: 사용자 지시(2026-11-27) "타격감이 있는 곳이 없어 지금은. 아예. 따라서 니가 말한 판정 건드리지 않는 연출로 모든 순간을 바꿔야해". 타격감 갈래 H01~H02의 첫째.
- 상태(2026-11-28): 구현 끝. 판 H01의 답을 기다린다. worktree 가지 `h01-hit-feel`(C:\godot\bravi-h01)에서 했다.
- 번호: 계획의 결정 716~725 → 실제 813~822(+822b), T144~T146 → T162~T164.

## 1. 한 일

- **값과 순간 고르기**: `scripts/duel/feel_data.gd`(`FeelData`), `data/feel.tres`(열아홉 순간의 값 — `moments` 사전 한 칸), `scripts/duel/impact_fx.gd`(`moment_of`·`of_moment`·`stop_total_msec`).
- **멈칫·흔들림·밀림·불꽃**: `scripts/duel/duel_scene.gd`(`feel_enabled`, 멈칫이 서면 `advance`를 건너뜀, 누르면 끝남, 멈칫 중 조준 갱신, 무대 넓힘과 흔들림, `_pattern_sweep`), `scripts/duel/opponent_view.gd`(상대의 밀림·무너짐 흔들거림·불꽃), `scripts/duel/player_sword_view.gd`(공격 곡선·반동·쳐내기·무거운 반동·휩쓸기 떨림·불꽃).
- **소리**: `scripts/duel/beeper.gd`(가해자는 높고 밝게, 피해자는 낮고 탁하게, 쇳소리, 목소리 6, 끄면 예전 표).
- **테스트·도구**: `tests/feel_tests.gd`(T162~T164), `tests/feel_shots.gd`·`feel_shots.tscn`·`tests/run_feel_shots.ps1`(57장), `tests/verify.ps1`(`-Only feel` 단계), `tests/run_tests.gd`. 결투 씬을 세우는 테스트·찍기 24개 파일 33곳에서 `feel_enabled = false`(`day_smoke`는 켠 채).
- **문서**: `CLAUDE.md` 3·7·8·9장, `docs/DECISIONS.md` 813~822b, `docs/BACKLOG.md`, `docs/HANDOFF.md`, 이 보고서, 계획 목표 5.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

**확인한 것**(verifier)
- V0(코드 전) 찍기: 202장, 테스트 161.
- V1: 가져오기 OK · 스모크 OK · 테스트 163/164(T164만 4% 기준에 걸려 사용자 결정으로 6%로 바꿨다 — 다시 돌리는 중). 이벤트 골든 같음 24. 판정 쪽(`duel_core.gd`·`scripts/ai/`·`scripts/commission/`·기존 `data/`) `git diff` 0줄.
- V2: 끈 채 찍은 202장이 V0과 해시가 같다(원래 흔들리는 무대 5장은 뺐다).
- V3: 봇 통계의 숫자가 같다(바탕 파일의 인코딩이 깨져 있어 줄이 아니라 숫자로 대조했다).
- V4 `tests/run_feel_shots.ps1`: 메모리 부족으로 죽어 다시 돌리는 중.

**확인 못 한 것 / 비워 둔 칸**
- T164 6% 기준의 다시 돌린 결과: `-Only feel` ALL PASS 3/3 (T162·T163·T164). 합 164/164
- V4(HUD 차이·고리와 불꽃의 겹침·검은 틈, 57장)의 결과: `FEEL SHOTS OK 57` — hud_diff·spark_ring_overlap·stage_gap 모두 0. 첫 돌림은 hud_diff가 장마다 약 73836이었다: 켜면 무대가 흔들림 폭만큼 넓어져(결정 815) HUD 판 사이로 보이는 배경이 달랐던 것이고 HUD 자체는 같았다. 도구가 무대·상대·칼을 숨기고 HUD만 찍어 견주게 고쳤다(게임 코드 0줄). 한 번은 메모리 부족으로 죽었다
- 손맛·세기·템포는 사람이 본다(판 H01).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **휩쓸기 판별**: 코어가 이벤트를 tick 끝에 모아 보내(`_flush`) STRIKE를 받을 때 brain은 이미 다음 상태다. DuelScene이 TELL_START에서 `core.brain.is_sweep()`을 `_pattern_sweep`에 들고 있다가 넘긴다.
- **값의 꼴**: `FeelData.moments`는 사전 한 칸(순간 키 → 값 사전).
- **소리**: 헛손질에 속음(`bitten`)의 소리는 기존 `on_event`가 내므로 `on_impact`는 건너뛴다.
- **끈 자리가 넓다**: 계획의 찍기 다섯보다 넓게, 결투 씬을 instantiate하는 테스트·찍기 24개 파일 33곳(`day_smoke`는 씬 전환으로 세우고 시간을 재지 않아 켠 채).
- **T164**: 골든의 상대 여섯 × 단 둘 × 봇 둘 × 시드 1~3(72판)으로 줄였다(느려서). 기준은 사용자 결정(2026-11-28)으로 4%에서 6%로 — 완벽한 패리 봇이 이어 베기에서 5.6%까지 간다(타격 사이 0.55초마다 30ms).
- **새 찍기 `feel_shots`**: 57장(순간 11 × 켠 넉 장 + 끈 한 장, `chain_guard` 켠·끈 두 장). `verify.ps1`의 `-Only feel` 단계로 부르고 기본 단계는 아니다.
- **작업 장소**: 다른 세션 둘이 같은 저장소에서 일하고 있어 worktree 가지에서 했다.
- 번호: 위 머리의 대로.

## 4. 사용자가 결정해야 할 것

- **판 H01**(직접 플레이. 먼저 켠/끈 장 쌍 순간 1·2·4·6을 본다): H01-1 막기·패리의 손맛(약하다/맞다/세다)과 안 열린 패리·열린 패리가 손맛으로 갈리는가 · H01-2 맞은 것이 느껴지는가, 흔들림이 거슬리는가 · H01-3 친 것이 "맞았다"고 느껴지는가, 위계가 맞는가, 의뢰가 금한 유효타가 "잘했다"처럼 들리는가 · H01-4 엇박의 박자 읽기가 흐려지는가 · H01-5 휩쓸기·뛰어드는 찌르기·엉킴·헛손질의 흐름이 끊기는가 · H01-6 소리만으로 누가 쳤는지 가를 수 있는가.
- 답이 값이면 `data/feel.tres`만 고친다. 꼴이면 H02.
- 가지 `h01-hit-feel`을 `stage6-content`에 합치는 때.

## 5. 다음 작업 제안

- 판 H01의 답으로 값을 고친다. 그 뒤 H02(파츠 움찔, 패리 포즈, 결과 패널 늦추기, 설정의 "흔들림" 칸 — `docs/BACKLOG.md` 계획 H01 절).
- 2주차 콘텐츠 묶음(계획 052~)은 그대로 이어 간다.
