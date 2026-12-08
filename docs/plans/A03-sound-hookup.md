# 계획 A03: 소리를 거는 코드 — 버스 · 숙임 · 재생기 · 사건의 열쇠, 옛 소리 걷기

- 계획 번호: A03 (사운드 갈래 A)
- 버전: v2 (2026-12-09) — 1회차 검토(design APPROVE, tech REVISE T1 · T2 · T3) 반영. v1 → v2 절 참조.
- 개발 단계: 5단계(사운드). 코드 계획이다. 소리 파일은 0개 넣는다(사용자가 ElevenLabs로 만든다 — A02).
- 자리: 작업 트리 `C:\godot\bravi-sound`, 가지 `sound-A03`, 바탕 `f1125ea`(A01 끝). `C:\godot\bravi`는 건드리지 않는다.
- 결정 번호: 6040~6079(설계 6040~6059, 실행 줄 6060부터).

## 사용자 질문 (검토 전에 메인이 묻는다)

- **Q1. A03을 공용(`stage6-content`)에 합치는 때.** A03은 옛 소리(합성 · `assets/audio/elevenlabs/`)를 걷어 내고 새 파일은 0개라, 합친 공용 게임은 A02의 파일이 들어올 때까지 거의 조용하다. 규칙 갈래(R06)의 손맛 판도 소리 없이 하게 된다.
  - (가) A03이 끝나는 대로 합친다 — 공용이 조용해진다.
  - (나) **A02의 1차 축 파일(E1 · E2 · E3 · U1 …)이 들어온 뒤 함께 합친다**(기본안) — 그동안 A03은 `sound-A03` 가지에만 있다.
  - 답이 바꾸는 것: 작업 6(합치기)이 이 계획에 드는지와 보고서의 "공용 상태" 줄. A03의 코드 · 완료 기준은 같다.
  - **사용자 답(2026-12-09): (나)** — 작업 6은 이 계획에서 하지 않는다. A03은 `sound-A03` 가지에 끝내 두고, A02의 1차 축 파일이 들어온 뒤 함께 합친다.
- **Q5(A01에서 남음)는 이 계획을 막지 않는다**: 재생기가 WAV · OGG · MP3를 다 받고(결정 6042), 반복은 가져오기 설정이 없어도 코드가 잇는다(6045). 답이 오면 A02가 바이블 9.1 · 9.4를 고친다.

## v1 → v2 (1회차 검토 대응)

- **T1**(C1을 검증할 수 없음): C1 "완료 확인"을 세 걸음으로 — `settings` · `pause-settings` 두 장이 다르고 나머지 SAME, `-Ui settings -Shots` 줄로 PNG, 새 sonnet에 두 장의 경로. "확인" 절 기대 요약의 UI 줄도 두 장으로.
- **T2**(T6047이 빈 채로 통과): T6047에 입력 봇 `A03_BOT`(`duel_bots.gd`의 설정 — 막기 · 패리 · 무방비를 번갈아, 받아치기는 찌르기 · 베기를 번갈아)과 14판 합계 최소 건수 일곱 줄(0이면 실패). 끊김을 셀 수 있게 6055의 history에 `stop` 줄.
- **T3**(0.50초가 지금 코드와 다름): 근거 "칼을 쳐냄"을 멈칫 동안 화면 시계가 멈춘다로 고침, 6051을 "멈칫 길이 + `DISARM_FLY_TIME`"(≈ 0.68초)로, 작업 5의 바이블 10.3 문장도 같이. 엔진 걸음 흉내의 단언은 장면이 필요해 T6047이 아니라 C2의 `disarm_tests` ⑥ (나)로 옮김.
- 비차단 반영: 6045에 "잦아들었거나 멈춘 재생기는 같은 큐여도 다시 튼다" · T6043에 다시 하기 줄(tech), 6055에 테스트 경로는 `SoundKeys` 함수로(tech, 검사 6), T6046 ④ 예비 동작 표지가 공격 하나에 둘 이상 켜지지 않는다는 데이터 검사(design).

## 실행 중 변경 (v2 승인 뒤 — 검토 상한을 다 써서 사용자에게 물음)

- **6060**(C2, 사용자 2026-12-09): T6047이 부록 A의 거짓 열림을 잡았다 — `recovery_time = 0.0`인 공격(opponent_01의 찌르기 등)은 막혀도 `resolve_strike`가 recovery 0을 돌려주고 빈틈이 안 열리는데, 부록 A는 BLOCKED에 `duel_block`을 냈다(봇 14판에 20건). 사용자가 "빈틈 0이면 닫힌 소리"를 골랐다: BLOCKED · PARRIED이고 `recovery ≤ 0` · `next_strike < 0`이면 `duel_block_closed`(부록 A에 한 줄). 6048의 "열림과 닫힘은 소리부터 가른다"를 넓힌 것.
- **6061**(C2): `data/attacks/` 폴더는 이 트리에 없다(공격은 상대 파일의 하위 자원) — T6046 ④는 폴더가 없으면 건너뛴다.

## 근거

- `docs/style/SOUND_BIBLE.md` 13절 "A03 거는 코드" 줄이 범위의 원본. 쓰는 절: 4.2(장면별 큐) · 4.3(결투 음악 규칙 — 4 숙인다, 2 반응하지 않는다) · 7.1(위계 H1~H7) · 9.1(형식, WAV 가져오기 설정은 A03) · 9.5(폴더 · 이름) · 9.6(거는 원칙 1~5) · 9.7(버스 표 · 숙임) · 10.1(효과음 56) · 10.2(넣지 않은 순간) · 10.3 `duel_disarm` 메모(B는 칼이 떨어지는 때).
- 결정 6001(사용자 2026-12-09 "아예 처음부터"): 옛 합성 · 열쇠 표 · 세 층 · S01 버스 · 음량 곡선은 지킬 대상도 대조표도 아니다. 6002: 판정 · 타이밍은 소리 작업이 바꾸지 않는다.
- 지금 코드(바탕 `f1125ea`):
  - 옛 체계: `scripts/duel/beeper.gd`(재생 · 열쇠 고름 · 예약, 정적 캐시) · `sound_bank.gd`(조리법) · `sound_synth.gd`(합성), 파일 `assets/audio/elevenlabs/*.wav` 33개(+ `.import`), MANIFEST 34줄. 부르는 곳: `duel_scene.gd` 84 · 163 · 335 · 480 · 525행, `scenes/duel/duel.tscn`의 `Beeper` 노드, `counter.gd` 402, `settlement.gd` 65, `closing.gd` 87 · 434, `settings_screen.gd` 40 · 81~83 · 201. 테스트: `sound_tests.gd`(T217), `sound_dump.gd` · `run_sound_dump.ps1`, `hit_feel_tests.gd` 214~231, `disarm_tests.gd` 700~704, `part_counter_shots.gd` 116~122.
  - 설정: `scripts/settings.gd` — `audio.volume`(0~100, 5 단위) · `audio.muted`를 Master 버스 하나에 건다(195~201행). 버스는 Master뿐이다(`default_bus_layout` 없음). 설정 화면 소리 탭은 음량 하나 + 음소거 + 미리 듣기(`_beeper.play(&"block")`).
  - 결투 사건은 `DuelRecord`의 열네 종류(9~53행)와 `HitFeel.moment_of`(37행)가 다 덮는다 — 새 사건 신호가 필요 없다(결정 6040).
  - 상대의 휘두름: 뇌의 상태는 `TELL` 하나가 예비 + 휘두름을 덮고(`OpponentState.ATTACK`는 쓰이지 않는다) 타격은 `state_end`에 판정된다. 화면의 마지막 휘두름은 `t + OpponentMotion.hold_end(duration, weapon.parry_window, opp) * duration`에 시작하고(`opponent_view.gd` 809 · 1210행), 휩쓸기의 둘째 걸음부터는 걸음의 시작이 곧 휘두름이다(1210행).
  - 내 칼: `PlayerSwordView.attack_tip`(550~576행) — 당김 `min(PULL_TIME, 0.25w)` → 들기 → 뻗음 `min(STRIKE_TIME, 0.45w)`, 뻗음은 `judge_time − strike`에 시작한다.
  - 칼을 쳐냄: `duel_scene._show_end_moment`(506~525행) → `opponent_view.start_disarm()`(515행) 뒤, 엔진 걸음이면 DISARM 멈칫(`HitFeel` 180 ms → 60틱에서 `roundi(10.8)` = 11틱 ≈ 0.183초, 이미 더 긴 멈칫이 서 있으면 그 남은 틱)을 세운다(518~521행). 멈칫 동안 `_physics_process`(195~198행)는 `advance` 없이, `_process`(349~350행)도 돌아가 `opponent_view.update_view`의 `_clock += delta`(471행)가 흐르지 않는다. 칼은 멈칫이 끝난 뒤부터 `DISARM_FLY_TIME` 0.5초(125 · 643행) 동안 날아 옅어진다.
  - 결투 멈춤은 `get_tree().paused`를 쓰지 않는다(`duel_scene.gd` 46행, 결정 507) — 코어 시각이 멈춘다.
- BACKLOG Q01-7(옛 정적 캐시가 끌 때 "resources still in use") — 새 재생기가 닫는다.

## 목표와 범위

이 계획이 끝나면 다음이 확인된다.

1. 바이블 10.1의 열쇠 56개가 모두 게임의 한 순간에 걸려 있고, 파일을 `assets/audio/sfx/<열쇠>.wav`에 넣기만 하면 그 순간에 난다. 파일이 없으면 조용하고 오류 · 경고 없이 돈다(9.6절 4).
2. 버스 일곱(9.7절)이 코드로 서고, `Signal`이 울리면 음악 · 환경음이, `Voice`가 울리면 음악이 잠깐 숙인다.
3. 음악 · 환경음 재생기가 장면마다 4.2절의 큐를 교차 페이드로 바꾸고, 정산에서 충족도 띠의 짧은 곡을 낸다. 파일을 `assets/audio/music/` · `ambience/`에 넣기만 하면 난다.
4. 설정의 소리 탭이 새 버스에 이어진 음량 칸 넷(전체 · 음악 · 효과음 · 목소리)과 음소거를 가진다.
5. 결투 판정은 한 줄도 달라지지 않는다: `scripts/duel/duel_core.gd` · `duel_record.gd` · `scripts/ai/` · `scripts/commission/*_condition.gd` diff 0, 이벤트 골든 · 봇 통계가 글자까지 같다.
6. 옛 소리 체계(코드 셋 · 파일 33 · T217 · 덤프 도구 · 문서의 옛 줄)가 저장소에서 사라진다.

범위 밖: 소리 파일을 만들거나 고름(A02, 사용자), 웅얼거림의 데이터와 음절(A04 — Voice 버스 · 숙임 · `voice` 칸 자리만 둔다), 글의 흘림(A06), 환경음 · 장 · 막 곡의 내용과 막 표시 순간(A05 — `sting_act`의 자리는 A05, 이 계획은 재생기와 `sting_chapter`까지), 곡 · 효과음의 세기를 귀로 맞춤(사용자, 파일이 들어온 뒤).

## 설계 결정

임시 결정은 모두 상수 · 표 한 곳의 값이라 되돌리기 쉽다(따로 적은 것 말고).

6040. **판정 파일은 건드리지 않고 사건 신호도 더하지 않는다.** 모든 결투 순간은 이미 있는 `DuelCore.event`(DuelRecord 열네 종류) · `HitFeel.moment_of` · 장면의 순간(`start_duel` · `_show_end_moment`)에서 고른다. 상대 휘두름의 때는 사건의 값(`t` · `duration`)과 화면이 쓰는 같은 식(`OpponentMotion.hold_end`)으로 셈한다. 소리 코드는 코어의 상태를 읽기만 한다(예약을 낼 때 뇌가 아직 그 예비 동작에 있는지). 다른 갈래(R06)가 새 사건 종류를 더하면 T6046 ②가 실패해 알린다.
6041. **자동 로드 `Sound`(`scripts/sound.gd`)가 버스 · 재생 · 음악을 맡는다.** 프로젝트의 자동 로드 줄에서 `Settings` **앞**에 둔다. 버스는 파일(`default_bus_layout.tres`)이 아니라 코드로 짓는다 — `static func ensure_buses()`가 없을 때만 `Signal` · `Action` · `Ui` → `Sfx` → `Master`, `Voice` · `Music` · `Ambience` → `Master`를 만들고(9.7절 표), `Music` · `Ambience`의 0번 효과로 `AudioEffectAmplify`(이름 `Duck`)를 단다. `Settings.apply_audio`도 걸기 전에 `ensure_buses()`를 부른다(테스트가 `Settings`만 따로 만들 때). 재생기는 `process_mode = ALWAYS`(설정 · 도움말 화면 아래에서도). 캐시는 정적이 아니라 인스턴스에 두고 `_exit_tree`에서 비운다(BACKLOG Q01-7 닫음).
6042. **파일 찾기 — 형식 셋, 없으면 조용함.** 효과음은 `assets/audio/sfx/<열쇠>.wav` → `.ogg` → `.mp3` 차례로 `ResourceLoader.exists`를 보고 처음 것을 쓴다. 음악은 `assets/audio/music/<큐>.ogg` → `.mp3` → `.wav`, 환경음은 `assets/audio/ambience/amb_<자리>.ogg` → `.mp3` → `.wav`. 없으면 빈 결과를 캐시해 다시 찾지 않고 아무것도 내지 않는다(`push_warning`도 없음 — 파일이 들어오기 전에는 거의 다 없다). Q5의 답(MP3만 받는가)에 기대지 않으려고 셋을 다 받는다. 바이블 9.1의 기준(효과음 WAV · 음악 OGG)은 그대로다.
6043. **변주(9.6절 3).** 한 열쇠에 파일 여럿: `<열쇠>.wav`, `<열쇠>_2.wav`, `<열쇠>_3.wav`, `<열쇠>_4.wav`(형식은 6042의 차례). 칸별로:
    - H1(열쇠 7): 첫 파일만, 높이 1.0. 변주 없음.
    - H2: 파일 변주만(높이 1.0). 단 E2 축의 열쇠 넷(`duel_parry` · `duel_parry_chain` · `duel_dodge_open` · `duel_stagger`)은 E2가 류트 음을 고를 수 있어 첫 파일만 — E2를 고르면 그 줄이 굳힌다.
    - H3 · H5: 파일 변주 + 높이 흔들기 ±0.4반음(`pitch_scale` 2^(±0.4/12)). 
    - 파일이 둘 이상이면 바로 앞과 같은 파일을 연달아 고르지 않는다. 난수는 `Sound`가 따로 가진 `RandomNumberGenerator`(씨앗 6043) — 판정의 rng와 따로다.
    - 옛 "받아낸 수만큼 오르는 음"(결정 941)은 바이블에 없어 두지 않는다(6001).
6044. **숙임(9.7절 · 4.3절 4 · 7.1절) — 코드의 봉투로 `Duck` 효과를 움직인다.** 압축기의 사이드체인은 쓰지 않는다(헤드리스의 더미 드라이버에서 값을 잴 수 없고, 사용자 음량과 섞이지 않게). 값(임시): `Signal` 버스의 소리가 실제로 재생되면 `Music` · `Ambience`의 `Duck`을 −6 dB로(들어감 0.01초, 머묾 0.15초, 돌아옴 0.4초), `Voice`가 재생되면 `Music`만 −4 dB(같은 봉투). 겹치면 깊은 쪽 · 늦게 끝나는 쪽을 따른다. 파일이 없어 소리가 나지 않으면 숙이지 않는다. 사용자 음량은 버스의 `volume_db`, 숙임은 `Duck`, 교차 페이드 · 짧은 곡 아래 물러남은 재생기의 `volume_db` — 세 층이 서로 덮지 않는다. 멈춤 · 설정 · 도움말 화면은 숙이지 않는다(4.2절 "음악이 이어진다", 임시).
6045. **음악 · 환경음 재생기(4.2절).**
    - `Sound.enter_scene(scene, place := &"")`를 장면의 `_ready`가 부른다. 표(상수 `SCENE_CUES`): `title` → `mus_title` · 환경음 없음, `select`(의뢰 고르기) · `counter` → `mus_counter` · `amb_counter`, `duel` → `mus_duel` · `amb_<무대 파일 이름>`(무대가 없으면 없음), `settlement` → 반복 곡 없음 · `amb_counter`, `closing` → `mus_closing` · `amb_counter`.
    - 반복 곡과 환경음은 각각 재생기 둘(A/B)로 교차 페이드 1.0초. 같은 큐면 처음부터 다시 틀지 않고 이어 간다(카운터 → 의뢰 고르기 등). 단 그 재생기가 잦아들었거나(`fade_music`) 멈춰 있으면 같은 큐여도 다시 튼다 — 다시 하기(R)의 `enter_scene(&"duel")`이 앞 판 `END`의 잦아듦 뒤에 오기 때문이다.
    - 반복: 가져오기 설정의 반복(OGG · MP3의 `loop`, WAV의 `loop_mode`)이 먼저. 반복이 꺼진 파일이면 `finished`에서 처음부터 다시 튼다(로드한 자원은 고치지 않는다). 반복 점은 가져오기 설정에만 있다(9.4절).
    - 결투가 끝나면(`END`) `mus_duel`이 2.0초에 걸쳐 잦아든다(4.2절 "잦아들고"). 결과 패널에는 곡이 없다. 환경음은 이어진다.
    - 짧은 곡 `Sound.sting(cue)`: 재생기 하나(`Music` 버스), 나는 동안 반복 곡의 재생기가 −10 dB로 0.3초에 물러났다가 끝나면 0.3초에 돌아온다(7.1절 H6).
    - `enter_scene`은 앞 장면이 남긴 늦춘 소리(`play_after`)와 이름 붙은 칸(`slot`)을 멈춘다.
    - 결투 음악은 판의 시작(장면 진입)과 끝(`END`)에서만 바뀐다 — 판 안의 사건으로 바뀌는 길을 두지 않는다(4.3절 2). 숙임(6044)만 예외로 사건과 같은 순간에 난다.
6046. **설정의 음량 칸 넷과 곡선.** 칸: 전체(`Master`) · 음악(`Music`, `Ambience`도 이 값을 따른다 — 배경 소리) · 효과음(`Sfx`) · 목소리(`Voice` — A04 전까지 들을 것이 없다). 각 0~100, 5 단위, 처음 값 100. 곡선은 진폭의 제곱 — `db = linear_to_db((v / 100.0) ** 2)`(50 = −12 dB, 0 = −80 dB · 버스 무음). 음소거는 `Master`의 mute. 탭은 한 칸 한 줄(이름 · 슬라이더 · 값)로 패널 480px 안에 든다. 미리 듣기(결정 504의 거름 120 ms는 그대로): 전체 · 효과음은 `duel_block`, 음악은 없음(장면 음악이 이미 난다), 목소리는 A04가 정한다(지금 없음). 미리 듣기 수(`preview_count`)는 파일이 없어도 센다.
6047. **옛 설정 값.** 파일의 `audio.volume`은 읽지 않고 다음 저장에서 지운다 — 옛 곡선(50 = −6 dB)과 옛 소리에 맞춘 값이라 새 칸의 뜻과 다르다(6001). `audio.muted`는 뜻이 같아 그대로 이어 받는다. 새 칸은 `audio.master` · `music` · `sfx` · `voice`. `version`은 올리지 않는다(새 칸이 없으면 처음 값 — 모르는 칸을 남기는 지금 규칙 그대로).
6048. **결투 사건 → 열쇠 표**는 부록 A. 순수 함수 `DuelSounds.key_of(ev, moment, forbidden) -> StringName`가 표 그대로다. 임시로 고른 두 줄:
    - 패턴 가운데의 막기(`STRIKE` BLOCKED, `next_strike ≥ 0`, 안 닫힘)는 `duel_block_closed` — 열린 막기(`duel_block`)와 정답이 달라서(다음 타격이 아직 온다 — 치면 맞는다) 소리부터 가른다(9.6절 2). 패턴 가운데의 패리는 바이블대로 `duel_parry_chain`.
    - 휩쓸기 · 뛰어들기의 끝을 막아 열린 것(`SWEEP_OPEN` · `DIVE_OPEN`)은 `duel_block`(바이블 8 "막기 — 빈틈이 열림"). 옛 체계는 패리 소리를 줬다 — 6001로 따르지 않는다.
6049. **`duel_opp_swing`의 때(9.6절 2).** `TELL_START` · `PATTERN_STEP`마다(헛손질 걸음 제외) `at = t + OpponentMotion.hold_end(duration, weapon.parry_window, opponent) * duration`에 예약한다 — 화면의 마지막 휘두름이 시작되는 장(`opponent_view.gd` 1210행과 같은 식)이다. 휩쓸기의 둘째 걸음부터는 `at = t`(걸음이 곧 휘두름). 판정 시각에서 고정 값을 빼지 않는다. 예약은 코어 시각으로 기다리고(멈칫 · 멈춤 동안 기다림), 낼 때 뇌가 여전히 같은 예비 동작(`state == TELL`, 같은 `current_attack`, 같은 `state_start`)에 있을 때만 낸다 — 맞받아 끊김 · 무너짐 · 끝 · 다른 갈래가 더할 끊김이 모두 이 한 줄로 걸러진다. 칸 `opp_swing`에서 나고 그 타격의 `STRIKE`에서 끊긴다(H2가 H3을 덮음, 7.1절).
6050. **내 휘두름의 때.** `ATTACK_START`(런지 아님)에서 찌르기면 `duel_swing_thrust`, 베기면 `duel_swing_cut`을 `judge_time − min(PlayerSwordView.STRIKE_TIME, 0.45 · w)`(뻗음이 시작되는 장, `w = judge_time − t`)에 예약한다. 칸 `my_swing`, `ATTACK` · `SHOVE`에서 끊긴다(바이블 29 · 30 "결과가 나면 끊긴다"). 누름은 `ATTACK_START`에 `duel_press`, 런지는 누름 · 휘두름 대신 `duel_lunge` 하나.
6051. **`duel_disarm`의 때.** `_show_end_moment`가 `start_disarm()`을 부르는 같은 장에 낸다(엔진 걸음이든 `advance`든 — 소리는 시각을 바꾸지 않으니 가르지 않는다). 소리는 멈칫을 세우기 전에 나고, 화면 시계는 멈칫 동안 멈춘다(근거 "칼을 쳐냄"). 그래서 B(칼이 돌에 떨어짐)를 고르면 열쇠를 나누지 않고 한 파일 안에서 떨어지는 소리를 **파일 시작에서 "DISARM 멈칫 길이 + `DISARM_FLY_TIME`"**(지금 값 11틱 ≈ 0.18초 + 0.50초 ≈ **0.68초**)에 둔다. 앞서 더 긴 멈칫이 서 있던 판은 그 남은 틱만큼 늦다(드묾 — 소리는 고정 값에 맞춘다). A02의 손질 기준으로 바이블 10.3 메모에 적는다. `HitFeel`의 DISARM 멈칫이나 `DISARM_FLY_TIME`이 바뀌면 이 값도 바뀐다 — C2의 `disarm_tests` ⑥이 두 값을 함께 단언해 알린다.
6052. **결투 밖 순간 → 열쇠 표**는 부록 B. 정산은 한 번에 여러 소리가 몰리니 차례를 둔다(임시): 0초 짧은 곡(충족도 띠) → 0.4초 `settle_coin`(받은 돈 > 0) → 0.9초 별이 바뀌면 `settle_star_up/down`, 아니면 평판이 바뀌면 `settle_rep_up/down` → 1.4초 `settle_injury`(부상 줄). 폐점은 장의 쪽(있으면) 0초 → 장부의 돈 줄마다 `closing_ledger_line` 0.6초부터 0.3초 간격(셋까지) → 나간 돈이 있으면 `closing_coin_out`. 늦춤은 `Sound.play_after`(벽시계 — 장면이 바뀌면 지운다).
6053. **버튼 소리.** `Ui.add_button`(`scripts/day_ui.gd` 137행)이 `pressed`에 `ui_button`을 잇는다. 버튼이 따로 열쇠를 가지면 짓는 쪽이 `button.set_meta(&"sound", <열쇠>)`로 바꾸거나 `&""`로 끈다(맡는다 · 돌려보낸다 · 흥정 · 사기 · 다음 날은 처리기가 결과의 열쇠를 내니 `&""`, 탭 · 쪽은 `ui_page`). 키보드로 누른 버튼도 같은 `pressed`라 같다. `add_button`을 거치지 않은 버튼은 C3에서 Grep으로 찾아 같은 꼴로 단다.
6054. **옛 체계를 걷는 차례**: 새 길이 모든 부르는 곳을 갈아 끼운 뒤(C1 설정 · C2 결투 · C3 결투 밖) C4에서 한 번에 지운다 — 중간 커밋에서도 게임이 돈다. 지우는 것: `scripts/duel/beeper.gd` · `sound_bank.gd` · `sound_synth.gd`, `assets/audio/elevenlabs/`(파일 33 + `.import`), `tests/sound_tests.gd`(T217) · `sound_dump.gd` · `run_sound_dump.ps1`, MANIFEST의 옛 줄 34, 문서의 옛 줄(작업 5). 옛 파일을 새 열쇠의 임시 소리로 옮기지 않는다(6001).
6055. **새 테스트 파일 `tests/audio_tests.gd`(T6041~T6049)**, `run_tests.gd`의 `TEST_FILES`와 `impact.psd1`의 `TestChunks` D에. 헤드리스는 소리를 들을 수 없으니 `Sound.record`를 켜고 `Sound.history`(낸 요청마다 `{key, bus, path, pitch, slot}` — 파일이 없으면 `path`는 빈 글. 칸이 울리는 중에 끊기면 `{key: &"", slot, stop: true}` 줄을 더한다)를 읽는다. 파일이 있는 길은 `Sound.stream_overrides`(경로 → 메모리의 무음 `AudioStreamWAV.new()`)로 흉내 낸다 — 소리를 만들지 않는다. 테스트는 경로를 `"res://…%s…"`로 짓지 않고 `SoundKeys`의 경로 함수를 부른다(글로 지으면 check.ps1 검사 6의 `impact.psd1` hand 줄에 걸려 exit 2).
6056. **WAV 가져오기 설정(9.1절)**: 효과음은 압축 없음(PCM 16비트, `compress/mode` = 끔), 반복 끔. A02가 파일을 넣을 때 `.import`를 이렇게 두고, T6049가 `assets/audio/sfx/*.import`를 읽어 확인한다(파일 0개면 통과). 옵션의 글자는 Godot 4.7 `ResourceImporterWAV`의 이름을 따른다 — 구현자가 처음 들어온 `.import` 하나로 확인하고, 아직 파일이 없으면 이름을 엔진 문서에서 옮겨 적고 실행 줄에 "파일로 확인 못 함"을 남긴다.

## 작업 목록

코드는 메인이 Sonnet 구현자에게 커밋 단위로 맡긴다(`docs/rules/workflow.md`의 구현자 지시문 꼴 — Edit로만, 새 이름은 Grep, 범위 밖은 보고만). 커밋마다 확인은 아래 "확인"의 한 줄을 그 트리에서 돌린다. 판정 파일(6040의 넷)은 어느 커밋에서도 고치지 않는다.

### 작업 0 — 바탕

- `C:\godot\bravi-sound`에서 `git switch -c sound-A03 f1125ea`. 믿는 바탕은 `f1125ea`의 `-Full` 기록(캐시)을 쓴다 — 없으면 `check.ps1 -Turn <이름> -Full -Budget 450`을 OK까지(V0). 빠른 층 테스트 수를 V0 줄로 적어 둔다(뒤의 기대 수가 이 값에서 셈한다).

### C1 — 재생기 · 버스 · 설정 (옛 길은 아직 둔다)

| 대상 | 할 일 |
|---|---|
| `scripts/sound_keys.gd`(새, `class_name SoundKeys`) | 열쇠 56의 표 `KEYS = {열쇠: [버스, 칸(1~5 = H1~H5), 변주(NONE · FILES · FILES_PITCH)]}`(6043 — H1 NONE, H2 FILES · E2 넷 NONE, H3 · H5 FILES_PITCH, 버스는 H1 · H2 `Signal`, H3 `Action`, H5 `Ui`). 음악 큐 `MUSIC_LOOPS`(넷) · `STINGS`(다섯: `sting_settle_full` · `_part` · `_none` · `sting_chapter` · `sting_act`), 환경음 자리 넷. 경로 짓기 함수(6042의 차례) |
| `scripts/sound.gd`(새, 자동 로드 `Sound`) | 6041 · 6042 · 6043 · 6044 · 6045. 공개: `static ensure_buses()`, `play(key, slot := &"") -> bool`, `play_after(sec, key)`, `stop_slot(slot)`, `enter_scene(scene, place := &"")`, `fade_music(sec)`, `sting(cue)`, `record` · `history` · `stream_overrides`, `duck_db(bus) -> float`(테스트용). 재생기 풀 12개(버스는 낼 때 정함), 칸(`slot`)마다 따로 하나 |
| `project.godot` | `[autoload]`에 `Sound="*res://scripts/sound.gd"`를 `Settings` 줄 **앞**에 한 줄 |
| `scripts/settings.gd` | 6046 · 6047: `master` · `music` · `sfx` · `voice` · `muted`, `set_channel(name, v)`(옛 `set_volume` 자리), `apply_audio`가 `ensure_buses()` 뒤 다섯 버스(Ambience = music 값)에 곡선을 건다, `normalize`가 `audio.volume`을 지운다, `save`가 새 칸을 적는다 |
| `scripts/ui/settings_screen.gd` | 소리 탭: 칸 넷 한 줄씩(이름 · 슬라이더 · 값, 노드 이름 `VolumeSlider_<칸>` · `VolumeValue_<칸>`) + 음소거 + 안내. 미리 듣기는 `Sound.play(&"duel_block")`(전체 · 효과음만), `Beeper` 노드 · 필드를 뺀다 |
| `tests/settings_tests.gd` | 음량 줄을 새 칸으로: 처음 값 100 넷 · 저장/읽기 · 범위 밖 · 37 → 35 · 옛 `volume`만 있는 파일은 처음 값 100이고 저장 뒤 `volume`이 없음 · `muted`는 이어 받음 · 곡선(40 → `linear_to_db(0.16)`) · 버스 다섯에 걸림 · 미리 듣기 수(효과음 칸은 세고 음악 칸은 안 셈) |
| `tests/controls_tests.gd` · `pause_tests.gd` · `display_tests.gd` | `set_volume` 부름을 `set_channel(&"master", …)`로, Master만 아끼고 되돌리던 줄을 다섯 버스로 |
| `tests/audio_tests.gd`(새) · `run_tests.gd` · `impact.psd1` | T6041~T6045(아래 "테스트"), `TEST_FILES`와 `TestChunks` D에 `audio_tests` |

완료 확인(차례대로):
1. check.ps1 OK(헤드리스 — 기록 줄만 견준다). UI 장 `settings` · `pause-settings` 두 장이 다르고 나머지는 SAME. 둘 다 설정 화면을 탭 0으로 여는데(`tests/ui_shots.gd` 819~822행, `settings_screen.gd` 10행 `TABS[0] = &"audio"` · 112행 `_select_tab(0)`) 탭 0이 소리 탭이라 함께 바뀐다. 다른 장이 다르면 실패.
2. 두 장의 PNG: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn <세션 이름> -Ui settings -Shots <스크래치패드>\A03-C1` (창을 띄워 찍음 — 조각 `settings`가 `pause-settings`도 고른다. 한 장만 나오면 `-Ui pause-settings`로 한 번 더). 메인은 PNG를 Read하지 않는다.
3. 새 sonnet 하위 에이전트에게 두 PNG의 절대 경로를 주고 장마다 "글 · 슬라이더 넷 · 음소거가 패널(480px) 안에 들고 서로 겹치지 않는가"를 한 줄씩 받는다. 하나라도 아니면 `settings_screen.gd`를 고쳐 1부터 다시.

### C2 — 결투에 걸기

| 대상 | 할 일 |
|---|---|
| `scripts/duel/duel_sounds.gd`(새, `class_name DuelSounds`, Node) | `static key_of(ev, moment, forbidden)`(부록 A), `bind(core)`(뇌 · 무기 · 상대 데이터를 읽기만 — 장면 없이 테스트가 코어에 바로 붙인다), `on_event` · `advance_to(core_time)` · `clear()`, `const HANDLED`(다루는 사건 종류 — 소리 없음으로 다루는 것도 포함). 예약 6049 · 6050(코어 시각, 낼 때 뇌 상태 확인), 칸 `my_swing` · `opp_swing`의 끊음. 자동 로드가 없으면(테스트의 맨 장면) 자식으로 `Sound` 하나를 만들어 쓴다 |
| `scenes/duel/duel.tscn` | `Beeper` 노드를 `Sounds`(DuelSounds)로 바꾼다 |
| `scripts/duel/duel_scene.gd` | `_beeper` → `_sounds`(84 · 163 · 335 · 480행), `start_duel`에서 `Sound.enter_scene(&"duel", <무대 파일 이름>)`와 `duel_begin`, `END`에서 `fade_music(2.0)`, `_show_end_moment`의 `_beeper.play(moment)`(525행)을 `_engine_tick` 가름 **앞**으로 옮겨 `duel_disarm`(6051). 판정 · 멈칫 · 그림의 줄은 그대로 |
| `tests/hit_feel_tests.gd` 214~231 | 옛 `Beeper` 줄을 지운다(T6046 · T6047이 갈음) |
| `tests/disarm_tests.gd` 700~704 | ⑥을 둘로: (가) 장면이 `_show_end_moment`에서 `duel_disarm`을 낸다(`Sound.history`, `DuelSounds.key_of`가 아님). (나) 엔진 걸음 흉내(`_engine_tick` 켬, `_physics_process` · `_process`를 1/60초씩 손으로 부름)로 무장 해제 판을 끝까지 걸어 — 소리가 난 틱에 `_stop_ticks_left` = `roundi(HitFeel.stop_msec(DISARM) · 60 / 1000)`(지금 11), 멈칫 틱 동안 `opponent_view._clock`이 그대로, 칼이 나는 시작(`_disarm_t0`부터 `_clock`이 오르기 시작하는 틱)이 멈칫이 끝난 틱, 나는 길이가 `DISARM_FLY_TIME`. 셈한 "멈칫 + 낢" 초를 한 줄로 찍는다(6051의 0.68초와 견줌) |
| `tests/part_counter_shots.gd` 116~122 | 옛 캐시 비우기 줄을 지운다 |
| `tests/audio_tests.gd` | T6046 · T6047 |

완료 확인: check.ps1 OK, 이벤트 골든 · storygold · 결투 UI 장 SAME, "확인" 절의 판정 파일 diff 0 줄이 빈 출력.

### C3 — 결투 밖에 걸기

| 대상 | 할 일 |
|---|---|
| `scripts/title.gd` · `scripts/commission/commission_select.gd` · `counter.gd` · `scripts/economy/settlement.gd` · `closing.gd` | `_ready`에서 `Sound.enter_scene(…)`(6045 표), 부록 B의 순간 · 차례(6052). 옛 `Beeper.play_on` 넷(counter 402, settlement 65, closing 87 · 434)을 새 열쇠로 |
| `scripts/day_ui.gd` | `add_button`의 `ui_button` · 메타(6053) |
| `scripts/duel/result_panel.gd` · `scripts/ui/pause_menu.gd` · `help_screen.gd` · `settings_screen.gd` | 판이 열림 · 닫힘 · 쪽 넘김(부록 B) |
| 그 밖의 버튼 | `Button.new()`를 Grep해 `add_button`을 거치지 않은 버튼(결투 HUD 밖)에 같은 꼴을 단다. 찾은 목록을 실행 줄에 |
| `tests/audio_tests.gd` | T6048 |

완료 확인: check.ps1 OK, UI 장 SAME(소리는 그림을 바꾸지 않는다), 스모크 · 카운터 걸음 OK.

### C4 — 옛 체계 걷기(6054)

| 대상 | 할 일 |
|---|---|
| 지움 | `scripts/duel/beeper.gd` · `sound_bank.gd` · `sound_synth.gd`, `assets/audio/elevenlabs/`(33 + `.import`), `tests/sound_tests.gd` · `sound_dump.gd` · `run_sound_dump.ps1` |
| `tests/run_tests.gd` | `TEST_FILES`에서 `sound_tests` |
| `tests/impact.psd1` | `TestChunks` C에서 `sound_tests`, `Ignore`에서 `tests/run_sound_dump.ps1`, 5행 주석의 `sound_*` |
| `assets/MANIFEST.md` | `assets/audio/elevenlabs/` 줄 34를 지운다(소리 파일 줄은 A02부터 새로) |
| 확인 | `Beeper` · `SoundBank` · `SoundSynth` · `sound_bank` · `elevenlabs/` · `T217` · `run_sound_dump`를 `scripts/` · `scenes/` · `tests/`에서 Grep → 0. 클래스 캐시는 check.ps1의 가져오기가 새로 짓는다(지운 `class_name` 셋) |

완료 확인: `check.ps1 -Turn <이름> -Full -Budget 450` OK(project.godot · run_tests.gd · impact.psd1가 바뀌어 어차피 Full).

### 작업 5 — 문서 (C5)

- `docs/style/SOUND_BIBLE.md`(절 번호는 그대로): 9.1 끝 줄 "WAV의 가져오기 설정은 A03이 정하고" → 6056의 값, 9.5 이름 표 아래에 변주 파일 `<열쇠>_2 … _4`와 형식 셋의 찾는 차례(6042 · 6043), 9.6절 3 "방법은 A03" → 6043의 칸별 규칙, 9.7 제목의 "(제안 …)"을 떼고 숙임 값 · 거는 법(6044)과 설정 칸 넷(6046), 10.3 `duel_disarm` 메모에 "B는 떨어지는 소리를 파일 시작에서 멈칫 길이 + 칼이 나는 시간(지금 0.18 + 0.50 ≈ 0.68초)에 — 멈칫 동안 그림이 멈추기 때문"(6051, 값은 C2의 `disarm_tests` ⑥ (나)가 찍은 줄로), 13절 A03 줄 끝에 "→ 계획 A03에서 섬".
- `docs/rules/duel.md` 76 · 79 · 84행의 옛 소리 문장(`sound_bank.gd` 조리법, "소리는 세 층", "`parry` 소리 · 오르는 음")을 "소리는 SOUND_BIBLE 10절의 열쇠, 거는 곳은 `scripts/duel/duel_sounds.gd`(A03). 안 열린 막기 · 패리에는 열림의 소리가 없다"로 줄인다.
- `docs/rules/art-and-folders.md` 6 · 21 · 24행(옛 체계 · "A03이 걷어 낸다" → 새 파일 `scripts/sound.gd` · `sound_keys.gd` · `duel/duel_sounds.gd`), `docs/rules/day-and-reputation.md` 16행("음량 슬라이더(움직이면 막기 소리)" → "음량 칸 넷(전체 · 음악 · 효과음 · 목소리)"), `docs/rules/workflow.md` 41행(T217 · 덤프 줄 → "소리는 귀로 — 사용자, 거는 때 · 열쇠는 T6046~T6048").
- `docs/DECISIONS.md` 6040~6056과 실행 줄, `docs/BACKLOG.md` Q01-7 · R04-9 닫음(R04-9는 "옛 소리를 걷음 — 새 `duel_disarm`은 A02에서 귀로"), `docs/PROGRESS.md`, `docs/reports/A03-sound-hookup.md`, `docs/HANDOFF.md`의 사운드 갈래 문단.

### 작업 6 — 공용에 합치기 (Q1이 (가)일 때만)

- (가): C5 뒤 `stage6-content`에 `--no-ff`로 합치고, "다른 갈래에 알릴 파일" 표를 HANDOFF의 알림 줄로 옮긴다. 합친 트리에서 `check.ps1 -Full` OK. 충돌은 표의 파일에서만 나야 한다 — 판정 파일에서 나면 멈추고 보고.
- (나): 이 계획에서 합치지 않는다. 보고서 · HANDOFF에 "A03은 `sound-A03`에만 — A02의 1차 축 파일과 함께 합침"을 적는다.

## 테스트 (`tests/audio_tests.gd`)

| ID | 무엇 |
|---|---|
| T6041 | 버스: `ensure_buses()` 두 번 불러도 일곱(+Master)이 한 번씩, 보내는 곳이 9.7절 표대로, `Music` · `Ambience`의 0번 효과가 `Duck`. 숙임: 무음 흉내 파일이 있는 H1 열쇠를 내면 `duck_db(Music)` · `duck_db(Ambience)` ≈ −6, 0.15 + 0.4초를 `_process`로 걸으면 0으로. `Voice` 흉내는 Music만 −4. 파일이 없는 H1은 숙이지 않음 |
| T6042 | 파일 찾기: 없는 열쇠 → `play` 거짓, history에 path 빈 글, `push_error` · 경고 0. `.wav`가 없고 `.ogg`만 있으면 `.ogg`. 변주: `duel_whiff`(H2) 파일 셋 흉내로 100번 — 셋 다 나오고 연달아 같은 것 0, 높이 1.0. `ui_button`(H5) — 높이가 2^(±0.4/12) 안이고 1.0만은 아님. `duel_tell`(H1) 파일 둘 흉내 — 늘 첫 파일 · 높이 1.0. `duel_parry` 파일 둘 흉내 — 늘 첫 파일 |
| T6043 | 음악: `enter_scene` 표대로 큐 · 환경음, 같은 큐로 다시 들어가면 재생기를 새로 틀지 않음, 다른 큐면 1.0초 교차(옛 재생기 볼륨이 내려가고 새 것이 오름), `fade_music(2.0)` 뒤 반복 곡 멈춤 · 환경음 그대로, 그 뒤 같은 큐로 `enter_scene`(다시 하기) → 반복 곡이 다시 남, `sting` 동안 반복 재생기 −10 dB 뒤 돌아옴, 반복이 꺼진 흉내 파일은 `finished` 뒤 다시 남, `enter_scene`이 `play_after` 예약 · 칸을 지움 |
| T6044 | 설정 칸의 버스: 칸 넷 · 곡선 · 음소거가 다섯 버스에(Ambience = 음악 값) — settings_tests의 저장 줄과 겹치지 않게 버스 쪽만 |
| T6045 | 표: `SoundKeys.KEYS`가 56개이고 바이블 10.1 표(`docs/style/SOUND_BIBLE.md`의 `\| n \| \`열쇠\`` 줄)의 열쇠와 같은 집합, 칸 · 버스가 표의 위계 칸과 맞음, 이름이 9.5절 머리말 규칙(`duel_` · `counter_` · `settle_` · `closing_` · `shop_` · `ui_`) |
| T6046 | 결투 사건 → 열쇠: ① 부록 A의 줄마다 손으로 지은 사건 하나 → `key_of`가 그 열쇠(줄 수만큼의 표 시험). ② `DuelRecord`의 `const` 사건 종류 전부가 `DuelSounds.HANDLED` 목록에 있다(R06이 새 종류를 더하면 여기서 실패 — 소리 표에 줄을 더하라는 알림). ③ 56 가운데 결투 35열쇠가 `key_of` · 예약 · 장면 순간의 어느 길로든 나올 수 있다(표의 출처 칸으로 셈). ④ 데이터 검사: `data/opponents/*.tres`가 가리키는 모든 공격(뿌리 · 패턴의 걸음 · 단 · 버릇의 반응 — 하위 자원마다)과 `data/attacks/*.tres`에서 예비 동작 표지(`shove` · `meet_after > 0` · `dive` · `needs_raised_guard`)가 공격 하나에 둘 이상 켜져 있지 않다 — 부록 A가 처음 맞는 줄을 고르니, 둘이 함께 켜지면 정답이 반대인 소리가 조용히 난다. 어긴 자원의 경로 · 표지를 찍고 실패 |
| T6047 | 정직함(원칙 4, 9.6절 2) — 상대 01~14마다 시드 한 판을 결투 장면 없이 코어 + `DuelSounds`(advance로) + 입력 봇으로 돌려 history를 본다. 입력은 `tests/duel_bots.gd`(`_init(core, cfg)`, 틱마다 `update()`)의 설정 하나(`A03_BOT`): `guard_fn`은 공격 순번 `index % 3`이 0 → `&"parry"`, 1 → `&"hold"`, 2 → `&"none"`, `counter_fn` · `whiff_fn`은 받아칠 때마다 찌르기 가운데 중단과 왼 베기 중단을 번갈아, `finisher` 찌르기 가운데 중단, `max_counters` −1(나머지 키 없음). 파일 있는 길로 걸리게 결투 35열쇠 모두에 무음 흉내(`stream_overrides`)를 건다. 틱마다 차례는 `core.advance` → `sounds.advance_to(core.time)` → `bot.update()`. **최소 건수(14판 합계, 0이면 실패 — 비어 있는 통과를 막음)**: `duel_block` 또는 `duel_parry` ≥ 1, `duel_block_closed` ≥ 1, `duel_swing_thrust` ≥ 1, `duel_swing_cut` ≥ 1, `duel_opp_swing` ≥ 1, 칸 `opp_swing`의 끊김(`stop` 줄) ≥ 1, 칸 `my_swing`의 끊김 ≥ 1. 건수는 줄마다 찍는다. 어느 줄이 0이면 단언을 낮추지 않고 `A03_BOT`의 설정을 고쳐 실행 줄에 적는다. 그 위에서: 열림의 소리(`duel_block` · `duel_parry` · `duel_dodge_open`)는 `recovery > 0`인 판정에만, 안 열린 판정(`closed` · `braced` · `bitten` · 패턴 가운데 막기)에는 0. H1 열쇠의 높이는 모두 1.0. `duel_opp_swing`이 난 코어 시각 = 6049의 식(오차 한 tick)이고 같은 예비 동작의 `TELL_START` 뒤 · `STRIKE` 앞. 맞받아 끊긴 예비 동작 뒤에는 그 타격의 `duel_opp_swing`이 없다(`meet_after`를 가진 공격이 있는 상대의 판에서 하나 이상 — 없으면 손으로 지은 사건 줄로). 내 휘두름은 `judge_time − min(0.12, 0.45w)`에 나고 그 `ATTACK`에서 칸이 멈춤. 판정 기록(`record.events`)이 `DuelSounds`를 붙이지 않은 같은 시드 · 같은 `A03_BOT`의 판과 글자까지 같다. (칼을 쳐냄의 때는 장면이 필요해 C2의 `disarm_tests` ⑥ (나)가 본다 — 6051) |
| T6048 | 결투 밖(장면을 열어 history): 카운터 — 손님이 섬 · 맡는다 · 돌려보낸다 · 흥정 둘(버튼 소리와 겹치지 않음 — `ui_button`이 같은 누름에 없음), 정산 — 띠 셋(전액 / 일부 / 없음)마다 짧은 곡 이름과 6052의 차례 · 간격, 별 넘김이 평판 줄을 갈음, 폐점 — 장의 쪽 + `sting_chapter`, 장부 줄 셋까지 · 나간 돈, 사기 · 새 물건 · 다음 날, 설정 탭 · 도움말 쪽 → `ui_page`, 판이 열림 · 닫힘 |
| T6049 | `assets/audio/sfx/*.import`가 6056의 값(파일 0개면 통과하고 "0개" 줄을 찍음) |

## 확인

- 한 줄(커밋마다 그 트리에서): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn <세션 이름> -Budget 450` — `PARTIAL`이면 같은 명령을 다시. C4 뒤 마지막 트리는 `-Full`.
- 기대 요약(C4 뒤 `-Full`): `CHECK: OK`. 빠른 층 = V0 − 1(T217) + 9(T6041~T6049), 통계 층 9 그대로. 이벤트 골든 · storygold · storygold100 · 상대 · 패턴 · 카운터 걸음 SAME, UI는 `settings` · `pause-settings` 두 장만 다름(둘 다 소리 탭을 여는 장 — C1에서 판정 받은 그 둘).
- 판정 파일 diff 0: `git diff --stat f1125ea -- scripts/duel/duel_core.gd scripts/duel/duel_record.gd scripts/ai scripts/commission/*_condition.gd` 빈 출력.
- 창 확인(playtester)은 이 계획에 두지 않는다 — 파일이 0개라 창에서 보일 새것은 설정 탭뿐이고 그것은 장 판정으로 본다. 소리의 때와 세기는 A02의 파일이 들어온 뒤 사용자가 귀로(바이블 12절 7).

## 다른 갈래에 알릴 파일

합칠 때(Q1) 이 표를 HANDOFF의 규칙 · 스토리 갈래 알림 줄로 옮긴다. **판정 코드는 0줄**: `duel_core.gd` · `duel_record.gd` · `scripts/ai/` · `scripts/commission/*_condition.gd`는 고치지 않고, 사건 신호도 더하지 않는다(6040).

| 파일 | 바뀜 | 겹칠 갈래 |
|---|---|---|
| `project.godot` | `[autoload]`에 한 줄(`Sound`, `Settings` 앞) | 모두(Full) |
| `scripts/duel/duel_scene.gd` | `_beeper` → `_sounds` 다섯 자리, `start_duel` 두 줄, `END` 한 줄, `_show_end_moment`의 소리 한 줄을 가름 앞으로 | 규칙(R06) |
| `scenes/duel/duel.tscn` | `Beeper` 노드 → `Sounds` | 규칙 |
| `scripts/commission/counter.gd` · `commission_select.gd` · `scripts/economy/settlement.gd` · `closing.gd` · `scripts/title.gd` | `_ready` 한 줄 + 순간마다 한두 줄 | 스토리(카운터 · 폐점을 자주 고침) |
| `scripts/day_ui.gd` | `add_button` 두세 줄 | 스토리 · 규칙 |
| `scripts/settings.gd` · `scripts/ui/settings_screen.gd` · `pause_menu.gd` · `help_screen.gd` · `scripts/duel/result_panel.gd` | 소리 탭 다시 짓기, 열림 · 닫힘 한 줄씩 | 드묾 |
| `tests/run_tests.gd` · `tests/impact.psd1` | `TEST_FILES` · `TestChunks` · `Ignore` 줄 | 모두(Full) |
| `tests/hit_feel_tests.gd` · `disarm_tests.gd` · `part_counter_shots.gd` · `settings_tests.gd` · `controls_tests.gd` · `pause_tests.gd` · `display_tests.gd` | 옛 소리 줄을 빼거나 새 API로 | 규칙(hit_feel · disarm) |
| 지운 파일 | `scripts/duel/beeper.gd` · `sound_bank.gd` · `sound_synth.gd`, `tests/sound_tests.gd` · `sound_dump.gd` · `run_sound_dump.ps1`, `assets/audio/elevenlabs/` | 다른 갈래가 `Beeper`를 새로 부르면 합칠 때 깨진다 — 알림 줄에 "소리는 `Sound.play(<10.1의 열쇠>)`" |
| `docs/rules/duel.md` · `art-and-folders.md` · `day-and-reputation.md` · `workflow.md` · `assets/MANIFEST.md` · `docs/BACKLOG.md` | 옛 소리 줄 | 모두(문서) |

## 위험

- **다른 갈래가 `DuelRecord`에 새 사건이나 결과 칸을 더함**(R06): T6046 ②가 새 종류를 잡는다. 새 결과 칸(예: 새 "안 열림"의 까닭)은 못 잡는다 — 합칠 때 R06의 바뀐 `DuelRecord` 주석을 부록 A와 맞대는 줄을 HANDOFF 알림에 둔다. T6047의 "열림 소리는 `recovery > 0`에만"이 새 안-열림 길의 대부분을 잡는다.
- **자동 로드 순서**: `Sound`가 `Settings` 뒤에 서면 시작 음량이 없는 버스에 걸린다 — `apply_audio`가 `ensure_buses()`를 먼저 부르니 순서가 틀려도 버스는 선다(이중 안전). T6044가 `Settings`만 만든 경우를 본다.
- **파일이 없는 동안 소리의 때를 귀로 확인할 수 없다**: 때는 T6047(코어 시각) · T6048(차례)로만 본다. A02의 첫 파일이 들어오면 사용자가 결투 한 판을 듣고 어긋나면 A03b(작은 고침)로.
- **클래스 캐시**: C4가 `class_name` 셋을 지운다 — 가져오기 전 실행에서 옛 이름이 남아 보일 수 있다. check.ps1의 가져오기 뒤에 Grep 0을 확인한다.

## 사용자 결정 필요

- Q1(머리의 "사용자 질문") — 공용에 합치는 때.
- 임시로 정한 것 중 사용자의 귀 · 손이 바꿀 수 있는 것(지금 묻지 않고 A02 뒤에 듣고 고친다): 숙임의 깊이(−6 · −4 dB), 교차 1.0초 · 끝 잦아듦 2.0초, 정산 · 폐점의 소리 차례(6052), 음량 칸 넷의 묶음(환경음을 음악 칸에 둠 — 칸 다섯을 원하면 6046 한 줄), 옛 음량 값을 버림(6047).

## 부록 A — 결투 사건 → 열쇠 (6048 · 6049 · 6050 · 6051)

위에서 처음 맞는 줄을 쓴다. "—"는 소리 없음(10.2절 또는 다른 줄이 그 뜻을 낸다).

| 사건 · 순간 | 조건 | 열쇠 | 칸 |
|---|---|---|---|
| `TELL_START` | 뿌리 `shove` | `duel_tell_shove` | H1 |
| 〃 | 뿌리 `meet_after > 0` | `duel_tell_charge` | H1 |
| 〃 | 뿌리 `dive` | `duel_tell_dive` | H1 |
| 〃 | 뿌리 `needs_raised_guard`(큰 공격 "!!") | `duel_tell_heavy` | H1 |
| 〃 | 그 밖(버릇의 반응도 같은 규칙 — 새 표지 0) | `duel_tell` | H1 |
| `TELL_START` · `PATTERN_STEP` | 헛손질 걸음이 아님 → 6049의 때에 예약 | `duel_opp_swing`(칸 `opp_swing`) | H3 |
| `PATTERN_STEP` | (예비 동작음은 패턴의 처음에만) | — | |
| `FEINT` | `bitten` | `duel_bitten` | H2 |
| 〃 | 그 밖 | `duel_feint` | H1 |
| `STRIKE` | `shove`(밀치기가 밀어냄 — 뒤따르는 `SHOVE`가 낸다) | — | |
| 〃 | 결과 BLOCKED · PARRIED이고 `closed` · `braced` · `bitten` 중 하나 | `duel_block_closed` | H2 |
| 〃 | 결과 BLOCKED · PARRIED이고 `recovery ≤ 0` · `next_strike < 0`(실행 줄 6060 — 회수 0인 공격은 막혀도 빈틈이 없다) | `duel_block_closed` | H2 |
| 〃 | PARRIED, `next_strike ≥ 0` | `duel_parry_chain` | H2 |
| 〃 | PARRIED | `duel_parry` | H2 |
| 〃 | BLOCKED, `next_strike ≥ 0`(6048) | `duel_block_closed` | H2 |
| 〃 | BLOCKED(휩쓸기 · 뛰어들기의 끝 포함) | `duel_block` | H2 |
| 〃 | 순간 `DIVE_WHIFF` | `duel_dodge_open` | H2 |
| 〃 | WHIFF(그 밖) | — | |
| 〃 | GRAZE / HIT | `duel_graze_taken` / `duel_hit_taken` | H2 |
| 〃 | (어느 줄이든) 칸 `opp_swing`을 끊음 | | |
| `ATTACK_START` | `lunge` | `duel_lunge` | H3 |
| 〃 | 그 밖 → `duel_press` + 6050의 때에 휘두름 예약 | `duel_press` · `duel_swing_thrust` / `duel_swing_cut`(칸 `my_swing`) | H3 |
| `ATTACK` | 대련 조건이 있고 HIT(`forbidden`) | `duel_hit_forbidden` | H2 |
| 〃 | `spiked` | `duel_spike` | H2 |
| 〃 | `meet == &"hit"` | `duel_meet` | H2 |
| 〃 | HIT / GRAZE | `duel_hit_dealt` / `duel_graze_dealt` | H2 |
| 〃 | WHIFF, 또는 BLOCKED이고 `dodged` | `duel_whiff` | H2 |
| 〃 | BLOCKED(섣부른 공격 · 이른 맞받음 포함) | `duel_my_blocked` | H2 |
| 〃 | (어느 줄이든) 칸 `my_swing`을 끊음 | | |
| `SHOVE` | 엉킴 · 밀치기 둘 다, 칸 `my_swing`을 끊음 | `duel_pushed_back` | H2 |
| `DISTANCE` | `by == "withdraw"` | `duel_withdraw` | H1 |
| 〃 | 그 밖 | — | |
| `STAGGER_START` | (대련의 무너뜨림 포함) | `duel_stagger` | H2 |
| `STAGGER_END` | | `duel_recover` | H2 |
| `GUARD_START` | `fresh` | `duel_guard_up` | H3 |
| `GUARD_START`(그 밖) · `GUARD_END` | | — | |
| `STEP_START` | | `duel_step` | H3 |
| `END` | `reason == TIME_UP` | `duel_time_up` | H2 |
| 〃 | 그 밖(유효타 · 무너뜨림의 소리가 이미 남) → `fade_music(2.0)`은 모든 `END` | — | |
| 장면 `start_duel` | | `duel_begin` | H3 |
| 장면 `_show_end_moment` | 조건의 끝 이름이 `DISARM` | `duel_disarm` | H2 |

결투 35열쇠가 모두 위에 있다(H1 7 · H2 20 · H3 8).

## 부록 B — 결투 밖 순간 → 열쇠 (6052 · 6053)

| 자리(파일 · 함수) | 순간 | 열쇠 |
|---|---|---|
| `counter.gd` `_build` | 손님이 섬(짝 손님은 한 번) | `counter_enter` |
| `counter.gd` `_accept` · `_decline` | 맡는다(짝은 편을 듦) / 돌려보낸다 — 버튼 메타 `&""` | `counter_accept` / `counter_refuse` |
| `counter.gd` `_on_haggle` | 흥정의 결과(402행 자리) — 버튼 메타 `&""` | `counter_haggle_agreed` / `_refused` |
| `settlement.gd` `_ready` | 0초 띠: `full_pay` → `sting_settle_full`, 아니고 `total > 0` → `_part`, 아니면 `_none` | 짧은 곡 |
| 〃 | 0.4초 `total > 0` | `settle_coin` |
| 〃 | 0.9초 `stars(after) ≠ stars(before)`(`ReputationRules.stars`) → 오름 / 내림, 아니고 평판이 바뀌면 | `settle_star_up/down` · `settle_rep_up/down` |
| 〃 | 1.4초 부상 줄(`injured`) | `settle_injury` |
| `closing.gd` `_ready` | 장이 열리거나 끝남(85~87행 자리) | `closing_chapter_page` + `sting_chapter` |
| 〃 | 장부: 임대료 > 0 · 치료비 > 0 · 손익 줄마다(셋까지, 장이 있으면 0.6초부터 아니면 0초부터 0.3초 간격) | `closing_ledger_line` |
| 〃 | 그 뒤 임대료 + 치료비 > 0 | `closing_coin_out` |
| `closing.gd` `_buy` | 물건을 삼 — 버튼 메타 `&""` | `shop_buy` |
| `closing.gd` 가게 쪽을 열 때(`show_page`) | `NEW_ITEM_TAIL`이 붙은 물건이 하나라도 — 그 방문에 한 번 | `shop_new_item` |
| `closing.gd` `_next_day` | 다음 날로 — 버튼 메타 `&""` | `closing_next_day` |
| `day_ui.gd` `add_button` | 버튼을 누름(메타가 없을 때) | `ui_button` |
| `result_panel.gd` · `pause_menu.gd` · `settings_screen.gd` · `help_screen.gd` | 판이 열림 / 닫힘 | `ui_panel_open` / `ui_panel_close` |
| 설정 탭 · 도움말 쪽 탭 · 연습 목록의 쪽 | 버튼 메타 `ui_page` | `ui_page` |
| 장면 `_ready` | 6045 표 | 반복 곡 · 환경음 |

`sting_act`(막의 순간)는 A05가 그 화면 순간과 함께 건다.
