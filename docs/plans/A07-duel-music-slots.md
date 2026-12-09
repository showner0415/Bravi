# 계획 A07: 결투의 곡 자리 — M1-D를 결투의 앞뒤에, 예외 결투의 곡 칸(M3-B · M3-D)

- 계획 번호: A07 (사운드 갈래 A, A02b 뒤)
- 버전: v1 (2026-12-10)
- 개발 단계: 5단계(사운드)의 결투 음악 몫. 사용자가 고른 것(6173 · 6174)을 거는 일이다 — 새로 만들 소리 0(크레딧 0), 넣을 파일 셋은 이미 받은 원본.
- 자리: 작업 트리 `C:\godot\bravi-sound`, 가지 `sound-A07`, 바탕 `0d0dd66`(A02b 끝). 이 계획의 모든 경로는 이 작업 트리 기준이다. `C:\godot\bravi`는 읽지도 고치지도 않는다. 공용 가지에 합치는 일은 이 계획 밖.
- 결정 번호 6200~(설계 6200~6211, 실행 줄 6215부터). 새 테스트 T6170~T6173(`tests/audio_tests.gd`). check 세션 이름 `sound`.

## 근거

- `docs/style/SOUND_BIBLE.md`
  - 4.2(82~95행): `mus_duel` 줄(86행 — 평소 M3-C, 예외에 B · D), 93행 — 결과 패널에 곡을 두지 않던 것(6007)을 6173이 바꿈: "결투 화면이 열려 칼을 들기 전과 결과 패널에 M1-D, 맞붙는 동안(첫 타격이 가능해진 때부터 판이 끝날 때까지)은 M3 — 박이 있는 D는 읽기의 시간에 들지 않는다".
  - 4.3(99~104행): 1 박이 없다, 2 음악은 판의 시작과 끝에서만 바뀐다(상대의 상태에 반응하지 않음), 3 신호와 악기를 나눈다.
  - 2절 표 42 · 43행(M1-E · M1-D의 자리, M3-C 평소 · B · D 예외 — "고르는 칸과 거는 코드는 다음 계획"), 54행(A02b 넣음 — `duel_disarm` 기본안 C).
  - 9.4(291행 — 반복 곡 손질 6187), 9.5(299 · 303행 — `mus_<큐>.ogg`, 이름은 한 번 정하면 바꾸지 않음), 11.7절 끝 792행(예외 결투 목록), 13절 834행(A07 줄).
- 결정: 6007(승패를 축하하지 않음), 6051(`duel_disarm`은 `start_disarm`과 같은 장 — B면 떨어지는 소리를 파일 시작에서 멈칫 + 낢 ≈ 0.68초에), 6169(곡은 판이 시작될 때 정해지고 판 안에서 바뀌지 않음), 6173(M1-D = 결투의 앞뒤, 6170을 닫음), 6174(예외 결투 목록, ledger_serafina는 대련이라 뺌, 빈 칸이면 C), 6184(파일 이름은 A07이 정하고 표에 줄만), 6187 · 6195(반복 곡 손질 · 다시 지으면 같은 바이트), 6188(`mus_title` = `mus_counter`), 6196 · 6197(종료의 `QuietExit` · 새 파일 뒤 가져오기 먼저). BACKLOG A02b-2(`duel_disarm` B의 때 — A07이 볼 것).
- 지금 코드(바탕 `0d0dd66`):
  - `scripts/sound.gd`: `SCENE_CUES`(45~52행 — `&"duel": [&"mus_duel", AMB_FROM_PLACE]`), `enter_scene`(371~388행 — 늦춘 소리 · 칸 · 목소리 · 짧은 곡을 지우고 두 층을 잇는다, 같은 큐면 이어 감), `fade_music`(391~395행 — 결투 END만 부름), `_enter_layer`(614~635행 — `CROSSFADE_SEC` 1.0 고정, 같은 큐이고 울리면 그대로), `_fade_layer`(638행). **장면 안에서 반복 곡만 바꾸는 함수는 없다.** 반복 곡 교차는 `history`에 줄을 적지 않는다(`music.cue` · `level` · `starts`로 본다).
  - `scripts/sound_keys.gd`: `MUSIC_LOOPS` 넷(33행), `story_sting`(104행 — `StoryChapter`를 읽는 정적 함수의 선례).
  - `scripts/duel/duel_sounds.gd`: `FADE_END_SEC` 2.0(19행), `begin(place)`(36~38행 — `enter_scene(&"duel", place)` + `duel_begin`), `disarm()`(42~43행), `on_event`(144~165행 — END에서 `fade_music(FADE_END_SEC)`).
  - `scripts/duel/duel_scene.gd`: `start_duel`(123~179행) — `_sounds.bind` · `clear`(163~164행) 뒤 맨 끝 179행 `_sounds.begin(_stage_place())`. 결과 패널은 `advance`(351~352행)가 END 뒤 멈칫 + `RESULT_DELAY_TICKS` 21(62행)을 기다려 세운다. 연습의 R(다시 하기)도 `start_duel`.
  - "칼을 드는 때"는 판정에 이미 있다: 코어는 늘 멀리에서 시작하고(`duel_core.gd` 132~134행), 멀리에서는 상대가 예비 동작을 시작하지 못한다(452~458행 `hold_idle`). 상대는 `approach_delay` 뒤 스스로 다가오고(620~625행) 플레이어가 먼저 걸어 나와도 된다 — 어느 쪽이든 `_set_distance`(628~637행)가 `DISTANCE {distance, by}`를 내고, 멀리를 벗어난 순간 대기를 새로 잰다(`start_idle` — 첫 예비 동작은 그 뒤 `idle_time_min` 이상). 상대 14명 모두 `approach_delay` 1.5 · `idle_time_min` 0.9(단이 바꾸지 않음).
  - `scripts/commission/commission.gd`: `stage`(12~13행) 아래에 칸을 둔다. `commission.gd`는 `impact.psd1`의 Full.
  - 예외 결투의 파일(Grep): B 다섯 `data/commissions/story/sheath_adele` · `hearing_anselmo` · `scar_nino` · `edict_anselmo`, `variants/sister_sword`. D 열하나 `data/commissions/throw_match`, `variants/throw_bet` · `after_baker` · `throw_match_s1_kept` · `throw_match_s1_failed` · `clara_mask` · `clara_mask_s1_kept` · `clara_mask_s1_failed`, `chains/carnival_1` · `_2` · `_3`. 열여섯 모두 `stage = ` 줄이 있고 `duel_music` 줄은 없다. `after_baker`의 상태 사본은 지금 없다(사본은 `throw_match_s1_*` · `clara_mask_s1_*`). 이야기 손님(`data/tales/*`)은 이 파일들을 ext_resource로 가리킨다 — 고칠 것 없음. 연습은 `data/commissions` 나무 전체를 싣는다(`commission_select.gd` 158행 `CommissionLibrary.load_tree`) — 예외 판도 연습에서 고를 수 있다.
  - 도구 · 표: `tools/sound/audio_table.txt` 83~86행(반복 곡 넷, `loop` · `-23` · 나머지 칸 빈칸 · `in`), `measured.txt` 85~86행, `assets/MANIFEST.md` 361~362행(반복 곡 줄의 꼴). 원본 `C:\godot\bravi-sound-samples\M1\M1-D.mp3` · `M3\M3-B.mp3` · `M3\M3-D.mp3` 있음(Glob 확인).
  - 테스트: `tests/audio_tests.gd` 목록(56~69행), `_music_sound()`(129~137행 — `MUSIC_LOOPS`를 돌아 무음 흉내를 건다: 새 이름도 저절로), T6043 [1] 장면 표(320~328행 — 결투 두 줄이 `mus_duel`), T6045 [1](571행 — 곡 4), `_play_game`(969~997행 — 봇 한 판, `sounds.begin`은 부르지 않음), `_hook_autoload`(1188행). `tests/sound_file_tests.gd` T6160 ①이 `MUSIC_LOOPS` 전부가 표에 한 번씩 있기를, ②가 `loop` 줄의 이름이 `MUSIC_LOOPS`에 있기를, `ALL_IN`(참)이 `pending` 0을 요구 — **표의 줄과 `MUSIC_LOOPS`는 같은 커밋에 든다.** A02b C4의 `-Full`: 빠른 층 365.
- 확인의 길: `docs/rules/workflow.md` "확인의 고르기"(21~30행), 49행(새 소리 파일 · `.gd` 뒤 가져오기만 먼저 — `-Base HEAD -Head HEAD -Tests <파일 하나>`).

## 목표와 범위

이 계획이 끝나면 다음이 확인된다.

1. 결투 화면이 열리면 M1-D(`mus_duel_frame`)가 서고, 처음으로 멀리를 벗어나는 순간(상대가 다가오든 내가 걸어 나가든) 0.8초에 그 판의 결투 곡으로 넘어가 판이 끝날 때까지 바뀌지 않는다. 판이 끝나면(END) 2.0초에 M1-D로 돌아가 결과 패널 동안 울리고, 정산에 들어서면 지금처럼 잦아든다.
2. 그 판의 결투 곡은 의뢰의 칸 하나(`Commission.duel_music`)로 정해진다 — 비면 `mus_duel`(M3-C), 예외 결투 열여섯 파일에 `mus_duel_grave`(M3-B) · `mus_duel_sly`(M3-D). 연습에서 같은 의뢰를 고르면 같은 곡이다.
3. M1-D가 첫 예비 동작 앞에 다 빠진다(읽기의 시간에 박이 없다, 4.3 1) — 데이터 규칙과 봇 14판으로 못 박는다.
4. 새 곡 파일 셋이 A02b의 표 · 도구 · MANIFEST · T6160~T6164 안에 든다(같은 손질, 다시 지으면 같은 바이트).
5. 판정 · 채점 · 일정은 한 줄도 바뀌지 않는다. 테스트 네 조각 · 통계 층 · 스모크 · 걷기 골든 · 찍기 · UI 152가 바탕과 같고, 바뀌는 단언은 결투의 장면 곡을 적은 T6043 [1] 두 줄 · T6045 [1]의 곡 수뿐이다.

범위 밖: `duel_disarm` B의 때(판 A02b-①의 답이 B일 때만 — 아래 C5, 지금은 하지 않음), `mus_title` → `mus_counter` 이어 가기(6188 — 사용자 청에), 숙임 · 음량 값, 결투 앞에 "칼을 드는" 틈을 새로 두는 일(판의 흐름이 바뀜 — 사용자 결정 2), 공용 가지에 합치기.

## 설계 결정

- **6200 파일 이름.** M1-D = `mus_duel_frame`(결투의 앞뒤 — 자리로 부름), M3-B = `mus_duel_grave`, M3-D = `mus_duel_sly`(예외 결투 — 결로 부름. 의뢰 데이터가 결을 보고 고르니까). 모두 `assets/audio/music/<이름>.ogg`, 9.5의 `mus_<큐>` 꼴. `SoundKeys.MUSIC_LOOPS`가 넷 → 일곱. 되돌리기: 이름은 9.5에 따라 한 번 정하면 바꾸지 않는다 — 검토에서만 바꾼다.
- **6201 의뢰의 곡 칸.** `Commission`에 `@export var duel_music: StringName = &""`(`stage` 바로 아래). 값은 비거나 `SoundKeys.DUEL_MUSIC_CHOICES`(`&"mus_duel_grave"` · `&"mus_duel_sly"`) 가운데 하나 — `&"mus_duel"`을 적지 않고 비운다(평소는 한 꼴). enum이 아니라 큐 이름 그대로인 까닭: 새 곡은 파일 + `MUSIC_LOOPS` 한 줄 + 고름 목록 한 줄로 데이터에서 쓰이고(원칙 5), 무대의 `ambience` 칸(6132)과 같은 꼴이다. 읽는 것은 `SoundKeys.duel_music_of(commission: Commission) -> StringName` 하나: null · 빈 칸 · 목록 밖 → `DUEL_MUSIC_DEFAULT`(`&"mus_duel"`), 아니면 그 값. 목록 밖을 평소 곡으로 돌리는 것은 오타가 판을 조용하게 만들지 않게 — 오타 자체는 T6173이 잡는다. 되돌리기 쉬움(칸 하나 · 함수 하나).
- **6202 맞붙는 때.** DuelSounds가 받는 사건 가운데 처음으로 ① `DISTANCE`이고 `distance`가 멀리가 아님, 또는 ② `TELL_START`(지금은 멀리에서 예비 동작이 없어 ①보다 먼저 올 수 없다 — 나중에 밀착 · 교전에서 시작하는 판이 생겨도 M1-D가 판 내내 남지 않게 하는 덧문)인 것. 한 판에 한 번만 넘긴다 — 그 뒤 멀리로 물러나도 돌아가지 않는다(4.3 2). 멀리에서 누른 헛공격(`ATTACK_START`)은 넘기지 않는다: 닿을 수 없는 공격이고, 넘김은 "첫 타격이 가능해진 때"(4.2 93행)다. 까닭: 코어가 이미 가진 사건이라 판정 0줄, 그리고 넘는 때가 화면에 보이는 것(상대가 다가와 커짐 · 내 걸음)과 같아 화면에 없는 것을 소리가 먼저 알리지 않는다(9.6 2).
- **6203 넘김 초.** 앞 → 결투 곡 `ENGAGE_FADE_SEC` **0.8초**(DuelSounds 상수). 멀리를 벗어나면 대기를 새로 재니 첫 예비 동작은 그 뒤 `idle_time_min`(지금 모두 0.9) 이상 — 0.8이면 M1-D가 첫 예비 동작 전에 0이 된다. T6172가 "모든 상대의 `idle_time_min` > `ENGAGE_FADE_SEC`"를 지킨다(새 상대가 더 짧은 대기를 가지면 알림). 끝 → M1-D는 지금의 `FADE_END_SEC` 2.0초 교차(M3가 2초에 내려가던 것과 같은 길이 — 결과 패널은 END 뒤 멈칫 + 0.35초쯤에 서니 그때 M1-D가 올라오는 중). 값은 임시 — 귀로(사용자 결정 4).
- **6204 결과 패널의 M1-D는 처음부터.** END의 교차가 새 재생기로 M1-D를 0초부터 튼다(앞에서 들은 1~2초를 이어 가지 않는다). 까닭: 층은 두 재생기의 교차이고 재생 위치를 기억하는 칸이 없다 — 이어 가려면 위치 칸 · 시각 계산이 더 든다. 앞에서 들리는 것이 1.5초 안팎이라 같은 머리를 두 번 듣는 것도 짧다. 연습의 다시 하기(R)는 `enter_scene(&"duel")`이 같은 큐(M1-D)를 이어 가 끊기지 않고, 판 도중의 R은 결투 곡 → M1-D로 1.0초 교차(새 판의 처음). 되돌리기 쉬움(사용자 결정 3).
- **6205 Sound의 새 함수.** `set_music(cue: StringName, sec: float) -> void` — 장면 안에서 반복 곡만 바꾼다(환경음 · 짧은 곡 · 늦춘 소리 · 목소리 · 칸은 그대로, 물러남 `dip_target`도 그대로). 몸은 `_sync_cache()` + `_enter_layer(music, cue, true, sec)`. `_enter_layer`에 `sec: float = CROSSFADE_SEC` 인자를 더해 두 `_fade_layer(layer, CROSSFADE_SEC)`를 `sec`로(다른 부름은 인자 없이 그대로 1.0초). 같은 큐이고 울리면 그대로, 파일이 없으면 앞 곡만 잦아들고 조용(6042). `history`에 줄을 적지 않는다(`enter_scene`과 같다 — T6047의 틱 검사가 새 줄을 모르게). `fade_music`은 부르는 곳이 없어지지만 남긴다(T6043 [4]가 지키는 "곡만 내림" 도구, 지우면 테스트도 바뀜) — 주석 "결투의 END가 부른다"만 뗀다.
- **6206 장면 표.** `SCENE_CUES`의 결투 줄을 `[&"mus_duel_frame", AMB_FROM_PLACE]`로(글자 그대로 — 다른 클래스 상수를 상수식에 쓰지 않는다. T6170이 `SoundKeys.DUEL_FRAME_MUSIC`과 같은지 본다). 결과: 결투에 들어서면 M1-D, 맞붙음은 DuelSounds가 넘긴다. 하루 · 연습 · 자유 결투 모두 같은 앞뒤.
- **6207 연습 · 자유 결투 · 시험 의뢰.** 의뢰가 있는 판(하루 · 의뢰 연습)은 그 의뢰의 칸, 의뢰가 없는 판(자유 결투 · 상대 연습)은 `mus_duel`. 규칙 갈래의 시험 의뢰(`data/trials/`, 이 가지에는 없음)는 `Commission`이라 칸이 비어 `mus_duel` — 합칠 때 고칠 것 0. 예외 판도 앞뒤는 M1-D(6173이 판을 가리지 않음 — 다르게 하려면 사용자 결정 1).
- **6208 DuelSounds가 곡을 받는 길.** `begin(place: StringName, music: StringName = SoundKeys.DUEL_MUSIC_DEFAULT)` — 그 판의 결투 곡을 들고(`_engage_cue`), 넘김 표지(`_engaged`)를 거짓으로. `duel_scene.gd` 179행만 `_sounds.begin(_stage_place(), SoundKeys.duel_music_of(commission))`. 인자 기본값이 있어 `begin(place)`로 부르는 테스트는 그대로다. 곡은 판이 시작될 때 정해지고 판 안에서 바뀌지 않는다(6169).
- **6209 예외 결투의 데이터.** 6174의 목록을 근거 절의 열여섯 파일로 옮긴다 — B 다섯 `&"mus_duel_grave"`, D 열하나 `&"mus_duel_sly"`(상태 사본은 원본과 같은 값 — 사본이 원본과 칸이 같아야 하는 다른 검사를 건드리지 않는다). `ledger_serafina`는 비운다. 줄의 자리는 `[resource]` 절의 `stage = ` 줄 바로 아래. T6173이 목록을 글자 그대로 못 박는다(새 예외 판은 그 목록 · 이 결정에 한 줄씩).
- **6210 넣는 손질.** 셋 모두 A02b의 반복 곡과 같은 표 줄(`loop` · `-23` LUFS · 나머지 빈칸 = 교차 3000 ms · 자동 자름 · `in`) — 6187 · 6195 그대로, 새 칸 0. 이음 조각은 `-SeamDir C:\godot\bravi-sound-samples\A07\seams`.
- **6211 check의 표.** 고칠 것 0을 기대한다: 새 테스트는 기존 `audio_tests.gd` 안이고, T6173은 `CommissionLibrary.load_tree("res://data/commissions")`(글자 하나)와 열여섯 경로를 글자 그대로 쓴다. `check.ps1`의 표 검사(점검 6)가 줄을 청하면 그 말대로 `hand-duel-music`(Glob `data/commissions/*`, Tests `audio_tests`)을 더한다.

## 작업 목록

확인은 모두 `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn sound -Budget 450`(작업 트리 `C:\godot\bravi-sound`에서, 메인이 전경, `PARTIAL`이면 같은 명령을 다시)이다. 기대 요약의 "바탕과 같음"은 테스트 네 조각 · 통계 층 · 스모크 · 걷기 골든 · 찍기 · UI 152가 바탕 `0d0dd66`과 같다는 뜻이다.

### 작업 0 — 바탕 (메인, 커밋 없음)

- 새 이름 Grep(`scripts/` · `tests/` · `scenes/` · `data/`): `duel_music` · `mus_duel_frame` · `mus_duel_grave` · `mus_duel_sly` · `set_music` · `DUEL_MUSIC` · `duel_music_of` · `ENGAGE_FADE_SEC` · `_engage_cue` · `_engaged` · `T617` → 0이어야 한다. 하나라도 있으면 겹침을 보고 이름을 고른다.
- `git log -1`이 `0d0dd66`, `git status`가 깨끗한지.

### C1 곡 파일 셋 넣기 (코드는 이름 셋만)

구현자 없이 메인이 한다(도구 · 표 · MANIFEST — A02b C2와 같은 손).

1. `tools/sound/audio_table.txt` — 86행(`mus_closing`) 바로 아래에 세 줄(탭 구분, 칸 11개 — 85행 `mus_duel` 줄을 본떠 `out` · `src` · `axis`만 바꿈):
   - `assets/audio/music/mus_duel_frame.ogg` · `loop` · `M1\M1-D.mp3` · `M1-D` · `-23` · (빈칸 다섯) · `in`
   - `assets/audio/music/mus_duel_grave.ogg` · `loop` · `M3\M3-B.mp3` · `M3-B` · `-23` · … · `in`
   - `assets/audio/music/mus_duel_sly.ogg` · `loop` · `M3\M3-D.mp3` · `M3-D` · `-23` · … · `in`
2. 짓기: `powershell -ExecutionPolicy Bypass -File tools\sound\build_audio.ps1 -Only 'assets/audio/music/mus_duel_*' -SeamDir C:\godot\bravi-sound-samples\A07\seams -ManifestOut <스크래치패드>\manifest_a07.txt` → `BUILT 3 FAIL 0`(`mus_duel_*`는 `mus_duel.ogg`에 맞지 않는다 — 밑줄). `measured.txt`는 그 세 줄만 갈아 끼워진다(A02b C1 2).
3. 해시 견줌(6195): 세 파일 + `measured.txt`의 SHA256을 경로 순으로 스크래치패드 `a07_hash1.txt` → 같은 인자로 한 번 더 짓기 → `a07_hash2.txt` → `Compare-Object` **0줄**.
4. `measured.txt`의 세 줄: 통합 LUFS −23 ± 1, 실제 봉우리 ≤ −1 dBTP, 길이 ≤ 180초. 벗어나면 까닭을 실행 줄(6215~)에 — 메인은 소리의 좋고 나쁨을 판정하지 않는다.
5. `assets/MANIFEST.md` — 362행(`mus_closing`) 아래에 세 줄. 도구가 낸 ASCII 칸에 한글 칸을 메인이 붙인다(361행 꼴): 용도 = "반복 곡 `mus_duel_frame` — 결투의 앞뒤(SOUND_BIBLE 4.2절, 6173)" · "반복 곡 `mus_duel_grave` — 예외 결투 B(4.2절, 6174)" · "반복 곡 `mus_duel_sly` — 예외 결투 D(4.2절, 6174)", 출처 끝에 "손질 `tools/sound/build_audio.ps1`(계획 A07)", 상태 `generated`, 따른 기준 `M1-D` · `M3-B` · `M3-D`.
6. `scripts/sound_keys.gd` 33행 `MUSIC_LOOPS`에 `&"mus_duel_frame"`, `&"mus_duel_grave"`, `&"mus_duel_sly"`를 끝에 더함(일곱). 부르는 곳은 아직 없다 — 동작 0줄.
7. `tests/audio_tests.gd` 571행 T6045 [1]: 곡 기대 4 → 7(글귀의 "기대 4 · 5 · 4"도 "7 · 5 · 4").
- 확인: 먼저 가져오기만 — `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn sound -Base HEAD -Head HEAD -Tests sound_file_tests`(6197), 그 뒤 한 줄. 기대: OK, 바탕과 같음(`scripts/sound_keys.gd`가 FullFast라 빠른 층 전부), INFO T6160 "표 · in이 바탕 + 3(A02b 끝 94 → 97) · pending 0", T6161~T6164 · T6045 통과, 빠른 층 수 = 바탕(365)과 같음.
- 커밋: "A07 C1: 결투 곡 파일 셋(mus_duel_frame M1-D · mus_duel_grave M3-B · mus_duel_sly M3-D) — 표 세 줄 · MANIFEST · MUSIC_LOOPS 7 · T6045 곡 수".

### C2 거는 코드 — 장면 안의 곡 바꾸기 · 맞붙는 때 · 결과 패널 · 의뢰 칸 (데이터 0줄)

구현자(sonnet) 지시문으로 옮길 것. Edit로만, 고친 뒤 다시 읽지 않기, 범위 밖은 보고만.

| 파일 | 고칠 것 | 지킬 것 |
|---|---|---|
| `scripts/sound_keys.gd` | 33행 근처에 상수 셋: `const DUEL_MUSIC_DEFAULT := &"mus_duel"`, `const DUEL_FRAME_MUSIC := &"mus_duel_frame"`, `const DUEL_MUSIC_CHOICES: Array[StringName] = [&"mus_duel_grave", &"mus_duel_sly"]`(주석 한 줄 "6201: 의뢰의 `duel_music`에 적을 수 있는 곡. 비면 DUEL_MUSIC_DEFAULT"). `story_sting` 뒤에 `static func duel_music_of(commission: Commission) -> StringName` — null이거나 `duel_music`이 `DUEL_MUSIC_CHOICES`에 없으면 `DUEL_MUSIC_DEFAULT`, 아니면 그 값(6201). | `MUSIC_LOOPS`의 차례는 C1 그대로 |
| `scripts/sound.gd` | ① 49행 결투 줄 → `&"duel": [&"mus_duel_frame", AMB_FROM_PLACE],`(6206). ② `_enter_layer(layer, cue, is_music, sec: float = CROSSFADE_SEC)` — 안의 `_fade_layer(layer, CROSSFADE_SEC)` 두 줄을 `sec`로. ③ `fade_music` 뒤에 `set_music(cue: StringName, sec: float) -> void`: `_sync_cache()` · `_enter_layer(music, cue, true, sec)`. 주석 한 줄 "6205: 장면 안에서 반복 곡만 바꾼다(환경음 · 짧은 곡 · 물러남은 그대로). 결투의 맞붙음 · 끝이 부른다." ④ `fade_music`의 주석에서 "결투의 END가 부른다."만 뗀다. | `history`에 줄을 적지 않는다. `enter_scene`의 다른 줄 · 짧은 곡 · 숙임 0줄. 다른 `_enter_layer` 부름은 인자 없이 그대로 |
| `scripts/duel/duel_sounds.gd` | ① 상수 `ENGAGE_FADE_SEC := 0.8`(주석 "6203: 맞붙을 때 앞 곡 → 결투 곡. 첫 예비 동작(멀리를 벗어난 뒤 idle_time_min 이상) 전에 앞 곡이 빠진다 — T6172"). ② 변수 `_engage_cue: StringName = SoundKeys.DUEL_MUSIC_DEFAULT`, `_engaged := false`. ③ `begin(place: StringName, music: StringName = SoundKeys.DUEL_MUSIC_DEFAULT)`: 맨 앞에 `_engage_cue = music` · `_engaged = false`, 나머지 그대로. ④ `static func engages(ev: Dictionary) -> bool`: `TELL_START`면 참, `DISTANCE`이고 `int(ev.get("distance", DT.Distance.FAR)) != DT.Distance.FAR`면 참, 아니면 거짓(6202). ⑤ `on_event`: `var key := key_of(…)` 줄 앞에 `if not _engaged and engages(ev):` → `_engaged = true` · `_snd().set_music(_engage_cue, ENGAGE_FADE_SEC)`. ⑥ END 갈래의 `_snd().fade_music(FADE_END_SEC)`를 `_engaged = true` · `_snd().set_music(SoundKeys.DUEL_FRAME_MUSIC, FADE_END_SEC)`로(6203 · 6204). | `key_of` · 예약 · 칸 · `HANDLED` 0줄. 판정 사건을 고치거나 새 신호를 더하지 않는다(머리 주석 4행). `DT.Distance`의 이름은 `duel_types.gd`에서 확인(멀리 = `FAR`) |
| `scripts/duel/duel_scene.gd` | 179행만: `_sounds.begin(_stage_place(), SoundKeys.duel_music_of(commission))`(6208). | 다른 줄 0 |
| `scripts/commission/commission.gd` | 13행 `stage` 아래에 주석 한 줄 "## 결투의 곡(계획 A07, 결정 6201). 비면 평소 곡(mus_duel). 예외 결투만 SoundKeys.DUEL_MUSIC_CHOICES의 하나." + `@export var duel_music: StringName = &""`. | 다른 칸 · 함수 0줄 |
| `tests/audio_tests.gd` | ① T6043 [1] 324 · 325행의 결투 두 줄 기대 곡 `&"mus_duel"` → `&"mus_duel_frame"`. ② 새 테스트 T6170 · T6171 · T6172(아래 "테스트" 절)를 목록(56~69행, T6049 뒤)과 머리 주석 2행에. ③ `_play_game`에 인자 `music: StringName = &""` — 비지 않으면 `bind` 뒤에 `sounds.begin(&"alley", music)`, 그리고 틱마다 `s.music.cue`를 `ticks`의 칸 `"cue"`로 더 모음(빈 인자면 지금과 한 줄도 다르지 않게 — T6047이 그대로). | T6047 · T6046 · T6048의 단언 0줄 |

- 확인: 가져오기 먼저(`-Base HEAD -Head HEAD -Tests audio_tests`), 그 뒤 한 줄. `commission.gd`가 Full이라 통계 층까지 돈다. 기대: OK, 바탕과 같음, T6043 · T6045 · T6047 · T6170~T6172 통과, 빠른 층 = 365 + 3. INFO T6172 줄(14판의 맞붙음 시각 · 첫 예비 동작까지의 최소 간격).
- 커밋: "A07 C2: 결투의 곡 자리 — Sound.set_music · 장면 표의 결투 줄 mus_duel_frame · DuelSounds 맞붙음(멀리를 벗어남 · 0.8초) · 끝(M1-D 2.0초) · Commission.duel_music(빈 칸 = mus_duel) · T6170~T6172".

### C3 예외 결투 열여섯 · 데이터 테스트

1. 근거 절의 열여섯 `.tres`에 한 줄씩 — `stage = ` 줄 바로 아래 `duel_music = &"mus_duel_grave"`(B 다섯) / `duel_music = &"mus_duel_sly"`(D 열하나). 다른 줄 0. 메인이 Edit로(구현자 없이 — 같은 줄 열여섯).
2. `tests/audio_tests.gd`에 T6173(아래) — 목록 · 머리 주석에.
3. 확인: 한 줄. 바뀐 것이 `data/commissions/*`(규칙 `commissions` · `hand-variants` · `hand-character-notes` → storygold · UI 의뢰 장 · `habit_tests` · `character_tests`)와 `audio_tests`. 기대: OK, storygold · storygold100 · UI 장 · `habit_tests` · `character_tests`가 바탕과 같음, T6173 통과(INFO "B 5 · D 11 · 빈 칸 N"), 빠른 층 = 365 + 4.
4. 커밋: "A07 C3: 예외 결투의 곡 — B(mus_duel_grave) 다섯 · D(mus_duel_sly) 열하나, ledger_serafina 빈 칸 · T6173".

### C4 문서 · 판 · `-Full`

1. `docs/style/SOUND_BIBLE.md`:
   - 2절 표에 한 줄 "넣음(A07) — `mus_duel_frame`(M1-D) · `mus_duel_grave`(M3-B) · `mus_duel_sly`(M3-D), 의뢰의 칸 `duel_music`(6200 · 6201)".
   - 4.2 표: `mus_duel` 줄 메모에 "맞붙는 동안. 의뢰의 `duel_music`이 비면 이 곡(6201)"; 새 줄 셋 — `mus_duel_frame`(결투 화면이 열려 처음 멀리를 벗어나기까지 · 결과 패널, 반복, M1-D, 6173 · 6202~6204), `mus_duel_grave` · `mus_duel_sly`(예외 결투의 맞붙음, 반복, M3-B · M3-D, 6174 · 6209).
   - 93행 끝에 "→ 걸림(A07): 맞붙는 때는 처음으로 멀리를 벗어나는 순간(6202), 넘김 0.8초 · 끝 2.0초(6203), 결과 패널의 M1-D는 처음부터(6204)."
   - 4.3 2 끝에 "맞붙는 때의 한 번(6202)이 판의 시작이다 — 그 뒤 판이 끝날 때까지 바뀌지 않는다."
   - 13절: A07 줄을 "끝"으로, `duel_disarm` B의 때는 C5(판의 답이 B일 때)로 남김.
2. `docs/rules/commissions.md` 13행(`stage` 줄) 아래에 한 줄: "| duel_music | 결투의 곡(선택, 비면 평소 곡 `mus_duel`. 예외 결투만 `mus_duel_grave` · `mus_duel_sly` — 소리 갈래 A07, 판정에 쓰지 않는다) |". CLAUDE.md 4장의 필드 줄은 고치지 않는다(요약이 달라지지 않음).
3. `docs/DECISIONS.md` 6200~6211 + 실행 줄(6215~), `docs/BACKLOG.md`(A02b-2에 "C5로 넘김 — A07 계획에 걸음", 새 A07-n: 넘김 초를 귀로 · 칼을 들기 전이 짧음 · 예외 판의 앞뒤), `docs/HANDOFF_BOARDS.md`(판 7차 · 사용자 결정 1~5), 보고서 `docs/reports/A07-duel-music-slots.md`, `docs/PROGRESS.md`, `docs/HANDOFF.md`(다음 — 사용자가 고를 것: A02b 판 · 7차 판의 답 또는 공용에 합칠지).
4. 듣기 판 `C:\godot\bravi-sound-samples\듣기판-7차.html`(저장소 밖, `_도구\build_board5.js` 꼴을 본떠 메인이) — ① 이음: `A07\seams`의 세 조각, ② 손질본 셋, ③ 게임에서 듣는 길: `play.ps1` → 연습 → 의뢰 목록에서 평소 의뢰(예: 첫 피) — 앞 M1-D → 상대가 다가오면 M3-C → 끝 M1-D, `throw_match` — M3-D, `sheath_adele` — M3-B, 그리고 R(다시 하기)로 M1-D가 끊기지 않는지. 물음은 "사용자 결정 필요" 1~5. 메인은 `start`로 띄우기만 하고 소리를 읽지 않는다.
- 확인: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn sound -Budget 450 -Full` — 계획이 끝나는 커밋. 기대: OK, 바탕과 같음, 빠른 층 = 365 + 4 = 369. 문서 커밋 뒤 HANDOFF 1번을 고쳐 커밋하고 멈춰 `/clear`를 청한다(CLAUDE.md 11장).

### C5 (조건부 — 판 A02b-①에서 `duel_disarm` B를 고를 때만. 지금은 하지 않는다)

`duel_disarm`은 `DuelSounds.disarm()`이 칼을 쳐낸 장(`start_disarm`)에 한 번 낸다(6051). B는 쇠 + 칼이 떨어지는 소리라, 떨어지는 소리가 파일 시작에서 멈칫 + 낢 ≈ 0.68초에 와야 화면과 맞는다.

1. 표의 `duel_disarm` 줄 `src`를 `A02b\duel_disarm-B.mp3`로 → `build_audio.ps1 -Only assets/audio/sfx/duel_disarm.wav` → MANIFEST의 같은 줄을 고침(줄을 늘리지 않음).
2. 지은 파일에서 떨어지는 소리의 머리 시각을 잰다(ffmpeg `astats`를 20 ms 창으로 — 첫 쇠 소리 뒤 봉우리 −20 dB 아래로 내려갔다 다시 넘는 첫 자리). **0.68 ± 0.05초면 끝**(코드 0줄).
3. 벗어나면 둘로 나눈다(앞의 쇠는 판정 소리라 앞 무음 5 ms 규칙 때문에 머리를 자를 수 없다): 새 열쇠 `duel_disarm_fall`(Signal · 칸 2 · 변주 없음 — 10.1 표 · `KEYS` 57 · T6045 56 → 57 · 표 한 줄 · MANIFEST 한 줄), 원본의 떨어짐 구간을 ffmpeg로 잘라 samples에 `A02b\duel_disarm-B-fall.mp3`로 두고 그것을 `src`로, `duel_disarm`은 앞 구간만(`len_ms`). `DuelSounds.disarm()`에 `_snd().play_after(DISARM_FALL_SEC, &"duel_disarm_fall")`(상수 0.68 — 6051, `play_after`는 Sound의 시계라 멈칫 동안에도 흐른다). 테스트 한 줄(T6046에 "disarm 뒤 0.68초에 `duel_disarm_fall` 한 번").
4. 확인: 한 줄, 기대 OK · 바탕과 같음. 새 열쇠가 생기면 바이블 10.1 · 10.3과 결정 한 줄.

## 테스트 (`tests/audio_tests.gd`)

모두 `_music_sound()`(무음 흉내 — `MUSIC_LOOPS` 일곱이 저절로 든다) 위에서 `music.cue` · `music.active` · `music.level` · `music.starts`를 읽는다. 곡 교차는 `history`에 줄이 없다(6205).

| 번호 | 이름 | 보는 것 |
|---|---|---|
| T6170 | 장면 안의 곡 바꾸기 · 칸 읽기(6201 · 6205 · 6206) | ① `SoundScript.SCENE_CUES[&"duel"][0] == SoundKeys.DUEL_FRAME_MUSIC`, `MUSIC_LOOPS`에 `DUEL_FRAME_MUSIC` · `DUEL_MUSIC_DEFAULT` · `DUEL_MUSIC_CHOICES` 전부. ② `enter_scene(&"duel", &"alley")` · `_process(1.0)` → 곡 `mus_duel_frame` 울림. `music.dip_target = -10.0`로 둔 뒤 `set_music(&"mus_duel_sly", 0.8)` → 곡 `mus_duel_sly` · 다른 재생기, `_process(0.4)` → 옛 0.5 · 새 0.5(± 0.01), `_process(0.4)` → 옛 0(멈춤) · 새 1. 환경음 큐 `alley` · `ambience.starts` 그대로, `dip_target` −10 그대로, `history` 줄 수 그대로. ③ 같은 큐로 `set_music` → `music.starts` 그대로. ④ 파일 없음(`_sound()`에 `mus_duel_frame`만 흉내): `set_music(&"mus_duel", 0.8)` → 큐 `mus_duel` · `active` −1, 0.8초 뒤 앞 재생기 멈춤. ⑤ `duel_music_of`: null · `Commission.new()` · `&"mus_duel"` · `&"mus_duel_frame"` · `&"mus_typo"` → `&"mus_duel"`, `&"mus_duel_grave"` · `&"mus_duel_sly"` → 그대로 |
| T6171 | 결투의 곡 때(6202~6204 · 6208) | `_new_core(opponent_01)`에 `DuelSounds.new()`(`sound = s`, `bind`)로, 사건은 손으로 지은 사전(`type` · `t` · 그 사건의 칸). ① `begin(&"alley", &"mus_duel_grave")` → `mus_duel_frame`. `DISTANCE {distance FAR, by "withdraw"}` → 그대로. ② `DISTANCE {distance ENGAGE, by "opponent"}` → `mus_duel_grave`, `_process(0.8)` → 새 1 · 앞 멈춤. ③ 다시 `DISTANCE` FAR → ENGAGE → `starts` 그대로(한 판에 한 번). ④ `END` → `mus_duel_frame`, `_process(1.0)` → 둘 0.5(± 0.01), `_process(1.0)` → M1-D 1 · grave 멈춤. ⑤ 다시 하기: `begin(&"alley", &"mus_duel_grave")` → `starts` 그대로(M1-D 이어 감), ENGAGE → grave. ⑥ 판 도중 다시 하기: 맞붙은 뒤 `begin(…)` → `mus_duel_frame`, `starts` + 1. ⑦ 덧문: `begin(&"alley")`(곡 인자 없음) 뒤 `TELL_START {attack null}` → `mus_duel`. ⑧ `engages`: TELL_START 참 · DISTANCE ENGAGE · CLOSE 참 · DISTANCE FAR 거짓 · ATTACK_START · STRIKE · END 거짓 |
| T6172 | 맞붙음과 읽기의 시간(봇 14판, 6202 · 6203) | ① 데이터: `opponent_01`~`14`의 `idle_time_min` > `DuelSounds.ENGAGE_FADE_SEC`(단은 대기를 바꾸지 않는다 — 근거 절). ② 판마다 `_play_game(path, 6172 + n, s, &"mus_duel_sly")`: 첫 틱의 곡이 `mus_duel_frame`(그 틱에 멀리를 벗어났으면 `mus_duel_sly`), END 전까지 곡이 바뀌는 것은 한 번(frame → sly)이고 그 틱이 첫 비-멀리 `DISTANCE`의 틱과 같음, 첫 `TELL_START`의 `t` − 그 `DISTANCE`의 `t` ≥ `ENGAGE_FADE_SEC`, 끝난 판의 마지막 곡은 `mus_duel_frame`. INFO 한 줄: 14판의 맞붙은 시각 평균 · 첫 예비 동작까지의 최소 간격 |
| T6173 | 의뢰의 곡 칸(6201 · 6209) | `CommissionLibrary.load_tree("res://data/commissions")`의 모든 의뢰: ① `duel_music`이 비었거나 `DUEL_MUSIC_CHOICES`의 하나(`&"mus_duel"`을 적지 않음). ② 글자 그대로 적은 B 다섯 경로 = `mus_duel_grave`, D 열하나 = `mus_duel_sly`, 그 밖은 모두 빈 칸(`story/ledger_serafina.tres`는 따로 한 줄). ③ `DUEL_FRAME_MUSIC` · `DUEL_MUSIC_DEFAULT` · `DUEL_MUSIC_CHOICES`마다 `music_path(cue, "ogg")`의 파일이 있음. INFO "B 5 · D 11 · 빈 칸 N" |

## 위험

- **칼을 들기 전이 짧다.** 상대가 다가오기까지 1.5초(걸어 나가면 더 짧다) — M1-D는 결투 앞에서 한두 초, 들리는 것은 주로 결과 패널이다. 판정 · 흐름을 바꾸지 않는 한 늘릴 길이 없다(사용자 결정 2).
- **M3-B · M3-D가 박을 가지면** 4.3 1(박이 없다)과 부딪힌다 — 사용자가 판에서 고른 곡이니 게임에서 들은 답으로(판 7차의 물음). 메인은 판정하지 않는다.
- **걷기 · 찍기 · 스모크가 곡 파일을 하나 더 싣는다**(앞 M1-D · 맞붙음 곡 — 전에는 `mus_duel` 하나). 종료에 "resources still in use at exit"가 나면 6196과 같은 길(그 스크립트를 `QuietExit.finish`로). 판정 · 그림은 그대로라 골든 · 찍기 해시는 바뀌지 않아야 한다 — 바뀌면 멈추고 보고.
- **교차가 겹침**: 맞붙은 지 0.8초 안에 판이 끝나면(그럴 일은 드묾) `_enter_layer`는 새 곡을 `1 - layer.last` 재생기에 걸고 그 세기를 0으로 되돌리니, 아직 잦아드는 중이던 소리는 그 자리에서 끊긴다(tech 1회차 비차단). 더 흔한 것은 판 시작 — 카운터 곡 → M1-D의 1.0초 교차 중에 곧바로 걸어 나가면 남은 카운터 곡이 끊긴다. 판정 · 테스트에는 닿지 않고 귀로만 들린다 — 받아들이고 판 7차 ③에 "가만히 기다릴 때" · "판 시작 직후 W로 걸어 나갈 때" 두 줄로 묻는다(design 1회차 비차단과 같은 줄). 거슬린다는 답이면 `set_music`이 앞 교차가 끝날 때까지 넘김을 미루는 덧계획.
- **스토리 · 규칙 갈래가 같은 의뢰 파일을 고침**: 열여섯 파일의 한 줄이 합칠 때 겹칠 수 있다(아래 알림).

## 사용자 결정 필요

기본안으로 진행하고, 답이 오면 덧계획(A07b) 또는 C5로 바꾼다.

1. **예외 판(B · D)의 앞뒤도 M1-D인가** — 기본안: 예(6173은 판을 가리지 않음, 6207). 아니면(예: B의 무거운 판은 앞뒤도 그 곡): `duel_music_of`가 앞뒤 곡도 돌려주고 `begin`이 그것으로 장면에 든다 — 코드 몇 줄과 T6171 한 줄.
2. **칼을 들기 전이 1.5초 안팎** — 기본안: 그대로(M1-D는 주로 결과 패널에서). 더 듣고 싶으면 결투 앞에 "칼을 드는" 틈을 따로 두는 일인데 판의 흐름이 바뀌어 규칙 갈래의 몫이다.
3. **결과 패널의 M1-D를 처음부터(기본안, 6204) 또는 앞에서 멈춘 자리부터** — 이어서면 위치 칸과 시각 계산이 더 든다.
4. **넘김 초** 맞붙음 0.8초 · 끝 2.0초(6203) — 귀로 듣고 값만(0.8은 0.9를 넘기지 못한다 — T6172).
5. **판 7차**: 세 곡의 이음, 게임에서 듣고 `final`로 올릴지, M3-D · M3-B가 읽기를 흔드는지.
6. (열려 있음 — 판 A02b-①) `duel_disarm` B를 고르면 C5.

## 다른 갈래에 알릴 것

공용에 합칠 때 겹칠 수 있는 파일: `scripts/commission/commission.gd`(새 칸 하나 — 규칙 · 스토리 갈래가 칸을 더할 때 자리만 겹침), `data/commissions/`의 열여섯 파일(한 줄씩 — 스토리 갈래가 고치는 파일), `scripts/duel/duel_scene.gd` 179행, `scripts/sound.gd` · `scripts/sound_keys.gd` · `scripts/duel/duel_sounds.gd`, `tests/audio_tests.gd`, `tools/sound/*`, `assets/MANIFEST.md`, `docs/rules/commissions.md` 13행 아래, `docs/DECISIONS.md`(6200~). 새 예외 판을 B · D로 하려면 그 의뢰에 `duel_music` 한 줄 + T6173 목록 한 줄. 시험 의뢰(`data/trials/`)는 칸이 비어 평소 곡이라 고칠 것 0.

## 실행 기록

(실행 줄 6215~ — 메인이 커밋마다 적는다.)
