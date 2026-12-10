# 계획 A04: 웅얼거림 — 목소리 표 · 음절의 시간표 · 흐름에 걸기, 파일 없이 서는 말소리

- 계획 번호: A04 (사운드 갈래 A)
- 버전: v2 (2026-12-09) — 1회차 검토(design APPROVE · tech REVISE) 대응
- v2 고친 곳: T1 → 6108 · C3 표 · T6105 · "다른 갈래에 알릴 파일" 표(`tests/settings_tests.gd` [8 라]를 "효과음 · 목소리는 센다"로, `drag_ended`로 거름을 피함). T2 → 6103(주인 표지 `owner`) · 6105 끝 줄 · 6106(같은 프레임의 즉시 흐름은 앞 즉시 음절이 끝난 때부터 이어 냄, `_instant_runs` 목록) · T6101 ⑦ · T6103 ⑨ · T6104 ⑥(`last_declined` 없음 / 있음). tech 비차단 → 6103 입 갈래(열림은 지금 재생기의 것). design 비차단 → T6102 ⑧ 정보 줄 · C4(바이블 8.3의 "60~70음절"을 실제 값으로, 보고서 4번). Q1은 답을 기다림 — C4에 표시.
- 개발 단계: 5단계(사운드)의 말소리 몫. 음절 파일은 0개 넣는다(사용자가 ElevenLabs로 만들어 A02에서 고른다). 파일이 없어도 음절이 `Sound.history`에 적히는 무음 흉내로 끝까지 서고, 파일을 `assets/audio/voice/<묶음>/`에 넣기만 하면 들린다.
- 자리: 작업 트리 `C:\godot\bravi-sound`, 가지 `sound-A04`, 바탕 `603ea82`(A06 끝). `C:\godot\bravi`는 읽지도 고치지도 않는다. 공용에 합치지 않는다(A03 Q1 답 (나) — A02의 1차 축 파일 뒤에 A03 · A06과 함께).
- 결정 번호: 6100~6129(설계 6100~6111, 실행 줄 6115부터). 테스트 T6100~T6106.

## 근거

- `docs/style/SOUND_BIBLE.md`: 13절 A04 줄(733행)이 범위의 원본. 7.1 H4(153행 — 결투 중에는 없음, 날 때 음악이 조금 숙임), 7.2(177행 — 음절 −12 어림), 8.1(183~188행 — 묶음 하나 = 음절 8~12개 · 파일 하나 60~150 ms · 묶음 `low` · `mid` · `high` · `rough`), 8.2(190~202행 — 칸 셋 묶음 · 높이 −6~+6 · 빠르기 8~14, 길이 문제는 A04의 tech 판단, 칸이 없으면 이름에서 고른 기본 목소리, 칸을 어디에 다는지는 A04), 8.3(204~216행 — 시간 문 · 쉼 뒤 첫 글자 · 억양 · 앞 두 음절을 피함 · 앞 음절을 30 ms에 닫음 · 건너뛰면 그침 · 즉시이면 음절 3~4개 · 난수는 판정과 따로 · 나는 자리), 8.4-8(229행 — 흐름은 소리를 기다리지 않는다), 9.4(269행 — 음절 0.15초), 9.5(284행 — `assets/audio/voice/<묶음>/<묶음>_01.wav`), 11.5(689~701행 — V1의 시험은 글자의 때를 대본으로 계산해 음절을 이어 붙인다).
- 결정: 6010 · 6016(웅얼거림의 규칙, 값은 어림 — A04가 손맛으로 고친다). A03의 6041(자동 로드 `Sound`, `ensure_buses`), 6042(파일 찾기, 없으면 조용함), 6044(Voice가 울리면 Music만 −4 dB), 6046(목소리 칸 — "미리 듣기는 A04가 정한다"), 6055(`Sound.history` · `stream_overrides` · 테스트는 `SoundKeys`의 경로 함수로 — 글로 지으면 check.ps1 검사 6), 6062(화면 코드는 자동 로드를 맨 이름으로 부르지 않는다). A06의 6072~6075(흐름 노드 · 신호 넷 · 그룹 `text_flow` · A04는 `node_added`로 잇는다), 6089(붙든 · 기다리던 흐름을 클릭으로 끝내면 `flow_started` 없이 `flow_finished`만 — BACKLOG A06-2).
- 지금 코드(바탕 `603ea82`):
  - `scripts/sound.gd`: 버스 `Voice → Master`는 이미 선다(7~10행). `DUCK_VOICE_DB` −4(21행), `duck_from(&"Voice")`는 있으나 부르는 곳이 없다(233~242행). `play`(147~176행)는 `SoundKeys.KEYS`의 열쇠만 받고, 파일 변주와 높이 흔들기가 한 `_rng`(seed 6043)를 쓴다(162 · 259~264행). `play_after`의 `_delayed`는 열쇠 하나뿐이고 `enter_scene`이 지운다(179 · 198~211 · 300~312행). history 줄은 `{key, bus, path, pitch, slot}`, 끊김은 `{key: &"", slot, stop: true}`(58행).
  - `scripts/sound_keys.gd`: 효과음 · 음악 · 환경음의 경로 함수만 있고 목소리 경로 · 묶음 이름이 없다. `SFX_EXTS` wav → ogg → mp3.
  - `scripts/ui/text_flow.gd`: `speaker` · `cps`는 읽을 수 있고 시간표 `_plan`과 첫 글자 `_start`는 비공개(36~53행). 즉시 흐름은 첫 `_process`에서 `shown_at_once`를 내고 끝 — `_flowing`이 켜지지 않아 트리를 떠나도 `flow_finished`가 없다(74~76 · 232~236 · 269~271행). 흐르는 중 트리를 떠나면 `flow_finished(…, true)`(282행).
  - 말하는 이: `counter.gd` 145 · 215 · 434행, `settlement.gd` 120행, `closing.gd` 128행 — 모두 `StringName(client_name)`. 데이터의 `client_name`은 100개 파일에 사람 서른다섯 남짓이고 모두 "직함 + 제 이름"(제 이름이 마지막 낱말 — "바르톨로의 누이 이네스", "길드장의 아들 마테오"). `docs/story/characters.md` ines S4가 직함이 빠지는 날을 적는다 — 직함은 바뀐다.
  - `scripts/ui/settings_screen.gd` 33~38행 `VOLUME_ROWS`의 목소리 줄은 미리 듣기 열쇠가 빈 이름, `_preview`(230~237행)는 `Sound.play(열쇠, &"", false)`. 거름(204~219행): 열쇠가 빈 칸은 거름 전에 돌아가고(`_preview_pending`도 안 켬), 120 ms 안이면 `_preview_pending`만 켜고, `drag_ended`가 남은 것을 낸다. `tests/settings_tests.gd` 346~357행 [8 라]는 "효과음은 세고 음악 · 목소리는 세지 않는다(6046)"를 효과음 미리 듣기 바로 뒤에 목소리 슬라이더로 단언한다.
  - 즉시 흐름(`flow_cps` 0)은 `attach`가 `_prepare`를 부르지 않아 `after`가 없다(text_flow.gd 74~76행) — 카운터의 돌려보낸 말 · 사연이 같은 첫 `_process`에서 `shown_at_once`를 낸다. 차례는 트리 차례이고 돌려보낸 말의 `Label`이 먼저 붙는다(counter.gd 140 · 215행).
  - 테스트: `tests/audio_tests.gd`의 `_sound()`(107~113행 — 새 `Sound`, `record`, `overrides_only`), `_silent()`(약 100행 — 1600바이트 ≈ 18 ms), `_hook_autoload`(946~966행), `_keys_since`(981행~ — 끊김 줄만 뺀다). 빠른 층 V0 = 348(A06 보고서: 340 + 8).

## 목표와 범위

이 계획이 끝나면 다음이 확인된다.

1. 카운터의 사연 · 흥정 대답 · 돌려보낸 손님의 말 · 정산의 반응이 흐르는 동안 그 인물의 묶음 · 높이 · 빠르기로 음절이 난다 — 파일이 없는 지금은 `Sound.history`에 `slot` `voice` 줄로 적히고, 파일을 넣으면 들린다. 화면 코드(`counter.gd` · `settlement.gd` · `closing.gd`)는 한 줄도 바뀌지 않는다.
2. 새 인물은 `data/voice_book.tres`에 한 줄로 목소리를 얻고, 줄이 없는 이름은 이름에서 고른 기본 목소리(같은 이름은 늘 같다)로 말한다. 이름 있는 인물 37명(`characters.md`의 머리)은 줄을 가진다.
3. 높이를 걸어도 들리는 음절 하나가 0.15초를 넘지 않는다(9.4).
4. 클릭 · 버튼 · 장면 바뀜으로 흐름이 끝나면 웅얼거림이 30 ms에 그치고, 시작 없는 끝(A06-2)은 무시된다. 결투 중에는 음절이 하나도 없다.
5. 설정의 목소리 칸을 움직이면 음절 하나로 미리 듣는다.
6. 판정 · 채점 · 일정 · 난수 · 화면은 한 줄도 바뀌지 않는다: `scripts/duel` · `scripts/ai` · `scripts/commission` · `scripts/economy` · `scripts/day_ui.gd` · `data/`(새 `data/voice_book.tres` 말고) diff 0, storygold 42 · 100 · 이벤트 골든 · 통계 층 · UI 152장이 글자까지 같다.

범위 밖: 음절 파일을 만들거나 고름(A02 — V1 축), 음악 · 효과음 넣기, A02 듣기 판(다만 6104의 시간표 함수를 듣기 판이 쓸 수 있다), 환경음 · 장 · 막의 순간(A05), 흐름 자체의 손맛(A06에서 섬).

## 설계 결정

바이블이 "A04가 정한다"로 넘긴 것(칸의 자리 · 길이 문제 · 기본 목소리 · 미리 듣기)은 6100~6103 · 6108. 값은 모두 상수 한 곳이라 되돌리기 쉽다(따로 적은 것 말고).

6100. **목소리 데이터는 의뢰의 칸이 아니라 표 하나 — `data/voice_book.tres`(`VoiceBook`), 열쇠는 이름.**
    - 까닭: 같은 사람이 의뢰 파일 여럿(이네스 여덟, 클라라 일곱)에 서고, 말하는 이는 정산(`result["client_name"]`) · 돌려보낸 말(`last_declined["client_name"]`)에도 이름으로만 온다. 의뢰에 칸을 달면 같은 사람의 파일마다 같은 값을 맞춰야 하고, 정산 · 폐점은 의뢰를 다시 찾아야 한다. 표 하나면 화면 코드 0줄, 새 인물은 한 줄.
    - 꼴: `scripts/voice_book.gd`(`class_name VoiceBook extends Resource`), `@export var people: Dictionary = {}` — 줄 하나가 `"이네스": [&"mid", 2, 11]`(묶음, 반음, 초당 음절). 하위 자원 대신 배열 셋인 것은 .tres에서 정말 한 줄이 되게 하려는 것이고, 묶음 이름 · 띠는 T6100이 지킨다(되돌리기: 값을 `VoiceProfile` 하위 자원으로 옮기는 것은 37줄의 데이터 옮김).
    - 찾는 차례(`voice_of(client_name) -> Dictionary {bank, semitones, rate, source}`): ① 전체 이름이 열쇠인 줄(같은 제 이름의 두 사람을 가를 때), ② 제 이름(`person_of` — 앞뒤 공백을 걷고 공백으로 나눈 마지막 낱말)이 열쇠인 줄, ③ 6101의 기본 목소리. `source`는 `&"full"` · `&"person"` · `&"default"`(테스트 · 정보 줄용). 제 이름을 열쇠로 하는 까닭: 직함은 막을 지나며 바뀐다("바르톨로의 누이 이네스" → "이네스" — characters.md ines S4) — 목소리는 바뀌지 않아야 한다.
    - 빈 이름(`""` · 공백뿐)은 목소리가 없다 — 웅얼거림이 나지 않는다(빈 사전).
    - 표는 판정 · 일정 · 저장에 닿지 않는다(골든 무관). 표가 없거나 읽기에 실패하면 모두 기본 목소리(오류 없음).
6101. **기본 목소리 — 제 이름의 FNV-1a 32비트에서 고른다.** `static default_voice(person: String) -> Dictionary`: `h = fnv1a32(person.to_utf8_buffer())`, 묶음 = `[&"low", &"mid", &"high"][h % 3]`(`rough`는 늙고 거친 결이라 이름만으로 주지 않는다), 반음 = `int((h >> 8) % 7) - 3`(−3~+3), 빠르기 = `9 + int((h >> 16) % 4)`(9~12). 엔진의 `String.hash()`를 쓰지 않는 것은 엔진 판이 바뀌어도 같은 이름이 같은 목소리여야 해서다(FNV-1a는 GDScript 몇 줄 — 알려진 시험 값 `"a"` → `0xE40C292C`, `"abc"` → `0x1A47E90B`를 T6100이 본다). 기본 목소리는 이름 있는 인물의 몫이 아니다 — 지금 데이터의 말하는 이는 모두 표에 있다(6111).
6102. **높이는 `pitch_scale`로 걸고, 띠를 −4~+4로 좁히고, 들리는 길이를 시계로 0.15초에 자른다.** (8.2절의 길이 문제 — tech 판단)
    - 음절 하나의 반음 = 인물의 반음(−4~+4) + 흔들기(±1, 고른 실수) + 억양(문장 끝 앞 — 물음 +2 · 느낌 +1 · 마침 −1, 6104). 가장 낮으면 −6 → 재생 길이 x1.414, 가장 높으면 +7 → x0.667.
    - **띠를 좁힘**: 표의 반음은 −4~+4(8.2의 −6~+6에서). 음역은 묶음이 맡고(`low` · `mid` · `high` · `rough`), 반음은 같은 묶음 안의 사람을 가르는 결이다 — 37명에게 −4~+4로 충분하다(6111의 표에서 겹치는 세 값 0).
    - **들리는 길이의 상한**: `Sound`가 음절을 낸 시각부터 자기 시계(`_clock`)로 `VOICE_MAX_SEC` 0.15초에 닫힌다 — `VOICE_MAX_SEC − VOICE_CUT_SEC`(0.12초)에 30 ms 페이드를 시작한다. 재생 위치가 아니라 시계로 재는 것은 헤드리스(더미 드라이버)에서도 같게 돌아 T6101이 볼 수 있어서다. 9.4의 0.15초를 "파일의 길이"가 아니라 "들리는 길이"로 읽는다(문서 커밋에서 9.4에 그 말을 적는다).
    - **파일의 길이 띠**: 8.1의 60~150 ms를 60~105 ms로(사용자에게 물을 것 Q1 — 기본안). 105 ms x 1.414 = 148 ms라 가장 낮은 음절도 상한에 잘리지 않는다. 답이 "150 그대로"이면 코드는 같고 낮은 음절의 꼬리만 0.12초부터 페이드된다.
    - 버린 길: (가) 버스 효과 `AudioEffectPitchShift` — 길이를 지키나 FFT라 100 ms 음절의 어택이 뭉개지고(빠른 말소리의 결), 지연이 붙고, 음절마다 값을 바꾸면 재생 중인 소리까지 높이가 튄다(입은 하나여도 앞 음절의 30 ms 꼬리가 겹친다). (나) 높이별로 파일을 따로 만듦 — 묶음 넷 x 반음 열셋 x 8~12개. (다) 띠를 그대로 두고 상한만 — −8까지 내려가 150 ms 파일이 238 ms가 되고 모음의 반이 잘린다.
6103. **재생 — `Sound`에 목소리 길 하나.** (`scripts/sound.gd` · `scripts/sound_keys.gd`)
    - `SoundKeys`: `VOICE_DIR` `"res://assets/audio/voice/"`, `VOICE_BANKS` `[low, mid, high, rough]`, `VOICE_FALLBACK_BANK` `&"mid"`, `VOICE_MAX_FILES` 12, `VOICE_SEMITONE_MIN/MAX` −4/+4, `VOICE_RATE_MIN/MAX` 8/14, `static voice_path(bank, index := 1, ext := "wav") -> String` = `<VOICE_DIR><bank>/<bank>_%02d.<ext>`(9.5). 형식 차례는 `SFX_EXTS`(wav → ogg → mp3).
    - `Sound.play_voice(bank: StringName, semitones: float, duck := true) -> bool`: 묶음의 파일(1~12, 빈 번호는 건너뛰고 있는 것만 — 캐시는 `_voice_cache`, `_sync_cache` · `_exit_tree`가 함께 비운다)을 고른다. 묶음에 파일이 하나도 없으면 `mid`의 파일을 쓴다(사용자 결정 필요 ② — A02가 `mid`부터 만든다, 11.5). 고르기는 그 묶음의 바로 앞 두 파일을 빼고(파일이 셋 미만이면 뺄 수 있는 만큼) 새 난수 `_voice_rng`(seed 6100 — 효과음 변주의 `_rng` 차례를 바꾸지 않게)로. 높이 `pitch = 2^(semitones / 12)`.
    - 입은 하나: 재생기 둘(`Voice` 버스, A/B)을 번갈아 쓴다. 앞 음절이 열려 있으면 그것을 30 ms 페이드로 닫고(끊김 줄은 적지 않는다 — 입의 일상) 다른 재생기로 낸다. 열림 표지 `_voice_open`은 **지금 재생기의 것**이다 — 낼 때 켜지고, 지금 재생기의 `finished` · 상한 페이드 끝 · `stop_voice`에서만 꺼진다. 밀려난 재생기의 `finished`와 페이드 끝은 표지를 건드리지 않는다(앞 음절의 30 ms 꼬리가 끝나는 순간 표지가 꺼져 바로 뒤의 `stop_voice()`가 끊김 줄을 빠뜨리지 않게 — `finished` 받이는 재생기를 `bind`해 지금 재생기인지 본다). 상한(6102)은 같은 페이드 길.
    - 주인 표지: `play_voice(…, owner := 0)` · `play_voice_after(…, owner := 0)`의 `owner`(흐름의 인스턴스 id, 0은 주인 없음)를 늦춘 항목과 지금 재생기(`_voice_owner`)에 적는다. history 줄에는 적지 않는다(효과음 줄과 같은 꼴을 지킨다).
    - history 줄: `{key: <묶음>, bus: &"Voice", path, pitch, slot: &"voice", semitones}` — **파일이 없어도 `pitch` · `semitones`는 실제로 걸 값**(효과음 줄과 다르다 — 테스트가 높이의 규칙을 파일 없이 본다). `key`는 쓴 묶음이 아니라 청한 묶음, `path`는 실제 파일(대신 쓴 `mid`면 그 경로) 또는 빈 글.
    - 숙임: 파일이 실제로 나고 `duck`이 켜져 있고 트리가 멈추지 않았으면 `duck_from(&"Voice")`(Music −4 dB, 6044 그대로 — 233행의 "부르는 곳이 없다" 주석을 고친다).
    - `play_voice_after(sec, bank, semitones, owner := 0)`: `_delayed`에 `{at, voice: true, bank, semitones, owner}`를 넣고 `_fire_delayed`가 가른다(`enter_scene`이 지우는 길을 그대로 탄다).
    - `stop_voice()`: 열린 음절을 30 ms 페이드로 닫고 `{key: &"", slot: &"voice", stop: true}`를 적는다(안 열렸으면 아무것도 안 적음). `cancel_voice(owner := 0)`: 0이면 `_delayed`의 목소리 항목을 모두 지우고 `stop_voice()`. 0이 아니면 그 주인의 늦춘 항목만 지우고, 열린 음절이 그 주인의 것일 때만 `stop_voice()`(6106 — 같은 화면의 다른 흐름 음절을 끊지 않게). `enter_scene`은 칸들을 닫는 자리에서 `cancel_voice()`도 부른다(결투 · 정산 · 폐점에 들어서면 그친다 — 6107).
    - `preview_voice()`: `play_voice(&"mid", 0.0, false)`(6108).
    - 읽기(테스트용): `voice_open() -> bool`.

6104. **음절의 시간표 — 순수 함수가 흐름의 시간표에서 미리 짓는다.** `Murmur.schedule(timeline: Dictionary, start: int, rate: float) -> Array[Dictionary]`(항목 `{index, t, shift}` — `index`는 글 자리, `t`는 흐름 시작부터의 초, `shift`는 억양 반음). `timeline`은 `TextFlow.plan`의 결과(`delays` · `voiced` · `resumed` · `cadence`)이고, 글자 k의 시각 `t_k`는 앞 글자들의 `delays` 합(`LEAD_IN` 0). 글로 부르는 감싸개 `schedule_text(text, cps, rate)`는 A02의 듣기 판(11.5의 "글자의 때를 대본으로")이 쓸 수 있다.
    - **시간 문(격자)**: 주기 `p = 1 / rate`, 다음 때 `due`(처음 −무한). 소리 나는 글자 k에서 `resumed[k]`이거나 `t_k ≥ due − ε`(ε 1e-6)이면 음절. 그 뒤 `due`는 늦음 `L = t_k − due`가 한 주기 안이면 격자를 지켜 `max(due + p, t_k + p / 2)`, 한 주기 넘게 늦었거나(띄어쓰기 · 문장부호가 길게 낀 뒤) `resumed`이면 `t_k + p`. 까닭: "지난 음절에서 1/빠르기"(8.3)를 글자의 때에 그대로 재면 40자/초에서 빠르기 10~13이 모두 4글자마다로 뭉친다 — 격자를 지키면 평균이 그 인물의 빠르기가 되어 사람마다 빠르기가 들린다. `t_k + p / 2`의 바닥이 있어 이웃 음절 사이는 반 주기 아래로 좁아지지 않는다(억양 · 쉼 뒤 말고).
    - **흘림이 느리면**: 소리 나는 글자 하나에 음절 하나가 상한(글자에서만 나니 저절로).
    - **쉼**: 쉼 동안에는 글자가 없으니 음절도 없다. 쉼 뒤 첫 소리 나는 글자(`resumed`)는 시간 문과 상관없이 난다.
    - **억양**: `cadence[k]`가 빈 글이 아닌 글자(문장 끝 덩이 앞 마지막 소리 나는 글자)는 시간 문에 걸려도 앞 음절에서 `CADENCE_MIN_GAP` 0.06초가 지났으면 음절이 나고 `due = t_k + p`. 0.06초가 안 지났으면 따로 내지 않고 바로 앞 음절의 `shift`를 그 억양으로 바꾼다 — "문장 끝 앞의 마지막 음절"이 늘 그 억양을 갖는다. 값: `rise` +2 · `lift` +1 · `fall` −1(8.3).
    - **글자 수가 아니라 흐름의 시각**: 흘림 속도(설정)가 바뀌어도 인물의 빠르기가 그대로다(8.3). 판정의 난수 · 데이터에 닿지 않는다.
6105. **흐름에 거는 법 — 자동 로드 `Murmur`가 `node_added`로 `TextFlow`를 보고 잇는다. 화면 코드는 고치지 않는다.**
    - `scripts/murmur.gd`(`extends Node`, `class_name` 없음 — 자동 로드 이름과 겹치면 엔진이 막는다. 테스트는 `preload`). `project.godot`의 `[autoload]`에서 `Sound` 바로 뒤에 `Murmur`. `process_mode` ALWAYS. `Sound`는 `get_node_or_null(^"/root/Sound")`로 찾는다(6062 — 없으면 조용히 아무것도 안 함). 테스트는 `murmur.sound = <시험 Sound>` · `murmur.listen = false`로 지어 `watch(flow)`를 손으로 부른다.
    - `_ready`: `listen`이면 `get_tree().node_added`에 `_on_node_added`를 잇고, 표를 `load("res://data/voice_book.tres")`(없거나 `VoiceBook`이 아니면 빈 표). `_on_node_added(node)`: `node is TextFlow`이면 `watch(node)` — 신호 넷과 `tree_exiting`을 `bind(flow)`로 잇는다.
    - `flow_started(speaker, text)`: 빈 목소리(6100)면 아무것도 안 한다. 아니면 그 흐름이 **지금 흐름**(`_active` — 인스턴스 id)이 되고, `schedule(flow.timeline(), flow.first_index(), rate)`의 글 자리 → 항목 사전을 둔다.
    - `char_shown(speaker, index, …)`: 지금 흐름의 것이고 그 자리가 시간표에 있으면 `Sound.play_voice(묶음, 반음 + 흔들기 + shift)`. 흔들기는 `Murmur`의 난수(`_rng`, seed 6101 — 판정 · 효과음 난수와 따로, 8.3)로 `randf_range(-1, 1)`. 신호의 `voiced` · `resumed` · `cadence` 인자는 쓰지 않는다(같은 시간표에서 미리 셌다).
    - `flow_finished(speaker, skipped)`: **지금 흐름이 아닌 흐름의 끝은 무시한다**(A06-2 — 붙든 · 기다리던 흐름이 시작 없이 끝나도 다른 흐름의 소리를 끊지 않는다. BACKLOG A06-2 닫음). 지금 흐름이면 `_active`를 비우고, `skipped`면 `Sound.stop_voice()`(30 ms — 8.3 "건너뛰기 · 넘김"), 아니면 마지막 음절이 꼬리대로 울린다.
    - 흐르는 중 트리를 떠나면(버튼으로 씬이 바뀜) A06이 `flow_finished(…, true)`를 내니 위 길로 그친다.
    - 한 화면의 둘째 흐름(`after` — 돌려보낸 말 → 사연)은 흐를 때 첫째가 끝난 뒤 `flow_started`를 내니 말하는 이가 바뀌고 목소리도 바뀐다. 즉시이면 `after`가 없어 같은 프레임에 둘이 오고, 그 차례는 6106이 정한다.
6106. **즉시 — 글이 뜨는 순간 음절 서넛, 같은 프레임의 둘째 흐름은 앞 사람의 음절 뒤에 잇는다.** `shown_at_once(speaker, text)`: 빈 목소리면 아무것도 안 한다. 소리 나는 글자 수 `v`에서 `n = min(v, 3 if v < 40 else 4)`, 주기 `p = 1 / rate`(그 사람의 빠르기). 억양은 없고 흔들기만.
    - **이어 냄**: `Murmur`는 제 시계 `_clock`(`_process`가 더함)과 즉시 음절의 끝 `_instant_end`(마지막으로 잡은 즉시 음절의 때, 처음 −무한)를 둔다. 시작 `base = 0`이되, 앞 즉시 음절이 아직 남았으면(`_instant_end ≥ _clock`) `base = _instant_end − _clock + p`. `i`째(0부터)를 `Sound.play_voice_after(base + i·p, …, owner = 흐름 id)`로 내고(때가 0이면 곧), `_instant_end = _clock + base + (n − 1)·p`. 까닭: 즉시 카운터(돌려보낸 말 → 사연)에서 두 사람의 음절이 같은 0초부터 섞여 입 하나를 번갈아 끊지 않고, 흐를 때와 같은 차례(트리 차례 = 돌려보낸 말이 먼저 — 근거 counter.gd)로 두 목소리가 다 들린다. "마지막 흐름만 냄"은 돌려보낸 손님의 목소리를 지워서 버렸다. 되돌리기 쉬움(`base` 한 줄).
    - **떠남**: `_instant_runs`(흐름 id → 그 흐름 마지막 음절의 때) 목록. 흐름의 `tree_exiting`에서 그 흐름의 항목이 있고 그 때가 `_clock` 뒤이면 `Sound.cancel_voice(흐름 id)` — 그 흐름의 남은 음절만 지우고, 열린 음절이 그 흐름의 것일 때만 끊김 줄(6103). 다른 흐름의 이어 낸 음절은 제 때에 그대로 난다(앞이 빠진 자리는 빈 틈으로 남는다 — 0.3초 안팎). 항목은 떠날 때와 때가 지난 것을 `shown_at_once`에서 걷는다. 즉시 흐름은 떠나도 `flow_finished`가 없어서 이 길이 따로 있다(근거 text_flow.gd).
    - 흐르는 흐름(`flow_started`)은 즉시 음절에 손대지 않는다(한 화면의 흐름은 모두 같은 설정의 빠르기라 섞이지 않는다 — 테스트가 `flow_cps`를 섞을 때만 겹치고, 그때는 둘 다 난다). 다시 보는 글은 신호가 없으니 음절도 없다(8.3).
6107. **결투 중에는 없다.** 두 겹: 결투에는 `TextFlow`가 없고(T6075 (가)가 `scripts/duel/`을 0으로 지킨다), 장면이 바뀌면 `enter_scene`이 늦춘 음절과 열린 음절을 지운다(6103). T6104가 결투 장면을 열어 음절 0을 본다.
6108. **설정의 목소리 미리 듣기** — `VOLUME_ROWS`의 목소리 줄 셋째 칸을 `&"@voice"`(상수 `VOICE_PREVIEW`)로, `_preview`가 그 값이면 `Sound.preview_voice()`(`mid` 0반음 한 음절, 숙이지 않음). 거름 120 ms · `preview_count`는 그대로(6046). 파일이 없는 지금은 조용하고 history에 한 줄.
    - 이로써 6046의 "음악 · 목소리는 세지 않는다"가 "효과음 · 목소리는 세고 음악은 세지 않는다"가 된다. `tests/settings_tests.gd` [8 라](346~357행)를 그 뜻으로 고친다(C3): 주석을 바꾸고, 음악 25 뒤 `preview_count == before + 1`(음악은 거름 전에 돌아가니 박자와 무관), 목소리 25 뒤 `VolumeSlider_voice`의 `drag_ended.emit(true)`를 내고 `preview_count == before + 2`. 효과음 직후라 120 ms 안이면 목소리는 `_preview_pending`만 켜고 `drag_ended`가 내며, 120 ms를 넘겼으면 곧 내고 `drag_ended`는 남은 것이 없어 안 낸다 — 어느 박자든 +2.
    - 지키는 몫의 가름: **센다 / 안 센다(칸마다 `preview_count`)는 `settings_tests` [8 라]**, **무엇이 나는가(history의 `{key mid, semitones 0, slot voice}` 한 줄 · 숙임 0)는 T6105**. T6105는 새 화면에서 목소리만 움직이니 거름에 걸리지 않고, 음악 칸은 보지 않는다.
6109. **`TextFlow`에 읽기 둘만 더한다.** `timeline() -> Dictionary`(`_plan` — 즉시 · 다시 보는 글이면 빈 사전), `first_index() -> int`(`_start`). 흐름의 움직임 · 신호 · 기억은 그대로. 머리 주석의 "소리는 A04가 받는다"를 "→ `scripts/murmur.gd`"로. T6075 (가)의 `Sound` · `SoundKeys` 0은 그대로 지켜진다.
6110. **테스트 파일 `tests/murmur_tests.gd`(T6100~T6106)**, `run_tests.gd`의 `TEST_FILES`와 `impact.psd1`의 `TestChunks` D에. 이름 `murmur_tests`는 기존 테스트 이름과 어느 쪽으로도 포함 관계가 없다(6085의 겹침 — 작업 0에서 다시 Grep). 경로는 `SoundKeys.voice_path`로만 짓는다(검사 6). `data/voice_book.tres`는 테스트가 `"res://data/voice_book.tres"` 글로 읽으니 역색인이 `murmur_tests`를 찾는다 — 못 찾으면 `impact.psd1` `Rules`에 `voice-book` 한 줄(`Tests = @('murmur_tests')`)을 실행 줄과 함께.
    - 자동 로드 `Murmur`는 러너 아래에서도 돈다(테스트 · 찍기는 즉시 — 6076 — 라 카운터가 열릴 때마다 즉시 음절이 `Sound`에 간다). `audio_tests.gd`의 `_keys_since`가 `slot == &"voice"` 줄도 뺀다(T6048이 효과음 열쇠의 차례를 보므로 — 한 줄). 다른 테스트가 `Sound.history`를 차례로 견주면 구현자가 Grep으로 찾아 같은 거름을 단다(실행 줄).
6111. **첫 목소리 표 — 이름 있는 37명, 임시.** 묶음은 나이 · 결(`low` 중년 남 · `mid` 보통 — 여자는 + 쪽, 남자는 − 쪽 · `high` 젊은 여 · `rough` 늙고 거친), 반음은 같은 묶음 안의 가름, 빠르기는 성미(성급 · 장사꾼 13~14, 느긋 · 늙음 8~9). 값은 직함과 `characters.md`의 이름 줄에서 고른 어림이고, A02로 파일이 들어온 뒤 사용자가 귀로 고친다(보고서 4번 "손맛으로 볼 것"). 표는 "부록 — 첫 목소리 표". 셋이 같은 두 줄은 없다(T6100 ③).
    - 앞으로의 규칙(문서 커밋에서 `docs/rules/commissions.md`에 한 줄, HANDOFF의 스토리 갈래 알림 줄): 이름 있는 새 인물을 세우는 계획은 `data/voice_book.tres`에 한 줄을 더한다. 안 더해도 기본 목소리로 말한다 — T6100은 표에 없는 말하는 이를 **정보 줄**로만 찍는다(단언하면 스토리 갈래의 새 인물마다 합친 트리가 깨진다).

## 작업 목록

코드는 메인이 Sonnet 구현자에게 커밋 단위로 맡긴다(구현자 지시문 꼴 — Edit로만, 다시 읽지 않기, 새 이름은 Grep, 범위 밖은 보고만). 커밋마다 "확인"의 한 줄을 그 트리에서 돌린다. 목표 6의 diff 0 파일은 어느 커밋에서도 고치지 않는다.

### 작업 0 — 바탕

- `C:\godot\bravi-sound`에서 `git switch -c sound-A04 603ea82`(이미 있으면 그 가지). 믿는 바탕은 A06 끝의 `-Full` 기록(빠른 층 348) — V0을 따로 돌리지 않는다.
- 새 이름 Grep(`scripts/` · `tests/` · `scenes/` · `data/` · `project.godot`): `Murmur` · `murmur` · `VoiceBook` · `voice_book` · `play_voice` · `voice_path` · `VOICE_` · `@voice` · `T610` → 0이어야 한다. `murmur_tests`가 `TEST_FILES`의 어느 이름을 품거나 그 이름에 품기지 않는지(6110).

### C1 — 목소리 표 · 재생의 목소리 길 (흐름에는 아직 걸지 않는다)

| 대상 | 할 일 |
|---|---|
| `scripts/voice_book.gd`(새, `class_name VoiceBook`) | 6100 · 6101: `people`, `static person_of`, `voice_of`, `static default_voice`, `static fnv1a32(bytes: PackedByteArray) -> int`, `static row_error(name, row) -> String`(빈 글이면 맞음 — T6100이 쓴다) |
| `data/voice_book.tres`(새) | 부록의 37줄 |
| `scripts/sound_keys.gd` | 6103의 상수 · `voice_path` |
| `scripts/sound.gd` | 6103: `play_voice` · `play_voice_after`(둘 다 `owner`) · `stop_voice` · `cancel_voice(owner := 0)` · `preview_voice` · `voice_open`, 재생기 둘 · 지금 재생기의 열림 표지 · `_voice_owner` · 페이드 · 상한(6102)을 `_process`에, `_voice_rng` · `_voice_cache` · 묶음마다 앞 두 파일, `_fire_delayed`의 목소리 갈래, `enter_scene`의 `cancel_voice()`, 233행 주석 |
| `tests/murmur_tests.gd`(새) · `tests/run_tests.gd` · `tests/impact.psd1` | T6100 · T6101 · T6106, `TEST_FILES`와 `TestChunks` D에 `murmur_tests` |

완료 확인: check.ps1 OK. 빠른 층 = 348 + 3. UI 152장 · 스모크 · storygold SAME(화면 · 데이터 흐름이 바뀌지 않았다).

### C2 — 흐름에 걸기 (`Murmur`)

| 대상 | 할 일 |
|---|---|
| `scripts/murmur.gd`(새) | 6104 · 6105 · 6106: 상수 `CADENCE_MIN_GAP` 0.06 · `CADENCE_SHIFT`(`rise` 2 · `lift` 1 · `fall` −1) · `JITTER` 1.0 · `INSTANT_FEW` 3 · `INSTANT_MANY` 4 · `INSTANT_MANY_FROM` 40 · `RNG_SEED` 6101, `static schedule` · `static schedule_text`, `watch`, 신호 받이 넷 · `tree_exiting`, `sound` · `listen` · `book` 칸, 즉시의 `_clock` · `_instant_end` · `_instant_runs`(6106) |
| `project.godot` | `[autoload]` `Murmur="*res://scripts/murmur.gd"`를 `Sound` 바로 뒤에 |
| `scripts/ui/text_flow.gd` | 6109: `timeline()` · `first_index()`, 머리 주석 한 줄 |
| `tests/audio_tests.gd` | 6110: `_keys_since`가 `slot == &"voice"` 줄을 뺀다 |
| `tests/murmur_tests.gd` | T6102 · T6103 |

완료 확인: check.ps1 OK(`project.godot`가 바뀌어 Full). 빠른 층 = 348 + 5. UI 152장 · 스모크 · 카운터 걸음 · storygold 42 · 100 SAME. text_reveal 테스트(T6070~T6077) 그대로 통과.

### C3 — 화면에서 확인 · 미리 듣기

| 대상 | 할 일 |
|---|---|
| `scripts/ui/settings_screen.gd` | 6108: `VOICE_PREVIEW` 상수, `VOLUME_ROWS` 목소리 줄, `_preview`의 갈래. 32행 주석의 "목소리는 A04"를 고친다 |
| `tests/settings_tests.gd` | 6108: [8 라]의 주석("효과음 · 목소리는 미리 듣기를 세고 음악은 세지 않는다(6046 → A04 6108)")과 단언 — 음악 뒤 `before + 1`, 목소리 뒤 `drag_ended.emit(true)` 그리고 `before + 2`. 실패 글도 그 기대로 |
| `tests/murmur_tests.gd` | T6104 · T6105 |

완료 확인: check.ps1 `-Full` OK(마지막 코드 트리). `settings_tests`가 [8 라]의 새 단언으로 통과(테스트 수는 그대로). 빠른 층 = 348 + 7, 통계 층 9 그대로, UI 152장 SAME(설정 화면은 글 · 칸이 그대로 — 바뀌면 실패), 스모크 · 카운터 걸음 · storygold 42 · 100 · 상대 · 패턴 SAME. "확인" 절의 diff 0 줄이 빈 출력.

### C4 — 문서

- `docs/style/SOUND_BIBLE.md`(절 번호 그대로): 8.1의 길이 "60~150 ms" → Q1의 답(**Q1 대기 — 기본안 (가)로 적는다: "60~105 ms — 가장 낮은 음절(−6반음, x1.414)도 0.15초 안, 6102". 답이 (나)로 오면 C4의 이 바이블 한 줄만 바뀐다**), 8.3의 "280자면 60~70음절"을 T6102 ⑧ 정보 줄의 실제 값으로(6104 격자에서는 빠르기를 따라 오른다 — 어림으로 빠르기 11에서 약 100, 13~14에서 115~125. 적는 꼴 "280자 사연 약 9초 — 빠르기 8 · 11 · 14에서 음절 a · b · c(T6102 ⑧)"), 8.2 표의 높이 범위 "−4 ~ +4"와 둘째 · 넷째 글머리를 "→ A04에서 섬: `pitch_scale` + 띠 −4~+4 + 들리는 길이 0.15초 상한(6102)", "표 `data/voice_book.tres`, 열쇠는 제 이름 · 전체 이름(6100), 기본 목소리는 제 이름의 FNV-1a(6101)". 8.3의 시간 문 줄 끝에 "(격자 — 평균이 그 인물의 빠르기, 6104)", 억양 줄 끝에 "(문장 끝 글자가 앞 음절과 0.06초 안이면 앞 음절이 그 억양을 받는다)", 즉시 줄에 "(40자 미만 셋 · 이상 넷, 6106)". 9.4 표의 음절 줄 "0.15초(들리는 길이 — 높이를 건 뒤, 6102)". 13절 A04 줄 끝에 "→ 계획 A04에서 섬(결정 6100~)". 11.5 시험 줄에 "음절의 때는 `scripts/murmur.gd`의 `schedule_text`(6104)".
- `docs/rules/commissions.md`: 의뢰 필드 절 근처에 한 줄 — "말하는 이의 목소리는 `data/voice_book.tres`(제 이름 → 묶음 · 높이 · 빠르기, 없으면 이름에서 고른 기본) — 이름 있는 새 인물은 한 줄(6111)". `docs/rules/art-and-folders.md`의 소리 파일 줄에 `scripts/murmur.gd` · `voice_book.gd` · `data/voice_book.tres`, `docs/rules/workflow.md`의 소리 줄에 "웅얼거림 — T6100~T6106(`tests/murmur_tests.gd`), 귀는 사용자".
- `docs/DECISIONS.md` "## 계획 A04" 절(6100~6111 · 실행 줄), `docs/BACKLOG.md` A06-2 닫음("계획 A04 6105 — 지금 흐름이 아닌 끝은 무시"), `docs/PROGRESS.md` 끝, `docs/reports/A04-murmur.md`(4번 "손맛으로 볼 것"에 긴 사연의 음절 수 — 바이블 8.3의 60~70이 T6102 ⑧의 a · b · c로 늘었고, 거슬리면 먼저 빠르기, 그다음 "문장마다 처음 서너 음절만"), `docs/HANDOFF.md` 사운드 갈래 문단(다음 · 가지 `sound-A04` · 공용 합침은 A02 1차 축 뒤 A03 · A06 · A04 함께 — 그때 아래 "다른 갈래에 알릴 파일" 표를 스토리 · 규칙 갈래 알림 줄로 옮긴다). `CLAUDE.md`는 고치지 않는다(요약이 바뀌지 않는다).

## 테스트 (`tests/murmur_tests.gd`)

헤드리스는 소리를 못 들으니 `Sound.history`의 `slot == &"voice"` 줄을 읽는다. 시험 `Sound`는 `audio_tests`의 `_sound()` 꼴(새 인스턴스 · `record` · `overrides_only`)로 짓고, 파일이 있는 길은 `stream_overrides[SoundKeys.voice_path(묶음, n)]`에 **0.5초짜리** 무음 `AudioStreamWAV`(16비트 모노 44.1 kHz, 0바이트 44100개)를 건다 — `audio_tests`의 `_silent()`(약 18 ms)는 헤드리스에서 곧 끝나 열림 · 페이드를 볼 수 없을 수 있다. 시간은 `Sound._process(dt)` · `Murmur._process(dt)`를 손으로 불러 걷는다. 흐름은 `TextFlow.attach(…, flow_cps)`로 붙이고 `set_process(false)` 뒤 손으로 걷는다(A06 테스트 머리와 같음). 테스트마다 앞에 `TextFlow.forget()`.

| ID | 무엇 |
|---|---|
| T6100 | 목소리 표(6100 · 6101 · 6111): ① `load("res://data/voice_book.tres")`가 `VoiceBook`이고 모든 줄의 `row_error`가 빈 글(묶음 ∈ `VOICE_BANKS`, 반음 −4~+4, 빠르기 8~14, 열쇠가 빈 글 아님). ② 줄 수를 찍는다(정보). ③ 두 줄의 (묶음, 반음, 빠르기)가 같지 않다. ④ `person_of` — `"바르톨로의 누이 이네스"` → `"이네스"`, `"  클라라 "` → `"클라라"`, `""` · `"  "` → `""`. 테스트가 지은 표로 `voice_of`: 전체 이름 줄이 제 이름 줄보다 먼저(`source` `full`), 제 이름 줄(`person`), 없는 이름(`default`), 빈 이름 → 빈 사전. ⑤ `fnv1a32`: `"a"` → `0xE40C292C`, `"abc"` → `0x1A47E90B`. 기본 목소리: 같은 이름 두 번 같음, 지은 이름 200개에서 묶음이 `low` · `mid` · `high`뿐이고 셋 다 나옴, 반음은 −3~+3 정수, 빠르기 9~12. ⑥ 정보 줄: `CommissionLibrary.load_tree("res://data/commissions")`의 말하는 이 가운데 `source` `default`인 이름(지금 0 기대 — 단언하지 않음, 6111) |
| T6101 | 목소리 재생(6102 · 6103): ① 파일 없음 — `play_voice(&"high", 3.0)` 거짓, 줄 `{key high, bus Voice, path "", slot voice, semitones 3}` · `pitch` = 2^(3/12)(± 1e-6), `voice_open()` 거짓, Music 숙임 0. ② `mid` 파일 여덟 — 200번 내면 어느 줄의 `path`도 바로 앞 두 줄과 다르고 여덟이 다 나옴, 경로는 `voice_path(&"mid", n)`, 낸 뒤 `duck_db(&"Music")` ≈ −4 · Ambience 0, `duck` 거짓이면 0. ③ `low` 파일 없음 · `mid` 있음 → `key` low · `path`는 `mid`의 것. ④ `.ogg`만 있으면 `.ogg`. ⑤ 입은 하나 — 하나 낸 뒤 0.05초에 또 내면 앞 재생기가 0.03초 안에 멈추고 울리는 재생기는 하나, 끊김 줄 0. 앞 재생기의 페이드가 끝난 걸음(0.08초)에도 `voice_open()` 참이고, 그때 `stop_voice()` → 끊김 줄 하나(열림은 지금 재생기의 것 — 6103). ⑥ 상한 — −6반음으로 하나 내고 1/120초씩 걸으면 0.11초에 `voice_open()` 참, 0.151초에 거짓(시계로 — 6102). ⑦ `stop_voice()` — 열렸으면 끊김 줄 `{key "", slot voice, stop true}` 하나, 닫혔으면 0. `play_voice_after(0.2, …)` 뒤 `cancel_voice()` → 0.3초를 걸어도 새 줄 0. 주인 — `play_voice_after(0.1, …, 1)` · `(0.2, …, 2)` 뒤 `cancel_voice(1)` → 0.3초에 주인 2의 줄 하나만. 주인 2의 음절이 열린 동안 `cancel_voice(1)` → 끊김 줄 0, `cancel_voice(2)` → 하나. ⑧ `enter_scene(&"duel")` — 늦춘 음절이 지워지고 열린 음절에 끊김 줄. ⑨ 난수 가름 — 같은 seed의 새 `Sound` 둘에 `duel_whiff` 파일 셋 흉내, 한쪽만 사이사이 `play_voice`를 끼워 효과음 50번의 `path` 차례가 같다. ⑩ `preview_voice()` → `{key mid, semitones 0}` 한 줄, 숙임 0 |
| T6102 | 음절의 시간표(6104, 장면 없음): ① 소리 나는 글자 14자 · 40자/초 · 빠르기 10 → 글 자리 0 · 4 · 8 · 12, 때 0 · 0.1 · 0.2 · 0.3(± 1e-6). ② 소리 나는 글자 400자를 40자/초로 — 빠르기 8~14마다 음절 수 ÷ 흐름 시간이 그 빠르기 ± 0.5이고(격자), 10과 12의 음절 수가 다르다, 이웃 음절 사이 ≥ 0.5/빠르기 − 1e-6(억양 · 쉼 뒤 말고). 띄어쓰기가 섞인 글(`"가나 다라 마바 "` 되풀이)에서도 같은 바닥. ③ 같은 글을 80자/초로 — 초당 음절이 40자/초와 ± 0.5 안(흘림 속도와 무관). ④ 6자/초 · 빠르기 10 → 소리 나는 글자마다 하나. ⑤ `"가나다, 라마바"` → `라`(쉼 뒤)가 든다. 띄어쓰기 · 문장부호 자리는 들지 않는다. ⑥ 억양 — `"가나다라마바요?"`(40자/초 · 10)에서 `shift`가 0이 아닌 항목이 하나이고 +2, 그 항목은 마지막 항목. `"그래요."` −1 · `"그래요!"` +1. 문장 끝 글자가 앞 음절에서 0.06초 넘게 떨어진 글에서는 그 글자 자리 자체가 들고 `shift`를 가진다. ⑦ `start` 5 → 모든 항목의 글 자리 ≥ 5. ⑧ 데이터 — 모든 의뢰의 `dialogue`를 40자/초로, 빠르기 8 · 14에서 초당 음절 ≤ 빠르기 + 0.5. 정보 줄: 가장 긴 사연의 흐름 초와 빠르기 8 · 11 · 14에서의 음절 수(8.3 "280자면 60~70음절"을 이 값으로 고친다 — C4) |
| T6103 | 흐름에 걸기(6105 · 6106, 시험 `Murmur` — `listen` 거짓 · `sound` = 시험 `Sound`(네 묶음 파일 여덟씩 흉내) · `book` = 지은 표 `{"이네스": [mid, 2, 11]}`, `watch(flow)`를 손으로): ① `"바르톨로의 누이 이네스"`가 40자/초로 흐름 → 음절 줄 수 = `schedule` 항목 수, 줄마다 `key` mid, `semitones − 2 − shift_i` ∈ [−1, 1](차례대로). ② 표에 없는 `"떠돌이 마르코"` → `default_voice("마르코")`의 묶음 · 반음(± 1 + shift), 같은 이름의 두 흐름이 같은 묶음. ③ 빈 말하는 이 → 줄 0. ④ 흐르는 중 `finish(true)` → 끊김 줄 하나, 그 뒤 음절 0. 저절로 끝남 → 끊김 줄 0. ⑤ A06-2 — 흐름 X가 흐르며 음절이 열린 동안, 붙든(`held`) 흐름 Y에 `finish()` → 끊김 줄 0이고 X의 음절이 계속 난다. `after`로 X를 기다리던 Y에 `finish()`도 같다. ⑥ 즉시(`flow_cps` 0) — 소리 나는 글자 20자 → 음절 셋(0 · 1/빠르기 · 2/빠르기에 — `Sound._process`로 걸어 봄), 60자 → 넷, `"네."` → 하나. 첫 음절 뒤 그 `Label`을 트리에서 떼면 남은 음절 0이고 열린 음절에 끊김 줄. ⑦ 차례 — 돌려보낸 말(말하는 이 A) 흐름 → 사연(B, `after` = 앞 흐름): A의 줄이 모두 B의 줄보다 앞이고, A의 `flow_finished` 전 B의 줄 0. ⑧ 다시 보는 글(같은 범위 · 같은 말하는 이 · 같은 글을 끝까지 본 뒤 다시 붙임) → 줄 0. ⑨ 즉시 흐름 둘이 같은 프레임(6106) — 표 `{"이네스": [mid, 2, 11], "클라라": [high, −1, 12]}`, 한 부모 아래 `Label` 둘(먼저 붙인 A = 이네스 20자, 뒤 B = 클라라 60자, B는 `after` = A), 두 흐름의 `_process`를 같은 걸음에 차례로 부른 뒤 `Sound._process`를 1/120초씩 걸으며 줄이 난 걸음의 시각을 적는다 → 줄 일곱, 앞 셋 `key` mid · 뒤 넷 high, 때 0 · 1/11 · 2/11 그리고 2/11 + 1/12 + i/12(i 0~3, ± 1/120). 같은 판을 다시 지어 A의 첫 음절 뒤 A의 `Label`을 떼면 A의 남은 줄 0이고 열린 음절(A의 것)에 끊김 줄 하나, B의 넷은 제 때에 그대로. B의 첫 음절 전에 B의 `Label`을 떼면 A의 셋은 다 나고 B의 줄 0 · 끊김 줄 0 |
| T6104 | 화면(자동 로드 `Sound`를 `audio_tests`의 `_hook_autoload` 꼴로 기록 · 무음 흉내(목소리 경로까지)에 걸고, 자동 로드 `Murmur`가 없으면 줄을 찍고 건너뜀. 자동 로드 `Settings`를 `normal`로 두고 끝에 `detach_for_run()`, 화면의 흐름 노드는 그룹 `text_flow`에서 찾아 `set_process(false)` 뒤 손으로 걷는다 — T6075 (나)의 화면 짓기를 옮겨 쓴다): ① 카운터(`last_declined` 있음) → 돌려보낸 손님의 묶음 줄들 뒤에 의뢰인의 묶음 줄들, 의뢰인 줄의 반음이 표의 그 줄 ± (1 + 억양). ② 흥정 → `HaggleLine`의 흐름이 의뢰인의 목소리로 줄을 낸다. ③ 정산 `Reaction` · 폐점 `DeclinedLine` → 그 말하는 이의 줄. ④ 흐르는 중 맡는다 버튼을 누름(씬이 바뀜 — 테스트에서 씬 바꾸기가 무거우면 카운터 노드를 트리에서 떼는 것으로 갈음하고 실행 줄) → 끊김 줄이 있고 그 뒤 목소리 줄 0. ⑤ 결투 장면을 열어 120 틱 걸음 → 목소리 줄 0. ⑥ 즉시(러너의 기본, 6076)로 카운터를 연다 — 두 날을 못 박는다. (가) `last_declined` 없음(새 날의 첫 카운터): 줄 = 그 손님의 `n`(사연의 소리 나는 글자 수에서 6106의 식 — 사연은 40자를 넘으니 넷), 묶음은 모두 그 손님의 것. (나) `last_declined` 있음(①의 날): 줄 = 돌려보낸 손님의 `n_A` + 그 손님의 `n_B`, 앞 `n_A` 줄이 돌려보낸 손님의 묶음 · 뒤 `n_B` 줄이 그 손님의 묶음(6106의 이어 냄 — 트리 차례). 두 사람의 묶음이 같은 날이면 차례 단언은 반음 띠로 가른다(표의 반음 ± 1이 겹치지 않는 둘을 고르고 실행 줄) |
| T6105 | 미리 듣기(6108 — 무엇이 나는가만. 칸마다 세는가는 `settings_tests` [8 라]): 새 `Settings`를 넘긴 새 설정 화면(기존 `settings_tests` · `display_tests`의 꼴 — 처음 움직임이라 거름에 걸리지 않음)에서 목소리 슬라이더만 움직이면 `preview_count` +1, 기록을 건 자동 로드 `Sound`에 `{key mid, semitones 0, slot voice}` 한 줄, Music 숙임 0. 화면을 다시 열어 전체 · 효과음 칸을 각각 움직이면 그대로 `duel_block` |
| T6106 | `assets/audio/voice/**/*.import`가 6056의 값(압축 없음 · 반복 끔 — T6049와 같은 옵션 글자, 같은 상수를 쓰거나 옮겨 적음). 파일 0개면 통과하고 "0개" 줄을 찍는다 |

## 확인

- 한 줄(커밋마다 그 트리에서): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn sound-A04 -Budget 450` — `PARTIAL`이면 같은 명령을 다시. C3 뒤 마지막 코드 트리는 같은 줄에 `-Full`. C4는 문서뿐이라 그 기록을 쓴다.
- 기대 요약(C3 뒤 `-Full`): `CHECK: OK`. 빠른 층 = 348 + 7(T6100~T6106 모두 통과), 통계 층 9 그대로. 스모크 · 카운터 걸음 · storygold 42 · 100(+ 500 단계가 돌면 그것도) · 상대 · 패턴 SAME, UI 152장 SAME.
- diff 0: `git diff --stat 603ea82 -- scripts/duel scripts/ai scripts/commission scripts/economy scripts/day_ui.gd data/commissions data/days data/opponents data/story data/tales data/stages` 빈 출력.
- 창 확인(playtester)은 두지 않는다 — 파일이 0개라 들을 것이 없고 화면은 바뀌지 않는다. 웅얼거림의 손맛(빠르기 · 높이 · 억양 · 37명의 목소리)은 A02의 `mid` 파일이 들어온 뒤 사용자가 게임에서.

## 다른 갈래에 알릴 파일

A03 · A06과 함께 공용에 합칠 때 이 표를 HANDOFF의 스토리 · 규칙 갈래 알림 줄로 옮긴다. 판정 · 채점 · 일정 코드와 의뢰 · 날 데이터는 0줄.

| 파일 | 바뀜 | 겹칠 갈래 |
|---|---|---|
| `scripts/murmur.gd` · `scripts/voice_book.gd` · `data/voice_book.tres`(새) | 웅얼거림 · 목소리 표 | 스토리 — **이름 있는 새 인물을 세우면 `data/voice_book.tres`에 한 줄**(없으면 기본 목소리 — 깨지지 않는다) |
| `project.godot` | `[autoload]`에 `Murmur` 한 줄(`Sound` 뒤) | 모두(Full) |
| `scripts/sound.gd` · `scripts/sound_keys.gd` | 목소리 길 | 드묾 |
| `scripts/ui/text_flow.gd` · `scripts/ui/settings_screen.gd` | 읽기 둘 · 목소리 미리 듣기 | 드묾 |
| `tests/run_tests.gd` · `tests/impact.psd1` · `tests/audio_tests.gd` | `TEST_FILES` · `TestChunks` D 한 줄씩, `_keys_since` 한 줄 | 모두(Full) |
| `tests/settings_tests.gd` | [8 라] — 목소리도 미리 듣기를 센다(6108), `drag_ended`로 거름을 피함 | 규칙 갈래(설정 · 조작 탭을 건드리면) |

## 위험

- **헤드리스의 재생 상태**: 더미 드라이버에서 무음 흉내가 곧 `finished`를 내면 열림 · 페이드 · 끊김 줄을 볼 수 없다 — 0.5초 무음으로 흉내 내고(테스트 머리), 상한 · 페이드는 재생 위치가 아니라 `Sound`의 시계로 잰다(6102). 그래도 `playing`이 켜지지 않으면 T6101 ⑤ · ⑥은 `voice_open()`과 내부 시각만 단언하고 실행 줄에 적는다.
- **러너 아래의 자동 로드 `Murmur`**: 카운터를 여는 모든 테스트에서 즉시 음절이 자동 로드 `Sound`로 간다. 기록이 켜진 테스트(T6048)만 영향 — `_keys_since`의 거름(6110). 다른 단언이 흔들리면 그 테스트의 거름을 실행 줄로.
- **`node_added`의 비용**: 모든 노드에 `is TextFlow` 하나. 결투 장면의 많은 노드에서도 무시할 만하다. 걸리면 `TextFlow.attach`가 정적 신호 하나(`attached(flow)`)를 내고 `Murmur`가 그것만 듣는 길로 바꾸고 실행 줄에 적는다.
- **장의 손님에 끼운 문단**(`StoryText.compose_dialogue`): A06이 한 흐름으로 흘리니 웅얼거림도 그 문단까지 이어진다. 그 문단은 손님이 다시 청하는 말(`StoryLine.paragraph` — 다시 청한 판 · 굳힌 갈래)이라 8.3 "장의 손님"에 든다. 서술 글이 끼는 날이 오면 흐름을 둘로 나누는 계획에서.
- **즉시 이어 냄의 차례는 트리 차례**(6106): 즉시 흐름은 `after`를 모르니 `shown_at_once`가 오는 차례(= `_process` 차례 = 트리 차례)를 따른다. 지금은 돌려보낸 말의 `Label`이 먼저 붙어 맞다(counter.gd 140 · 215행 — `scripts/commission`은 이 계획에서 diff 0). 화면이 그 차례를 바꾸면 T6104 ⑥ (나)가 깨져 알린다.
- **긴 사연이 거슬림**(8.3): 파일이 들어온 뒤 사용자의 귀로. 먼저 표의 빠르기를 낮추고, 그래도면 "문장마다 처음 서너 음절만"(`schedule`의 한 갈래) — 보고서 4번.

## 사용자 결정 필요

- 막는 질문은 아래 "사용자에게 물을 것" Q1 하나이고 기본안으로 진행해도 코드는 같다. 그 밖은 정해 두고 보고서 4번에서 뒤집을 수 있다 — 무엇이 달라지는지:
  - 6100 표의 자리(의뢰의 칸이 아니라 표 하나, 열쇠는 제 이름): 의뢰마다 칸을 원하면 `Commission`에 칸 하나 + 정산 · 폐점이 의뢰를 다시 찾는 길(판정 파일 `commission.gd`가 Full로 바뀜) — 새 계획.
  - 6102 반음 띠 −4~+4: 넓히면 표의 검사 한 줄과 상한에 잘리는 음절이 는다.
  - 6103 ② 빈 묶음은 `mid`로 대신함: 끄면 `mid`만 만든 동안 다른 묶음의 인물(37명 가운데 19명)이 조용하다. 상수 한 줄.
  - 6106 즉시의 음절 수(40자 미만 셋 · 이상 넷)와 같은 프레임의 둘째 흐름은 이어 냄(마지막 흐름만 내기를 원하면 돌려보낸 손님이 즉시 설정에서 조용해진다 — `base` 한 줄), 6108 미리 듣기는 `mid` 한 음절.
- 손맛으로 볼 것(사용자 — A02의 파일이 들어온 뒤 게임에서): 37명의 묶음 · 높이 · 빠르기(부록), 흔들기 ±1과 억양 +2 · +1 · −1이 들리는가, 280자 사연을 다 흐르게 두었을 때 거슬리는가(8.3 — 먼저 빠르기), 클릭에 30 ms로 그치는 손맛. 고치면 `data/voice_book.tres` · `scripts/murmur.gd`의 상수와 바이블 8.2 · 8.3.

## 사용자에게 물을 것

- **Q1. 음절 파일의 길이 띠(바이블 8.1) — 60~150 ms를 60~105 ms로 좁힐까?** 높이를 `pitch_scale`로 걸면 낮은 목소리는 길어진다(−6반음이면 x1.414). 코드는 들리는 길이를 0.15초에서 자르니(6102) 어느 답이든 깨지지 않는다.
  - (가) **60~105 ms로 좁힌다(기본안)** — 가장 낮은 음절도 잘리지 않는다. A02에서 ElevenLabs의 음절을 자를 때 이 띠를 따른다.
  - (나) 60~150 ms 그대로 — 120 ms 넘는 음절이 낮은 인물(−3반음 아래)에게서 꼬리가 0.12초부터 페이드된다.
  - 답이 바꾸는 것: C4의 바이블 8.1 한 줄뿐(코드 · 테스트 같음).

## 부록 — 첫 목소리 표 (6111, 임시)

열쇠는 제 이름(6100). 반음은 −4~+4, 빠르기는 초당 음절. 셋이 같은 두 줄 없음.

| 제 이름 | id | 묶음 | 반음 | 빠르기 | 고른 까닭(어림) |
|---|---|---|---|---|---|
| 바르톨로 | bartolo | low | +1 | 13 | 성미 급한 중년 결투꾼 |
| 굴리엘모 | guglielmo | low | +2 | 10 | 제빵사, 넉넉함 |
| 비토리오 | vittorio | low | −3 | 9 | 대금업자, 재는 말 |
| 아고스티노 | agostino | low | −1 | 10 | 검술 사범 |
| 라파엘레 | raffaele | low | 0 | 11 | 염색 장인 |
| 바스티아노 | bastiano | low | −2 | 10 | 신념형 맞수 |
| 타데오 | taddeo | low | +1 | 10 | 역병 뒤의 의사(예정) |
| 멧돼지 | boar | low | −4 | 8 | 별명의 상대 |
| 이네스 | ines | mid | +2 | 11 | 꼼꼼한 누이 |
| 코르넬리아 | cornelia | mid | +1 | 10 | 세관 검사관, 건조함 |
| 넬라 | nella | mid | +3 | 12 | 세탁부 |
| 세라피나 | serafina | mid | +2 | 13 | 건너편 의뢰소, 빠른 셈 |
| 아델레 | adele | mid | +1 | 9 | 니노의 누이 |
| 오타비아 | ottavia | mid | 0 | 10 | 야경대장 |
| 마르치아 | marzia | mid | +2 | 9 | 견직 길드 시험관 |
| 조반나 | giovanna | mid | +3 | 10 | 신부 어머니 |
| 가스파로 | gasparo | mid | −2 | 13 | 노름꾼 |
| 에밀리오 | emilio | mid | −1 | 11 | 포목상 |
| 로렌초 | lorenzo | mid | 0 | 12 | 멋쟁이 |
| 토마소 | tomaso | mid | −3 | 10 | 품팔이 |
| 실비오 | silvio | mid | −2 | 14 | 향신료 상인, 말이 빠름 |
| 피포 | pippo | mid | −1 | 13 | 가면 공방 주인 |
| 산드로 | sandro | mid | −4 | 12 | 도제 우두머리 |
| 마테오 | matteo | mid | −1 | 12 | 길드장의 아들 |
| 레안드로 | leandro | mid | 0 | 11 | 젊은 백작 |
| 페루초 | ferruccio | mid | +1 | 13 | 장학생 |
| 클라라 | clara | high | −1 | 12 | 모자 장인 |
| 베아트리체 | beatrice | high | +1 | 12 | 모자 가게 |
| 오르솔라 | orsola | high | +2 | 13 | 무용 교사 |
| 로산나 | rosanna | high | −2 | 11 | 가면 결투사 |
| 체칠리아 | cecilia | high | −2 | 10 | 양봉가 |
| 루치아 | lucia | high | +3 | 12 | 견직 길드 도제 |
| 브루노 | bruno | rough | −2 | 9 | 퇴역병 |
| 안셀모 | anselmo | rough | +1 | 9 | 길드장 |
| 니노 | nino | rough | −1 | 8 | 옛 결투사 |
| 우고 | ugo | rough | −3 | 9 | 순례길의 옛 용병 |
| 베네데토 | benedetto | rough | +2 | 9 | 순례자(예정) |

- `mid`의 여자는 + 쪽(0~+3), 남자는 − 쪽(−4~+1)으로 갈랐다. 지금 데이터에서 말하는 이는 이 가운데 서른 남짓이고(상대로만 서는 사람 · 예정은 앞으로 의뢰인으로 설 때를 위해 미리 둔다), 모두 `source` `person`이다(T6100 ⑥).

## 실행 중 결정 (6115~)

- 6115. `play_voice` 인자 차례 `(bank, semitones, duck := true, owner := 0)`.
- 6116. 즉시 음절의 때가 0이면 `play_voice_after(0)` 대신 `play_voice`를 곧바로(늦춘 길은 다음 `Sound._process`에서야 나 한 걸음 늦음).
- 6117. 메인이 T6075 소스 검사의 `FLOW_USERS`에 `murmur.gd`를 더함(붙이지 않고 듣기만 — C2 첫 실행에서 걸림).
- 6118. T6104: ④는 맡는다 버튼 대신 카운터를 트리에서 뗌(계획의 갈음 — 끊김 줄 단언은 그때 음절이 열렸을 때만, 실행에서 건너뜀 0), ①~③은 묶음이 다른 두 이름을 골라 반음 띠 가름이 필요 없음, ⑤ 결투는 `practice_opponent`에 `opponent_01`. 메인이 `murmur_tests` 머리에 `Session` · `Store` preload를 더함(파싱 오류).
- 6119. T6102 ⑧ 실측: 가장 긴 사연 9.0초 — 빠르기 8 · 11 · 14에서 음절 54 · 66 · 79. 바이블 8.3을 이 값으로(design 비차단의 어림 100~125는 격자의 바닥 · 쉼을 빼지 않은 값).
- 6120. Q1은 기본안 (가) 60~105 ms로 바이블 8.1에 적음 — 사용자 답을 기다림.
- 확인: C1 `539650a` check.ps1 OK(빠른 348 + 3), C2 `69290c8` OK(348 + 5), C3 `4f4c96b` `-Full` OK(348 + 7 · 통계 9 · 스모크 · 카운터 · storygold 42 · 100 · 상대 57 · 패턴 125 · UI 152 같음), diff 0 줄 빈 출력. `murmur_tests`만 돌리면 끝에 ObjectDB 누수 경고 한 줄(BACKLOG A04-1).

