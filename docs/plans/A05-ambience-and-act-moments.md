# 계획 A05: 환경음 · 장 · 막의 순간 — 무대의 환경음 칸, 짧은 곡의 물러남 · 넘김, 막의 짧은 곡을 거는 때

- 계획 번호: A05 (사운드 갈래 A)
- 버전: v1 (2026-12-09)
- 개발 단계: 5단계(사운드)의 환경음 · 장 · 막 몫. 소리 파일은 0개 넣는다(사용자가 ElevenLabs로 만들어 A02에서 고른다). 파일이 없으면 조용하고, 거는 때 · 큐 · 물러남은 `Sound.history`와 재생기의 세기로 테스트한다. 파일을 `assets/audio/ambience/` · `assets/audio/music/`에 넣기만 하면 들린다.
- 자리: 작업 트리 `C:\godot\bravi-sound`, 가지 `sound-A05`, 바탕 `d188af5`(A04 끝). `C:\godot\bravi`는 읽지도 고치지도 않는다. 공용에 합치지 않는다(A03 · A06 · A04와 함께 A02 1차 축 파일 뒤 — 사용자 결정).
- 결정 번호: 6130~6159(설계 6130~6139, 실행 줄 6145부터). 테스트 T6130~T6134.

## 근거

- `docs/style/SOUND_BIBLE.md`: 13절 A05 줄(734행)이 범위의 원본. 4.2 큐 표(66~79행 — `sting_chapter` "폐점에서 장이 열리거나 끝날 때" 6~10초 M6, `sting_act` "막 표시(1막 → 2막 → 3막)" 10~15초 M6, 엔딩은 자리만, 이야기 · 장의 손님에게 따로 곡 없음), 4.3(81~88행 — 결투 음악은 반응하지 않고 신호와 음색을 나눔), 7.1 H6 · H7(155~156행 — 짧은 곡이 반복 곡 위, 환경음은 늘 가장 아래), 9.1(239행 — 음악 · 짧은 곡 · 환경음 OGG 스테레오), 9.3(253~261행 — 짧은 곡 −20 LUFS, 환경음 −30 LUFS), 9.4(짧은 곡 15초 · 환경음 60초 상한), 9.5(283행 — `amb_<자리>.ogg`, 무대는 `data/stages/`의 파일 이름), 9.7(305~320행 — 버스 `Music` · `Ambience`, 숙임 6044, 음량 칸 넷 6046 — 음악 칸이 `Ambience`도 따름), 11.2 M6(661~668행 — 후보 A · B는 장의 글만, 막은 "길이 12~15초, the end of an act, heavier and slower를 더한다"), 11.6 A1(703~712행 — 자리마다 후보 하나, 시험 셋, "무대의 때는 무대 그림을 따른다").
- 결정: A03의 6042(파일 없으면 조용함 · 음악은 ogg → mp3 → wav), 6044(Signal이 나면 Music · Ambience −6 dB, Voice는 Music −4 dB, 멈춤 · 설정 · 도움말에서는 숙이지 않음), 6045(장면 표 `SCENE_CUES`, 같은 큐면 이어 감, 결투의 환경음 자리는 무대 파일 이름), 6046(음량 칸 넷), 6052(폐점: 장의 쪽 0초 → 장부 줄 0.6초부터), 6055(`Sound.history` · `stream_overrides`, 경로는 `SoundKeys`의 함수로), 6062(화면 코드는 `SoundKeys`의 감싸개로 부름). 스토리의 2183(막: 첫 장 1, 줄지 않음, 한 번에 하나씩), 2184(막 표시 `story.act.<n>` — 옛 저장에도 채워 넣음), 2185(장 이름: 1막은 "N장", 2막부터 "m막 K장").
- 지금 코드(바탕 `d188af5`):
  - `scripts/sound.gd`: 층 `music` · `ambience`(재생기 둘의 교차, 46~60 · 70~71행), `SCENE_CUES`(35~42행 — 처음 화면 곡만, 의뢰 고르기 · 카운터 · 폐점 곡 + `counter`, 정산 환경음만, 결투 `mus_duel` + 무대), `enter_scene`(341~354행 — 늦춘 소리 · 칸 · 목소리를 지우고 두 층을 잇는다. 짧은 곡은 건드리지 않는다), `fade_music`(358행 — 결투 END가 곡만 내림), `sting`(365~374행 — 재생기 **하나** `sting_player`(72 · 114행), `STINGS`에 없으면 거짓, 파일이 있으면 `music.dip_target = STING_DIP_DB`(−10, 24행), 환경음은 물러나지 않음), `_on_sting_finished`(620행 — 곡의 물러남만 푼다), `_step_layer`(596~607행 — `dip`을 `|STING_DIP_DB| / STING_DIP_SEC`(0.3초) 속도로 옮김. `Layer.dip`은 환경음 층에도 있으나 쓰는 곳이 없다).
  - `scripts/sound_keys.gd`: `STINGS` 다섯(34행 — `sting_chapter` · `sting_act` 이미 있음), `AMBIENCE_PLACES` 넷(35행), `ambience_path`(126행 — 아무 이름이나 경로로 짓는다), 감싸개 `sting` · `enter_scene`(155 · 161행).
  - 거는 곳: `scripts/economy/closing.gd` 86행 `enter_scene(&"closing")`, 92~98행 `_play_sounds(summary)` — `story_opened`가 있거나 `story_ended`가 비지 않으면 `closing_chapter_page` + `sting(&"sting_chapter")`, 장부는 0.6초부터. **`sting_act`를 부르는 곳은 없다.** `settlement.gd` 63 · 72~76행(정산 띠 셋). `scripts/duel/duel_scene.gd` 179 · 183~191행 `_stage_place()` — 의뢰의 무대, 없으면 `DEFAULT_STAGE_PATH`(12행, `alley`), 경로가 빈 무대는 없음, 아니면 파일 이름. `duel_sounds.gd` 36~37행 `begin(place)` → `enter_scene(&"duel", place)`.
  - 막: `StoryChapter.act`(`scripts/story/story_chapter.gd` 47행, 기본 1). `data/`의 장 다섯은 모두 `act` 칸이 없다(= 1막) — 지금 데이터로는 막이 바뀌는 날이 없다. 화면의 막 글은 `StoryText.chapter_label`(`story_text.gd` 54~66행)이 2막부터만 "m막 K장"으로 쓴다. 폐점 카드의 `story_opened` · `story_ended`(`day_state.gd` 313 · 914행)가 그날의 장 사건이다.
  - `scripts/duel/stage_data.gd`: 칸 둘(`stage_name` · `texture`)뿐. 무대 셋 `data/stages/alley` · `court` · `piazza.tres`.
  - 무대 그림의 때와 보이는 것(그림 프롬프트 5행): 뒷골목 dusk · 쇠 간판(`docs/style/prompts/023-R2-stage-alley.txt`), 안뜰 dusk · 우물과 두레박 · 큰 나무 · 쇠띠 문(`024-S1a-stage-court.txt`), 광장 after sunset · 분수 · 종탑 실루엣 · 걷은 노점(`024-S2a-stage-piazza.txt`). 카운터 방은 창 · 문이 그림에 없다(`034-B1a-counter-room.txt` 14행).
  - 테스트: `tests/audio_tests.gd`의 `_sound()`(107행) · `_music_sound()`(124행 — 곡 · 짧은 곡 · 환경음 넷을 18 ms 무음으로) · `_hook_autoload`(946행) · `_timeline`(991행) · `_times_of` · `_near`, T6043 [5](365~376행 — `s.sting_player.finished.emit()`로 물러남을 푼다), T6048 폐점(1203~1221행 — `closing.call("_play_sounds", {"story_opened": "x", …})`). 빠른 층 V0 = 355(A04 보고서: 348 + 7).

## 목표와 범위

이 계획이 끝나면 다음이 확인된다.

1. 2막 · 3막의 첫 장이 열리는 폐점에서 `sting_chapter` 대신 `sting_act`가 난다 — 장의 데이터(`StoryChapter.act`)만으로 정해지고, 스토리 갈래가 2막 첫 장의 `act`를 2로 적는 날 저절로 걸린다. 다른 장이 열리거나 끝나는 폐점은 지금처럼 `sting_chapter`.
2. 짧은 곡이 날 때 반복 곡과 환경음이 큐마다 정한 깊이로 물러났다 돌아온다(막은 더 깊게). 장면이 바뀌면 울리던 짧은 곡이 0.5초에 잦아들고 새 장면의 짧은 곡과 부딪히지 않는다.
3. 무대는 `.tres`의 칸 하나로 다른 무대의 환경음을 빌릴 수 있다(비우면 지금처럼 파일 이름). 무대 셋 · 카운터의 환경음 자리와 거는 때가 바이블과 테스트에 못 박힌다.
4. 바이블에 A1(환경음)과 M6(막)의 설명문이 그대로 넣을 수 있는 꼴로 선다 — 환경음은 자리마다 후보 둘, 막은 후보 둘을 따로 적은 글.
5. 판정 · 채점 · 일정 · 이야기 · 데이터는 한 줄도 바뀌지 않는다(diff 0은 "확인" 절). storygold · 이벤트 골든 · 통계 층 · UI 152장이 글자까지 같다.

범위 밖: 소리 파일을 만들거나 고름(A02 — A1 · M6은 2차 축), 엔딩의 곡(늘 해냄 엔딩 장면이 생길 때), 이야기 · 짝 · 장의 손님의 곡(4.2 — 두지 않음), 환경음 칸을 설정에 따로 두기(6138), 결투 음악 `mus_duel`의 짜임(M3 — A02).

## 설계 결정

- **6130 범위 — 새 열쇠 · 큐 · 자리 0.** 큐 다섯(`STINGS`)과 환경음 자리 넷(`AMBIENCE_PLACES`)은 A03(6042 · 6045)이 이미 세웠고 바이블 4.2 · 9.5와 같다. A05는 장면 표를 고치지 않고, 짧은 곡의 물러남 · 넘김(6133 · 6134), 막의 거는 때(6135), 무대 칸(6132), 설명문(6136 · 6137)을 더한다. T6045의 수(곡 4 · 짧은 곡 5 · 환경음 4)는 그대로다.
- **6131 환경음의 자리와 거는 때(A03 6045를 다시 적음 — 코드 바뀜 0).**

  | 화면 | 반복 곡 | 환경음 | 메모 |
  |---|---|---|---|
  | 처음 화면 | `mus_title` | 없음 | 가게 밖이다 |
  | 의뢰 고르기 · 카운터(개점 · 사연 · 접수 · 흥정) | `mus_counter` | `counter` | 같은 큐라 사이를 오가도 끊기지 않는다 |
  | 결투(하루 · 연습) | `mus_duel`(파일이 없거나 M3-A면 없음) | 의뢰의 무대, 없으면 기본 무대 `alley` | 들어설 때 1.0초 교차. Signal이 나면 −6 dB(6044) |
  | 결과 패널 | 잦아듦(`fade_music`) | 무대 그대로 | 결투가 끝나도 그 자리의 소리가 남는다 |
  | 정산 | 없음 | `counter` | 띠의 짧은 곡(M4) |
  | 폐점(장부 · 가게 쪽) | `mus_closing` | `counter` | 장 · 막의 짧은 곡(6135) |
  | 멈춤 · 설정 · 도움말 | 그대로 | 그대로 | 숙이지 않는다(6044) |

  카운터의 환경음은 아침(개점)과 저녁(폐점)이 한 파일이다(첫 판) — 저녁 변주는 BACKLOG A05-1. 환경음의 낱소리는 상대의 사건과 묶이지 않는다(4.3 2와 같은 까닭 — 파일 하나를 반복할 뿐이다).
- **6132 무대의 환경음 칸(원칙 5).** `StageData`에 `@export var ambience: StringName = &""` — 비면 무대 파일 이름(지금과 같다), 채우면 그 자리의 환경음을 빌린다(새 무대가 제 파일 없이 `court`의 소리를 쓰는 길 — 그림의 "빌린 몸"과 같은 꼴). 자리를 짓는 것은 `static func place_of(stage: StageData) -> StringName`(`StageData` 안): null → `&""`, `ambience`가 비지 않으면 그것, 경로가 빈 무대 → `&""`, 아니면 파일 이름. `duel_scene.gd`의 `_stage_place()`는 기본 무대 갈래를 그대로 두고 마지막 줄만 `StageData.place_of(stage)`. 무대 `.tres` 셋은 고치지 않는다(칸이 비어 지금과 같다). 까닭: 새 무대를 데이터로만 더할 때 소리가 코드 없이 따라오게, 그리고 제 파일을 만들기 전에도 조용하지 않게. 되돌리기 쉬움(칸 하나 · 함수 하나).
- **6133 짧은 곡의 물러남 표.** `sound.gd`에 `STING_DIPS := {큐: [반복 곡 dB, 환경음 dB]}`: 정산 셋 `[-10, 0]`, `sting_chapter` `[-10, 0]`, `sting_act` `[-24, -6]`(표에 없는 큐는 `[STING_DIP_DB, 0]`). 짧은 곡이 들어서면 두 층의 `dip_target`을 표대로, 지금 짧은 곡이 끝나면 둘 다 0. 옮기는 속도는 지금의 `|STING_DIP_DB| / STING_DIP_SEC`(약 33 dB/초 — −24는 0.72초에 닿는다)를 두 층에 같이 쓴다. 파일이 없으면 물러나지 않는다(6042 그대로). 까닭: 막은 "더 길고 무겁게"(4.2) — 곡이 거의 비켜 서고 환경음도 한 걸음 물러나야 무게가 선다. 장 · 정산은 지금 값 그대로(T6043 [5]가 지킨다). 값은 임시 — 파일이 들어온 뒤 귀로(9.3).
  - 짧은 곡은 지금처럼 `Music` 버스로 난다: 설정의 음악 칸을 따르고, Voice · Signal의 숙임(버스의 `Duck`)도 받는다(7.1 H6 — 말소리가 음악 위).
- **6134 짧은 곡의 재생기 둘 · 장면 넘김.** 짧은 곡 재생기를 둘로 하고 번갈아 쓴다. `sting_player`는 "지금 짧은 곡의 재생기"를 가리키는 이름으로 남긴다(T6043 [5]가 그 이름으로 `finished`를 낸다). 재생기마다 세기(0~1)를 두고 `_process`에서 옮긴다(층과 같은 꼴, `linear_to_db`).
  - 새 짧은 곡이 들어서면 울리던 다른 재생기는 `STING_FADE_SEC` 0.5초에 잦아들고 다 내려가면 멈춘다. 새 곡은 세기 1로 바로 선다(짧은 곡의 머리는 깎지 않는다).
  - `enter_scene`은 울리던 짧은 곡을 0.5초에 잦아들게 하고 두 층의 `dip_target`을 0으로 돌린다(앞 장면의 물러남이 새 장면의 곡에 남지 않게). 새 장면이 그 뒤에 거는 짧은 곡(정산의 띠 · 폐점의 장)은 다른 재생기에서 선다.
  - 끝남(`finished`)은 지금 재생기의 것만 물러남을 푼다 — 잦아드는 옛 곡이 끝나도 새 곡의 물러남은 남는다.
  - 까닭: 막의 곡이 10~15초라 다음 날 카운터로 넘어갈 때 곡이 남거나 뚝 끊기기 쉽다. 정산(3~6초)에서 바로 폐점으로 넘어갈 때도 같다. 되돌리기 쉬움(상수 하나 · 재생기 하나).
- **6135 막의 순간 — 거는 때.** `SoundKeys`에 `const ACT_STING_FROM := 2`와 `static func story_sting(chapters: Array, summary: Dictionary) -> StringName`:
  1. `summary.story_opened`의 장이 `chapters`에 있고, `act >= ACT_STING_FROM`이고, 그 막의 첫 장(목록의 첫 장이거나 바로 앞 장의 `act`가 더 작음)이면 `&"sting_act"`.
  2. 아니고 `story_opened`가 빈 글이 아니거나 `story_ended`가 빈 사전이 아니면 `&"sting_chapter"`(없는 장 이름 · 빈 목록도 여기 — 지금과 같음).
  3. 아니면 `&""`.

  `closing.gd`: `_play_sounds(summary: Dictionary, chapters: Array = [])` — `_ready`가 `day.schedule.chapters`(일정이 없으면 빈 목록)를 넘기고, 조건 줄을 `var cue := SoundKeys.story_sting(chapters, summary)` · `if cue != &"":`로, `SoundKeys.sting(&"sting_chapter")`을 `SoundKeys.sting(cue)`로. 장의 쪽 소리 · 장부 0.6초는 막에서도 같다(6052).
  - 막 표시 플래그(`story.act.<n>`)가 아니라 장의 데이터로 본다: 그 플래그는 옛 저장에도 채워 넣으니(2184) "오늘 섰다"를 알려 주지 않는다.
  - `ACT_STING_FROM` 2의 까닭: 화면이 막을 글로 보이는 것은 2막부터다(2185 — 1막은 "N장"). 소리는 화면이 보인 것을 따른다. 1장이 열리는 날은 다른 장처럼 `sting_chapter`. 1로 바꾸면 1장이 열리는 폐점(지금 4일차)도 막의 곡 — 상수 한 줄.
  - 막의 끝(그 막의 마지막 장이 끝나는 폐점)에는 막의 곡을 두지 않는다 — 다음 막의 첫 장이 열리는 날과 둘로 나뉘면 무거운 곡이 짧은 사이에 두 번 난다. 마지막 장이 끝나는 날(엔딩)도 지금은 `sting_chapter`, 엔딩의 곡은 그 장면이 생길 때(BACKLOG A05-2).
  - 소리 없음: 다시 청함(`story_retry_day`), 첫머리의 글(카운터의 프롤로그 판), 연계의 매듭, 도시 소식. 바이블 10.2에 줄을 더한다(C3).
  - 지금 데이터는 모두 1막이라 `sting_act`가 실제로 나는 날은 0이다 — T6130 ⑤가 정보 줄로 센다.
- **6136 환경음 설명문의 규칙(바이블 11.6을 고침 — 부록 A).** ① 무대 그림의 때와 보이는 것을 따른다: 세 무대 모두 해 질 녘(그림 프롬프트 5행)이고, 뒷골목은 쇠 간판, 안뜰은 우물 · 나무, 광장은 분수가 보인다 — 설명문 A에 그 물건의 소리를 하나씩 넣는다(광장에 분수, 뒷골목에 간판). ② 자리마다 후보 둘: A = 지금 글(고친 꼴, 낱소리 있음), B = 고요한 꼴(낱소리를 거의 빼서 결투 쪽에서 안전한 길). ③ 시험 줄에 하나 더: **결투의 낱소리(종 · 사슬 · 두레박 · 간판)가 E3로 고른 신호의 음색과 닮으면 그 후보는 떨어진다** — 결투 중 낱소리를 예비 동작의 소리로 잘못 들으면 원칙 4가 깨진다(4.3 3과 같은 줄기). 그래서 A1은 E3 · M3를 고른 뒤 그 위에서 듣는다(M3-A "음악 없음"을 고르면 환경음이 결투의 유일한 바탕이다). ④ 낱소리는 60초에 한두 번, 반복 점 근처에 두지 않는다.
- **6137 막의 설명문(바이블 11.2 M6을 고침 — 부록 B).** "장의 글에 낱말을 더한다"를 막 후보 둘의 온전한 글로 바꾼다(사용자가 그대로 붙여 넣게). 곡이 나는 때는 막이 끝날 때가 아니라 새 막이 열릴 때(6135)이니 "the end of an act"를 "a turning point between two acts of a long story"로.
- **6138 설정의 음량 칸은 넷 그대로.** 음악 칸이 `Music` · `Ambience`를 함께 움직인다(6046). 짧은 곡도 음악 칸. 환경음 칸을 따로 두면 설정 화면 · UI 152장 · `settings_tests`가 바뀐다 — 사용자가 원하면 새 계획(BACKLOG A05-3).
- **6139 테스트 자리.** T6130~T6134를 `tests/audio_tests.gd`에 더한다(도우미 `_music_sound` · `_hook_autoload` · `_timeline`을 그대로 쓴다). `run_tests.gd`의 `TEST_FILES` · `tests/impact.psd1`은 바뀌지 않는다. 파일 머리 주석의 범위 줄에 "T6130~T6134(A05)"를 더한다.

## 작업 목록

코드는 메인이 Sonnet 구현자에게 커밋 단위로 맡긴다(구현자 지시문 꼴 — Edit로만, 다시 읽지 않기, 새 이름은 Grep, 범위 밖은 보고만). 커밋마다 "확인"의 한 줄을 그 트리에서 돌린다. "확인" 절의 diff 0 파일은 어느 커밋에서도 고치지 않는다.

### 작업 0 — 바탕

- `C:\godot\bravi-sound`에서 `git switch -c sound-A05 d188af5`(이미 있으면 그 가지). 믿는 바탕은 A04 끝의 `-Full` 기록(빠른 층 355) — V0을 따로 돌리지 않는다.
- 새 이름 Grep(`scripts/` · `tests/` · `scenes/` · `data/`): `STING_DIPS` · `STING_FADE_SEC` · `ACT_STING_FROM` · `story_sting` · `place_of` · `ambience_place` · `T613` → 0이어야 한다. `StageData`에 `ambience`라는 칸 · 함수가 없는지, `place_of`가 다른 `class_name`의 정적 함수와 겹치지 않는지.

### C1 — 짧은 곡의 물러남 · 재생기 둘 · 넘김 (거는 때는 아직 그대로)

| 대상 | 할 일 |
|---|---|
| `scripts/sound.gd` | 6133: `STING_DIPS` · 큐별 `dip_target`(두 층) · `_on_sting_finished`가 두 층을 0으로. 6134: `STING_FADE_SEC` 0.5, 짧은 곡 재생기 둘(`_sting_players`) · 세기 · 지금 번호, `sting_player`는 지금 재생기, `_process`에서 세기를 옮기고 0이면 멈춤, `enter_scene`의 잦아듦 · `dip_target` 0, 끝남은 지금 재생기의 것만. 머리 주석 2행에 "짧은 곡(A05 6133 · 6134)" |
| `tests/audio_tests.gd` | T6131 · T6132, 머리 주석 |

완료 확인: check.ps1 OK. 빠른 층 = 355 + 2. T6043(짧은 곡 −10 dB · 끝나면 0) · T6048 그대로 통과. UI 152장 · 스모크 · storygold SAME.

### C2 — 거는 때: 막의 곡 · 무대 칸

| 대상 | 할 일 |
|---|---|
| `scripts/sound_keys.gd` | 6135: `ACT_STING_FROM` · `story_sting` |
| `scripts/economy/closing.gd` | 6135: `_play_sounds(summary, chapters := [])`, `_ready`가 `day.schedule.chapters`(없으면 `[]`)를 넘김, 조건 · 큐 두 줄. 91행 주석에 "장 · 막(6135)" |
| `scripts/duel/stage_data.gd` | 6132: `ambience` 칸(주석 한 줄 — "비면 파일 이름, 다른 무대의 소리를 빌릴 때"), `static func place_of` |
| `scripts/duel/duel_scene.gd` | 6132: `_stage_place()`의 마지막 두 갈래(경로 빈 무대 · 파일 이름)를 `return StageData.place_of(stage)`로. 182행 주석에 "(6132 — 무대의 ambience 칸)" |
| `tests/audio_tests.gd` | T6130 · T6133 · T6134 |

완료 확인: check.ps1 `-Full` OK(마지막 코드 트리). 빠른 층 = 355 + 5, 통계 층 9 그대로, 스모크 · 카운터 걸음 · storygold 42 · 100(+ 500 단계가 돌면 그것도) · 상대 · 패턴 SAME, UI 152장 SAME. "확인" 절의 diff 0 줄이 빈 출력.

### C3 — 문서

- `docs/style/SOUND_BIBLE.md`(절 번호 그대로):
  - 4.2 표: `sting_chapter` 줄 메모에 "2막 · 3막의 첫 장이 열리는 날은 `sting_act`가 대신(6135)". `sting_act` 줄의 자리를 "폐점에서 2막 · 3막의 첫 장이 열릴 때(카드의 머리가 'm막 1장'이 되는 날, 6135). 막의 끝 · 1장에는 두지 않는다"로.
  - 7.1 H6 줄 끝: "(물러남 — 정산 · 장 −10 dB, 막 −24 dB와 환경음 −6 dB, 9.7)".
  - 9.5 환경음 줄: "무대는 `StageData.ambience`(비면 무대 파일 이름 — 6132)".
  - 9.7 끝에 글머리 둘: "짧은 곡의 물러남(6133): 큐마다 [반복 곡, 환경음] — 정산 셋 · 장 [−10, 0], 막 [−24, −6]. 끝나면 둘 다 0. 값은 임시." · "짧은 곡의 재생기 둘(6134): 새 짧은 곡이나 장면 넘김이 울리던 짧은 곡을 0.5초에 잦아들게 한다."
  - 10.2 표에 줄 넷: 장을 다시 청함(이야기 — 다시 청함) · 첫머리의 글(이야기 — 첫머리) · 연계의 매듭 · 도시 소식 — "글이 알린다. 실패의 연기나 작은 소식에 곡을 붙이면 장의 곡이 가벼워진다(6135)". 막의 끝 — "다음 막이 열리는 날에 막의 곡이 난다. 둘로 나누면 무거운 곡이 짧은 사이에 두 번(6135)".
  - 11.2 M6: 부록 B의 표로 갈음(장 A · B는 그대로, 막 A · B 줄을 더하고 표 머리의 괄호 글을 지움).
  - 11.6 A1: 부록 A의 표 · 시험 줄로 갈음.
  - 13절 A05 줄 끝에 "→ 계획 A05에서 섬(결정 6130~)".
- `docs/rules/art-and-folders.md`의 소리 파일 줄(또는 무대 데이터 줄)에 한 줄: "무대의 환경음은 `assets/audio/ambience/amb_<무대 파일 이름>.ogg` — 제 파일이 없으면 `StageData.ambience`로 다른 자리를 빌린다(6132)". `docs/rules/commissions.md`의 메인 스토리 장 절에 한 줄: "새 막의 첫 장(`act`가 오르는 장)이 열리는 폐점은 막의 짧은 곡(6135)". `docs/rules/workflow.md`의 소리 줄에 "환경음 · 장 · 막 — T6130~T6134(`audio_tests`)".
- `docs/DECISIONS.md` "## 계획 A05" 절(6130~6139 · 실행 줄), `docs/BACKLOG.md` 새 줄 셋 — A05-1 카운터 환경음의 저녁 변주(폐점은 저녁 — 고른 `amb_counter`가 아침 같으면), A05-2 엔딩의 곡(늘 해냄 엔딩 장면이 생길 때 — 4.2 "(나중) 엔딩"), A05-3 환경음 음량 칸을 따로(사용자가 원하면, 6138). `docs/PROGRESS.md` 끝, `docs/reports/A05-ambience-and-act-moments.md`(4번에 "사용자 결정 필요"의 되돌릴 거리), `docs/HANDOFF.md` 사운드 갈래 문단(다음 · 가지 `sound-A05` · 공용 합침은 A02 1차 축 뒤 A03 · A06 · A04 · A05 함께 — 그때 아래 "다른 갈래에 알릴 파일" 표를 스토리 · 규칙 갈래 알림 줄로 옮긴다) — 앞 A04 문단은 `docs/HANDOFF_HISTORY.md` 머리로. `CLAUDE.md`는 고치지 않는다(요약이 바뀌지 않는다).

## 테스트 (`tests/audio_tests.gd`)

헤드리스는 소리를 못 들으니 `Sound.history`와 재생기의 `volume_db` · 층의 `dip`을 읽는다. 시험 `Sound`는 `_music_sound()`(곡 · 짧은 곡 · 환경음 무음 흉내) 또는 `_sound()`(파일 없음), 시간은 `s._process(dt)`를 손으로. 짧은 곡의 끝은 T6043 [5]처럼 `finished.emit()`으로 낸다(18 ms 무음이 헤드리스에서 저절로 끝나는지에 기대지 않는다). 막을 쓰는 장은 테스트가 짓는다: `StoryChapter.new()`에 `id`와 `act`만 — c1(1) · c2(1) · c3(2) · c4(2) · c5(3).

| ID | 무엇 |
|---|---|
| T6130 | `story_sting`(6135, 장면 없음): ① `{}` → `&""`, `{"story_retry_day": 30}` → `&""`, `{"story_ended": {}}` → `&""`. ② 연 장 c1 → `sting_chapter`(1막 — `ACT_STING_FROM` 2), c2 → `sting_chapter`, c3 → `sting_act`, c4 → `sting_chapter`, c5 → `sting_act`. ③ 끝난 장만 `{"story_ended": {"chapter": "c2", "end": "kept"}}` → `sting_chapter`, 끝난 c2 + 연 c3 → `sting_act`, 끝난 c3 + 연 c4 → `sting_chapter`. ④ 연 장 `"x"`(목록에 없음) → `sting_chapter`, 빈 목록 + 연 c3 → `sting_chapter`. ⑤ 데이터 — `load(Session.SCHEDULE_PATH)`(파일 머리의 `Session` 프리로드)의 `chapters`마다 그 장을 연 요약으로 부르고 `sting_act`가 되는 장의 수를 정보 줄로(지금 0 — 단언하지 않음), 모든 결과가 `STINGS` 안 |
| T6131 | 물러남(6133): ① `_music_sound()` · `enter_scene(&"closing")` · `_process(1.1)` 뒤 `sting(&"sting_act")` 참, `_process(1.0)` → 곡의 지금 재생기 −24 dB(± 0.1) · 환경음의 지금 재생기 −6 dB(± 0.1). `sting_player.finished.emit()` · `_process(1.0)` → 둘 다 0(± 0.1). ② 같은 꼴로 `sting_chapter` · `sting_settle_part` → −10 / 0. ③ `sting_act` 뒤 0.3초에 곡 −10(± 0.2) — 속도가 지금과 같다(33 dB/초). ④ 파일 없음(`_sound()`에 곡 · 환경음만 흉내) → `sting(&"sting_act")` 거짓, 두 층 `dip_target` 0, history에 `{key sting_act, path ""}` 한 줄 |
| T6132 | 재생기 둘 · 넘김(6134): ① `_music_sound()` · `enter_scene(&"settlement")` · `sting(&"sting_settle_full")`, 첫 재생기 A = `sting_player`, `_process(0.3)` 뒤 `enter_scene(&"closing")` → 두 층 `dip_target` 0, A의 세기 0.25초 뒤 0.5(± 0.05 — `volume_db` ≈ −6.0), 0.55초 뒤 A가 멈춤(`playing` 거짓 또는 `volume_db` = `MIN_DB`). ② 넘김 바로 뒤 `sting(&"sting_chapter")` → 재생기 B ≠ A가 `sting_player`, B의 `volume_db` 0(± 0.1), 곡 `dip_target` −10. ③ 장면 넘김 없이 `sting(&"sting_chapter")` 다음 `sting(&"sting_act")` → 앞 재생기가 잦아들고, 앞 재생기의 `finished.emit()` 뒤에도 곡 −24 · 환경음 −6이 남음, 지금 재생기의 `finished.emit()` 뒤 둘 다 0으로. ④ history의 짧은 곡 줄은 부를 때마다 하나(`slot` `sting`), 잦아듦은 줄을 남기지 않는다 |
| T6133 | 무대 칸(6132): ① `data/stages/*.tres` 셋 — `ambience`가 비고 `place_of`가 파일 이름이며 `AMBIENCE_PLACES` 안. ② `StageData.new()`에 `ambience = &"court"` → `court`(경로가 비어도), 칸이 빈 `StageData.new()` → `&""`, null → `&""`. ③ `data/stages/` 안의 모든 무대: `ambience`가 비지 않으면 `AMBIENCE_PLACES` 안(실패), 비었는데 파일 이름이 목록 밖이면 정보 줄 "환경음 없는 무대 <이름>"(실패 아님 — 새 무대는 제 파일을 만들기 전 조용할 뿐) |
| T6134 | 폐점의 막(6135, `_hook_autoload` 아래 T6048의 폐점 꼴로 화면을 짓고): ① `closing.call("_play_sounds", {"story_opened": "c3", "rent": 60, "medical": 0, "profit": 10}, 장 다섯)` → 1.6초 시간선에서 `closing_chapter_page` [0.0] · `sting_act` [0.0] · `sting_chapter` 없음, 장부 줄 0.6 · 0.9초. ② `"c4"` → `sting_chapter` [0.0] · `sting_act` 없음. ③ 장 사건 없는 요약 → 쪽 · 짧은 곡 0, 장부 0초부터. ④ 인자 없이 `{"story_opened": "x", …}`(T6048의 부름) → `sting_chapter` 그대로 |

## 확인

- 한 줄(커밋마다 그 트리에서): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn sound-A05 -Budget 450` — `PARTIAL`이면 같은 명령을 다시. C2 뒤 마지막 코드 트리는 같은 줄에 `-Full`. C3은 문서뿐이라 그 기록을 쓴다.
- 기대 요약(C2 뒤 `-Full`): `CHECK: OK`. 빠른 층 = 355 + 5(T6130~T6134 모두 통과), 통계 층 9 그대로. 스모크 · 카운터 걸음 · storygold 42 · 100 · 상대 · 패턴 SAME, UI 152장 SAME.
- diff 0: `git diff --stat d188af5 -- scripts/ai scripts/commission scripts/story scripts/ui scripts/day_ui.gd data scenes project.godot` 빈 출력. `scripts/duel`은 `stage_data.gd` · `duel_scene.gd`만, `scripts/economy`는 `closing.gd`만(`git diff --stat d188af5 -- scripts/duel scripts/economy`가 그 셋).
- 창 확인(playtester)은 두지 않는다 — 파일이 0개라 들을 것이 없고 화면은 바뀌지 않는다. 환경음 · 장 · 막의 손맛(물러남의 깊이, 낱소리가 신호처럼 들리지 않는가)은 A02의 A1 · M6 파일이 들어온 뒤 사용자가 게임에서.

## 다른 갈래에 알릴 파일

A03 · A06 · A04와 함께 공용에 합칠 때 이 표를 HANDOFF의 스토리 · 규칙 갈래 알림 줄로 옮긴다. 판정 · 채점 · 일정 코드와 의뢰 · 날 · 장 · 무대 데이터는 0줄.

| 파일 | 바뀜 | 겹칠 갈래 |
|---|---|---|
| `scripts/duel/stage_data.gd` | `ambience` 칸 · `place_of` | 스토리 — **새 무대를 세우면 환경음은 `amb_<무대 파일 이름>.ogg`, 없으면 `ambience`로 빌림**(비워도 깨지지 않는다 — 조용할 뿐) |
| `scripts/duel/duel_scene.gd` | `_stage_place()` 한 줄 · 주석 | 규칙(결투 화면) |
| `scripts/economy/closing.gd` | `_play_sounds`의 인자 · 두 줄, `_ready` 한 줄 | 스토리(폐점 카드) |
| 장 데이터 `data/story/*.tres` | (고치지 않음) | 스토리 — **2막 첫 장의 `act`를 2로 적으면 그 장이 열리는 폐점에서 막의 곡이 난다.** 막을 글로 보이는 규칙(2185 — 1막은 "N장")이 바뀌면 `SoundKeys.ACT_STING_FROM`을 다시 본다 |
| `scripts/sound.gd` · `scripts/sound_keys.gd` | 짧은 곡 · `story_sting` | 드묾 |
| `tests/audio_tests.gd` | T6130~T6134 | 드묾 |

## 위험

- **헤드리스의 재생 상태**: 무음 흉내가 곧 `finished`를 내거나 `playing`이 켜지지 않으면 T6132의 "멈춤"을 볼 수 없다 — 세기 · `volume_db`로 단언하고, `playing`은 보조로(A04의 위험 줄과 같은 처리). 그래도 흔들리면 실행 줄에 적고 세기만 단언한다.
- **`sting_player`의 뜻이 바뀜**: 지금 재생기를 가리키는 이름으로 남기니 T6043 [5]는 그대로지만, 다른 테스트가 그 이름을 붙잡아 두고 재생기가 바뀐 뒤에 쓰면 엇갈린다 — 구현자가 `sting_player`를 Grep해 보고만 한다.
- **`_play_sounds`의 인자**: 스토리 갈래가 폐점의 같은 함수를 고치면 합칠 때 겹친다(두 줄). "다른 갈래에 알릴 파일" 표에 둔다.
- **막의 곡이 한 번도 안 나는 동안**: 지금 데이터는 모두 1막이라 `sting_act`는 테스트로만 선다. 2막 첫 장이 들어올 때 T6130 ⑤의 정보 줄이 1이 되는지 스토리 갈래가 본다(알림 표).
- **환경음의 낱소리가 신호처럼 들림**: 코드로는 막을 수 없다 — 6136 ③의 시험 줄과 후보 B(고요한 꼴)가 그 길이다.

## 사용자 결정 필요

- 막는 질문은 없다. 아래는 정해 두고 보고서 4번에서 뒤집을 수 있다 — 무엇이 달라지는지:
  - 6135 `ACT_STING_FROM` 2(1장이 열리는 날은 장의 곡): 1로 하면 1장이 열리는 폐점(지금 4일차)이 막의 곡 — 상수 한 줄 · T6130 ② 한 칸.
  - 6135 막의 끝에는 곡 없음: 두려면 `story_sting`에 한 갈래(끝난 장이 그 막의 마지막이고 다음 장의 막이 더 큼) — 새 계획 없이 덧계획.
  - 6133 물러남 값(정산 · 장 −10 / 0, 막 −24 / −6): 파일이 들어온 뒤 귀로 — 표 한 줄씩.
  - 6134 장면 넘김에 짧은 곡을 0.5초에 내림: 다음 장면까지 이어 울리기를 원하면 `enter_scene`의 한 줄.
  - 6131 카운터 환경음은 아침 · 저녁 한 파일, 6138 환경음 칸은 음악 칸을 따름 — BACKLOG A05-1 · A05-3.

## 부록 A — 바이블 11.6 A1을 갈음할 글(6136, C3이 옮김)

머리 줄은 지금 그대로("설명문(+ 효과음 꼬리, `no voices.`는 `no clear speech.`로 바꾼다)"). 표를 아래로.

| 자리 | A 낱소리 있음 | B 고요한 꼴 |
|---|---|---|
| `amb_counter` | `Quiet interior ambience of a small wooden shop in an old stone city: faint street murmur through a closed door, an occasional distant cart wheel on cobblestones, a soft creak of wood. No music, no animals. About 60 seconds, seamless loop.` | `Near-silent interior room tone of a small wooden shop: a very soft, steady hush, now and then a single faint creak of a floorboard or a shelf. No street sounds, no music, no animals. About 60 seconds, seamless loop.` |
| `amb_alley` 뒷골목 | `Back-alley ambience in an old stone city at dusk: soft wind between plastered walls, an iron shop sign creaking softly on its bracket now and then, a slow water drip, very distant muffled voices. No crowd, no music, no animals. About 60 seconds, seamless loop.` | `Very quiet narrow alley at dusk: a low, steady breeze between close walls, and once or twice a faint creak of a hanging iron sign. No voices, no crowd, no music, no animals. About 60 seconds, seamless loop.` |
| `amb_court` 안뜰 | `Enclosed stone courtyard at dusk: gentle wind in a single big tree, a well chain creaking once, a far-off bell. No crowd, no music, no animals. About 60 seconds, seamless loop.` | `Very quiet enclosed stone courtyard at dusk: leaves rustling faintly in a single tree, a wooden bucket swaying softly on a well rope once. No bells, no voices, no music, no animals. About 60 seconds, seamless loop.` |
| `amb_piazza` 광장 | `An empty town square after sunset: open wind, a stone fountain trickling softly nearby, a distant church bell tolling once, faint footsteps far away. No crowd, no cheering, no music, no animals. About 60 seconds, seamless loop.` | `A quiet town square after sunset: only a stone fountain trickling steadily and a soft open breeze. No bells, no footsteps, no voices, no music, no animals. About 60 seconds, seamless loop.` |

표 밑 글(지금의 "후보는 자리마다 하나 …" 문단을 갈음):

- 후보는 자리마다 둘: A는 그림에 보이는 물건의 낱소리를 하나씩 품고(뒷골목 쇠 간판 · 안뜰 우물과 나무 · 광장 분수 — 무대 그림 프롬프트의 5행, 세 무대 모두 해 질 녘), B는 낱소리를 거의 뺀 고요한 꼴이다(6136).
- 시험: ① 반복 이음이 들리는가. ② 구경꾼 · 환호로 들리는 것이 없는가(결정 190). ③ 상대의 신호를 가리지 않는가. ④ **결투의 낱소리(종 · 사슬 · 두레박 · 간판)가 E3로 고른 신호의 음색과 닮지 않았는가 — 닮으면 그 후보는 떨어진다**(결투 중 낱소리를 예비 동작의 소리로 잘못 들으면 원칙 4가 깨진다). 그래서 A1은 E3 · M3를 고른 뒤 그 위에서 듣는다 — M3-A(음악 없음)를 고르면 환경음이 결투의 유일한 바탕이다. ⑤ 낱소리는 60초에 한두 번, 반복 점 근처에 없는가.
- 무대의 때가 그림과 다르면 설명문의 때를 고친다. 새 무대는 `amb_<무대 파일 이름>`(9.5), 제 파일 전에는 `StageData.ambience`로 빌린다(6132).

## 부록 B — 바이블 11.2 M6을 갈음할 표(6137, C3이 옮김)

표 머리의 "설명문(장 — 막은 길이를 12~15초로, …를 더한다)"를 "설명문"으로 줄이고, 장 줄 둘은 지금 글 그대로 둔다.

| 후보 | 큐 | 시험하는 것 | 설명문 |
|---|---|---|---|
| A | `sting_chapter` | 비올이 묻고 류트가 답함 | (지금 글 그대로) |
| B | `sting_chapter` | 류트 홀로, 긴 여운 | (지금 글 그대로) |
| A | `sting_act` | 같은 물음과 답을 낮은 비올이 받쳐 길게 | `Short instrumental motif, about 13 seconds, a turning point between two acts of a long story, heavier and slower. A tenor viol plays a slow four-note phrase in D minor, a bass viol enters beneath it with a long low note, and a lute answers with the same four notes, ending on a long ringing low D. Solemn and quiet, like closing one old book and opening the next. No percussion.` |
| B | `sting_act` | 류트 홀로, 같은 구절을 한 옥타브 아래로 되풀이 | `Short instrumental motif, about 13 seconds, a turning point between two acts of a long story, heavier and slower. A solo lute plays a slow, grave phrase in D minor, then repeats it an octave lower and lets a low D ring for a long time. No other instruments.` |

표 밑 글에 한 줄 더: "장과 막은 같은 후보 글자로 짝지어 고른다(장 A면 막 A) — 막이 장의 동기를 낮고 길게 되풀이해 들려야 둘이 한 이야기의 소리로 묶인다. 막의 곡은 새 막의 첫 장이 열리는 폐점에서 난다(6135)."

## 실행 기록

- 커밋: 계획 v1 `78e0b7d`(검토 1회 — design · tech APPROVE) · C1 `9938229` · C2 `7d8bb35` · C3(문서).
- 실행 차이 둘: C1 — T6132의 `var mark :=` 타입 추론 파싱 오류를 메인이 `int`로. C2 — T6134에 화면을 지은 뒤 `_ready`의 장부 소리를 먼저 흘리는 줄을 메인이 더함(첫 실행에서 시간선이 섞임). 검토 비차단은 `amb_court` B의 두레박 삭제(부록 A → 바이블 11.6)와 잦아드는 재생기를 다시 잡을 때 세기 · 페이드 되돌림(C1)으로 받았다.
- 확인: C1 check.ps1 OK(빠른 357 · UI 152). C2 `check.ps1 -Full` OK — 빠른 355 + 5 = 360 · 통계 9 · 스모크 · 카운터 · storygold 42 · 100 · 상대 57 · 패턴 125 · UI 152 같음, diff 0 줄 빈 출력. INFO: 실제 일정 5장 중 `sting_act`가 나는 장 0. 결정 6130~6150, 보고서 `docs/reports/A05-ambience-and-act-moments.md`.
