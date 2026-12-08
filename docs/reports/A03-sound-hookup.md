# 보고서 A03 — 소리를 거는 코드: 버스 · 숙임 · 재생기 · 사건의 열쇠, 옛 소리 걷기 (2026-12-09)

계획 `docs/plans/A03-sound-hookup.md` v2. 검토 2회 — 1회차 design APPROVE · tech REVISE(T1 설정 장 둘 · PNG, T2 입력 봇 · 최소 건수, T3 무장 해제의 때 0.68초) → 2회차 tech APPROVE. 결정 6040~6056, 실행 줄 6060~6063. 가지 `sound-A03`(작업 트리 `C:\godot\bravi-sound`, 바탕 `f1125ea`). **공용에는 합치지 않았다** — 사용자 Q1 답 (나): A02의 1차 축 파일이 들어온 뒤 함께.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `c16fd6a` · `ddda363` | 계획 v1 · v2 |
| `16e051c` C1 | 자동 로드 `Sound`(`scripts/sound.gd`) · `SoundKeys`(`scripts/sound_keys.gd`, 열쇠 56), 코드로 짓는 버스 일곱 · Amplify 숙임, 음악 · 환경음 교차 페이드, 설정의 음량 칸 넷(`scripts/settings.gd` · `scripts/ui/settings_screen.gd`), 테스트 T6041~T6045(`tests/audio_tests.gd` 새로), 설정 · 조작 · 멈춤 · 화면 테스트를 새 API로 |
| `37f2528` C2 | `scripts/duel/duel_sounds.gd`(`DuelSounds`)가 `Beeper`를 대신(`scenes/duel/duel.tscn` · `duel_scene.gd` 다섯 자리), T6046 · T6047(입력 봇 `A03_BOT` 14판), `disarm_tests` ⑥ (가) · (나), `hit_feel_tests` · `part_counter_shots`의 옛 줄 지움. 실행 중 변경 6060 · 6061을 계획에 적음 |
| `a256f90` C3 | 처음 화면 · 의뢰 고르기 · 카운터 · 정산 · 폐점 · 결과 판 · 멈춤 · 도움말 · 설정에 장면 큐와 순간의 소리, `Ui.add_button`의 버튼 소리, T6048 |
| `e5aa7bd` C4 | 옛 체계 걷기 — `beeper.gd` · `sound_bank.gd` · `sound_synth.gd`, `assets/audio/elevenlabs/` 33 + `.import`, `sound_tests`(T217) · `sound_dump` · `run_sound_dump.ps1`, `run_tests.gd` · `impact.psd1` · MANIFEST 34줄 |
| C5(이 커밋) | T6049(빠졌던 것) · 문서 — SOUND_BIBLE 4.2 · 4.3 · 9.1 · 9.3 · 9.5 · 9.6 · 9.7 · 10.3 · 13절, `docs/rules/duel.md` · `art-and-folders.md` · `day-and-reputation.md` · `workflow.md`, DECISIONS 6040~6063, BACKLOG Q01-7 · R04-9 닫음, PROGRESS, HANDOFF |

판정 파일(`duel_core.gd` · `duel_record.gd` · `scripts/ai/` · `scripts/commission/*_condition.gd`)은 0줄.

## 2. 확인한 것 / 못 한 것

- **확인함**: 마지막 트리에서 `tests/check.ps1 -Turn sound-A03 -Full -Budget 450` → `CHECK: OK`(PARTIAL 하나 뒤). 빠른 층 340(A 76 · B 86 · C 85 · D 93) + 통계 9, 스모크 · 카운터 23 · storygold 42 · 100 · 상대 57 · 패턴 125 · UI 152 모두 바탕과 같음.
- T6047(봇 14판 합계): 열림 소리 88 · `duel_block_closed` 25 · 찌르기 휘두름 54 · 베기 휘두름 41 · 상대 휘두름 173 · 그 끊김 173 · 내 휘두름 끊김 95 — 일곱 줄 모두 0 넘음. 소리를 붙인 판의 판정 기록이 붙이지 않은 판과 글자까지 같다.
- `disarm_tests` ⑥ (나): 멈칫 11틱 + 낢 30틱 = 0.68초(결정 6051과 같음).
- 설정 화면 두 장(`settings` · `pause-settings`)은 창으로 찍어 sonnet 판정 OK(칸 넷 · 음소거 · 안내가 패널 안, 겹침 · 잘림 없음).
- **못 한 것**: 소리를 귀로 들은 것은 없다 — 소리 파일이 0개다(A02). 숙임 · 교차 · 정산의 차례 같은 값은 파일이 들어온 뒤 사용자가 귀로. WAV 가져오기 옵션의 글자(`compress/mode` 0 · `edit/loop_mode` 1)는 엔진 문서의 기억으로 적었고 파일로 확인 못 함. 결과 판 · 멈춤 메뉴의 열림 · 닫힘 소리와 `shop_new_item`은 코드만 달고 T6048이 직접 세우지 않았다.

## 3. 계획과 다르게 한 것

- **6060(사용자 결정)**: 회수 0인 공격(opponent_01의 찌르기 등)의 막힘 · 패리는 `duel_block_closed` — 부록 A대로면 빈틈 없는 막힘에 열림 소리가 났다(T6047이 20건을 잡음, 원칙 4). 검토 상한을 써서 사용자에게 물었다.
- 6061: `data/attacks/` 폴더가 없다 — T6046 ④는 건너뛴다.
- 6062: 화면 코드는 맨 이름 `Sound` 대신 `SoundKeys`의 정적 감싸개를 부른다(`--script` 걷기에 자동 로드가 없어 컴파일이 깨졌다).
- 6063: `Sound.play`의 `duck` 인자, `slot_open`, `_process` delta 시계, 음량 칸 글자 22 → 24(T75), 코어 걸음은 `tick`. T6049는 계획의 커밋 표에서 빠져 있어 C5 앞에 더했다.
- UI 장: 계획은 `settings` · `pause-settings` 두 장이 "다름"이라 했으나 헤드리스 기록은 탭 안 칸을 안 잡아 152장 모두 같음 — 두 장은 PNG로 봤다.
- 카운터 걸음이 C2에서 바탕과 24줄 달랐다(판정 줄 다섯은 같음, 지운 Beeper 줄로 봄). C3부터는 같음.
- 장부 줄(`closing_ledger_line`)은 0이 아닌 임대료 · 치료비 · 손익 줄로 셌다(부록 B의 "손익 줄마다"가 모호).

## 4. 사용자가 정할 것

- **A02 후보 만들기**: 바이블 11절의 1차 축 일곱(M1 · M3 · E1 · E2 · E3 · U1 · V1)을 ElevenLabs로 만들어 `C:\godot\bravi-sound-samples\<축>\<축>-<후보>.<확장자>`에. 그 뒤 메인이 듣기 판을 띄운다.
- **Q5(A01에서 남음)**: WAV(PCM) 내려받기 · 상업 이용 조건 · Sound Effects와 Eleven Music의 길이 범위 · 반복 설정.
- 귀로 고칠 임시 값(파일이 들어온 뒤): 숙임 −6 / −4 dB · 봉투 0.01 · 0.15 · 0.4초, 교차 1.0초, 결투 끝 잦아듦 2.0초, 짧은 곡 아래 −10 dB, 정산 0 · 0.4 · 0.9 · 1.4초, 폐점 0.3초 간격, 변주 ±0.4반음, 음량 곡선(제곱).
- 공용에 합치는 때: A02 1차 축 파일 뒤(답 (나)). 합칠 때 겹치는 공용 파일은 계획 "다른 갈래에 알릴 파일" 절.

## 5. 다음 제안

- **A06 글의 흘림**(소리 없이 선다 — A02와 나란히, A04 앞): 인물의 말이 한 자씩 흐르고, 클릭 한 번이면 끝까지, 다시 보는 글은 즉시, 흐름 속도 설정(바이블 8.4절, 결정 6016).
- A02는 사용자의 후보 파일이 들어오면 곧바로(듣기 판 HTML → 고름 → 넣기 — A03의 재생기가 이미 받는다).
- A04 웅얼거림은 A06 뒤, A05 환경음 · 장 · 막의 순간은 그다음.
