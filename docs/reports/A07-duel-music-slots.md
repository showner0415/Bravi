# 보고서 A07 — 결투의 곡 자리: M1-D를 결투의 앞뒤에 · 예외 결투의 곡 칸(M3-B · M3-D) (2026-12-10)

계획 `docs/plans/A07-duel-music-slots.md` v1 · 결정 6200~6211 · 실행 줄 6215~6218 · 가지 `sound-A07`(A02b 끝 `0d0dd66` 위, 작업 트리 `C:\godot\bravi-sound`). 검토 1회: 계획 v1에 design APPROVE · tech APPROVE(비차단 둘 — 아래 3절). 최종 판정: 계획의 C1~C4를 끝냈다. C5(`duel_disarm` B의 때)는 조건이 차지 않아 하지 않았다. 공용에는 합치지 않았다.

## 1. 한 일

- **결투의 곡 자리**(C2): 결투 화면이 열리면 `mus_duel_frame`(M1-D)이 서고, 처음으로 멀리를 벗어나는 순간(상대가 다가오든 내가 걸어 나가든) 0.8초에 그 판의 결투 곡으로 넘어가 판이 끝날 때까지 바뀌지 않는다. 판이 끝나면(END) 2.0초에 M1-D로 돌아가 결과 패널 동안 울린다(처음부터 — 6204). 정산에 들어서면 지금처럼 잦아든다. 하루 · 연습 · 자유 결투 모두 같다(6202~6208).
- **의뢰의 곡 칸**(C2 · C3): `Commission.duel_music`(빈 칸 = 평소 곡 `mus_duel` M3-C). 예외 결투 열여섯 파일에 한 줄씩 — B `mus_duel_grave` 다섯(`story/sheath_adele` · `hearing_anselmo` · `scar_nino` · `edict_anselmo`, `variants/sister_sword`), D `mus_duel_sly` 열하나(`throw_match`, `variants/throw_bet` · `after_baker` · `throw_match_s1_kept` · `throw_match_s1_failed` · `clara_mask` · `clara_mask_s1_kept` · `clara_mask_s1_failed`, `chains/carnival_1` · `_2` · `_3`). `ledger_serafina`는 비웠다(6201 · 6209). 연습에서 같은 의뢰를 고르면 같은 곡이다.
- **곡 파일 셋**(C1): `assets/audio/music/mus_duel_frame.ogg`(M1-D) · `mus_duel_grave.ogg`(M3-B) · `mus_duel_sly.ogg`(M3-D) — A02b의 반복 곡과 같은 손질(6210). 소리 파일 94 → 97, `assets/MANIFEST.md`에 세 줄(상태 `generated`). 새로 만든 소리 0(크레딧 0 — 이미 받은 원본).
- **테스트** `tests/audio_tests.gd` T6170(장면 안의 곡 바꾸기 · 칸 읽기) · T6171(결투의 곡 때) · T6172(맞붙음과 읽기의 시간 — 봇 14판) · T6173(의뢰의 곡 칸 — 열여섯을 글자 그대로). 바뀐 단언은 T6043 [1]의 결투 두 줄(장면 곡 `mus_duel` → `mus_duel_frame`)과 T6045 [1]의 곡 수(4 → 7)뿐이다.
- **듣기 판** `C:\godot\bravi-sound-samples\듣기판-7차.html`(저장소 밖) — ① 이음 셋(`A07\seams`) ② 손질본 셋 ③ 게임에서 듣는 길.
- 커밋: 계획 `f69d9ab` · C1 `46a86e4` · C2 `82a7fdc` · C3 `3bb6e0a` · C4(이 문서). 판정 · 채점 · 일정은 한 줄도 바뀌지 않았다.

변경한 파일:

- 코드: `scripts/sound.gd`(`set_music` · `_enter_layer`의 `sec` 인자 · 장면 표의 결투 줄), `scripts/sound_keys.gd`(`MUSIC_LOOPS` 일곱 · `DUEL_MUSIC_DEFAULT` · `DUEL_FRAME_MUSIC` · `DUEL_MUSIC_CHOICES` · `duel_music_of`), `scripts/duel/duel_sounds.gd`(`ENGAGE_FADE_SEC` · `begin`의 곡 인자 · `engages` · 맞붙음 · 끝), `scripts/duel/duel_scene.gd`(한 줄), `scripts/commission/commission.gd`(칸 하나).
- 데이터: `data/commissions/` 아래 열여섯 `.tres`(한 줄씩).
- 소리 · 도구: `assets/audio/music/mus_duel_frame.ogg` · `mus_duel_grave.ogg` · `mus_duel_sly.ogg`(+ `.import` 셋), `tools/sound/audio_table.txt` · `measured.txt`(세 줄씩), `assets/MANIFEST.md`(세 줄).
- 테스트: `tests/audio_tests.gd`.
- 문서: `docs/style/SOUND_BIBLE.md`(2절 표 한 줄 · 4.2 표의 결투 줄 넷 · 결과 패널 줄 · 4.3절 2 · 13절), `docs/rules/commissions.md`(`duel_music` 줄), `docs/DECISIONS.md`(6200~6211 · 6215~6218), `docs/BACKLOG.md`(A02b-2 · A07-1~5), `docs/HANDOFF_BOARDS.md`(판 A07), `docs/PROGRESS.md`, `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`, 이 보고서, 계획 `docs/plans/A07-duel-music-slots.md`.

## 2. 확인한 것 / 못 한 것

- C1: 표 세 줄로 `BUILT 3 FAIL 0`, 두 번 지어 해시 견줌 0줄. 잰 값 — `mus_duel_frame` 96.31초 · 봉우리 −7.62 dBTP · −23 LUFS(gain −6.90 dB, 원본의 0.72~100.03초를 씀), `mus_duel_grave` 146.95초 · −11.29 dBTP · −23 LUFS(gain −10.10 dB), `mus_duel_sly` 147.00초 · −10.45 dBTP · −23 LUFS(gain −9.40 dB). 셋 모두 계획의 띠(−23 ± 1 LUFS · 봉우리 ≤ −1 dBTP · 길이 ≤ 180초) 안. check OK(트리 `d641079` — 빠른 365 · 스모크 · 걷기 골든 · 찍기 · UI 152가 바탕과 같음).
- C2: check OK(트리 `f96d149` — 빠른 368 · 통계 9 · 스모크 · 걷기 골든 · 찍기 · UI 152가 바탕과 같음). T6172 INFO: 14판의 맞붙은 시각 평균 1.50초 · 첫 예비 동작까지의 최소 간격 1.08초(0.8초 넘김보다 0.28초 여유 — M1-D가 첫 예비 동작 앞에 다 빠진다).
- C3: check OK(트리 `64dc28d` — 테스트 네 조각 · storygold · storygold100 · UI 의뢰 장 셋이 바탕과 같음). T6173 INFO "B 5 · D 11 · 빈 칸 84".
- C4: `-Full` 결과: OK(커밋 `55d7935`, 트리 9436433 — 빠른 층 369(76 + 86 + 85 + 122) · 통계 9 · 스모크 · 카운터 찍기 23 · 걷기 골든 42 · 100 · 상대 찍기 57 · 패턴 찍기 125 · UI 152, 실패 0). 바탕과의 견줌은 커밋마다의 확인(C1~C3)이 "같음"으로 냈다.
- **못 한 것**: 창에서 · 귀로 확인한 것은 없다. playtester를 부르지 않았고 메인은 소리를 판정하지 않는다 — 넘김이 실제로 어떻게 들리는가(0.8초 · 2.0초, 앞 곡이 끊겨 들리는가, 세 곡의 이음, M3-B · M3-D가 읽기를 흔드는가)는 모두 사용자의 귀다.

## 3. 계획과 다르게 한 것

- **검토의 비차단 둘**(6215): (design) 판 7차 ③에 "가만히 기다릴 때" · "바로 W로 걸어 나갈 때" 두 줄을 넣었다. (tech) 계획 위험 절 "교차가 겹침"의 "끊김 없이"는 사실과 달랐다 — `_enter_layer`가 새 곡을 `1 - layer.last` 재생기에 걸며 그 세기를 0으로 되돌려, 잦아들던 소리가 그 자리에서 끊긴다(판 시작 직후 걸어 나가면 남은 카운터 곡이, 맞붙은 지 0.8초 안에 END가 와도). 계획의 위험 절을 바로잡았고 코드는 고치지 않았다 — 판정 · 테스트에 닿지 않고 귀로만 들리는 것이라 판 7차에 묻는다(아래 4절 6).
- **C1의 표 줄**(6216): 메인이 표에 세 줄을 awk · sed로 넣다 역슬래시가 빠져(`M1M1-D.mp3`) 첫 짓기가 `source missing`으로 실패했다(파일은 생기지 않았다). Edit로 바로잡아 다시 지었다.
- **C2의 테스트**(6217): `_play_game`의 틱 사전 `"cue"` 칸은 인자가 비어도 모은다(계획은 "빈 인자면 한 줄도 다르지 않게" — 기존 단언은 0줄 바뀜). 도우미 `_duel_music_sound()`를 더했다. 첫 확인에서 T6171 [4]가 실패했는데 테스트가 "앞 재생기" 번호를 END 뒤에 잡은 순서 실수였다(코드는 맞음) — 메인이 두 줄의 차례를 바꿔 통과.
- **C5는 하지 않았다**(6218): 판 A02b-①의 답이 없다(`duel_disarm`은 기본안 C 그대로 — 때가 걸리지 않는다).

## 4. 사용자가 정할 것

기본안으로 문서까지 갔다. 답이 오면 덧계획 A07b(코드 몇 줄) · C5 · 값 고침으로 바꾼다. 물음은 `docs/HANDOFF_BOARDS.md` 판 A07, 듣는 길은 `듣기판-7차.html`과 `C:\godot\bravi-sound\play.ps1` → 연습 → 의뢰 목록에서 평소 의뢰(첫 피) · `throw_match`(M3-D) · `sheath_adele`(M3-B) · R(다시 하기).

1. **예외 판(B · D)의 앞뒤도 M1-D인가** — 기본안 예(6207). 아니면 그 판은 앞뒤도 제 곡(BACKLOG A07-3).
2. **칼을 들기 전이 1.5초 안팎** — M1-D는 결투 앞에서 한두 초, 들리는 것은 주로 결과 패널이다. 기본안 그대로. 더 듣고 싶으면 결투 앞에 "칼을 드는" 틈을 두는 일인데 판의 흐름이 바뀌어 규칙 갈래의 몫이다(BACKLOG A07-2).
3. **결과 패널의 M1-D를 처음부터(기본안) 또는 앞에서 멈춘 자리부터**(BACKLOG A07-5).
4. **넘김 초** 맞붙음 0.8초 · 끝 2.0초 — 귀로 듣고 값만(0.8은 상대의 대기 0.9를 넘기지 못한다 — T6172, BACKLOG A07-1).
5. **이음 셋 · `final`**: 세 곡의 끝 → 처음이 들리는가, 게임에서 듣고 `final`로 올릴지, M3-B · M3-D가 읽기를 흔드는지(박이 있으면 바이블 4.3절 1과 부딪힌다).
6. **앞 곡이 끊겨 들리는가**: 판이 시작되고 가만히 기다릴 때와 바로 W로 걸어 나갈 때. 거슬리면 `set_music`이 앞 교차가 끝날 때까지 넘김을 미루는 덧계획(BACKLOG A07-4).
7. **사운드 갈래를 공용 가지에 합칠지**(A01 · A03 · A06 · A04 · A05 · A02b · A07을 함께) — 메인이 대신 고르지 않는다.
8. 그 밖에 전부터 남은 것: 판 A02b ①~⑦(일곱 열쇠 · 이음 · 막기 둘 · 잘린 꼬리 · `final` · 환경음과 F8 · 합치기), A04 Q1(음절 길이 띠 60~105 ms) · Q5(ElevenLabs의 상업 이용 조건).

## 5. 다음 제안

- 사운드 갈래에 남은 번호 계획은 없다 — 판 A02b · 판 A07의 답을 기다린다. 답에 따라: **C5**(판 A02b-①이 `duel_disarm` B일 때 — 계획 A07 "C5"), **A07b**(넘김 미루기 · 예외 판의 앞뒤 곡 · 결과 패널 이어 가기), **C3b**(표의 칸을 바꿔 `-Only`로 다시 짓기 — 일곱 열쇠 · 이음의 자를 초).
- 합칠 때 겹칠 파일: A02b 보고서 5절의 것 + `scripts/commission/commission.gd`(새 칸 하나 — 규칙 · 스토리 갈래가 칸을 더할 때 자리만 겹침), `data/commissions/`의 열여섯 파일(한 줄씩 — 스토리 갈래가 고치는 파일), `scripts/duel/duel_scene.gd`(한 줄), `scripts/sound.gd` · `scripts/sound_keys.gd` · `scripts/duel/duel_sounds.gd`, `tests/audio_tests.gd`, `tools/sound/*`, `assets/MANIFEST.md`, `docs/rules/commissions.md`(`stage` 줄 아래), `docs/DECISIONS.md`(6200~).
- 스토리 · 규칙 갈래에 알릴 것: 새 예외 판을 B · D로 하려면 그 의뢰에 `duel_music` 한 줄 + T6173 목록 한 줄. 시험 의뢰(`data/trials/`)는 칸이 비어 평소 곡이라 고칠 것 0.
