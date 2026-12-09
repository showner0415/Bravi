# 계획 A02b: 굳힌 소리 넣기 — 고른 후보와 굳힌 글자로 만든 나머지를 손질해 `assets/audio/`에

- 계획 번호: A02b (사운드 갈래 A, A02 고를 판의 뒤)
- 버전: v2 (2026-12-09) — 1회차 검토(design APPROVE, tech REVISE T1 · T2) 대응. 아래 "검토 대응 기록".
- 개발 단계: 5단계(사운드)의 파일 몫. 재생기 · 버스 · 거는 때(A03~A06)는 섰고 파일이 0개라 조용하다. 이 계획이 파일을 넣으면 코드 0줄로 들린다.
- 자리: 작업 트리 `C:\godot\bravi-sound`, 가지 `sound-A02b`, 바탕 `d87ce04`(A05 끝). 이 계획의 모든 경로는 이 작업 트리 기준이다. `C:\godot\bravi`는 읽지도 고치지도 않는다. 공용 가지에 합치는 일은 이 계획 밖이다(사용자 Q1 답 — A02의 파일이 들어온 뒤 A03~A05와 함께. 합칠지는 A02b가 끝난 뒤 메인이 사용자에게 묻는다).
- 결정 번호 6184~6199(설계 6184~6195, 실행 줄 6196부터). 새 테스트 T6160~T6164. check 세션 이름 `sound`.

## 검토 대응 기록 (v2)

- **T1** → (가)로. C1 1: 표의 줄을 처음엔 **모두 `pending`**. C2 1: 두 줄만 `in` + 그 두 파일의 MANIFEST 줄을 같은 걸음에. C2 2: 나머지 A-1 · A-3 줄을 `in`으로. C1 3 · C2 1 · C2 5의 확인 기대(`pending` 수)를 그에 맞춤.
- **T2** → 해시 견줌으로. 6195 · C2 3 · C3 2: "1차 짓기 → `Get-FileHash` 적음 → 2차 짓기 → 견줌, 다르면 0줄"(`.import` 뺌). 대체 경로도 같은 꼴(`measured.txt` 한 파일의 해시만 견줌).
- 권고(tech): ① 규칙 이름 `hand-audio-files`(6194 · C1 4 · "다른 갈래에 알릴 것") ② `-Only`는 `measured.txt` · `-ManifestOut`의 그 줄만 갈아 끼움(C1 2) ③ MANIFEST의 한글은 메인이 붙임 · "파일" 칸은 `assets/` 기준 `` `audio/...` ``(C1 2 · C2 5 · T6164) ④ `-c:a libvorbis -q:a 6` · `-fflags +bitexact -flags:a +bitexact`(6187 · 6195) ⑤ C2 1의 check는 `-Full`.
- 권고(design): C3 5와 판에 `duel_block` / `duel_block_closed` 겹침 질문 한 줄, 판 ①의 `counter_enter` A 옆 "그림에 바닥 없음"(C3 3).

## 근거

- `docs/style/SOUND_BIBLE.md`
  - 2절 표(36~53행): 굳힌 글자 E1-B · E2-C · U1-A · M1-E(`mus_title` = `mus_counter`, 6168) · M1-D(결투의 앞뒤, 6173) · M3-C(평소 `mus_duel`, B · D는 예외 결투 — A07) · E3-E(`duel_feint` · `duel_withdraw`는 A, `duel_step` 통과 — 6171 · 6181) · V1-E · M4-A · M6-B · E4-A · U2-A · A1-A(넣을지는 열림, F8 — 6182) · M5-C.
  - 4.2 큐(81~92행): 반복 곡 넷 · 짧은 곡 다섯, 92행 — M1-D는 결투 화면이 열려 칼을 들기 전과 결과 패널.
  - 7.2 봉우리 표(177~192행), 8.1 음절 묶음(200~203행 — 60~105 ms, 앞 무음 5 ms 이하, 기본안 묶음 하나 8장).
  - 9.1 형식(251~259행 — 효과음 · 음절 WAV 16비트 44.1 kHz 모노, 음악 · 짧은 곡 · 환경음 OGG 44.1 kHz 스테레오 품질 0.6~0.7), 9.2 손질(263~267행), 9.3 LUFS(273~275행 — 반복 −23 · 짧은 곡 −20 · 환경음 −30), 9.4 상한(283~291행), 9.5 폴더 · 이름 · MANIFEST(295~305행), 9.6 3 변주(317행).
  - 10.1 열쇠 56(348~420행 — 길이 · 위계), 10.3 설명문(447~619행 — 공통 꼬리, 축의 글자를 따름, `counter_enter`는 바닥이 그림에 보일 때만 618행).
- 결정 6160~6183(`docs/DECISIONS.md` 4243~4266행): 메인이 CLI로 만듦, 효과음 `eleven_text_to_sound_v3` · 영향 0.5 · 최소 0.5초, MP3 44.1 kHz 192만 받음, 기록 TSV는 ASCII 이름, 판은 저장소 밖(6012). 크레딧 누계 약 2.3만 / 13.1만.
- 지금 코드(바탕 `d87ce04`, 이 계획은 `scripts/`를 고치지 않는다):
  - `scripts/sound_keys.gd`: `SFX_DIR` · `MUSIC_DIR` · `AMBIENCE_DIR` · `VOICE_DIR`(8~20행), `MUSIC_LOOPS` 넷 · `STINGS` 다섯 · `AMBIENCE_PLACES` 넷(33~35행), `KEYS` 56(39~96행 — [버스, 칸, 변주]), `VOICE_BANKS` 넷 · 대체 `mid` · 묶음당 12장까지 · 높이 −4~+4반음(21~25행), 경로 함수 `sfx_path`(`_2`~`_4`) · `music_path` · `ambience_path` · `voice_path`(`<묶음>/<묶음>_NN`)(140~157행).
  - `scripts/sound.gd`: `SCENE_CUES`(45~52행 — 결투는 `mus_duel` 하나), `enter_scene`(371행), `fade_music`(391행 — 결투 END), 음악을 장면 안에서 바꾸는 함수는 없다. 묶음에 파일이 없으면 `mid`로(248행).
  - `scripts/duel/duel_sounds.gd`: `begin` → `enter_scene(&"duel", place)` + `duel_begin`(36~38행), END → `fade_music(2.0)`(163~165행). "첫 타격이 가능해진 때"를 Sound에 알리는 자리는 없다.
  - 테스트: `tests/audio_tests.gd` 3~4행 — 헤드리스 테스트는 `overrides_only`의 무음 흉내라 진짜 파일이 들어와도 결과가 같다. T6049(1155~1182행 — WAV `.import`의 `compress/mode` 0 · `edit/loop_mode` 1, "첫 파일이 들어오면 맞춘다"), `tests/murmur_tests.gd` T6106(640~660행 — 음절 `.import` 같은 검사). 새 테스트 파일은 `tests/run_tests.gd`(93행 근처 목록)와 `tests/impact.psd1` `TestChunks.D`에 넣는다.
  - `tests/impact.psd1`: `assets/audio/*`는 `FullFast`(29행), `tools/*`는 `Ignore`(8행). 판정 차례는 Full → FullFast → (역색인 + Rules …) → Ignore(3행).
- 카운터 방 그림의 프롬프트 `docs/style/prompts/034-B1a-counter-room.txt`: 벽 · 기둥 · 칼 시렁 · 카운터 앞면만, "no doors … no curtains"(14행). 바닥도 휘장도 그림에 없다 — 10.3 618행의 두 설명문이 모두 그림의 재질을 따르지 못한다.
- 손질 도구: ffmpeg 9.1(사용자 2026-12-09 winget 설치). 경로 `C:\Users\shown\AppData\Local\Microsoft\WinGet\Packages\Gyan.FFmpeg_Microsoft.Winget.Source_8wekyb3d8bbwe\ffmpeg-9.1-full_build\bin\ffmpeg.exe`(ffprobe 같은 폴더). PATH는 새 셸부터라 스크립트는 경로를 인자로 받는다.

## 목표와 범위

이 계획이 끝나면 다음이 확인된다.

1. 코드가 아는 이름 모두에 파일이 있다 — 효과음 열쇠 56, 반복 곡 넷(`mus_title` · `mus_counter` · `mus_duel` · `mus_closing`), 짧은 곡 다섯, 환경음 넷, 웅얼거림 `mid` 묶음 8장, 그리고 변주 파일 17. 게임을 켜면 처음 화면부터 폐점까지 소리가 난다.
2. 파일이 9.1(형식) · 9.2(앞 무음 · 페이드 · 봉우리) · 9.3(LUFS) · 9.4(상한 · 반복) · 9.5(폴더 · 이름 · MANIFEST)를 지키고, 그것을 새 테스트 T6160~T6164가 못 박는다.
3. 원본 MP3에서 게임 파일까지가 저장소의 표 하나와 스크립트 하나로 다시 지어진다(같은 원본이면 같은 바이트).
4. 판정 · 채점 · 일정 · 데이터와 `scripts/`는 한 줄도 바뀌지 않는다. 테스트 네 조각 · 통계 층 · 스모크 · 걷기 골든 · UI 152장이 바탕과 같다.
5. 사용자가 게임에서 듣고(MANIFEST 상태 `generated` → `final`은 그 답 뒤), 축이 없는 열쇠의 고름 · 반복 이음을 한 장의 판으로 답한다.

범위 밖: M1-D를 결투의 앞뒤에 거는 일과 M3-B · M3-D(예외 결투 곡)의 파일 · 이름 · 칸(→ A07, 6184), 환경음을 넣을지와 F8을 걷을지(사용자 결정 대기 — 파일은 넣고 F8은 그대로), 숙임 · 버스 · 음량 칸의 값(파일이 들어온 뒤 귀로 — 이 계획은 값을 바꾸지 않는다), 공용 가지에 합치기.

## 설계 결정

- **6184 넣는 범위 = 코드가 이미 아는 이름만.** `SoundKeys`의 `KEYS` · `MUSIC_LOOPS` · `STINGS` · `AMBIENCE_PLACES` · `VOICE_BANKS`에 있는 이름에만 파일을 둔다. M1-D는 코드가 필요해 A07로 넘긴다 — (1) 결투 화면의 곡이 `SCENE_CUES`의 한 칸(`mus_duel`)이고 장면 안에서 곡만 바꾸는 함수가 `Sound`에 없다, (2) "칼을 들기 전 → 맞붙음"의 때를 Sound에 알리는 자리가 `duel_sounds.gd`에 없고 그 때가 화면에서 몇 초인지부터 읽어야 한다, (3) 결과 패널에서 다시 M1-D로 돌리려면 END의 `fade_music`을 바꾼다, (4) A07이 같은 줄(결투 곡을 의뢰마다 B · D로)을 고친다. 그래서 M1-D · M3-B · M3-D는 파일 이름도 A07이 정하고 이 계획의 도구 · 표에 줄만 더해 넣는다(9.5 "한 번 정한 이름은 바꾸지 않는다" — 코드가 모르는 이름을 먼저 박지 않는다). 되돌리기 쉬움: 표에 줄 셋.
- **6185 도구의 자리.** 손질은 저장소 `tools/sound/`에 둔다 — `build_audio.ps1`(손질 · 변환 · `.import` 틀 · 재기), `audio_table.txt`(넣는 표, 탭 구분), `measured.txt`(마지막으로 지은 값). 까닭: 게임 파일이 어디서 어떻게 왔는지가 게임과 같은 커밋에 남아야 다시 지을 수 있고, 테스트(T6160 · T6163)가 표를 읽는다. 원본 MP3 · 생성 스크립트 · 생성 기록 · 듣기 판은 지금처럼 저장소 밖 `C:\godot\bravi-sound-samples\`(로그인 · 크레딧이 드는 일, 6012). 두 파일은 **ASCII만**(PS 5.1이 BOM 없는 파일을 ANSI로 읽는다 — `impact.psd1` 1행과 같은 까닭). 표의 확장자를 `.txt`로 둔 것은 Godot가 `.csv`류를 번역 가져오기로 집을 수 있어서다(`.tsv`가 그 목록에 드는지는 확인 안 함 — `.txt`는 가져오지 않는다).
- **6186 효과음 · 음절의 손질(9.2를 이렇게 읽음).** 원본을 44.1 kHz 모노로 풀고 → 원본 봉우리 P를 재고 → 앞: P−40 dB를 처음 넘는 자리 앞 3 ms만 남기고 자름 + 2 ms 페이드 인 → 뒤: 끝에서부터 P−50 dB 아래를 자름(자연스러운 끝) → 길이 상한(아래)을 넘으면 거기서 자름 → 끝 20 ms 페이드 아웃(음절 15 ms) → 봉우리를 7.2의 값(표의 `target`)으로 → PCM 16비트. **길이는 10.1의 "길이"(어림)가 아니라 자연스러운 끝에 9.4의 상한**(판정 · 손맛 1.0초, UI · 가게 0.6초, `closing_chapter_page` · `closing_next_day` 0.8초, 음절 0.105초)으로 자른다. 까닭: 고를 판에서 사용자가 들은 것이 "앞 무음만 자른" 원본 길이였고(6164), 80 ms 같은 어림으로 자르면 고른 소리의 꼬리가 바뀐다. 줄마다 `len_ms`로 더 짧게 덮을 수 있다(되돌리기 쉬움 — 표의 칸 하나). 바이블 9.2 "길이" 줄을 C4에서 이렇게 고친다.
- **6187 반복 곡 · 환경음의 이음.** MP3 원본은 앞뒤에 인코더 무음이 있고 Eleven Music 곡은 마침꼴로 끝나니, 원본 그대로 반복하면 틈이 들린다. 그래서 (1) 앞뒤를 −60 dBFS로 자르고(표의 `in_s` · `out_s`로 손으로 덮을 수 있음), (2) 꼬리 X초를 머리 X초와 등전력 교차로 겹쳐 파일의 맨 앞에 두고 가운데를 잇는다 — 파일의 끝이 원래 꼬리 바로 앞이라 끝 → 처음이 이어진다. X = 곡 3.0초 · 환경음 1.5초(표의 `xfade_ms`). 반복 점은 0초, OGG 가져오기의 반복을 켠다. 마디 경계를 기계가 찾지 못하니 이음은 사용자가 판의 "이음 듣기"(끝 4초 + 처음 4초)로 듣는다 — 들리면 그 곡의 `in_s` · `out_s`를 사용자가 준 초로 고쳐 다시 짓는다(9.4 "이음이 들리면 떨어진다"를 다시 만들기 전에 한 번 손으로). 음량은 9.3의 통합 LUFS(반복 −23 · 짧은 곡 −20 · 환경음 −30)에 맞추는 고정 이득 하나(압축 없음), 실제 봉우리가 −1 dBTP를 넘으면 이득을 줄이고 그 값을 `measured.txt`와 MANIFEST에 적는다. 짧은 곡은 반복하지 않고 자연스러운 울림을 남긴다(15초 넘으면 300 ms 페이드로 자름). OGG Vorbis 품질 0.6(`-c:a libvorbis -q:a 6`을 명시), 스테레오.
- **6188 `mus_title` = `mus_counter`.** 같은 원본 M1-E를 같은 값으로 두 줄 — 같은 바이트의 파일 둘이다(약 2 MB 더). 코드 0줄. 처음 화면 → 의뢰 고르기에서 곡이 1초 교차로 처음부터 다시 서는 것은 받아들인다(가게에 들어선다). 이어 가게 하려면 `SCENE_CUES`의 처음 화면 줄을 `mus_counter`로 — 코드 · T6045가 바뀌니 A07이나 사용자 청에.
- **6189 웅얼거림 묶음.** `mid` 하나에 8장(V1-E 넷 + 같은 설명문으로 넷 더), 원본의 첫 획에서 90 ms, 봉우리 −12. `low` · `high` · `rough`는 비워 둔다 — 비면 `mid`로 가고(`sound.gd` 248행) 인물의 다름은 높이 · 빠르기다(6172의 기본안). 들리는 길이 0.15초 상한(6102)은 가장 낮은 −4반음에서 90 ms × 1.26 = 0.113초.
- **6190 변주 파일.** 한 판 · 하루에 수십 번 나는 것만: H3 여섯(`duel_press` · `duel_swing_thrust` · `duel_swing_cut` · `duel_opp_swing` · `duel_step` · `duel_guard_up`)에 `_2` · `_3`, `ui_button` `_2` · `_3`, `closing_ledger_line` `_2` · `_3`, `ui_page` `_2` — 17장. 같은 설명문으로 다시 만든다. H1(변주 없음)과 H2는 이번에 두지 않는다 — H2는 판정의 소리라 사용자가 고른 한 장을 귀가 익히게 두고, 게임에서 들은 뒤 되풀이가 거슬린다는 답이 있을 때만(BACKLOG). `duel_lunge` · `duel_begin`은 한 판에 한 번이라 두지 않는다.
- **6191 축이 없는 열쇠의 기본안**(판의 답이 오면 바꿈 — 표의 `src` 한 칸): `duel_disarm` C(쇠 + 나무 몸통의 따뜻한 울림 — E1-B와 같은 결, B를 고르면 떨어지는 소리의 때 6051이 걸려 A07로), `duel_bitten` A(나무의 둔음 — B의 밑창은 `duel_tell_shove` E의 구두 끌기 · 걸음과 재질이 겹침), `duel_whiff` A, `duel_recover` B(밑창 + 쇠 — A의 "숨"은 E3에서 사용자가 어색하다 한 결), `duel_pushed_back` A, `duel_time_up` A(나무 — B의 류트 저음은 M3-C의 낮은 류트와 겹침), `counter_enter` **C(새 설명문)** — `Someone stepping up and leaning lightly on an old wooden counter: one soft footstep and a low creak of the wood, short.` 바닥도 휘장도 그림에 없고 카운터는 그림의 주인공이라서다(10.3 618행 · 6절 149행을 C4에서 이 줄로). A(마루의 발소리)도 함께 만들어 판에 둔다.
- **6192 듣기의 자리.** 축의 글자로 만든 새 열쇠는 "넣고 게임에서 듣기"가 기본이다 — 메인은 소리를 판정하지 않는다. 판은 한 장 `C:\godot\bravi-sound-samples\듣기판-5차.html`(저장소 밖)에 세 절: ① 고를 것(6191의 일곱 열쇠, 기본안 표시), ② 이음(반복 곡 셋 · 환경음 넷의 끝 4초 + 처음 4초), ③ 새로 넣은 파일 전부(장면 차례, 손질본) — ③은 게임에서 못 들은 것을 메우는 곳이라 건너뛰어도 된다. 판에 "게임에서 듣는 길"(아래 C3의 7번)을 적는다. 답이 없어도 기본안으로 C4까지 간다.
- **6193 Godot 가져오기 설정.** 도구가 새 파일마다 `.import` 틀을 적는다(이미 있으면 건드리지 않음): WAV는 `importer="wav"`, `[params]` `compress/mode=0`(압축 없음 · PCM 16비트) · `edit/loop_mode=1`(반복 끔), OGG는 `importer="oggvorbisstr"`, `loop=true` · `loop_offset=0`(반복 곡 · 환경음) / `loop=false`(짧은 곡). `check.ps1`의 `--import`가 이 `[params]`를 읽어 가져오고 나머지 칸(uid · 경로)을 채운다. 틀을 무시하면(테스트 T6049 · T6163이 알림) 생성된 `.import`의 그 줄을 고치고 `--import`를 한 번 더 — C2의 첫 걸음에서 정한다. T6049(·T6106)의 상수와 주석은 처음 생성된 `.import`를 읽어 맞춘다(9.1 258행).
- **6194 check의 영향 표.** `assets/audio/*`를 `FullFast`에서 빼고, 새 규칙 `hand-audio-files`(이름이 `hand`로 시작해야 한다 — 새 테스트가 표의 `out`에 `"res://" +`를 붙여 경로를 지으니 `check.ps1` 점검 6(257~261행)이 `hand*` 규칙의 Tests만 센다. 표의 `out`은 저장소 기준 그대로. Glob `assets/audio/*` · `tools/sound/*`, Tests `audio_tests` · `murmur_tests` · `sound_file_tests`)로 둔다. 까닭: 헤드리스 테스트는 무음 흉내만 쓰고(`audio_tests.gd` 4행) 찍기 · 스모크의 결과는 소리 파일에 닿지 않으니, 파일만 바뀐 커밋이 전부를 돌 까닭이 없다. `tools/sound/*`는 `Ignore`보다 규칙이 앞서니(3행) 표만 바뀌어도 파일 테스트가 돈다. `check.ps1`의 점검 6(경로를 지어 쓰는 파일에 줄을 요구)이 다른 줄을 청하면 그 말대로 더한다.
- **6195 다시 지으면 같은 바이트.** ffmpeg에 `-map_metadata -1 -fflags +bitexact -flags:a +bitexact`(OGG 일련 번호 · 인코더 꼬리표가 고정). 확인은 `git status`가 아니라 **해시 견줌**이다(새 파일은 커밋 전 untracked이고, check의 `--import`가 `.import`에 uid · dest_files를 채워 고쳐 쓰니 `git status`로는 판정이 안 선다). 차례: 1차 짓기 → `Get-ChildItem assets\audio -Recurse -File | ? Extension -ne '.import'`와 `tools\sound\measured.txt`를 `Get-FileHash -Algorithm SHA256`으로 재어 "저장소 기준 경로 · 해시"를 경로 순으로 메인의 스크래치패드(저장소 밖) `hash1.txt`에 → 2차 짓기(같은 인자) → 같은 방법으로 `hash2.txt` → `Compare-Object (gc hash1.txt) (gc hash2.txt)`가 **0줄**. `.import`는 견주지 않는다(도구는 "없을 때만" 쓰고, 고쳐 쓰는 것은 check다). 0줄이 아니면 다른 파일과 까닭을 6196 이후 실행 줄에 적고, 그 뒤의 견줌은 대체 경로 — 같은 차례로 `measured.txt` 한 파일의 해시만 재어 견주고 0줄이면 통과(재는 값이 고정 자릿수라 같은 손질이면 같다).

## 작업 목록

확인은 모두 `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn sound -Budget 450`(작업 트리에서, 전경, `PARTIAL`이면 같은 명령을 다시)이다. 도구는 Godot를 부르지 않으니 차례가 필요 없다 — 가져오기는 check가 한다.

### C1 도구 · 표 · 테스트 (파일 0)

1. `tools/sound/audio_table.txt` — 부록 A의 표를 그대로. 칸(탭 구분, 첫 줄 머리): `out`(저장소 기준 경로) · `kind`(`sfx` · `voice` · `loop` · `sting` · `amb`) · `src`(samples 기준 경로) · `axis`(MANIFEST의 "따른 기준", 예 `E1-B`) · `target`(효과음 · 음절은 봉우리 dBFS, 나머지는 LUFS) · `len_ms`(빈칸 = 6186의 갈래 상한) · `fade_ms`(빈칸 = 20, 음절 15, 짧은 곡 300) · `xfade_ms`(반복만, 빈칸 = 곡 3000 · 환경음 1500) · `in_s` · `out_s`(빈칸 = 자동) · `state`(`in` · `pending`). C1에서는 **모든 줄이 `pending`**(파일 0개에서 T6160 ③이 서도록 — `in`은 C2 1 · C2 2 · C3 2에서 파일과 함께 바꾼다).
   - 확인: T6160 ①이 표가 이름 전부를 한 번씩 덮는다고 통과.
2. `tools/sound/build_audio.ps1` — 인자 `-Samples`(기본 `C:\godot\bravi-sound-samples`) · `-Ffmpeg`(기본 근거의 전체 경로, ffprobe는 같은 폴더) · `-Only`(out의 와일드카드, 기본 전부) · `-SeamDir`(기본 `<Samples>\A02b\seams`) · `-ManifestOut`(주면 MANIFEST 줄을 그 파일에). `state`가 `in`인 줄만 짓는다. 줄마다 6186(효과음 · 음절) · 6187(반복 · 환경음 · 짧은 곡)대로 손질하고, `.import` 틀(6193)을 적고, 지은 파일을 다시 재서 `tools/sound/measured.txt`(out · 길이 ms · 봉우리 dBFS · 앞 무음 ms · 통합 LUFS · 실제 봉우리 dBTP · 원본에서 쓴 구간)를 다시 쓴다. 반복 줄은 이음 듣기 조각(끝 4초 + 처음 4초, MP3)을 `-SeamDir`에. 원본이 없거나 ffmpeg가 실패하면 그 줄을 `FAIL`로 적고 다음 줄로, 끝에 `BUILT n FAIL m` 한 줄. ASCII만(6185).
   - `-Only`로 지을 때는 `measured.txt`와 `-ManifestOut` 파일에서 **그 줄만 갈아 끼우고** 나머지 줄은 둔다(줄 차례는 표의 차례). `measured.txt`의 수는 고정 자릿수(ms 정수, dB · LUFS 소수 둘째 자리)로 — 6195의 대체 견줌이 이것에 기댄다.
   - MANIFEST 줄: 도구는 ASCII 칸만 낸다 — 파일(`assets/` 기준, 백틱으로 싼 `` `audio/sfx/duel_block.wav` `` — 기존 `` `art/...` `` 줄과 같은 꼴, `ninth_opponent_tests.gd` 639행), 크기(길이 `0.42 s`), 상태 `generated`, 출처의 ASCII 부분(`ElevenLabs eleven_text_to_sound_v3` 또는 `Eleven Music` · 원본 파일 이름 · 날짜 · 손질 수치 — 구간 · 페이드 · 봉우리 또는 LUFS · 반복 점 0 · 교차 ms), 따른 기준(축의 글자). 용도 칸과 출처의 한글 글귀("SOUND_BIBLE 11절 …" · "10.3절 …"), 라이선스 칸은 **메인이 옮길 때 붙인다**(`[char]` 코드로 도구에 넣지 않는다 — 도구가 ASCII만이라는 6185를 지키고, 글귀는 한 번 정하면 MANIFEST에서 고친다).
3. `tests/sound_file_tests.gd`(새 파일, `run_tests.gd` 목록과 `impact.psd1` `TestChunks.D`에): 부록 B의 T6160~T6164. 상수 `ALL_IN := false`(C3에서 참으로).
   - T6164는 표의 `out`에서 머리 `assets/`를 떼고 MANIFEST에서 `` | `<그 경로>` | ``로 시작하는 줄을 센다(하나여야).
   - 확인: check에서 T6160 ① · ② · ④ 통과, ③은 `pending` 94를 INFO로(`in` 0줄이라 파일 검사 없음), T6161~T6164는 파일 0개를 INFO로 통과.
4. `tests/impact.psd1` — 6194(규칙 `hand-audio-files`, `FullFast`에서 `assets/audio/*` 뺌).
   - 확인: `impact.psd1`이 Full이라 C1의 check는 전부 돈다. 기대 요약: OK, 테스트 네 조각 · 통계 층 · 스모크 · 걷기 골든 · 찍기 · UI 152가 바탕과 같음, 빠른 층의 수 = 바탕 + 5.

### C2 고른 후보 넣기 (부록 A-1 · A-3, 파일 39 — 효과음 22 · 음절 4 · 반복 곡 4 · 짧은 곡 5 · 환경음 4)

1. 하나만 먼저: 표의 두 줄(`duel_block.wav` · `sting_settle_full.ogg`)만 `in`으로 → `build_audio.ps1 -Only assets/audio/sfx/duel_block.wav -ManifestOut <스크래치패드>\manifest.txt`와 `-Only assets/audio/music/sting_settle_full.ogg`(같은 `-ManifestOut`) → 그 두 줄을 `assets/MANIFEST.md`에 옮김(C1 2의 꼴, 한글 칸은 메인) → check 한 번을 **`-Full`로**(파일이 처음 들어오는 커밋 — 자동 로드 `Sound`가 스모크 · 찍기 · 걷기에서 실제 파일을 load한다, `sound.gd` 550~556행). 기대: OK, 바탕과 같음, T6160 ③ `in` 2 통과 · `pending` 92 INFO, T6161~T6164는 두 파일로 통과. 그 뒤 생성된 `.wav.import` · `.ogg.import`를 읽어 (가) 틀의 `[params]`가 살았는지(6193), (나) T6049 · T6106의 키 · 값이 실제 글자와 같은지, (다) OGG의 반복 키 이름을 본다. 다르면 상수 · 틀을 고치고 T6049 1155행 주석의 "파일로 확인 못 함"을 지운다.
2. 전부 짓기: 표의 나머지 A-1 · A-3 줄(37)을 `in`으로 → `build_audio.ps1 -ManifestOut <스크래치패드>\manifest.txt` → `BUILT 39 FAIL 0`(음절은 V1-E 원본의 넷 `mid_01`~`04`, 나머지 넷은 C3).
3. 해시 견줌(6195): 방금 지은 것으로 `hash1.txt` → 같은 인자로 한 번 더 짓기 → `hash2.txt` → `Compare-Object` 0줄. check보다 앞에 한다.
4. `measured.txt`를 본다 — 효과음 · 음절의 앞 무음 ≤ 5 ms, 봉우리 = `target` ± 0.3, 반복 · 짧은 곡 · 환경음의 LUFS = `target` ± 1, dBTP ≤ −1. 벗어난 줄은 그 까닭(원본이 너무 조용함 따위)을 실행 줄에 적는다 — 메인은 소리의 좋고 나쁨을 판정하지 않는다.
5. `assets/MANIFEST.md`에 줄(9.5의 열 — 크기는 길이, 상태 `generated`, 출처 = 도구 · 모델 · "SOUND_BIBLE 11절 <축>-<글자>" 또는 "10.3절 <열쇠> <글자>" · 생성 날짜 · 손질(구간 · 페이드 · 봉우리 또는 LUFS · 반복 점 0 · 이음 교차), 따른 기준 = 축의 글자, 라이선스 = "ElevenLabs(플랜의 상업 이용 조건 — 확인 필요)"). `-ManifestOut`의 줄(C2 1의 두 줄 뺀 37)을 옮기고 한글 칸을 붙인다(C1 2).
   - 확인: check(바뀐 것이 `assets/audio` · `tools/sound` · MANIFEST · 테스트 상수라 audio 규칙 + T6049가 든 파일) — OK, T6160 ③ `in` 39 통과 · `pending` INFO 55(= A-2의 줄 수), T6161~T6164 통과, T6049 · T6106 통과.

### C3 없는 열쇠 만들어 넣기 (부록 A-2, 생성 63장)

1. 생성: `C:\godot\bravi-sound-samples\_도구\gen_round5.ps1`(앞 판의 `gen_round3.ps1` 꼴, 스크립트 안에 한글 경로 없음)이 ASCII 목록 `_도구\round5.txt`(파일 이름 · 초 · 설명문)를 읽어 `C:\godot\bravi-sound-samples\A02b\`에 MP3 44.1 kHz 192로, 기록 `gen5.tsv`. 설정은 6161(모델 `eleven_text_to_sound_v3` · 영향 0.5 · 반복 끔), 설명문은 10.3의 그 열쇠 · 그 글자 줄 + 공통 꼬리 `Dry, close-miked, no reverb tail, no music, no voices.`(음절은 `gen2.tsv`의 V1-E 줄 그대로). 길이는 부록 A-2의 `gen_s`. 두 묶음으로 나눠 돌린다 — 5a 결투(H2 · H3 + H3 변주, 38장), 5b 결투 밖(H5 + 변주 · `counter_enter` 둘 · 음절, 25장). 묶음마다 앞뒤 크레딧 잔액을 기록(앞 판과 같은 방법).
   - 멈춤: 5a 뒤 누적이 예상(아래 "크레딧")의 1.5배를 넘거나 라운드 합이 15,000을 넘을 것 같으면 5b 앞에서 멈추고 사용자에게.
   - 기계로만 다시 만들기(판정 아님): 손질 뒤 길이 < 40 ms(음절 < 60 ms), 원본 봉우리 < −40 dBFS(거의 무음), 원본이 잘린 듯 봉우리 ≥ −0.1 dBFS로 3 ms 넘게 이어짐 — 이 셋 중 하나면 같은 설명문으로 한 번만 다시. 두 번째도 걸리면 그대로 넣고 실행 줄 · 판 ①에 적는다.
2. 표의 A-2 줄을 `in`으로(기본안 6191의 `src`), `ALL_IN := true`, 짓기 → `BUILT 94 FAIL 0`(C2의 39 + 새 55 — 효과음 34 · 변주 17 · 음절 4. 고를 열쇠의 대안 원본 8장은 판에만 쓰고 짓지 않는다), 해시 견줌(C2 3과 같은 차례 — 94 파일 + `measured.txt`, 0줄), `measured.txt` 확인(C2 4와 같은 띠), MANIFEST 줄.
   - 확인: check — OK, T6160 ③(`pending` 0)까지 통과, T6161~T6164 · T6049 · T6106 통과.
3. 듣기 판(6192): `_도구\build_board5.js` + `board5_template.html`(앞 판의 `build_board3.js` 꼴) → `듣기판-5차.html`. ①은 고를 일곱 열쇠의 모든 글자(원본 MP3를 판이 7.2의 봉우리로 맞춰 틂 — 6164와 같은 식, 기본안 표시. `counter_enter` A 옆에 "그림에 바닥 없음(카운터 방 그림은 벽 · 기둥 · 시렁 · 카운터 앞면만)" 한 줄), ②는 `A02b\seams\`의 일곱 조각, ③은 `assets/audio/`의 손질본을 장면 차례로. 메인은 판을 `start`로 띄우기만 하고 소리 · 그림을 읽지 않는다.
4. 사용자에게 한 번 묻는다: 판의 ① · ②의 답, 그리고 게임에서 들은 것(MANIFEST의 `final`로 올릴지). 답을 기다리는 동안 C4를 해도 된다.
5. 게임에서 듣는 길(판과 사용자 질문에 함께 적음): `play.ps1` → 처음 화면(`mus_title`) → 가게를 연다(`mus_counter` · `amb_counter` · 손님이 섬 · 웅얼거림 · 맡는다 · 흥정) → 결투 한 판(`mus_duel` · 무대 환경음 · 예비 동작 다섯 · 막기 · 패리 · 스침 · 유효타 · 걸음) → 정산(짧은 곡 · 은화 · 평판) → 폐점(`mus_closing` · 장부 줄 · 장부를 덮음) → 가게(사기), F8로 환경음 끄고 켜기, 설정 · 도움말(판 여닫기 · 쪽).
   - 판과 질문에 한 줄 더: "이어 베기처럼 0.55초 간격으로 막기와 패리를 번갈아 할 때 `duel_block`과 `duel_block_closed`가 꼬리가 겹쳐도 갈려 들리는가?" — 거슬린다면 그 두 열쇠의 `len_ms`만 줄여 `-Only`로 다시 짓는다(C3b와 같은 길).

### C3b 판의 답 넣기 (답이 왔을 때만)

- 답이 기본안과 다르면 표의 그 줄 `src`만 바꿔 `-Only`로 다시 짓고 MANIFEST의 같은 줄을 고침(9.5 304행 — 줄을 늘리지 않음). 이음이 들린다는 곡은 사용자가 준 초를 `in_s` · `out_s`로. `duel_disarm` B를 고르면 떨어지는 소리의 때(6051)는 BACKLOG(A07이 볼 것)로. 바이블 2절 표에 고른 줄을 더한다.
- 확인: check — OK(audio 규칙).

### C4 문서 · `-Full`

- `docs/DECISIONS.md`에 6184~6195와 실행 줄(6196~), `docs/style/SOUND_BIBLE.md`: 6절 149행(바닥 줄 → 카운터의 삐걱), 9.1 256행("바꾸는 도구는 A02가 정한다 — ffmpeg 없음" → ffmpeg 9.1 · `tools/sound/`), 9.2 길이 줄(6186), 9.4 반복 줄(6187의 이음 · 반복 점 0), 8.1 203행 끝(묶음의 꼴 6189), 10.3 `counter_enter` C 줄 · 618행, 13절의 A02b 줄. `docs/BACKLOG.md`(H2 변주를 들은 뒤 · `duel_disarm` B의 때 · 이음이 남은 곡), `docs/HANDOFF_BOARDS.md`(답을 기다리는 판 ① · ② · 환경음을 넣을지 · F8), 보고서 `docs/reports/A02b-sound-import.md`, `docs/PROGRESS.md`, `docs/HANDOFF.md`(다음은 A07), `CLAUDE.md` 7장의 소리 줄이 "파일 애셋 0"을 말하면 한 구절만.
- 확인: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn sound -Budget 450 -Full` — 계획 번호가 A07로 바뀌기 앞 커밋이다. 기대 요약: OK, 바탕과 같음(테스트 네 조각 · 통계 층 · 스모크 · 걷기 골든 · 찍기 · UI 152), 빠른 층 = 바탕 + 5. 문서 커밋 뒤 HANDOFF 1번을 "다음은 A07"로 커밋하고 멈춰 `/clear`를 청한다(11장).

## 크레딧

- 생성 63장(효과음 34 + 고를 대안 8 + 변주 17 + 음절 4), 곡은 0(M1-D · M3-B · D는 이미 있는 원본). 앞 판의 기록(2차 효과음 21장 + 곡 450초 ≈ 6,330, 3차 효과음 26장 + 곡 308초 ≈ 6,690)으로 효과음 한 장을 100~200으로 어림하면 **약 6,300~12,600**, 기계로만 다시 만들기를 더해 많아야 약 14,000. 누계 약 3.0만~3.7만 / 13.1만.
- 멈춤 선은 C3 1의 "멈춤"(5a 뒤 어림의 1.5배 · 라운드 15,000).

## 위험

- **틀의 `[params]`를 Godot가 버림** → T6049 · T6163이 빨갛게. C2 1에서 하나로 먼저 보고, 버리면 생성된 `.import`의 줄을 고쳐 다시 가져오기(6193). 도구의 틀 쓰기는 "없을 때만"이라 고친 줄이 덮이지 않는다.
- **자연스러운 끝(P−50 dB)이 부드러운 꼬리(망토 · 리넨)를 일찍 자름** → 게임에서 들은 답으로 그 줄의 `len_ms`나 문턱 칸을 더해 고침. 문턱을 줄마다 덮는 칸은 지금 두지 않는다(필요하면 표에 `tail_db` 칸 하나 — 테스트는 그 칸을 모른다).
- **이음이 들림** → 판 ②. 사용자 초로 `in_s` · `out_s`, 그래도 들리면 그 곡만 다시 만들 판으로(크레딧 — 사용자 결정).
- **UI 상한 0.6초가 여러 소리를 한 파일에 담은 열쇠를 자름**(`settle_coin` 은화 두세 닢 · `counter_accept` 서명 · `settle_star_*` 두 음 · `counter_enter`) → 9.4의 상한을 지킨다. 잘려 들리면 사용자 답으로 그 열쇠만 상한 예외(T6162의 예외 목록과 바이블 9.4를 함께).
- **저장소 크기** 약 15 MB 늘어남(OGG 약 12 MB — 반복 곡 넷 370초 · 환경음 120초 · 짧은 곡 34초, WAV 약 3 MB). LFS는 없다(`.gitattributes`). 받아들인다.
- **영향 표를 줄임(6194)** — 소리 파일이 화면 찍기나 스모크에 닿는 길이 있었다면 놓친다. C1의 check는 전부 돌고, 파일이 처음 들어오는 C2 1과 C4는 `-Full`이라 그 사이 커밋만 좁은 길이다.

## 사용자 결정 필요

기본안으로 진행하고, 답이 오면 C3b로 바꾼다.

1. **판 ① 고를 일곱 열쇠** — 기본안 `duel_disarm` C · `duel_bitten` A · `duel_whiff` A · `duel_recover` B · `duel_pushed_back` A · `duel_time_up` A · `counter_enter` C(카운터에 기대는 삐걱 — 새 설명문, 6191). 답에 따라 표의 `src` 한 칸과 MANIFEST 한 줄이 바뀐다. `duel_disarm` B면 떨어지는 소리의 때를 A07이 맞춘다.
2. **판 ② 이음** — 반복 곡 셋 · 환경음 넷. "들린다"면 그 곡의 자를 초를 받는다(없으면 기본 교차 그대로).
3. **게임에서 듣고 `final`로 올릴지** — 열쇠별로 "다시 만들어 달라"가 있으면 그 열쇠만 다음 판으로(크레딧). 답이 없으면 MANIFEST는 `generated`.
4. (이미 열려 있음, 이 계획은 바꾸지 않음) 환경음을 넣을지 · F8을 걷을지 — 파일은 넣고 F8은 그대로.
5. (이 계획 뒤) 공용 가지에 A02b까지 합칠지 — A02b가 끝나면 메인이 묻는다.

## 다른 갈래에 알릴 것

공용에 합칠 때 겹칠 수 있는 파일: `tests/impact.psd1`(규칙 `hand-audio-files` · `FullFast`에서 한 줄 뺌 · `TestChunks.D`에 `sound_file_tests`), `tests/run_tests.gd`(목록 한 줄), `assets/MANIFEST.md`(소리 94줄), `docs/DECISIONS.md`(6184~), `docs/BACKLOG.md` · `docs/HANDOFF_BOARDS.md` · `docs/PROGRESS.md` · `docs/HANDOFF.md`. 새 폴더 `assets/audio/` · `tools/sound/`는 다른 갈래가 쓰지 않는다. 화면 · 판정 코드는 0줄이라 다른 갈래의 골든 · 찍기는 바뀌지 않는다(소리 파일이 들어와도 헤드리스 테스트는 무음 흉내 — `audio_tests.gd` 4행).

## 부록 A — 넣는 표

`tools/sound/audio_table.txt`의 원본이다. 효과음의 `out`은 `assets/audio/sfx/<열쇠>.wav`(변주 `<열쇠>_N.wav`), `src`는 `C:\godot\bravi-sound-samples\` 기준. `target`은 7.2(효과음 · 음절, dBFS 봉우리)와 9.3(LUFS). 길이 상한은 6186(판정 · 손맛 1000 ms, UI · 가게 600, `closing_chapter_page` · `closing_next_day` 800, 음절 105), 손질은 6186 · 6187 그대로 — 칸이 빈 것은 기본값이다.

### A-1 고른 후보가 있는 효과음 22 (C2)

| 열쇠 | src | axis | target |
|---|---|---|---|
| `duel_block` | `E1\E1-B-duel_block.mp3` | E1-B | −10 |
| `duel_block_closed` | `E1\E1-B-duel_block_closed.mp3` | E1-B | −11 |
| `duel_spike` | `E1\E1-B-duel_spike.mp3` | E1-B | −9 |
| `duel_parry` | `E2\E2-C-duel_parry.mp3` | E2-C | −7 |
| `duel_tell` | `E3\E3-E-duel_tell.mp3` | E3-E | −14 |
| `duel_tell_heavy` | `E3\E3-E-duel_tell_heavy.mp3` | E3-E | −12 |
| `duel_tell_dive` | `E3\E3-E-duel_tell_dive.mp3` | E3-E | −14 |
| `duel_tell_charge` | `E3\E3-E-duel_tell_charge.mp3` | E3-E | −14 |
| `duel_tell_shove` | `E3\E3-E-duel_tell_shove.mp3` | E3-E | −14 |
| `duel_feint` | `E3\E3-x-duel_feint-A.mp3` | 10.3 A(6171) | −16 |
| `duel_withdraw` | `E3\E3-x-duel_withdraw-A.mp3` | 10.3 A(6181) | −14 |
| `duel_step` | `E3\E3-x-duel_step.mp3` | 10.3(6181) | −18 |
| `duel_graze_dealt` | `E4\E4-A-duel_graze_dealt.mp3` | E4-A | −8 |
| `duel_graze_taken` | `E4\E4-A-duel_graze_taken.mp3` | E4-A | −8 |
| `duel_hit_dealt` | `E4\E4-A-duel_hit_dealt.mp3` | E4-A | −4 |
| `duel_hit_taken` | `E4\E4-A-duel_hit_taken.mp3` | E4-A | −4 |
| `counter_accept` | `U1\U1-A-counter_accept.mp3` | U1-A | −14 |
| `ui_button` | `U1\U1-A-ui_button.mp3` | U1-A | −20 |
| `ui_panel_open` | `U1\U1-A-ui_panel_open.mp3` | U1-A | −18 |
| `counter_haggle_agreed` | `U2\U2-A-counter_haggle_agreed.mp3` | U2-A | −14 |
| `settle_coin` | `U2\U2-A-settle_coin.mp3` | U2-A | −12 |
| `settle_rep_up` | `U2\U2-A-settle_rep_up.mp3` | U2-A | −14 |

### A-3 곡 · 짧은 곡 · 환경음 · 음절 (C2)

| out | kind | src | axis | target | 메모 |
|---|---|---|---|---|---|
| `assets/audio/music/mus_title.ogg` | loop | `M1\M1-E.mp3` | M1-E | −23 LUFS | 6188 — 아래 줄과 같은 바이트 |
| `assets/audio/music/mus_counter.ogg` | loop | `M1\M1-E.mp3` | M1-E | −23 | 교차 3000 ms |
| `assets/audio/music/mus_duel.ogg` | loop | `M3\M3-C.mp3` | M3-C | −23 | 150초 원본 → 약 147초 |
| `assets/audio/music/mus_closing.ogg` | loop | `M5\M5-C.mp3` | M5-C | −23 | |
| `assets/audio/music/sting_settle_full.ogg` | sting | `M4\M4-A-full.mp3` | M4-A | −20 | 반복 끔 |
| `assets/audio/music/sting_settle_part.ogg` | sting | `M4\M4-A-part.mp3` | M4-A | −20 | |
| `assets/audio/music/sting_settle_none.ogg` | sting | `M4\M4-A-none.mp3` | M4-A | −20 | |
| `assets/audio/music/sting_chapter.ogg` | sting | `M6\M6-B-chapter.mp3` | M6-B | −20 | |
| `assets/audio/music/sting_act.ogg` | sting | `M6\M6-B-act.mp3` | M6-B | −20 | |
| `assets/audio/ambience/amb_counter.ogg` | amb | `A1\A1-A-amb_counter.mp3` | A1-A | −30 | 교차 1500 ms, F8 그대로 |
| `assets/audio/ambience/amb_alley.ogg` | amb | `A1\A1-A-amb_alley.mp3` | A1-A | −30 | |
| `assets/audio/ambience/amb_court.ogg` | amb | `A1\A1-A-amb_court.mp3` | A1-A | −30 | |
| `assets/audio/ambience/amb_piazza.ogg` | amb | `A1\A1-A-amb_piazza.mp3` | A1-A | −30 | |
| `assets/audio/voice/mid/mid_01.wav` ~ `mid_04.wav` | voice | `V1\V1-E-01.mp3` ~ `04` | V1-E | −12 | `len_ms` 90 · `fade_ms` 15 |

### A-2 새로 만드는 것 (C3 — 표에는 C1부터 `pending`)

원본은 `A02b\<열쇠>-<글자>.mp3`(변주 `A02b\<열쇠>-<글자>-v2.mp3` · `-v3`, 음절 `A02b\V1-E-05.mp3`~`08`). 설명문은 10.3의 그 열쇠 · 그 글자 줄 + 공통 꼬리. `gen_s`는 생성 길이(도구 최소 0.5초, 6161). **굵은 글자**가 기본안으로 표에 드는 원본, 나머지 글자는 판 ①에만.

| 열쇠 | 글자 | axis | target | gen_s | 변주 |
|---|---|---|---|---|---|
| `duel_parry_chain` | C | E2-C | −9 | 0.5 | — |
| `duel_dodge_open` | C | E2-C | −9 | 0.5 | — |
| `duel_stagger` | C | E2-C | −6 | 1.0 | — |
| `duel_my_blocked` | B | E1-B | −10 | 0.5 | — |
| `duel_meet` | B | E1-B | −9 | 0.5 | — |
| `duel_hit_forbidden` | A | E4-A | −6 | 0.5 | — |
| `duel_disarm` | A · B · **C** | 10.3 | −6 | 1.0 | — |
| `duel_bitten` | **A** · B | 10.3 | −11 | 0.5 | — |
| `duel_whiff` | **A** · B | 10.3 | −14 | 0.5 | — |
| `duel_recover` | A · **B** | 10.3 | −12 | 0.5 | — |
| `duel_pushed_back` | **A** · B | 10.3 | −9 | 0.5 | — |
| `duel_time_up` | **A** · B | 10.3 | −10 | 0.5 | — |
| `duel_press` | A | 10.3 | −18 | 0.5 | `_2` · `_3` |
| `duel_swing_thrust` | A | 10.3 | −16 | 0.5 | `_2` · `_3` |
| `duel_swing_cut` | A | 10.3 | −16 | 0.5 | `_2` · `_3` |
| `duel_lunge` | A | 10.3 | −13 | 0.5 | — |
| `duel_opp_swing` | A | 10.3 | −16 | 0.5 | `_2` · `_3` |
| `duel_guard_up` | A | 10.3 | −16 | 0.5 | `_2` · `_3` |
| `duel_begin` | A | 10.3 | −14 | 0.5 | — |
| `duel_step`(A-1에 있음) | — | 10.3 | −18 | 0.5 | `_2` · `_3`(같은 설명문 — `gen3.tsv` 5행) |
| `counter_enter` | A · **C** | 10.3(C는 6191의 새 줄) | −14 | 1.0 | — |
| `counter_refuse` | A | U1-A | −14 | 0.5 | — |
| `counter_haggle_refused` | A | U2-A | −14 | 0.5 | — |
| `settle_rep_down` | A | U2-A | −14 | 0.7 | — |
| `settle_star_up` | A | U2-A | −12 | 1.0 | — |
| `settle_star_down` | A | U2-A | −12 | 1.0 | — |
| `settle_injury` | A | 10.3 | −14 | 0.5 | — |
| `closing_ledger_line` | A | U1-A | −16 | 0.5 | `_2` · `_3` |
| `closing_coin_out` | A | U2-A | −14 | 0.5 | — |
| `closing_chapter_page` | A | U1-A | −12 | 1.0 | — |
| `closing_next_day` | A | 10.3 | −14 | 1.0 | — |
| `shop_buy` | A | U2-A | −14 | 0.5 | — |
| `shop_new_item` | A | 10.3 | −14 | 0.5 | — |
| `ui_panel_close` | A | U1-A | −18 | 0.5 | — |
| `ui_page` | A | U1-A | −18 | 0.5 | `_2` |
| `ui_button`(A-1에 있음) | — | U1-A | −20 | 0.5 | `_2` · `_3`(같은 설명문) |
| 음절 `mid_05`~`mid_08` | — | V1-E | −12 | 0.5 | `gen2.tsv`의 V1-E 설명문 그대로, `len_ms` 90 · `fade_ms` 15 |

- 합: 효과음 34(열쇠마다 기본안 한 장) + 대안 8 + 변주 17 + 음절 4 = 생성 63, 지어 넣는 파일 55.
- 변주는 원래 장과 같은 `target` · 같은 손질이다(9.6 3 — H3 · H5는 높이 ±0.4반음을 코드가 더 건다).

## 부록 B — 새 테스트 (`tests/sound_file_tests.gd`)

표는 `res://tools/sound/audio_table.txt`를 `FileAccess`로 읽는다. 파일은 가져온 자원으로 `load`한다(`AudioStreamWAV`는 `data` · `format` · `mix_rate` · `stereo`, `AudioStreamOggVorbis`는 `get_length()` · `loop` · `loop_offset`).

| 번호 | 이름 | 보는 것 |
|---|---|---|
| T6160 | 넣는 표와 파일 | ① 표의 `out`이 `SoundKeys`의 이름 전부(KEYS 56 · `MUSIC_LOOPS` 4 · `STINGS` 5 · `AMBIENCE_PLACES` 4 · `mid` 묶음 8)를 한 번씩 덮고 겹치지 않음 ② 이름 규칙(9.5) — 폴더 · 머리말 · 확장자(효과음 · 음절 `.wav`, 나머지 `.ogg`), 변주 번호는 `variation_of`가 NONE이 아닌 열쇠만, 4까지 ③ `in` 줄은 파일이 있음, `pending`은 INFO로 세고 `ALL_IN`이면 실패 ④ `assets/audio/` 아래의 파일(`.import` 빼고)은 모두 표에 있음, `.mp3` 0개 |
| T6161 | 형식 | 효과음 · 음절: `FORMAT_16_BITS` · `mix_rate` 44100 · 모노. OGG: 읽힘, 반복 곡 · 환경음은 `loop` 참 · `loop_offset` 0, 짧은 곡은 `loop` 거짓 |
| T6162 | 길이 상한(9.4) | 효과음: 칸 1~3 = 1.0초, 칸 5 = 0.6초(`closing_chapter_page` · `closing_next_day` 0.8). 음절: 0.06초 이상, `0.15 × 2^(VOICE_SEMITONE_MIN/12)` 이하. 반복 곡 180 · 짧은 곡 15 · 환경음 60초 이하 |
| T6163 | 앞 무음 · 봉우리 · `.import`(OGG) | 칸 1 · 2(H1 · H2)와 음절: 파일 봉우리 −40 dB를 처음 넘는 표본이 5 ms 안(6186의 문턱과 같은 정의). 모든 WAV: 봉우리 = 표의 `target` ± 0.3 dB. `.ogg.import`의 `loop` · `loop_offset`이 갈래대로(6193) |
| T6164 | MANIFEST | `assets/audio/` 아래의 파일마다 `assets/MANIFEST.md`에 "파일" 칸이 그 경로(`assets/` 기준, 백틱 — `` | `audio/sfx/duel_block.wav` | ``로 시작)인 줄이 하나 |

- 파일 0개일 때(C1)는 T6161~T6164가 INFO 한 줄로 통과한다(T6049와 같은 꼴).
- WAV 표본은 `decode_s16`으로 훑는다 — 94장 · 길어야 1초라 테스트 하나에 몇 초 안.
