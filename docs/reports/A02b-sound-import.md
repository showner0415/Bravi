# 보고서 A02b — 소리 파일 넣기: 손질 도구 · 94개 파일 · 가져오기 · 듣기 판 (2026-12-10)

계획 `docs/plans/A02b-sound-import.md` v2 · 결정 6184~6199 · 가지 `sound-A02b`(A05 끝 `d87ce04` 위, 작업 트리 `C:\godot\bravi-sound`). 검토 2회: 계획 v1에 design APPROVE · tech REVISE(T1 · T2) → v2 APPROVE.

## 1. 한 일

- **손질 도구** `tools/sound/build_audio.ps1` · `audio_table.txt`(94줄) · `measured.txt`: 효과음 · 음절은 도구 안의 C# 도우미가 손질해 WAV를 직접 쓰고(앞 무음 3 ms · 자연스러운 끝 · 9.4의 길이 상한 · 봉우리 맞춤), 곡 · 환경음은 ffmpeg 9.1(libvorbis q6, bitexact)로 이음을 지어 OGG로 쓴다. `.import` 틀(WAV 압축 없음 · 반복 끔, OGG 반복 켬 · 끔)도 도구가 적는다(결정 6185~6187 · 6193 · 6195).
- **소리 파일 94개**(`assets/audio/`, 14.7 MB): 효과음 73(열쇠 56 + 변주 17) · 음절 8 · 반복 곡 4 · 짧은 곡 5 · 환경음 4. `mus_title`과 `mus_counter`는 같은 곡 두 줄(6188). `assets/MANIFEST.md`에 94줄(상태 `generated`).
- **새 소리 만들기**(C3): 메인이 ElevenLabs로 63장(결투 38 · 결투 밖 25)을 만들어 후보 없던 열쇠 · 변주 · 음절을 채웠다. 도구 `_도구\gen_round5.ps1` · `round5.txt` · `build_board5.js` · `board5_template.html`, 기록 `gen5.tsv`, 원본 `C:\godot\bravi-sound-samples\A02b\`(저장소 밖). 듣기 판 `듣기판-5차.html`을 띄웠다(① 고를 일곱 열쇠 · ② 이음 조각 여덟 · ③ 새 파일 전부).
- **테스트** `tests/sound_file_tests.gd` T6160~T6164(표의 이름 덮음 · 손질 값 · 가져오기 설정 · MANIFEST 줄 하나씩). `tests/impact.psd1`에 규칙 `hand-audio-files`와 `FullFast`에서 `assets/audio/*` 뺌(6194).
- **종료 고침**(6196): `tests/quiet_exit.gd`(새) · `tests/run_tests.gd` 끝 · 찍기 스크립트 열 — 재생 중인 재생기가 스트림을 쥔 채 끝나 나던 "resources still in use at exit"를 없앴다. 공용 테스트 스크립트를 건드렸다(아래 5절).
- 커밋: 계획 v2 `cd03f0f` · C1 `319e9f5` · C2 `6a04421` · C3 `9d5e16f` · C4(이 문서). `scripts/` · 데이터 · 판정 · 채점 · 일정은 한 줄도 바뀌지 않았다.

## 2. 확인한 것 / 못 한 것

- C1: check OK(트리 `366e194`, 전부 돎).
- C2: 39개를 지어 -Full OK(트리 `c5d6a9d`). 두 번 지어 해시 견줌 0줄. 첫 `.import`의 글자가 T6049 · T6106의 상수와 같았고(`compress/mode=0` · `edit/loop_mode=1`, OGG `loop` · `loop_offset`) 틀의 `[params]`도 가져온 뒤에 살았다.
- C3: 94개 모두 `in`, `ALL_IN` 참, 94개 두 번 지어 해시 0줄(C2의 39개는 그대로), check OK(트리 `2911217`). 생성 63장 가운데 기계 조건(너무 짧음 · 거의 무음 · 잘린 듯)에 걸려 다시 만든 것 0, 실패 0.
- C4: `check.ps1 -Full` OK(커밋 6da59d9, 트리 a931184 — 빠른 365 · 통계 9 · 스모크 · 걷기 골든 · 찍기 · UI 152가 바탕과 같음)
- 크레딧: 앞 27,502 → 뒤 27,820 / 131,000(이번 라운드 318 — 효과음 한 장이 약 5. 계획의 어림 6,300~12,600보다 훨씬 적었다).
- **못 한 것**: 소리를 듣지 못했다(메인은 소리를 판정하지 않는다) — 귀는 모두 사용자다. 게임 창에서 실제로 나는지도 playtester를 부르지 않았으니 사용자가 `play.ps1`로 듣는다.

## 3. 계획과 다르게 한 것

- 계획 C2 1은 "두 파일만 지어 -Full, 그 뒤 37개"였는데, 두 파일로 도구 · `.import`를 확인한 뒤 39개를 다 지은 트리에서 -Full을 한 번 돌렸다(6198 — 더 넓은 트리 한 번이 싸고 세다).
- 계획에 없던 종료 오류(6196): 진짜 소리 파일이 처음 실리자 테스트 스크립트 종료에서 `ERROR: N resources still in use at exit`가 났다(테스트 본체는 통과 — 조각 A 4개 · 조각 B 1개 · counter 걸음 4개). `tests/run_tests.gd` 끝에 재생기 멈춤 · stream 비움 · `Sound._exit_tree` 호출, `QUIT_DELAY_MSEC` 300 → 1000, 새 `tests/quiet_exit.gd`(`hush` · `finish`)를 찍기 · 스모크 열 스크립트가 쓴다. `scripts/` 0줄.
- check가 가져오기를 돌린 뒤 새 `.uid` · `.import`가 생겨 트리 해시가 바뀌어 첫 조각의 캐시를 두 번 버렸다(6197). 새 `.gd` · 소리 파일을 넣은 뒤에는 `-Base HEAD -Head HEAD -Tests <파일 하나>`로 가져오기만 먼저 돌린다(`docs/rules/workflow.md`).
- 길이 상한에 걸려 잘린 효과음이 있다(원본은 더 길다): `duel_parry` · `duel_stagger` 1000 ms, `counter_accept` · `settle_coin` · `settle_rep_up` · `settle_rep_down` · `settle_star_up` · `settle_star_down` · `counter_enter` 600 ms, `closing_chapter_page` 800 ms. 계획의 위험(UI 상한 0.6초가 여러 소리를 담은 열쇠를 자름)이 실제로 났다.

## 4. 사용자가 정할 것

기본안으로 문서까지 갔다. 답이 오면 표의 `src` 한 칸 · MANIFEST 한 줄을 바꿔 `-Only`로 다시 짓는다(C3b).

1. **판 ① 일곱 열쇠**: 기본안 `duel_disarm` C · `duel_bitten` A · `duel_whiff` A · `duel_recover` B · `duel_pushed_back` A · `duel_time_up` A · `counter_enter` C(카운터에 기대는 삐걱). `duel_disarm` B면 떨어지는 소리의 때(6051)를 A07이 맞춘다.
2. **판 ② 이음**: 반복 곡 셋 · 환경음 넷의 끝 → 처음이 들리는가. 들리면 그 곡의 자를 초를 받는다.
3. **막기 둘**: 0.55초 간격으로 막기와 패리를 번갈아 할 때 `duel_block`과 `duel_block_closed`가 꼬리가 겹쳐도 갈려 들리는가. 거슬리면 그 둘의 `len_ms`만 줄인다.
4. **잘린 꼬리**: 위 3절의 열 개가 게임에서 짧게 들리는가. 그러면 상한(9.4)이나 `len_ms`를 고친다.
5. **게임에서 듣고 `final`로 올릴지**(열쇠별로 "다시 만들어 달라"는 다음 판 — 크레딧). 답이 없으면 MANIFEST는 `generated`.
6. **환경음을 넣을지 · F8 시험 키를 걷을지**(전부터 열림 — 파일은 넣었고 F8은 그대로).
7. **사운드 갈래(A01~A05 · A02b)를 공용 가지에 합칠 때**(사용자 답: A02의 파일이 들어온 뒤 함께 — 이제 그 조건이 찼다).
8. 그 밖에 전부터 남은 것: A04 Q1(음절 길이 띠 60~105 ms) · Q5(ElevenLabs의 상업 이용 조건).

## 5. 다음 제안

- **A07**: M1-D를 결투의 앞뒤에(6173) · 예외 결투의 곡 칸 M3-B · D(6169 · 6174), `duel_disarm` B의 때. 번호가 바뀌니 `/clear` 뒤.
- 합칠 때 겹칠 파일: `tests/impact.psd1` · `tests/run_tests.gd` · 공용 찍기 · 스모크 스크립트 열(`part_counter_shots` · `day_smoke` · `ui_shots` · `opponent_shots` · `pattern_shots` · `stage_shots` · `client_shots` · `hand_shots` · `feel_shots` · `boar_rig_shots` — `QuietExit.finish`로 끝내게 고쳤다), `assets/MANIFEST.md`, `docs/rules/workflow.md`, 문서 여섯. 새 찍기 · 종료 스크립트는 `QuietExit.finish`로 끝낸다.
