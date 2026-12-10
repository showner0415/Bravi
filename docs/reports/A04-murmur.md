# 보고서 A04 — 웅얼거림: 목소리 표 · 음절의 시간표 · 흐름에 걸기, 파일 없이 서는 말소리 (2026-12-09)

계획 `docs/plans/A04-murmur.md` v2 · 결정 6100~6120 · 가지 `sound-A04`(A06 끝 `603ea82` 위, 작업 트리 `C:\godot\bravi-sound`). 검토 2회: 1회차 design APPROVE · tech REVISE(T1 · T2) → 2회차 tech APPROVE(design은 이전 승인 유지).

## 1. 한 일

- **목소리 표** `data/voice_book.tres`(새) · `scripts/voice_book.gd`(새, `class_name VoiceBook`): 이름 하나에 한 줄 `[묶음, 반음, 빠르기]`. 찾는 차례는 전체 이름 → 제 이름(마지막 낱말 — 직함이 바뀌어도 목소리는 그대로) → 기본 목소리(제 이름의 FNV-1a — 같은 이름은 늘 같다). 첫 표는 이름 있는 37명이고 값은 임시다.
- **재생** `scripts/sound.gd` · `scripts/sound_keys.gd`: 목소리 길(`play_voice` · `play_voice_after` · `stop_voice` · `cancel_voice` · `preview_voice`). 입은 하나(앞 음절은 30 ms에 닫음), 높이는 `pitch_scale`(반음 띠 −4~+4)이고 들리는 길이는 0.15초에서 자른다. 같은 묶음의 앞 두 파일을 피하고, 묶음에 파일이 없으면 `mid`로 대신 낸다. 파일이 없어도 `Sound.history`에 줄이 적힌다. 장면이 바뀌면 그친다.
- **흐름에 걸기** `scripts/murmur.gd`(새, 자동 로드 `Murmur` — `project.godot`의 `Sound` 뒤): 화면에 붙는 글 흐름(`TextFlow`)을 스스로 찾아 신호를 듣는다. 음절의 때는 흐름의 시간표에서 미리 짓는다(격자 — 평균이 그 인물의 빠르기, 쉼 뒤 첫 글자, 문장 끝 앞 억양 +2 · +1 · −1). 클릭으로 건너뛰면 그친다. 시작 없는 끝은 무시한다(A06-2 닫음). "즉시" 설정에서는 음절 셋 또는 넷이고, 같은 순간 뜬 두 흐름은 차례로 이어 낸다. **카운터 · 정산 · 폐점 코드는 0줄**이다.
- **설정** `scripts/ui/settings_screen.gd`: 목소리 칸을 움직이면 `mid` 한 음절로 미리 듣는다.
- `scripts/ui/text_flow.gd`: 읽기 함수 둘(`timeline` · `first_index`)만 더했다.
- **테스트** `tests/murmur_tests.gd`(새, T6100~T6106). `tests/settings_tests.gd` [8 라](목소리도 미리 듣기를 셈), `tests/audio_tests.gd`(`_keys_since`가 목소리 줄을 거름), `tests/text_reveal_tests.gd`(T6075의 목록에 `murmur.gd`), `tests/run_tests.gd` · `tests/impact.psd1` 등록.
- **문서**: `docs/style/SOUND_BIBLE.md` 8.1 · 8.2 · 8.3 · 9.4 · 11.5 · 13절, `docs/rules/commissions.md`(새 인물은 목소리 한 줄) · `art-and-folders.md` · `workflow.md`, `docs/DECISIONS.md` "계획 A04", `docs/BACKLOG.md`(A06-2 닫음, A04-1 · A04-2 새로), `docs/PROGRESS.md`, 계획의 실행 줄, HANDOFF 사운드 갈래.
- 커밋: 계획 `3a0c43f` · C1 `539650a` · C2 `69290c8` · C3 `4f4c96b` · C4(이 문서).

## 2. 확인한 것 / 못 한 것

- `check.ps1 -Full` OK(C3 트리): 빠른 층 348 + 7(T6100~T6106 모두 통과, 건너뛴 단언 0) · 통계 9 · 스모크 · 카운터 · storygold 42 · 100 · 상대 57 · 패턴 125 · UI 152장 바탕과 같음.
- 판정 · 데이터 diff 0: `scripts/duel` · `scripts/ai` · `scripts/commission` · `scripts/economy` · `day_ui.gd` · `data/commissions` · `data/days` · `data/opponents` · `data/story` · `data/tales` · `data/stages` 빈 출력.
- 가장 긴 사연(9.0초)의 음절 수: 빠르기 8 → 54 · 11 → 66 · 14 → 79(T6102 ⑧). 지금 데이터의 말하는 이는 모두 표에 있다(기본 목소리로 말하는 이름 0).
- **못 한 것**: 소리를 들어 보지 못했다 — 음절 파일이 0개라 게임은 조용하다(계획대로 playtester 없음). `murmur_tests`만 돌리면 끝에 객체 누수 경고 한 줄이 있다(실패는 아님 — BACKLOG A04-1).

## 3. 계획과 다르게 한 것

- `play_voice` 인자 차례 `(bank, semitones, duck, owner)`(6115).
- 즉시 음절의 때가 0이면 곧바로 낸다 — 늦춘 길은 한 걸음 늦어서(6116).
- T6075 소스 검사의 목록에 `murmur.gd`를 더했다(6117 — C2 첫 실행에서 걸림).
- T6104: 맡는다 버튼 대신 카운터를 트리에서 뗐다(계획의 갈음), 묶음이 다른 두 이름을 골라 반음 띠 가름을 뺐다, `murmur_tests` 머리에 빠진 preload 둘을 메인이 더했다(6118).
- 기준 문서 8.3의 "280자면 60~70음절"은 실측 54~79로 고쳤다. 디자인 검토는 100~125개로 어림했지만, 쉼과 반 주기 바닥 때문에 실제로는 그보다 적었다(6119).

## 4. 사용자가 정할 것

- **Q1(답을 기다림)**: 음절 파일의 길이 띠를 60~150 ms에서 60~105 ms로 좁힐까? 기본안 (가)로 기준 문서 8.1에 적어 두었다. (가)는 가장 낮은 목소리도 잘리지 않는다. (나)로 두면 120 ms 넘는 음절이 낮은 인물에게서 꼬리가 0.12초부터 사라진다. 답이 (나)면 기준 문서 한 줄만 바뀐다 — A02에서 ElevenLabs의 음절을 자를 때의 기준이다.
- 정해 둔 값(뒤집을 수 있음):
  - 목소리는 의뢰의 칸이 아니라 표 하나, 열쇠는 이름(6100).
  - 묶음에 파일이 없으면 `mid`로 대신 낸다(6103). 끄면 `mid`만 만든 동안 다른 묶음의 인물 19명이 조용하다.
  - 즉시 음절 셋 · 넷, 같은 순간의 두 흐름은 이어 낸다(6106).
  - 미리 듣기는 `mid` 한 음절(6108).
- **손맛으로 볼 것(A02의 `mid` 파일이 들어온 뒤 게임에서)**:
  - 37명의 묶음 · 높이 · 빠르기(계획 부록).
  - 흔들기 ±1반음과 억양이 들리는가.
  - 긴 사연을 다 흐르게 두었을 때 거슬리는가. 9초 동안 음절 54~79개가 난다. 거슬리면 먼저 표의 빠르기를 낮추고, 그래도면 "문장마다 처음 서너 음절만".
  - 클릭에 30 ms로 그치는 손맛.
  - 고칠 곳은 `data/voice_book.tres`와 `scripts/murmur.gd`의 상수다(BACKLOG A04-2).
- 남은 것(앞 계획에서 이어짐): A02 소리 후보(`C:\godot\bravi-sound-samples\<축>\`), Q5(ElevenLabs의 WAV · 상업 이용 · 길이 · 반복), A06 손맛.

## 5. 다음 제안

- **A02 고르는 판**: 사용자가 후보를 `C:\godot\bravi-sound-samples\<축>\`에 만들면 곧바로(듣기 판 HTML). 웅얼거림 축 V1은 `Murmur.schedule_text`로 사연 한 장의 음절을 이어 붙여 들려줄 수 있다.
- **A05**(환경음 · 장 · 막의 순간)는 A02 뒤.
- 공용에 합치기는 A02의 1차 축 파일이 들어온 뒤 A03 · A06 · A04를 함께(A03 Q1 답 (나)). 그때 계획 A04의 "다른 갈래에 알릴 파일" 표를 스토리 · 규칙 갈래 알림 줄로 옮긴다. 스토리 갈래에는 "이름 있는 새 인물은 `data/voice_book.tres`에 한 줄"을 알린다.
