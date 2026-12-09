# SOUND_BIBLE — Bravi의 소리

이 문서는 5단계(사운드)와 그 뒤의 소리 작업이 먼저 읽는 규칙 · 판정 · 소리 목록 · 설명문 · 고르는 절차다. 소리를 만들거나 바꾸기 전에 "한눈에"를 읽고, 만들 소리를 10절(목록)이나 11절(축)에서 찾은 뒤, 12절의 절차로 고른다.
지금은 **초안**이다: 11절의 축을 사용자가 듣고 고르면 2절의 표가 차고, 그 축이 굳히는 절의 "(고르면 굳는다)"가 값으로 바뀐다. 이 게임의 소리는 2026-12-09에 처음부터 새로 짜기 시작했다(사용자 "아예 처음부터 시작한다고 생각해줘").

## 한눈에

1. 류트가 중심, 비올(베이스 · 테너)이 곁. 효과음과 환경음도 류트의 방 — 나무 몸통의 따뜻함, 거트 줄, 마르고 가까운 작은 방 — 에 맞춘다(4 · 5절).
2. 소리는 그림의 재질을 따른다. 양피지는 종이, 잉크는 깃펜, 카운터는 나무, 칼은 쇠. 그림에 없는 재질의 소리는 만들지 않는다(6절).
3. 결투 음악에는 또렷한 박이 없고 상대의 상태에 반응하지 않는다. 예비 동작음은 결투 음악에 없는 음색이다(4.3절).
4. 소리를 꺼도 읽힌다: 판정 소리는 화면 표지와 같은 순간에 나고 화면보다 먼저 알리지 않는다. 같은 예비 동작은 늘 같은 소리 · 같은 높이(5 · 9.6절).
5. 승패를 축하하지 않는다. 보상의 음악은 정산의 충족도에 단다. 피 · 살 찢김 · 비명은 없다(4.2 · 5절).
6. 들림 위계: 상대의 신호 > 판정 결과 > 내 행동 > 말소리 > UI > 음악 > 환경음. 신호는 크기가 아니라 음색으로 들린다(7절).
7. 말소리는 뜻 없는 짧은 웅얼거림. 대사는 한 자씩 흐르고 음절은 흐름에 맞춰 난다. 인물은 묶음 · 높이 · 빠르기 세 칸의 데이터 하나를 가리킨다. 결투 중에는 없다(8절).
8. 효과음은 WAV 44.1 kHz 모노, 음악 · 환경음은 OGG. 판정 순간의 소리는 앞 무음 5 ms 이하(9절).
9. 소리 목록은 게임의 규칙과 화면에서 뽑았다 — 열쇠마다 근거가 있고, 넣지 않은 순간에는 까닭이 있다(10절).
10. 설명문은 영어, 게임 · 작곡가 · 곡명을 넣지 않는다. 다른 작품의 소리를 생성에 넣지 않는다(3 · 11절).

## 1. 쓰임과 고치는 법

| 문서 | 정본인 것 | 고치는 차례 |
|---|---|---|
| `docs/style/SOUND_BIBLE.md` | 소리의 규칙, 재질 대응, 위계, 기술 규칙, 소리 목록(열쇠 · 근거 · 결 · 길이 · 위계), 설명문 원문, 고른 것 | 규칙이 바뀌면(사용자 결정, `DECISIONS.md`에 한 줄) 이 파일을 고친다. 고른 결과는 2절 표에 한 줄 더하고 그 축이 굳힌 절을 같은 일에서 고친다. 게임에 새 순간이 생기면(새 규칙 · 새 화면) 10절에 줄을 더한다 |
| `assets/MANIFEST.md` | 파일마다의 기록(경로 · 용도 · 길이 · 상태 · 출처) | 파일을 넣거나 바꿀 때(9.5절) |
| `docs/DECISIONS.md` | 결정의 경위(사용자 답의 원문) | 결정마다 |

- **절 번호를 바꾸지 않는다**(결정 6000): 계획 · 보고서 · MANIFEST가 "SOUND_BIBLE 10절" 꼴로 가리킨다. 새 절은 끝에 더한다.
- 그림의 기준(`docs/STYLE_BIBLE.md`)과 어긋나 보이면 그림이 앞선다 — 소리가 재질을 따르기 때문이다(6절). 재질이 그림에서 바뀌면 6절을 고친다.
- 게임의 규칙(`docs/rules/`)과 어긋나 보이면 규칙이 앞선다 — 소리는 규칙이 정한 순간에 붙는다(10절).
- 설명문을 고칠 때는 원문을 지우지 않고 다음 후보로 더한다(A → A2). 무엇을 들어 보고 버렸는지가 남아야 다음 판이 같은 길을 다시 걷지 않는다.

## 2. 고른 것

고를 판(12절)의 결과다. 한 축에 한 줄, 고른 뒤 바뀌면 줄을 더한다(지우지 않는다).

| 축 | 고른 후보 | 날짜 | 생성 설정(도구 · 길이 · 영향 · 출력) | 굳힌 절 | 메모(사용자의 말) |
|---|---|---|---|---|---|
| ★E1 칼끼리 | B — 쇠 + 류트 몸통의 따뜻한 울림 | 2026-12-09 | Sound Effects `eleven_text_to_sound_v3` · 0.5초 · 영향 0.5 · MP3 44.1 kHz 192 | 5절 "칼끼리" 줄(따뜻하고 둥근 울림 — 그대로), E1 열쇠 다섯의 글자 B(10.3절) | 1차 판 "E1: B" |
| ★E2 받아냄 | C — 류트의 배음 | 2026-12-09 | 같은 도구 · 1.0초 · 영향 0.5 · MP3 44.1 kHz 192 | 4.3절 6(결투에서 류트의 음은 "받아낸 순간"의 것), E2 열쇠 넷의 글자 C, 높이는 으뜸음 D(4.4) | 1차 판 "E2: C" |
| ★U1 종이 · 깃펜 | A — 양피지 톡 · 펼침 · 깃펜 서명 | 2026-12-09 | 같은 도구 · 0.5초(`counter_accept` 1.0초) · 영향 0.5 · MP3 44.1 kHz 192 | U1 열쇠의 글자 A(10.3절), UI 크기 7.2절 −18 · −20 그대로 | 1차 판 "U1: A" |
| ★M1 · ★M3 · ★E3 · ★V1 | 1차 모두 떨어짐 → 2차 후보(11.7절) | 2026-12-09 | — | — | M1 "A는 너무 희망차고 C는 너무 무거움, B는 너무 밝음 — 긴장감이 생기지만 약간 가벼운 느낌" · E3 "그나마 B에 가까움"(덜 또렷함 · 숨소리가 어색함 · 너무 큼 · 거슬림) · M3 "E3가 다 별로라 판단하기 힘듦" · V1 음절이 들쭉날쭉, 웅얼거림 자체를 바꿈 |
| ★M1 메인 테마 | E — 절제한 갈리아르드(D단조 · 약 100 BPM · 세 박, 류트 + 테너 비올의 낮은 선) | 2026-12-09 | Eleven Music `music_v2_5` · 100초 · 악기만 · MP3 44.1 kHz 192 | 4.4절 으뜸음 D · 단조, 4.1절 앙상블(류트 하나 + 비올 하나), `mus_title`과 `mus_counter`가 같은 곡(M2 축을 닫음, 6168). D는 결투의 앞뒤(6173) | 2차 판 "M1: E — D는 전투에서, E는 카운터에서 쓰면 좋을거 같음" |
| ★M3 결투의 짜임 | C — 낮은 류트의 고르지 않은 홑음 + 부드러운 비올 드론(평소의 `mus_duel`). B(비올 드론) · D(비올의 끊긴 구절)는 예외 결투의 곡 | 2026-12-09 | 같은 도구 · 150초 | 4.3절 3 · 6(결투 바탕에 류트가 듦), 결투 곡은 판마다 고를 수 있음(C 기본 · B · D 예외 — 고르는 칸과 거는 코드는 다음 계획, 6169) | 2차 판 "M3: C — 일반적인 상황에선 C, B · D도 쓰일 수 있는 예외적인 전투를 만들면 좋겠음(새 상황을 만들기보다 의뢰 같은 데서 이런 상황에 들어가면 좋겠다 하는 부분을 찾고, 없으면 새로)" |
| ★E3 신호 | E — 옷자락(모직 소매 · 망토), 밀치기는 구두 끌기 | 2026-12-09 | Sound Effects `eleven_text_to_sound_v3` · 0.5 / 1.0 / 0.7초 · 영향 0.5 · MP3 44.1 kHz 192 | H1의 음색은 천(+ 가죽 · 밑창) — 결투 음악의 류트 · 비올에 없는 음색(4.3절 3), E3 열쇠 다섯의 글자 E(10.3절, 6171) | 2차 판 "E3: E" |
| ★V1 웅얼거림 | E — 깃펜 긁음 한 획(U1-A 서명과 같은 재질) | 2026-12-09 | 같은 도구 · 0.5초 · 같은 설명문으로 넷 | 8.1절 만드는 길(사람 목소리 대신 깃펜, 6172) | 2차 판 "V1: E" |

## 3. 참고와 금지

방향(사용자, 2026-12-08): 악기는 류트가 중심, 비올은 곁. 소리는 그림의 재질을 따른다. 레퍼런스는 **Pentiment** — 느낌만 빌린다. 빌리는 느낌은 이것이다: 필사본 위의 삶이 내는 작고 마른 소리(종이 · 깃펜 · 나무), 앞에 나서지 않는 고악기, 장면을 덮지 않고 옆에서 받쳐 주는 음악.

**따라 하지 않는 선 넷**(그림의 규칙 — STYLE_BIBLE 3절 — 과 같은 꼴, 결정 6013):

1. 다른 작품의 음악 · 효과음을 따라 만들거나 잘라 쓰지 않는다. 가락 · 동기 · 화음 진행을 옮기지 않는다.
2. 생성에 다른 작품의 소리를 넣지 않는다. 도구가 오디오 참고를 받더라도 넣는 것은 우리 소리(고른 후보 · 게임의 파일)뿐이다.
3. 설명문에 게임 · 작곡가 · 연주자 · 곡명 · 상표를 쓰지 않는다. 시대 · 악기 · 형식의 일반 이름(Renaissance, lute, viol, pavane, dorian)은 쓴다.
4. 레퍼런스를 들은 녹음 · 스크린샷은 저장소에 올리지 않는다.

레퍼런스 게임의 이름은 이 절에만 쓴다.

## 4. 음악

### 4.1 악기와 결

- **류트가 말하고 비올이 받친다.** 가락은 류트(독주, 많아야 둘), 비올은 긴 음 · 낮은 선 · 대답하는 짧은 구절. 그 밖의 악기는 쓰지 않는다 — 리코더 · 하프시코드 · 작은 북도 첫 판에서는 넣지 않는다(넣으려면 사용자 결정).
- **작은 방의 녹음**: 가깝고 마르다. 큰 홀의 잔향, 오케스트라, 합창, 노래, 신시사이저, 전자 소리, 영화식 상승음은 없다(결정 6003).
- **결**: 웃음기가 있는 품위 — 피자 게임의 가벼움을 류트로. 메인 스토리(「칼집의 끈」, 막 셋)의 순간만 무겁게 간다.
- 도구는 Eleven Music(결정 6004). 모든 곡은 악기만(instrumental only).

### 4.2 장면별 큐

화면(`scenes/`)과 하루 루프에서 고른다. "축"은 11절의 후보 묶음이다.

| 큐 | 장면(자리) | 꼴 | 길이 어림 | 축 | 메모 |
|---|---|---|---|---|---|
| `mus_title` 메인 테마 | 처음 화면(`title.tscn` — 가게를 연다 · 이어서 · 연습 · 도움말 · 설정) | 반복 | 80~120초 | M1 | 모든 큐의 조성 · 템포 띠 · 앙상블 크기를 정한다 |
| `mus_counter` 영업 | 카운터(개점 · 사연 · 접수 · 흥정, `counter.tscn`)와 의뢰 고르기(`commission_select.tscn`) | 반복 | 120~180초 | M1(M2 닫음) | 글 읽기와 웅얼거림 밑에 깔린다. 가락이 주의를 끌지 않는다. → M1-E를 같이 쓴다(6168) |
| `mus_duel` 결투 | 결투(`duel.tscn`, 연습의 결투 포함) | 반복 또는 없음 | 150초 이상 | M3 | 4.3절의 규칙. → 평소 M3-C, 예외 결투에 B · D(6169) |
| `sting_settle_full` · `_part` · `_none` | 정산(`settlement.tscn`)에 들어설 때 한 번 | 짧은 곡 | 3~6초 | M4 | 충족도 띠: 전액 기준(80) 이상 / 그 아래 / 보수 없음. 승패가 아니다(결정 6007). 뒤에는 무음이나 `mus_counter`의 조용한 꼴 |
| `mus_closing` 폐점 | 폐점의 장부 쪽과 가게 쪽(`closing.tscn`) | 반복 | 90~150초 | M5 | 저녁, 하루가 끝난 피로와 만족 |
| `sting_chapter` 장의 순간 | 폐점에서 메인 스토리의 장이 열리거나 끝날 때 | 짧은 곡 | 6~10초 | M6 | `mus_title`의 동기를 잇는 것이 좋다(같은 동기를 여러 곡에 잇는 법은 확인 필요). 2막 · 3막의 첫 장이 열리는 날은 `sting_act`가 대신(6135) |
| `sting_act` 막의 순간 | 폐점에서 2막 · 3막의 첫 장이 열릴 때(카드의 머리가 'm막 1장'이 되는 날, 6135). 막의 끝 · 1장에는 두지 않는다 | 짧은 곡 | 10~15초 | M6 | `sting_chapter`보다 길고 무겁게 |
| (나중) 엔딩 | 늘 해냄 엔딩(380~420일) 등 | — | — | — | 6단계 콘텐츠가 그 장면을 만들 때. 이 문서는 자리만 둔다 |

- 결과 패널(`result_panel.tscn`)에는 곡을 두지 않는다. 결투가 끝나면 `mus_duel`이 잦아들고 정산에서 띠의 짧은 곡이 선다(결정 6007). → 바뀜(6173): 결투의 앞뒤 — 결투 화면이 열려 칼을 들기 전과 결과 패널 — 에 M1-D(살금살금 류트)를 둔다. 맞붙는 동안(첫 타격이 가능해진 때부터 판이 끝날 때까지)은 `mus_duel`(M3) — 박이 있는 D는 읽기의 시간에 들지 않는다(4.3절 1). 정산의 짧은 곡은 그대로.
- 설정 · 도움말 · 멈춤 화면에서는 그 장면의 음악이 이어진다(그 화면에서는 숙이지 않는다 — 결정 6044).
- 이야기 손님 · 짝 손님 · 장의 손님에게 따로 곡을 주지 않는다(첫 판). 장면을 가르는 것은 글과 그림이다.

### 4.3 결투 음악이 읽기를 가리지 않는 규칙(원칙 4)

1. **박이 없다**: 타악, 고른 퉁김, 걷는 베이스처럼 박을 세게 하는 것이 없다. 박이 생기면 몸이 박에 맞춰 누르게 되고, 상대의 타격 시각은 박과 어긋나니 읽기를 흔든다.
2. **반응하지 않는다**: 음악은 상대의 예비 · 타격 · 회수, 자세 칸, 방심 · 엉킴, 남은 시간에 따라 바뀌지 않는다. 판의 시작과 끝에서만 바뀐다. (화면에 없는 정보를 음악이 먼저 흘리면 반응 속도 싸움이 된다.)
3. **신호와 악기를 나눈다**: 상대의 신호(H1, 7절)는 결투 음악이 쓰지 않는 음색이다. 축 E3(예비 동작음)와 M3(결투 짜임)를 짝으로 고른다 — 예: M3가 비올의 긴 음이면 E3는 비올이 아니다.
4. **숙인다**: H1 · H2의 소리가 날 때 음악과 환경음이 잠깐 숙인다(값 · 거는 법은 9.7절, 결정 6044).
5. **높은 음역을 비운다**: 결투 음악은 낮고 가운데 음역에 머물고, 판정 결과의 밝은 소리(패리의 맑은 울림 등)가 사는 자리를 비워 둔다.
6. 결투에서 류트의 음을 "내가 받아낸 순간"(패리 · 무너뜨림)에만 쓸지는 축 E2와 M3가 정한다(고르면 굳는다). → E2-C(류트의 배음)로 굳음(2026-12-09, 결정 6165): 결투에서 류트의 음은 받아낸 순간의 것이다. M3에 류트가 들면(M3-C) 패리와 귀로 갈리는지를 판에서 본다. → M3-C를 고름(6169): 결투 바탕의 류트는 낮은 홑음, 패리는 류트의 배음 — 둘이 귀로 갈리는지는 게임에서 듣는다(12절 7).

### 4.4 길이 · 반복 · 템포 · 조성의 기준

- **조성**: 한 으뜸음을 모든 큐가 나눈다(기본안 D — 류트가 울리기 좋은 조. 고르면 M1이 굳힌다).  → M1-E로 굳음(6168): 으뜸음 D, 메인 테마 · 영업은 D단조 약 100 BPM(세 박) — 영업의 띠 70~90을 넘지만 사용자가 고른 곡 그대로. 영업 · 폐점은 장조나 도리아, 결투 · 장 · 막은 단조나 도리아. 곡 사이를 넘어갈 때 조가 부딪히지 않는다.
- **템포 띠**(어림): 영업 70~90 BPM, 폐점 56~70, 메인 테마 70~100, 결투는 박 없음(자유 박), 짧은 곡은 템포 무관.
- **반복**: 반복 큐는 마디 경계에서 잘라 이음이 들리지 않게 한다. 꼬리의 잔향이 머리로 넘어가지 않게, 처음과 끝의 화음이 같게. 반복 점은 9.4절.
- **길이**: 결투 한 판은 30~180초(제한 시간 150초)이니 `mus_duel`은 150초 이상 — 한 판에서 같은 대목이 되풀이되지 않게. 영업은 하루의 카운터 시간을 덮게 120초 이상.
- 설명문에 템포 · 조성을 적되, 도구가 그것을 지키는지는 확인 필요(첫 생성에서 사용자가 듣고 9절에 적는다).

## 5. 효과음 — 류트의 음색에 맞춤

효과음을 류트 소리로 바꾸는 것이 아니다. **물건은 제 재질로 들리되(쇠는 쇠, 천은 천) 류트가 있는 방에서 난 것처럼** 만든다.

| 갈래 | 결 | 축 |
|---|---|---|
| 칼끼리(막기 · 막힘 · 송곳 · 맞받음 · 무장 해제) | 쇠의 첫음은 또렷하고 짧게, 울림은 따뜻하고 나무 몸통처럼 둥글게. 긴 쇳소리 꼬리 · 영화식 "칭" 없음 | E1 |
| 받아낸 순간(패리 · 빈틈을 엶 · 무너뜨림) | 쇠만 / 쇠 + 류트 한 음 / 류트의 배음. 음을 가지면 4.4절의 으뜸음에 맞춘다 | E2 |
| 상대의 신호(예비 동작 · 헛손질 · 물러남) | 결투 음악에 없는 음색의 짧은 소리. **늘 같은 소리 · 같은 높이**(변주 없음) | E3 |
| 살 · 옷(스침 · 유효타 · 피격) | 리넨 · 누빈 더블릿 · 가죽 조끼 · 모직 망토. 피 · 살 찢김 · 비명 · 신음 없음(원칙 3) | E4 |
| 바람 · 걸음 · 몸(휘두름 · 헛침 · 걸음 · 런지 · 밀려남) | 가늘고 부드러운 바람(영화식 "휙" 없음), 가죽 밑창이 돌을 딛는 소리(무대는 돌) | — |
| 결투 밖(카운터 · 정산 · 폐점 · 가게 · UI) | 6절의 재질 그대로. 기쁨을 알리는 자리(흥정 수락 · 정산 · 별)에는 류트 한두 음을 섞어도 된다 | U1 · U2 |

**신호가 갈리는 규칙**(원칙 4에서 — 정답이 다른 순간은 소리부터 다르다):

- **열림과 닫힘**: 빈틈이 열린 막기 · 패리와 안 열린 막기 · 버티기는 한 귀에 갈린다. 닫힘은 울림이 잘린 둔한 소리이고 열린 패리의 맑은 꼬리를 닮지 않는다(duel.md "빈틈의 확률" — 안 열리면 낮은 소리).
- **답이 반대인 예비 동작**: 큰 공격(올려 막기 — 예비 동작이 시작된 뒤 막기를 올린다)과 밀치기(빠진다)는 정답이 반대이니 서로 다른 소리다. 뛰어드는 찌르기(물러서거나 막는다)와 맞받음의 돌진(찔러 맞받는다)도 다르다.
- **패리와 송곳**: 송곳에 걸림은 패리와 높이 · 결이 다르다 — 둘 다 쇠가 튕기지만 하나는 내가 잘한 것, 하나는 내가 걸린 것이다.
- **넣은 쪽은 밝고 맞은 쪽은 낮다**: 내가 넣은 스침 · 유효타에는 높은 성분이 있고, 내가 맞은 소리는 낮고 가깝고 먹먹하다. 눈을 떼고도 누가 맞았는지 안다.
- **소리만의 정보는 없다**(결정 6006): 모든 판정 소리에는 같은 순간의 화면 표지가 있다.

## 6. 재질 대응표

그림(STYLE_BIBLE 6 · 7절)의 재질에서 소리를 고른다. 그림에 없는 재질은 쓰지 않는다(결정 6008).

| 그림의 재질 | 어디에 있나 | 소리 | 쓰는 열쇠(10절) |
|---|---|---|---|
| 양피지 `#E9D8B4` · 종이 결 | 모든 UI 패널, 벽, 장부 | 마른 종이 한 장을 넘김 · 펼침 · 접음. 바스락은 짧게 | `ui_panel_open` · `ui_panel_close` · `ui_page` · `closing_chapter_page` · `counter_refuse` |
| 잉크 · 깃펜 | 잉크 선 하나, 장부의 줄선 · 합계의 두 줄 선 | 깃펜이 두꺼운 종이를 한 번 긋는 소리 | `counter_accept` · `closing_ledger_line` |
| 제비꼬리 띠 버튼 | 모든 버튼 | 종이 띠를 손끝으로 톡(아주 작게). 누름이 2화소 내려앉는 그림에 맞춘 마른 톡 | `ui_button`. 올림(hover)에는 소리 없음 |
| 나무 카운터 · 들보 | 카운터 방, 앞 띠 | 손끝 · 손바닥으로 나무를 두드림, 나무의 삐걱 | `counter_haggle_agreed` · `counter_haggle_refused` · `duel_time_up` |
| 동전 | 정산 · 가게 · 폐점의 수 | 은화가 나무 위에 놓임, 가죽 주머니 속의 짤랑, 나무 위로 밀려 나감 | `settle_coin` · `shop_buy` · `closing_coin_out` |
| 가죽 장정 | 장부 | 두꺼운 장부를 덮음 | `closing_next_day` |
| 가죽 · 천 | 의뢰인 · 상대의 옷, 장갑, 칼집의 끈 | 리넨 스침, 누빈 천, 가죽 삐걱, 끈을 당김 | 스침 · 유효타 · 피격, `settle_injury`(붕대 천) |
| 쇠(칼) | 레이피어, 칼 선반 | 짧고 또렷한 첫음, 따뜻하고 둥근 울림(E1) | 칼끼리의 열쇠 모두, `duel_begin` |
| 돌 · 자갈 | 무대 셋의 땅 · 벽 | 가죽 밑창의 걸음, 끌림, 디딤 | `duel_step` · `duel_lunge` · `duel_pushed_back` · `duel_withdraw` |
| 나무 바닥(확인 필요) | 카운터 방의 바닥 — 그림에 보이는지 확인 필요 | 느린 발소리 두셋 | `counter_enter`. 바닥이 그림에 없으면 이 줄을 빼고 `counter_enter`를 문가의 천 소리로 바꾼다 |
| 나무(악기) | 그림에는 없다 — 소리의 바탕 | 류트 · 비올의 몸통 울림 | 음악, E1 · E2의 울림의 색 |
| 우물 · 나무 · 대문 · 종탑 | 무대의 가장자리 | 두레박 사슬 한 번, 나뭇잎 바람, 멀리 종 한 번 | 환경음(11.6절) |
| (없음) 구경꾼 · 무대 조명 · 동물 | 그림에 없다(결정 190) | 환호 · 군중 · 짐승 소리를 넣지 않는다 | — |
| (없음) 봉랍 · 문의 종 · 촛불 · 벽난로 | 그림에 없다 | 그림에 생기면 이 표에 줄을 더한 뒤 쓴다 | — |

- 결투 밖 소리는 "필사본 위의 작은 손"의 크기다: 작고, 가깝고, 짧다. 판을 여닫는 소리가 대사를 덮지 않는다.
- 나무 악기는 그림에 없지만 소리의 바탕이다(사용자 2026-12-08 — 류트가 중심). 그래서 "류트의 방"은 이 표의 예외가 아니라 4 · 5절이 깔아 둔 바탕이다.
- 멧돼지(아홉째 상대)는 짐승이지만 상대다 — 그의 소리는 사람 상대와 같은 열쇠를 쓰고 짐승 울음을 더하지 않는다(첫 판).

## 7. 소리 위계

### 7.1 들림 위계(무엇이 가려지면 안 되나)

| 칸 | 소리(10절의 갈래) | 규칙 |
|---|---|---|
| H1 상대의 신호 | 예비 동작 다섯 · 헛손질 · 물러남 | 무엇에도 가려지지 않는다. 날 때 H4~H7이 숙인다. 음색이 음악과 겹치지 않는다(4.3절 3). 늘 같은 소리 · 같은 높이 |
| H2 판정 결과 | 막기 · 닫힘 · 패리 · 빈틈을 엶 · 속음 · 막힘 · 헛침 · 송곳 · 맞받음 · 스침 · 무너짐 · 되찾음 · 유효타 · 피격 · 금한 유효타 · 무장 해제 · 밀려남 · 시간 끝 | 같은 순간의 H3을 덮는다(휘두름의 바람은 결과가 나는 순간 끊긴다). 날 때 H6 · H7이 숙인다 |
| H3 내 행동 · 상대 바람 | 누름 · 휘두름 둘 · 런지 · 상대 바람 · 걸음 · 막기를 올림 · 판 시작 | 작고 짧다. 손맛의 층이지 신호가 아니다 |
| H4 말소리 | 웅얼거림(8절) | 결투 중에는 없다. 날 때 H6이 조금 숙인다 |
| H5 UI · 가게 | 카운터 · 정산 · 폐점 · 가게 · UI의 열쇠 | 말소리와 겹치면 말소리가 위 |
| H6 음악 | 4.2절의 큐 | 짧은 곡(정산 · 장 · 막)이 반복 곡 위. 짧은 곡이 날 때 반복 곡이 물러난다(물러남 — 정산 · 장 −10 dB, 막 −24 dB와 환경음 −6 dB, 9.7) |
| H7 환경음 | 카운터 · 무대 셋 | 늘 가장 아래 |

### 7.2 세기 위계(파일의 봉우리 — 출발값)

정한 법: **결과가 클수록 크다**(유효타 > 무너짐 · 무장 해제 > 패리 > 스침 > 막기 > 헛침), **내 행동은 작다**, **상대의 신호는 크기가 아니라 음색으로 들린다** — 신호가 크면 반응 신호처럼 들려 원칙 4를 흔든다. 값은 어림이다. 봉우리가 같아도 꼬리가 긴 소리는 크게 들리니 A02에서 귀로 고치고 고친 값을 이 표에 적는다(결정 6009).

| 봉우리(dBFS) | 갈래 |
|---|---|
| −4 | 유효타(넣음 · 맞음) |
| −6 | 무너짐 · 무장 해제 · 금한 유효타 |
| −7 | 열린 패리 |
| −8 | 스침(넣음 · 맞음) |
| −9 | 패턴 가운데의 패리 · 빈틈을 엶 · 송곳 · 맞받음 · 밀려남 |
| −10 | 막기 · 내 공격이 막힘 · 시간 끝 |
| −11 | 닫힘(안 열린 막기 · 버티기) · 속음 |
| −12 | 큰 공격의 예비 동작 · 되찾음 · 정산의 동전 · 별 · 장의 쪽 |
| −13 | 런지 |
| −14 | 예비 동작(보통 · 뛰어들기 · 돌진 · 밀치기) · 물러남 · 헛침 · 판 시작 · 카운터 · 정산의 평판 · 부상 · 가게 · 폐점의 돈 · 장부를 덮음 |
| −16 | 헛손질 · 휘두름 · 상대 바람 · 막기를 올림 · 장부 줄 |
| −18 | 누름 · 걸음 · 판을 여닫음 · 쪽 넘김 |
| −20 | 버튼 |
| −12 어림 | 웅얼거림의 음절 |

## 8. 말소리 — 웅얼거림

대사는 글로, 한 자씩 흘러 나온다(8.4절). 글자가 흐르는 동안 뜻 없는 짧은 음절이 그 인물의 높이와 빠르기로 나 "이 사람이 말한다"를 들려 준다(사용자 2026-12-09, 결정 6010 · 6016).

### 8.1 음절 묶음(bank)

- 묶음 하나 = 같은 목소리의 뜻 없는 음절 8~12개. 음절마다 파일 하나, 60~105 ms(가장 낮은 음절 −6반음 x1.414도 0.15초 안 — 6102, 사용자 Q1 답을 기다리는 기본안), 앞 무음 5 ms 이하, 꼬리는 짧게 닫는다.
- 묶음은 서넛으로 시작한다(어림): `low`(낮고 굵은), `mid`(보통), `high`(가볍고 높은), `rough`(늙고 거친). 인물마다의 다름은 묶음보다 높이 · 빠르기가 만든다 — 묶음을 사람 수만큼 만들지 않는다.
- 음절은 열린 모음 위주의 짧은 소리(ba · mo · ne · ti · la · ro · pe · du 꼴). 알아들을 수 있는 말(어느 언어든)이 되면 버린다.
- 만드는 길은 축 V1(11.5절): Sound Effects / 목소리 설계 + 말하기로 뜻 없는 글을 읽혀 자름 / 닫힌 입의 허밍. 고르면 이 절의 "만드는 길"이 굳는다. → V1-E로 굳음(6172): 깃펜이 양피지를 한 번 긋는 소리(Sound Effects, 같은 설명문으로 여러 장). 위의 "열린 모음 · 알아들을 수 있는 말" 줄은 사람 목소리 때의 것이다. 묶음의 꼴(깃펜 묶음 하나에 장 수 · 묶음 넷을 어떻게 가를지)은 넣을 때 정한다(기본안: 묶음 하나 8장, 인물의 다름은 높이 · 빠르기).

### 8.2 인물의 칸(데이터 주도, 원칙 5)

인물은 목소리 데이터 하나를 가리킨다. 코드에 인물별 갈래를 두지 않는다.

| 칸 | 뜻 | 범위 어림 |
|---|---|---|
| 묶음 | 8.1의 묶음 이름 | `low` · `mid` · `high` · `rough` |
| 높이 | 묶음의 제 높이에서 반음 | −4 ~ +4 (A04 6102) |
| 빠르기 | 초당 음절 | 8 ~ 14 |

- 높이를 재생 속도(`pitch_scale`)로 걸면 길이도 변한다(−6반음이면 150 ms → 약 210 ms, 9.4절 상한 0.15초를 넘음). 띠를 좁힐지 길이를 지키는 다른 길을 쓸지는 A04의 tech 판단이다. → A04에서 섬: `pitch_scale` + 띠 −4~+4 + 들리는 길이 0.15초 상한(6102).
- 칸이 없는 인물은 이름에서 고른 기본 목소리를 쓴다(같은 이름은 늘 같은 목소리) — 수백 장의 의뢰 데이터를 손으로 채우지 않아도 모두가 말한다. 이름 있는 인물(`docs/story/characters.md`의 인물 노트)은 칸을 채운다.
- 칸을 어디에 다는지(의뢰의 칸 하나 / 인물 이름 → 목소리의 표 하나)는 A04가 정한다. 어느 쪽이든 새 인물은 데이터 한 줄로 목소리를 얻는다. → A04에서 섬: 표 `data/voice_book.tres`, 열쇠는 제 이름 · 전체 이름(6100), 기본 목소리는 제 이름의 FNV-1a(6101).

### 8.3 흐름에 맞추는 규칙(한글 대사 기준, 결정 6016)

- **소리 나는 글자**: 한글 음절(가~힣) 한 자, 낱자모(ㅋ · ㅎ 따위) 한 자, 영문 · 숫자 한 자. 띄어쓰기 · 문장부호(. , ? ! … ~ — ·) · 따옴표 · 괄호 · 줄바꿈 · 서식 표지는 소리 나지 않고 셈에도 들지 않는다(흐름은 띄어쓰기도 한 자로 흘린다 — 8.4절).
- **언제 나나 — 시간 문**: 소리 나는 글자가 새로 보일 때, 지난 음절에서 `1 ÷ 빠르기`초가 지났으면 음절 하나. 기본 흘림(40자/초 어림)과 빠르기 8~14에서 3~5글자마다 한 음절쯤이 된다. 몇 글자마다를 글자 수로 박지 않고 시간으로 거는 것은, 흘림 속도가 바뀌어도 인물의 말 빠르기가 그대로이게 하려는 것이다(격자 — 평균이 그 인물의 빠르기, 6104).
- **빠르기 칸과 흘림 속도**: 흘림 속도는 플레이어의 것(설정, 8.4절), 빠르기는 인물의 것이다. 흘림이 빨라도 음절은 그 인물의 빠르기를 넘지 않고(시간 문), 흘림이 느리면 소리 나는 글자 하나에 음절 하나가 상한이다. 흘림 속도가 "즉시"이면 흐름이 없으니 글이 뜨는 순간 음절 3~4개를 그 인물의 빠르기로 내고 그친다("말을 꺼냈다"의 소리)(사건 `shown_at_once`)(40자 미만 셋 · 이상 넷, 같은 순간의 둘째 흐름은 앞 사람의 음절 뒤에 이어 냄 — 6106).
- **쉼**: 문장부호에서 흐름이 쉬는 동안(8.4절의 쉼) 음절도 없다. 쉼 뒤 첫 소리 나는 글자에서는 시간 문과 상관없이 음절이 난다(말을 다시 꺼냄). 띄어쓰기는 흐름을 쉬게 하지 않고 음절도 내지 않는다.
- **억양**: 음절마다 높이를 ±1반음 흔든다. 흐름은 글 전체를 미리 아니 문장 끝 앞의 마지막 음절을 안다 — 물음표 앞 +2반음, 느낌표 앞 +1반음, 마침표 · 줄임표 앞 −1반음(문장 끝 글자가 앞 음절과 0.06초 안이면 앞 음절이 그 억양을 받는다).
- **같은 음절을 피함**: 바로 앞 두 음절의 파일은 고르지 않는다(묶음이 8~12개라 늘 남는다). 앞 음절이 아직 울릴 때 다음이 오면 앞을 30 ms에 닫고 낸다 — 입은 하나라 겹치지 않는다.
- **건너뛰기 · 넘김**: 클릭으로 글이 끝까지 보이면 웅얼거림은 그 순간 그친다 — 울리는 음절은 30 ms 페이드로 닫고 남은 음절은 내지 않는다. 다음 글로 넘기거나 버튼을 눌러도 같다. 흐름이 스스로 끝나면 마지막 음절의 꼬리대로 그친다.
- **다시 보는 글**: 흐르지 않으니(8.4절) 웅얼거림도 없다.
- **긴 사연**: 흐름 내내 음절이 난다(280자 사연 약 9초 — 빠르기 8 · 11 · 14에서 음절 54 · 66 · 79, T6102 ⑧). 크기는 −12 어림(7.2절)이고 H4라 음악만 조금 숙인다. 길게 들어 거슬리면(V1의 시험 · A04) 먼저 빠르기 띠를 낮추고, 그래도 거슬리면 "문장마다 처음 서너 음절만"으로 줄인다.
- 음절을 고르는 난수는 판정의 난수와 따로다(골든 · 판정이 바뀌지 않는다).
- 나는 자리: 카운터의 사연(의뢰인 · 이야기 손님 · 짝 손님은 "○○의 말을 듣는다"로 고른 쪽 · 장의 손님), 흥정 대답 줄, 돌려보냈을 때의 말, 정산의 반응. 안 나는 자리: 결투, 장부, 장의 서술 글, 도움말 · 설정, 성향 한 줄 · 소문 한 줄처럼 의뢰인이 하는 말이 아닌 글.

### 8.4 글의 흘림 — 화면이 지킬 기준(결정 6016)

흘림의 코드(글자 흐름 · 건너뛰기 · 속도 설정)는 A06이 만든다 → `scripts/ui/text_flow.gd`. 이 절은 흐름이 설계 원칙 1(결투 30~180초, 하루를 여러 번 되풀이해도 기분 좋음)을 해치지 않게 지킬 선이다. 값은 어림이고 A06의 손맛으로 고쳐 이 절에 적는다.

1. **흘리는 글**: 8.3절 "나는 자리"의 글 — 인물이 하는 말 — 만 흐른다. 서술 글 · 장부 · 성향 한 줄 · 소문 한 줄 · 버튼 · 도움말 · 설정 · 결과 · 정산의 숫자는 한 번에 나온다.
2. **속도**: 기본 40자/초 어림(띄어쓰기도 한 자). 쉼은 쉼표 0.08초 · 문장 끝(. ? !) 0.2초 · 줄임표 0.3초 · 문단 사이 0.35초 어림. 한 사연(280자 상한, T117)의 흐름이 쉼을 넣어 10초 안이다 — 넘으면 쉼부터 줄인다. **A06에서 섬**: 속도 네 칸(느리게 30 · 보통 40 · 빠르게 80 · 즉시), 쉼은 속도에 비례, 문장부호 덩이(줄바꿈 포함)의 가장 큰 쉼 한 번, 줄표 · 쌍점 · 쌍반점은 쉼표류(임시). 데이터의 최장 사연은 보통에서 8.97초(spar 250자), 느리게에서 11.96초(T6076, 2026-12-09) — 쉼 배율 `PAUSE_SCALE` 1.0 그대로.
3. **한 번 클릭 = 끝까지 보임**: 흐르는 중의 클릭(또는 확인 키 — 좌클릭 · Enter/Space · Esc) 한 번에 그 글이 끝까지 보이고, 다음 클릭이 넘긴다.
4. **흐름은 입력을 막지 않는다**: 흐르는 중에도 수락 · 거절 · 흥정 · 넘김 버튼이 보이고 눌린다(누르면 곧 그 일이 일어나고 웅얼거림은 그친다). 결정 버튼을 흐름이 끝난 뒤에야 내지 않는다 — 되풀이하는 플레이어를 붙잡지 않는다.
5. **다시 보는 글은 즉시**: 한 번 끝까지 보인 같은 글(같은 사연을 다시 펼침, 설정 · 멈춤에서 돌아옴 따위)은 흐르지 않고 웅얼거림도 없다. 적어도 그날 안에서 본 글은 즉시다. 날을 넘겨서는 기억하지 않는다 — 같은 하루 · 같은 인물의 같은 글만(6071).
6. **속도 설정**: 설정 화면 탭의 "글 흐름" 줄(느리게 · 보통 · 빠르게 · 즉시 — 6070). 저장은 `user://bravi_settings.json`의 `text.speed`.
7. **결투에는 흐르는 글이 없다**: 결투 한 판의 시간에 들지 않는다. 하루에 더해지는 것은 손님의 말 몇 초씩이고, 클릭 하나로 0이 된다.
8. **소리와 따로 선다**: 소리를 꺼도 흐름은 같다. 웅얼거림이 흐름을 따르고, 흐름은 소리를 기다리지 않는다.
9. 흐름은 의뢰 · 채점 · 판정의 데이터와 난수에 닿지 않는다(골든이 바뀌지 않는다).

## 9. 기술 규칙

### 9.1 형식

| 갈래 | 형식 | 채널 | 까닭 |
|---|---|---|---|
| 효과음 · 웅얼거림 | WAV 16비트 44.1 kHz | 모노 | 짧은 소리를 풀지 않고 곧바로 낸다(판정의 순간에 맞춰 나야 한다) |
| 음악 · 짧은 곡 · 환경음 | OGG Vorbis 44.1 kHz(품질 어림 0.6~0.7) | 스테레오 | 길어서 압축이 필요하다. Godot 4의 OGG 가져오기가 반복과 반복 점을 받는다 |

- ElevenLabs가 내는 형식: 지금 플랜(Creator)에서 받을 수 있는 가장 좋은 것은 MP3 44.1 kHz 192 kbps다(WAV · PCM 44.1 kHz는 Pro부터 — CLI 도움말, 2026-12-09 확인). 후보는 MP3로 받고, 고른 것을 넣을 때 WAV · OGG로 바꾼다(바꾸는 도구는 A02가 정한다 — 이 기계에 ffmpeg 없음).
- CLI 1.17.0의 `music compose`는 쓰지 않는 칸까지 필수로 검사해서 플래그로는 돌지 않는다 — 요청 본문 JSON을 파일로 써서 `--json -`에 넘긴다(`_도구\gen_music.ps1`).
- WAV의 가져오기 설정: 모든 효과음이 압축 없음(PCM 16비트) · 반복 끔(결정 6056). 옵션의 글자는 `tests/audio_tests.gd` T6049의 상수 — 엔진 문서에서 옮겼고, 첫 파일이 들어오면 그 `.import`로 맞춘다.
- 재생기는 WAV · OGG · MP3를 다 받는다(효과음은 `.wav` → `.ogg` → `.mp3`, 음악 · 환경음은 `.ogg` → `.mp3` → `.wav` 차례로 처음 것, 결정 6042). 위 기준 형식은 그대로다.

### 9.2 손질

- **앞 무음**: 판정 순간에 나는 소리(H1 · H2)는 5 ms 이하. 소리는 사건의 순간에 재생되니 앞 무음이 곧 늦음이다.
- **길이**: 10.1절의 "길이"에 맞춰 자르고 꼬리를 10~30 ms 페이드로 닫는다. 생성 도구의 최소 길이가 더 길면(확인 필요) 길게 만들어 자른다.
- **봉우리**: 7.2절의 표에 맞춘다(실제 봉우리 −1 dBTP를 넘지 않는다).
- **잡음 · 클릭**: 자른 자리에 딸깍이 없게 영점에서 자르거나 2~5 ms 페이드.
- **제 높이 하나**: 한 파일에 한 소리. 오르내리는 가락을 한 파일에 넣지 않는다.

### 9.3 음량 어림(반복 곡 · 환경음)

| 갈래 | 어림 |
|---|---|
| 반복 음악 | 통합 −23 LUFS 안팎(효과음 밑에 깔린다) |
| 짧은 곡 | 통합 −20 LUFS 안팎 |
| 환경음 | 통합 −30 LUFS 안팎 |

값은 출발점이다. 버스와 설정의 음량 칸(A03)이 생긴 뒤 사용자의 귀로 고친다.

### 9.4 길이 상한과 반복 점

| 갈래 | 상한 |
|---|---|
| 판정 · 손맛 효과음 | 1.0초 |
| UI · 가게 효과음 | 0.6초(장의 쪽 · 장부를 덮음은 0.8) |
| 웅얼거림 음절 | 0.15초(들리는 길이 — 높이를 건 뒤, 6102) |
| 짧은 곡 | 15초 |
| 반복 음악 | 180초 |
| 환경음 | 60초 |

- 반복 곡은 마디 경계에서 자르고 OGG 가져오기의 반복을 켜고 반복 점을 MANIFEST의 출처 칸에 적는다. 이음이 들리면 고를 판에서 떨어진다.
- 도구가 반복을 바로 만들어 주는지(Sound Effects의 반복 설정 · Eleven Music의 길이 범위)는 확인 필요.

### 9.5 폴더 · 이름 · MANIFEST

| 갈래 | 폴더 | 이름 |
|---|---|---|
| 효과음 | `assets/audio/sfx/` | `<열쇠>.wav` — 10.1절의 열쇠와 같은 글자 |
| 음악 · 짧은 곡 | `assets/audio/music/` | `mus_<큐>.ogg` · `sting_<큐>.ogg`(4.2절) |
| 환경음 | `assets/audio/ambience/` | `amb_<자리>.ogg` (`counter`, 무대는 `data/stages/`의 파일 이름 — `alley` · `court` · `piazza`. 무대는 `StageData.ambience`(비면 무대 파일 이름 — 6132)) |
| 웅얼거림 | `assets/audio/voice/<묶음>/` | `<묶음>_01.wav` … |

- 이름은 영어 소문자와 밑줄, 장면의 머리말(`duel_` · `counter_` · `settle_` · `closing_` · `shop_` · `ui_`)로 시작한다. 열쇠 · 큐 · 묶음 이름은 한 번 정하면 바꾸지 않는다(코드가 그 글자로 찾는다).
- **MANIFEST**: 파일 하나에 한 줄, 지금 표(STYLE_BIBLE 14절)의 열을 쓴다. 소리에서는 — 크기 = 길이(ms 또는 초), 상태 = `generated`(넣음) → `final`(사용자가 게임에서 듣고 판정), 출처 = 도구와 모델 · "SOUND_BIBLE 11절 <축>-<후보>" 또는 "10.3절 <열쇠> <후보>" · 생성 날짜 · 손질(자름 · 페이드 · 봉우리 dBFS · 반복 점), 따른 기준 = 고른 축(예: `E1-B`), 라이선스 = "ElevenLabs(플랜의 상업 이용 조건 — 확인 필요)".
- 다시 만들어 덮은 파일은 같은 줄을 고친다(줄을 늘리지 않는다).
- **변주 파일**(9.6절 3): 한 열쇠에 `<열쇠>.wav`, `<열쇠>_2.wav`, `_3`, `_4`까지(결정 6043). 형식은 위 9.1의 차례로 찾는다.

### 9.6 소리를 거는 원칙(결정 6002)

1. **판정 · 타이밍은 소리 작업이 바꾸지 않는다.** 소리는 코어의 사건(예비 동작의 시작, 타격의 판정, 무너짐 …)과 화면의 순간(버튼, 판이 열림 …)에 묶여 난다. 소리에 맞추려고 판정의 시각을 옮기지 않는다.
2. **원칙 4의 신호 규칙**(판정 · 타이밍에 닿는 소리 — H1 · H2):
   - 같은 예비 동작은 늘 같은 소리 · 같은 높이다. H1에는 변주가 없다.
   - 판정 소리는 화면 표지와 같은 순간에 난다(앞 무음 5 ms 이하 — 9.2절).
   - 사건보다 앞서는 소리는 예비 동작이 이미 보인 뒤일 때만(결정 6006). 화면에 아직 없는 것을 소리가 먼저 알리지 않는다.
   - 정답이 다른 신호는 소리부터 갈린다(5절 "신호가 갈리는 규칙").
   - 상대의 타격음(`duel_opp_swing`)은 상대가 타격 상태에 들어서는 순간(화면의 마지막 휘두름과 같은 장)에 난다. 판정 시각에서 거꾸로 앞당겨 잡지 않는다 — 그러면 패리 박자를 귀로 맞추는 반응 신호가 되거나 화면보다 앞선다.
   - 규칙이 "새 표지 0"으로 정한 것(버릇의 반응)에는 소리 표지를 더하지 않는다.
3. **변주**: 되풀이가 귀에 거슬리지 않게 H3 · H5는 같은 열쇠의 파일 두셋이나 작은 높이 흔들기를 둘 수 있다. H1은 두지 않는다. H2는 음을 가진 소리(E2가 류트 음을 고르면)에 두지 않는다. 방법(결정 6043): H1은 첫 파일만 · 높이 1.0, H2는 파일 변주만(E2 축의 넷 `duel_parry` · `duel_parry_chain` · `duel_dodge_open` · `duel_stagger`는 첫 파일만), H3 · H5는 파일 변주 + 높이 ±0.4반음. 파일이 둘 이상이면 바로 앞과 같은 파일을 연달아 고르지 않는다.
4. **파일이 없으면 조용하고 게임은 돈다.** 한 열쇠의 파일이 빠져도 오류가 나거나 판이 멈추지 않는다.
5. **한 열쇠 = 한 순간의 뜻.** 두 순간이 같은 뜻이면 한 열쇠를 함께 쓰고(10.1절의 "근거"가 둘), 뜻이 다르면 소리가 같아도 열쇠를 나눈다 — 나중에 하나만 고칠 수 있게.

### 9.7 버스(계획 A03에서 섬 — `scripts/sound.gd`가 코드로 짓는다)

위계(7.1절)를 따라 짠다.

| 버스 | 받는 소리 | 보내는 곳 |
|---|---|---|
| `Signal` | H1 · H2 | `Sfx` |
| `Action` | H3 | `Sfx` |
| `Ui` | H5 | `Sfx` |
| `Sfx` | 위 셋의 합 | `Master` |
| `Voice` | H4 | `Master` |
| `Music` | H6 | `Master` |
| `Ambience` | H7 | `Master` |

- 숙임(결정 6044, 값은 임시 — 파일이 들어온 뒤 귀로): `Signal`의 소리가 실제로 나면 `Music` · `Ambience`가 −6 dB, `Voice`가 나면 `Music`만 −4 dB(들어감 0.01초 · 머묾 0.15초 · 돌아옴 0.4초). 압축기의 사이드체인이 아니라 `Music` · `Ambience`의 0번 효과 `Duck`(Amplify)을 코드의 봉투로 움직인다. 파일이 없어 소리가 안 나면 숙이지 않고, 멈춤 · 설정 · 도움말 화면에서는 숙이지 않는다.
- 설정의 음량 칸 넷(결정 6046): 전체(`Master`) · 음악(`Music`, `Ambience`도 따름) · 효과음(`Sfx`) · 목소리(`Voice`). 0~100, 5 단위, 처음 값 100, 곡선은 진폭의 제곱(50 = −12 dB). 음소거는 `Master`. 옛 `audio.volume` 칸은 읽지 않고 지운다(6047).
- 짧은 곡의 물러남(6133): 큐마다 [반복 곡, 환경음] — 정산 셋 · 장 [−10, 0], 막 [−24, −6]. 끝나면 둘 다 0. 값은 임시.
- 짧은 곡의 재생기 둘(6134): 새 짧은 곡이나 장면 넘김이 울리던 짧은 곡을 0.5초에 잦아들게 한다.

## 10. 소리 목록 — 게임에서 뽑은 순간

게임의 규칙(`docs/rules/`)과 화면(`scenes/`)에서 소리가 나야 할 순간을 뽑았다. 근거의 따옴표는 `docs/rules/duel.md`의 절 · 항목 이름이고, "하루" · "평판"은 `day-and-reputation.md`, "이야기"는 `commissions.md`다. 길이는 어림, 위계는 7절(칸 · 봉우리 dBFS), 축은 11절. 새 규칙 · 새 화면이 생기면 줄을 더한다.

### 10.1 효과음 56

**결투 — H1 상대의 신호**

| # | 열쇠 | 순간 | 근거 | 결 | 길이 | 위계 | 축 |
|---|---|---|---|---|---|---|---|
| 1 | `duel_tell` | 상대의 예비 동작이 시작됨(단발, 패턴의 처음 — 한 패턴에 한 번) | 상대 AI · 공격 패턴 | 결투 음악에 없는 음색의 짧은 신호 | 80 ms | H1 −14 | E3 |
| 2 | `duel_tell_heavy` | 큰 공격("!!" — 올려 막기)의 예비 동작 | "올려 막기" | 1과 같은 재질을 무겁게, 두 번 | 200 ms | H1 −12 | E3 |
| 3 | `duel_tell_dive` | 뛰어드는 찌르기의 예비(몸이 뒤로 물러섬) | "뛰어드는 찌르기" | 1보다 낮고 길게 | 180 ms | H1 −14 | E3 |
| 4 | `duel_tell_charge` | 맞받을 돌진의 예비 | "맞받아 찌르기" | 거칠게, 앞으로 기우는 결 | 180 ms | H1 −14 | E3 |
| 5 | `duel_tell_shove` | 밀치기의 예비(몸을 숙이고 밀대를 내밂) | "밀치기" | 낮고 둔하게 무게를 모음 — 2와 반대로 들린다 | 160 ms | H1 −14 | E3 |
| 6 | `duel_feint` | 헛손질 타격(빈 고리)이 지나감 | "헛손질" | 움직이다 만 짧은 바람 | 60 ms | H1 −16 | — |
| 7 | `duel_withdraw` | 상대가 치고 빠지며 물러남(귀띔 "막기 떼고 W") | "치고 빠지기" | 가죽 밑창이 돌을 가볍게 차고 나감 | 60 ms | H1 −14 | — |

**결투 — H2 판정 결과**

| # | 열쇠 | 순간 | 근거 | 결 | 길이 | 위계 | 축 |
|---|---|---|---|---|---|---|---|
| 8 | `duel_block` | 막기 — 빈틈이 열림 | "자세와 유효타" · "빈틈의 확률" | 짧은 쇠의 첫음 + 둥근 울림 | 100 ms | H2 −10 | E1 |
| 9 | `duel_block_closed` | 안 열린 막기 · 패리("틈을 안 준다"), 버티기(들고만 있던 막기) | "빈틈의 확률" · "올려 막기" | 같은 충돌을 둔하게, 울림이 곧 잘림 | 100 ms | H2 −11 | E1 |
| 10 | `duel_parry` | 열린 패리 — 반격 기회 · 받아넘긴 틈 | 조작(패리) · "무장 해제" | 밝은 첫음 + 맑고 긴 꼬리 | 500 ms | H2 −7 | E2 |
| 11 | `duel_parry_chain` | 패턴 가운데의 패리(다음 타격이 아직 온다) | 공격 패턴 · "무장 해제" | 10과 같은 첫음, 짧은 꼬리 | 200 ms | H2 −9 | E2 |
| 12 | `duel_dodge_open` | 뛰어들기를 물러서 헛치게 해 빈틈이 생김 | "뛰어드는 찌르기" | 곁을 스치는 바람 끝에 맑은 한 점 | 150 ms | H2 −9 | E2 |
| 13 | `duel_bitten` | 헛손질에 속음("속았다") | "헛손질" | 무게가 뒤꿈치로 떨어지는 머쓱한 둔음 | 180 ms | H2 −11 | — |
| 14 | `duel_my_blocked` | 내 공격이 막힘(섣부른 공격 — 상대가 자세를 되찾음 — 포함) | "섣부른 공격" | 칼끝이 칼에 걸리는 짧고 단단한 쇠 | 80 ms | H2 −10 | E1 |
| 15 | `duel_whiff` | 내 공격이 헛침(닿지 않는 간격, 머리를 피함) | 간격 · "머리 지키기" | 아무것도 못 만나고 꺼지는 바람 | 150 ms | H2 −14 | — |
| 16 | `duel_spike` | 송곳 가림에 걸림("송곳에 걸렸다") | "송곳 가림" | 가늘고 높은 쇠 — 패리와 결이 다르다 | 80 ms | H2 −9 | E1 |
| 17 | `duel_meet` | 맞받아 찌르기 성공("맞받았다") | "맞받아 찌르기" | 한 번에 멎는 단단한 딱 | 70 ms | H2 −9 | E1 |
| 18 | `duel_graze_dealt` | 내가 상대를 스침(상대의 자세가 깎임) | "자세와 유효타" | 옷감 겉을 긁는 얇고 밝은 마찰 | 100 ms | H2 −8 | E4 |
| 19 | `duel_graze_taken` | 내가 스침을 당함(내 자세가 깎임) | "자세와 유효타" | 가까운 옷깃의 낮고 먹먹한 마찰 | 120 ms | H2 −8 | E4 |
| 20 | `duel_stagger` | 상대가 무너짐(자세 0), 대련의 무너뜨림 | "자세와 유효타" · "대련" | 중심이 꺾이는 둔한 첫음 + 가라앉는 울림 | 400 ms | H2 −6 | E2 |
| 21 | `duel_recover` | 무너짐을 놓쳐 상대가 자세를 되찾고 돌아옴 | "자세와 유효타" | 숨을 고르고 칼을 다시 세우는 짧은 쇠 · 가죽 | 200 ms | H2 −12 | — |
| 22 | `duel_hit_dealt` | 내 유효타 | "자세와 유효타" | 누빈 천 · 가죽에 꽂히는 단단한 둔음. 피 없음 | 300 ms | H2 −4 | E4 |
| 23 | `duel_hit_taken` | 내가 유효타를 맞음(패배 · 부상) | "자세와 유효타" · 부상 | 몸 가까이의 낮고 무거운 충격. 목소리 없음 | 250 ms | H2 −4 | E4 |
| 24 | `duel_hit_forbidden` | 대련에서 무너진 상대를 침(상처 — 0점) | "대련" | 22의 무게에 꼬리를 닫음 — "아차" | 200 ms | H2 −6 | E4 |
| 25 | `duel_disarm` | 무장 해제 — 칼을 쳐냄(칼이 0.5초 날아 옅어짐) | "무장 해제" | 강한 쇠 한 번 + 낮은 긴 울림(또는 뒤에 칼이 돌에 떨어짐 — 11.3절) | 900 ms | H2 −6 | E1 |
| 26 | `duel_pushed_back` | 교전으로 밀려남(엉킴이 참 · 밀치기에 밀림 — 그동안 막지도 치지도 못함) | "엉킴" · "밀치기" | 발이 돌에 끌리며 무게가 실림 | 200 ms | H2 −9 | — |
| 27 | `duel_time_up` | 제한 시간(150초)이 다 됨 | "자세와 유효타"(제한 시간) | 나무 한 번 — 승패에 중립 | 200 ms | H2 −10 | — |

**결투 — H3 내 행동 · 상대 바람**

| # | 열쇠 | 순간 | 근거 | 결 | 길이 | 위계 | 축 |
|---|---|---|---|---|---|---|---|
| 28 | `duel_press` | 공격을 누름(입력이 먹었다) | 조작 | 날밑이 장갑에 닿는 작은 착 | 40 ms | H3 −18 | — |
| 29 | `duel_swing_thrust` | 내 찌르기가 뻗음(결과가 나면 끊긴다) | 조작 | 가늘고 곧은 바람 | 120 ms | H3 −16 | — |
| 30 | `duel_swing_cut` | 내 베기가 지나감(결과가 나면 끊긴다) | 조작 | 옆으로 넓게 지나가는 부드러운 바람 | 220 ms | H3 −16 | — |
| 31 | `duel_lunge` | 런지 — 멀리에서 뛰어들어 찌름(한 판에 한 번) | "선공(방심과 런지)" | 돌을 박차는 발 + 길고 곧은 바람 | 350 ms | H3 −13 | — |
| 32 | `duel_opp_swing` | 상대 타격의 칼이 다가옴(상대가 타격 상태에 들어서는 순간 — 화면의 마지막 휘두름과 같은 장. 판정 시각에서 거꾸로 잡지 않는다, 9.6절 2) | 상대 AI(공격) | 앞에서 다가오는 바람, 내 것보다 조금 어둡게 | 120 ms | H3 −16 | — |
| 33 | `duel_step` | 내 걸음(전진 · 후퇴) | 조작 · 간격 | 가죽 밑창 한 걸음, 돌 | 80 ms | H3 −18 | — |
| 34 | `duel_guard_up` | 막기를 올림(막기 입력을 새로 누름) | 조작 · "올려 막기" | 칼을 세우는 작은 쇠 스침 | 60 ms | H3 −16 | — |
| 35 | `duel_begin` | 판이 시작됨 | 결투 화면 | 칼을 들어 자세를 잡는 쇠와 가죽 — 중립 | 400 ms | H3 −14 | — |

**카운터 · 정산 · 폐점 · 가게 · UI — H5**

| # | 열쇠 | 순간 | 근거 | 결 | 길이 | 위계 | 축 |
|---|---|---|---|---|---|---|---|
| 36 | `counter_enter` | 손님이 카운터에 섬(짝 손님은 한 번) | 하루(개점) | 느린 발소리 두셋(바닥은 6절 확인 필요) | 600 ms | H5 −14 | — |
| 37 | `counter_accept` | 맡는다(짝 손님은 편을 듦) | 하루(접수) | 깃펜으로 이름을 한 획 | 400 ms | H5 −14 | U1 |
| 38 | `counter_refuse` | 돌려보낸다 | 하루(접수) | 양피지를 카운터 너머로 밀어 돌려줌 | 400 ms | H5 −14 | U1 |
| 39 | `counter_haggle_agreed` | 흥정을 받아 줌 | 하루(흥정) | 손끝으로 나무를 두드림, 또렷하고 다정하게 | 150 ms | H5 −14 | U2 |
| 40 | `counter_haggle_refused` | 흥정이 거절됨 | 하루(흥정) | 손바닥으로 나무 울림을 끊는 낮은 탁 | 150 ms | H5 −14 | U2 |
| 41 | `settle_coin` | 보수 · 팁을 받음(받은 돈이 있을 때) | 하루(정산) | 은화 두세 닢이 나무 위에 차례로 | 500 ms | H5 −12 | U2 |
| 42 | `settle_rep_up` | 평판이 오름 | 평판 | 류트 한 음이 가볍게 오름 | 300 ms | H5 −14 | U2 |
| 43 | `settle_rep_down` | 평판이 깎임 | 평판 | 류트 낮은 한 음, 머쓱하게 | 300 ms | H5 −14 | U2 |
| 44 | `settle_star_up` | 별의 문턱을 넘어 오름(내일 손님 · 보수가 바뀜) | 평판(별) | 42를 두 음으로, 조금 더 밝게 | 600 ms | H5 −12 | U2 |
| 45 | `settle_star_down` | 별이 하나 내려감 | 평판(별) | 43을 두 음으로 내려감 — 비극이 아니다 | 600 ms | H5 −12 | U2 |
| 46 | `settle_injury` | 부상의 줄(치료비 · 결투 하나를 잃음, 또는 붕대가 막음) | 부상 | 붕대 천을 감아 당김 | 400 ms | H5 −14 | — |
| 47 | `closing_ledger_line` | 장부에 줄이 적힘(임대료 · 치료비 · 합계) | 하루(폐점) | 깃펜 한 줄 | 300 ms | H5 −16 | U1 |
| 48 | `closing_coin_out` | 돈이 나감(임대료 · 치료비) | 하루(폐점) | 동전을 나무 위로 밀어 냄 | 400 ms | H5 −14 | U2 |
| 49 | `closing_chapter_page` | 메인 스토리의 장이 열리거나 끝남(`sting_chapter`와 함께) | 이야기 · 폐점 | 마른 양피지 한 장을 넘김 | 700 ms | H5 −12 | U1 |
| 50 | `closing_next_day` | 다음 날로(장부를 덮음) | 하루(폐점 → 다음 날) | 가죽 장정 장부를 덮는 부드러운 쿵 | 600 ms | H5 −14 | — |
| 51 | `shop_buy` | 가게에서 물건을 삼 | 하루(업그레이드 구매) | 동전 한 닢이 가죽 주머니 속으로 | 350 ms | H5 −14 | U2 |
| 52 | `shop_new_item` | 잠긴 물건이 열림("새로 들어왔다") | 부상("잠긴 채 보이다가") | 꾸러미를 나무 선반에 내려놓음 | 400 ms | H5 −14 | — |
| 53 | `ui_button` | 버튼을 누름 | 모든 화면 | 종이 띠를 손끝으로 톡 | 50 ms | H5 −20 | U1 |
| 54 | `ui_panel_open` | 판이 열림(결과 패널 · 멈춤 · 설정 · 도움말) | 화면들 | 양피지를 펼쳐 놓음 | 300 ms | H5 −18 | U1 |
| 55 | `ui_panel_close` | 판이 닫힘 | 화면들 | 양피지를 접음 | 250 ms | H5 −18 | U1 |
| 56 | `ui_page` | 쪽 · 탭을 넘김(도움말의 쪽 탭 · 설정 탭 · 연습 목록의 쪽) | 화면들 | 종이 귀퉁이를 넘김 | 200 ms | H5 −18 | U1 |

- 결투 35(H1 7 · H2 20 · H3 8), 결투 밖 21. 음악 큐는 4.2절, 환경음은 11.6절, 웅얼거림은 8절.
- 두 순간이 한 열쇠를 쓰는 곳(9.6절 5): 9(안 열림 · 버티기), 14(막힘 · 섣부름), 15(간격 · 머리), 20(무너짐 · 대련의 무너뜨림), 26(엉킴 · 밀치기). 뜻이 같아서다. 큰 공격(2)과 밀치기(5)는 정답이 반대라 나눴다.

### 10.2 넣지 않은 순간

| 순간 | 근거 | 넣지 않은 까닭 |
|---|---|---|
| 엉킴 게이지가 거의 참(경고) | "엉킴" | 화면이 색 · 글로 경고한다. 결투 소리가 빽빽해지면 상대의 신호가 묻힌다(사용자 2026-12-09 — 넣지 않는다) |
| 상대가 방심함(런지 기회) | "선공(방심과 런지)" | 막대가 알린다. 소리를 붙이면 "지금 눌러라"의 반응 신호가 된다(원칙 4) |
| 버릇의 반응이 나감 | 상대 AI(버릇) | 규칙이 "새 표지 0"이다(결정 6006). 반응은 제 예비 동작의 소리(1~5)로 난다 |
| 회수(빈틈)가 시작됨 | 상대 AI | 막기 · 패리의 결과음이 이미 연다고 알린다. 따로 두면 반응 신호가 된다 |
| 조준 칸이 바뀜 | 조작 | 너무 잦다. 손의 그림이 알린다 |
| 상대가 간격을 바꿈(밀고 들어옴 등) | 간격 | 상대의 크기 · 자리가 알린다. 결투 소리를 늘리지 않는다(첫 판) |
| 검술의 단이 오름 | 하루(카운터가 알림) | 글이 알린다. 손님의 소리(36)로 충분하다 |
| 흥정을 거는 순간 | 하루(흥정) | 결과가 곧 나니 결과의 소리(39 · 40)만 |
| 저장 | 하루(저장) | 조용히 한다 — 장부를 덮음(50)이 그 자리다 |
| 버튼에 올림(hover) | 화면들 | 그림의 재질(종이 띠)이 소리를 내지 않는다 |
| 장을 다시 청함 | 이야기(다시 청함) | 글이 알린다. 실패의 연기나 작은 소식에 곡을 붙이면 장의 곡이 가벼워진다(6135) |
| 첫머리의 글 | 이야기(첫머리) | 글이 알린다. 실패의 연기나 작은 소식에 곡을 붙이면 장의 곡이 가벼워진다(6135) |
| 연계의 매듭 | 이야기(연계) | 글이 알린다. 실패의 연기나 작은 소식에 곡을 붙이면 장의 곡이 가벼워진다(6135) |
| 도시 소식 | 이야기(소식) | 글이 알린다. 실패의 연기나 작은 소식에 곡을 붙이면 장의 곡이 가벼워진다(6135) |
| 막의 끝 | 이야기(막) | 다음 막이 열리는 날에 막의 곡이 난다. 둘로 나누면 무거운 곡이 짧은 사이에 두 번(6135) |

### 10.3 열쇠마다의 설명문

- 도구: ElevenLabs Sound Effects. 모든 설명문 끝에 공통 꼬리 **`Dry, close-miked, no reverb tail, no music, no voices.`** 를 붙인다(아래에는 줄였다).
- 길이는 도구 화면에서 고른다 — 도구의 최소 길이(확인 필요)로 만들고 9.2절대로 10.1의 길이에 맞춰 자른다.
- **후보 글자는 축의 글자를 따른다**: 축이 적힌 열쇠는 그 축에서 고른 글자로 만든다(E1에서 B를 고르면 E1 열쇠 모두 B). 축이 없는 열쇠의 A · B는 그 열쇠만의 후보다.
- H1 · H2는 후보 둘 이상, 그 밖은 하나다.

**H1 상대의 신호**(축 E3 — A 나무 두드림 / B 숨과 가죽 / C 비올의 짧은 활)

| 열쇠 | 후보 | 설명문 |
|---|---|---|
| `duel_tell` | A | `A single short knock of a knuckle on the hollow wooden body of a lute, firm and identical every time.` |
| | B | `A short sharp intake of breath through the nose together with a leather glove tightening on a sword grip.` |
| | C | `One short low note bowed on a bass viol, a firm accent cut off at once.` |
| | E | `One short, soft swish of a heavy wool sleeve flicking once, quick and clean, quiet.` (11.7절 — 고름, 6171) |
| `duel_tell_heavy` | A | `Two slow, heavy knocks of a fist on a large hollow wooden body, deliberate and weighty.` |
| | B | `A deep, slow intake of breath and heavy leather creaking as a sword is raised high with both hands.` |
| | C | `Two heavy low accents bowed on a bass viol, slow and deliberate, each cut off cleanly.` |
| | E | `A slow, heavy swoosh of a thick wool cloak swept upward and back, then a short leather creak, deliberate, quiet.` (고름) |
| `duel_tell_dive` | A | `A slow low knock on a large hollow wooden body with a short wooden creak sliding backward after it.` |
| | B | `A long low intake of breath and a leather boot sliding backward on stone.` |
| | C | `One long low bowed note on a bass viol that leans back and stops, heavier than a short accent.` |
| | E | `A long, low swoosh of a heavy wool cloak drawn backward as the body leans away, settling softly at the end, quiet.` |
| `duel_tell_charge` | A | `A rough wooden scrape on a hollow body followed by a short snort of breath, leaning forward.` |
| | B | `A rough snort through the nose and leather creaking as a body leans forward to rush.` |
| | C | `A rough short scrape of a bow on a low viol string, sliding upward and forward.` |
| | E | `A quick, coarse rustle of a thick wool doublet bunching forward as a body gathers to rush, short, quiet.` |
| `duel_tell_shove` | A | `A dull muffled thump of a palm on a hollow wooden body, low, gathering weight.` |
| | B | `A short low exhale and padded cloth compressing as a body crouches to push.` |
| | C | `A low muted bowed thud on a bass viol, short and pressing.` |
| | E | `A low, short drag of a leather boot sole scraping forward on stone, dull and pressing, quiet.` (고름) |
| `duel_feint` | A | `A tiny half-swing of a light sword, a breath of air that stops short.` |
| | B | `A quick flick of a cloth sleeve, very short and light.` |
| `duel_withdraw` | A | `A light quick push-off of a leather shoe on cobblestone, one crisp step backward.` |
| | B | `A small light hop backward landing on stone, one bright tap.` |

- E3에서 C를 고르면 결투 음악(M3)에 비올을 쓰지 않는다(4.3절 3).
- `duel_tell_heavy`와 `duel_tell_shove`는 정답이 반대다 — 무겁게 들어 올림 대 낮게 웅크림으로 귀에 갈려야 한다(5절).
- B의 "숨"에는 목소리가 섞이기 쉽다 — 꼬리의 `no voices.`를 지우지 않고, 목소리로 들리면 떨어진다.
- **E를 고름(6171)**: `duel_tell_dive` · `_charge`의 E 줄은 새로 적었다(만들기는 넣을 때). `duel_feint` B(소매 털기)는 `duel_tell` E와 같은 소리라 떨어지고 A(칼이 반쯤 가르는 바람)를 쓴다 — 천의 스침과 바람이 귀로 갈리는지 넣을 때 듣는다. `duel_tell_shove` E(구두 끌기)는 걸음(`duel_step` · `duel_withdraw`)과 같은 돌 · 밑창 재질이니, 걸음은 "가볍게 한 번 디딤"으로 두고 끄는 소리와 갈리는지를 다음 판에서 나란히 듣는다(원칙 4).

**H2 칼끼리**(축 E1 — A 밝은 쇠 / B 쇠 + 류트 몸통의 따뜻함 / C 먹먹한 쇠)

| 열쇠 | 후보 | 설명문 |
|---|---|---|
| `duel_block` | A | `Two rapier blades clash once, a short bright steel click with a tiny ring.` |
| | B | `A short steel blade clash whose ring is warm and round, as if it rang through the hollow wooden body of a lute.` |
| | C | `A muted steel clash, quick and dull, the ring choked almost at once.` |
| `duel_block_closed` | A | `A blade clash muffled and stopped dead, low and dull, no ring at all.` |
| | B | `A dull knock of steel against a wooden-gripped hilt, low, the sound dies instantly.` |
| | C | `A heavy muted thud of steel on steel, very low, no ring.` |
| `duel_my_blocked` | A | `A rapier point stopped hard by another blade, a short steel click.` |
| | B | `A rapier point stopped by another blade, a short steel click with a faint warm wooden undertone.` |
| | C | `A rapier point stopped by a blade, a short dull tap.` |
| `duel_spike` | A | `A thin, sharp steel ping, a blade tip catching on a raised point, short and narrow.` |
| | B | `A thin steel ping with a tiny dry wooden knock under it, short.` |
| | C | `A thin dull metal tick, short and narrow.` |
| `duel_meet` | A | `Two blades meeting point to point, one hard short clack that stops instantly.` |
| | B | `One hard clack of a sword guard against a sword guard, wooden-warm, stops instantly.` |
| | C | `One hard dull clack, low, stops instantly.` |
| `duel_disarm` | A | `A sword struck out of a hand: one strong steel impact followed by a long, low metallic ring fading away, a single event.` |
| | B | `A sword struck out of a hand: one strong steel impact, then half a second later the sword clatters onto cobblestones.` |
| | C | `A sword struck out of a hand: a strong steel impact with a warm, low ring that fades slowly, as if through a wooden body.` |

- E1은 `duel_block`과 `duel_block_closed`를 나란히 듣는다 — 열림과 닫힘이 한 귀에 갈리지 않으면 그 글자는 떨어진다.
- `duel_disarm`은 E1의 글자를 따르지 않고 따로 고른다. B는 칼이 날아 옅어지는 그림(0.5초)과 떨어지는 소리의 때를 맞출지가 걸린다. B를 고르면 떨어지는 소리를 파일 시작에서 멈칫 길이 + 칼이 나는 시간(지금 11틱 0.18초 + 0.50초 ≈ 0.68초)에 둔다 — 소리는 멈칫 전에 나고 멈칫 동안 그림이 멈추기 때문이다(결정 6051, 값은 `disarm_tests` ⑥ (나)가 찍는 줄).

**H2 받아냄**(축 E2 — A 쇠만 / B 쇠 + 류트 한 음 / C 류트의 배음)

| 열쇠 | 후보 | 설명문 |
|---|---|---|
| `duel_parry` | A | `A clean parry: a bright steel blade glance with a clear ringing tail that fades over half a second.` |
| | B | `A clean parry: a bright steel glance followed at once by a single plucked lute note (D) ringing out, steel and string blending.` |
| | C | `A single plucked lute harmonic (D), bright and bell-like, ringing for half a second, with a faint metallic scrape at its start.` |
| `duel_parry_chain` | A | `A bright steel blade glancing off another, a short clear ring.` |
| | B | `A bright steel glance with a single plucked lute note (D) under it, damped quickly.` |
| | C | `A short bright lute harmonic, bell-like, with a faint metallic scrape at its start, damped quickly.` |
| `duel_dodge_open` | A | `A rush of air passing close by, ending in one small clear metallic ring.` |
| | B | `A rush of air passing close by, ending in one soft plucked lute note.` |
| | C | `A rush of air passing close by, ending in a soft lute harmonic.` |
| `duel_stagger` | A | `A body losing balance: boots stumbling on stone and a low hollow thump, settling.` |
| | B | `A low hollow thump followed by a short descending strummed lute chord.` |
| | C | `A low hollow thump followed by a low lute harmonic fading down.` |

- E2는 `duel_parry`를 `duel_block` · `duel_spike` 곁에서 듣는다 — 패리가 막기와 송곳 둘 다와 한 귀에 갈려야 한다(5절). 1차 판에서 `duel_spike`는 E1의 후보로 함께 만들고, E2는 E1의 A · B · C와 짝지어 듣는다(11.1절).
- B · C는 음을 가진다. 음은 4.4절의 으뜸음(기본안 D)이고, 그 열쇠에는 높이 흔들기를 두지 않는다(9.6절 3).

**H2 살 · 옷**(축 E4 — A 리넨 · 누빈 천 / B 가죽 · 모직)

| 열쇠 | 후보 | 설명문 |
|---|---|---|
| `duel_graze_dealt` | A | `A quick light rapier slice across a linen sleeve, a thin bright fabric scratch.` |
| | B | `A blade tip grazing a leather jerkin, a soft bright scrape.` |
| `duel_graze_taken` | A | `A blade brushing one's own padded coat close to the ear, a low muffled fabric scrape.` |
| | B | `A blade brushing a thick wool cloak close by, low and muffled.` |
| `duel_hit_dealt` | A | `A rapier point striking firmly into a padded doublet, a solid thud with a short fabric tear, no blood.` |
| | B | `A rapier point striking a leather jerkin, a firm thud with a short bright steel accent at the start, no blood.` |
| `duel_hit_taken` | A | `A heavy dull blow against one's own chest through thick padded cloth, low and close, felt more than heard.` |
| | B | `A low heavy hit of a blade against a wool cloak on one's own body, close and muffled.` |
| `duel_hit_forbidden` | A | `A firm hit into a padded doublet, the impact cut short and muffled at once, as if held back.` |
| | B | `A firm thud into leather, stopped short with no tail.` |

**H2 그 밖**(축 없음)

| 열쇠 | 후보 | 설명문 |
|---|---|---|
| `duel_bitten` | A | `A dull wooden thud as a body's weight drops onto the heel, low and short, a little sheepish.` |
| | B | `A leather boot stumbling half a step forward on stone, short and awkward.` |
| `duel_whiff` | A | `A rapier swish that meets nothing and trails off, slightly deflated.` |
| | B | `A thin swish of a blade through empty air, fading weakly.` |
| `duel_recover` | A | `A short breath and a sword raised back to guard, a soft steel slide and leather creak.` |
| | B | `A leather boot planting firmly on stone and a light steel tick as a guard is reset.` |
| `duel_pushed_back` | A | `A body shoved back: leather boots scraping on cobblestone and padded cloth pushed hard, heavy and short.` |
| | B | `Two bodies bumping, a heavy cloth thump and a short scrape of boots on stone.` |
| `duel_time_up` | A | `One low knock of a wooden staff on a wooden floor, final and calm.` |
| | B | `A single low lute bass string plucked and damped by the palm.` |

**H3 내 행동 · 상대 바람 · 판 시작**

| 열쇠 | 설명문 |
|---|---|
| `duel_press` | `A tiny metallic tick of a sword guard against a leather glove.` |
| `duel_swing_thrust` | `A thin straight swish of a rapier thrust, rising slightly, light and quick.` |
| `duel_swing_cut` | `A broad, soft sideways swish of a rapier cut through air, not cinematic.` |
| `duel_lunge` | `A quick hard push-off of a leather boot on stone followed by a long straight swish of a rapier thrust.` |
| `duel_opp_swing` | `A blade swish approaching from the front, short, slightly darker than a light swish.` |
| `duel_step` | `One soft step of a leather-soled shoe on cobblestone.` |
| `duel_guard_up` | `A light steel slide as a rapier is raised to guard, small and quick.` |
| `duel_begin` | `A rapier drawn up into an en garde stance: a soft steel slide and a leather glove settling on the grip, calm.` |

**H5 카운터 · 정산 · 폐점 · 가게 · UI**(축 U1 · U2 — 축이 있는 열쇠는 A · B)

| 열쇠 | 후보 | 설명문 |
|---|---|---|
| `counter_enter` | A | `Two or three slow footsteps on old wooden floorboards, coming closer and stopping.` |
| `counter_accept` | A | `A goose-quill pen signing a short name on thick parchment, one quick flourish.` |
| | B | `A goose-quill pen making one short decisive stroke on parchment, then set down on wood.` |
| `counter_refuse` | A | `A sheet of parchment slid back across a wooden counter, soft and short.` |
| | B | `A sheet of parchment folded once and set aside on wood.` |
| `counter_haggle_agreed` | A | `Two fingertips tapping a wooden counter once, bright and friendly.` |
| | B | `A short bright two-note rising figure plucked on a lute.` |
| `counter_haggle_refused` | A | `A flat palm pressed onto a wooden counter, a low dull pat.` |
| | B | `A low lute string plucked and muted at once by the palm.` |
| `settle_coin` | A | `Two or three small silver coins set down one after another on a thick wooden counter.` |
| | B | `A small leather purse of coins set down on a wooden counter, a soft clink and thud.` |
| `settle_rep_up` | A | `A single light plucked lute note rising a step, gentle.` |
| | B | `A single soft fingertip tap on wood followed by a faint bright lute harmonic.` |
| `settle_rep_down` | A | `A single low plucked lute note falling a step, a little sheepish.` |
| | B | `A single low muted lute note, short.` |
| `settle_star_up` | A | `Two plucked lute notes rising, warm and bright, a small happy flourish.` |
| | B | `A soft lute strum of a bright major chord, short.` |
| `settle_star_down` | A | `Two plucked lute notes falling, low and wry, not tragic.` |
| | B | `A soft lute strum of a low minor chord, short and muted.` |
| `settle_injury` | A | `A strip of linen bandage wrapped twice and pulled tight.` |
| `closing_ledger_line` | A | `A goose-quill pen drawing one straight line across parchment.` |
| | B | `A goose-quill pen writing a short figure on parchment, two quick scratches.` |
| `closing_coin_out` | A | `A few coins slid across a wooden counter with a fingertip, a soft scrape and clink.` |
| | B | `A few coins tipped out of a leather purse onto wood.` |
| `closing_chapter_page` | A | `A single dry parchment page turned slowly in a heavy book, crisp, close.` |
| | B | `A thick parchment page lifted and laid over, with a soft papery breath.` |
| `closing_next_day` | A | `A thick leather-bound ledger closed gently on a wooden desk, a soft heavy thump.` |
| `shop_buy` | A | `A single coin dropped into a leather purse, a soft clink muffled by leather.` |
| | B | `A coin set down on a wooden counter and slid away.` |
| `shop_new_item` | A | `A small cloth-wrapped parcel set down on a wooden shelf, a soft thump and a rustle.` |
| `ui_button` | A | `A fingertip tapping a stiff strip of parchment once, a tiny dry tick.` |
| | B | `A tiny dry tap of a quill's end on parchment.` |
| `ui_panel_open` | A | `A sheet of stiff parchment unfolded and laid flat, soft and short.` |
| | B | `A parchment sheet slid out across a wooden desk, short.` |
| `ui_panel_close` | A | `A sheet of stiff parchment folded once, soft and short.` |
| | B | `A parchment sheet slid back and squared on a wooden desk, short.` |
| `ui_page` | A | `The corner of a parchment page flicked over quickly, crisp and small.` |
| | B | `A thin sheet of paper turned quickly, a light dry rustle.` |

- `counter_enter`는 카운터 방의 바닥이 그림에 보이는지 확인한 뒤 만든다(6절). 보이지 않으면 설명문을 `A heavy cloth curtain brushed aside, then one soft footstep.` 꼴로 바꾸되, 휘장도 그림에 있어야 한다.
- 결투 밖 소리는 하루에 수십 번 난다 — 짧고 작게(7.2절), 고를 때 "스무 번 들어도 괜찮은가"를 본다(12절 4).

## 11. 고를 판 — 축과 후보

축 하나 = 기준의 한 갈림길. 후보마다 무엇을 시험하는지와, 고르면 이 문서에서 무엇이 굳는지를 적는다. **1차 축**(★)을 먼저 고르면 나머지가 그 결을 따른다. 음악 설명문은 Eleven Music, 그 밖은 Sound Effects(효과음 꼬리는 10.3절).

### 11.1 1차 축 요약

| 축 | 무엇을 정하나 | 듣는 것 |
|---|---|---|
| ★M1 | 메인 테마 — 모든 곡의 조 · 템포 띠 · 앙상블 | 곡 셋 |
| ★M3 | 결투 음악의 짜임(없음 / 비올 드론 / 낮은 류트) | 곡 둘 + "없음", 각각 위에 E3 후보를 겹쳐 |
| ★E1 | 칼끼리의 결 | `duel_block` · `duel_block_closed` · `duel_spike` A · B · C |
| ★E2 | 받아냄에 류트를 넣는가 | `duel_parry` A · B · C — E1의 A · B · C(`duel_block` · `duel_spike`)와 짝지어 |
| ★E3 | 상대 신호의 음색 | `duel_tell` · `duel_tell_heavy` · `duel_tell_shove` A · B · C (M3와 짝) |
| ★U1 | UI의 종이 · 깃펜 결 | `ui_button` · `ui_panel_open` · `counter_accept` A · B |
| ★V1 | 웅얼거림을 만드는 길 | 묶음 `mid` 하나씩 셋 |

2차 축(1차가 굳은 뒤): M2 · M4 · M5 · M6 · E4 · U2 · A1, 그리고 10.1의 나머지 열쇠.

`duel_spike` · `duel_tell_shove`를 1차에 두는 까닭: 정답이 반대인 짝(패리 · 송곳, 큰 공격 · 밀치기)이 소리부터 갈리는지가 12절 4-1의 첫째 기준인데, 짝의 한쪽만 들으면 그 기준을 1차에서 볼 수 없고, 2차에서 같은 글자로 만든 뒤 갈리지 않으면 굳힌 축을 되돌려야 한다(v3 D1). 후보 파일은 여섯 장 늘고 축 수는 그대로다.

### 11.2 음악 축

**★M1 메인 테마**(`mus_title`)

| 후보 | 시험하는 것 | 설명문 |
|---|---|---|
| A | 기본안 — 류트 독주에 비올이 곁 | `Instrumental only, no vocals. A warm Renaissance-style lute melody in D minor at about 76 BPM, played solo for the first phrase; then a bass viol enters softly underneath with long bowed notes. Intimate, slightly wry and good-humored, like a small shop at dusk in an old Italian city. Dry, close recording. No percussion, no choir, no orchestra, no modern instruments. About 100 seconds, ending on the home chord so it can loop.` |
| B | 춤곡의 밝음 — 피자 게임의 가벼움을 류트로 | `Instrumental only, no vocals. Two plucked lutes trading a light dance tune in D dorian at about 96 BPM, a treble viol answering the phrases. Playful and dignified, with a hint of swagger. Small room, close microphones. No drums, no string section, no modern instruments. About 100 seconds, loopable.` |
| C | 메인 스토리의 무게 | `Instrumental only, no vocals. A slow, reflective lute ground bass in D minor at about 66 BPM; on the second pass a tenor viol sings a long melody over it. Melancholic but warm, candlelit. Very sparse. No percussion, no modern instruments. About 100 seconds, loopable.` |

고르면 굳는 것: 4.4절의 으뜸음 · 장/단 · 템포 띠, 4.1절의 앙상블 크기(류트 하나 / 둘), 다른 곡 설명문의 조 · 템포 낱말.

**★M3 결투의 짜임**(`mus_duel`)

| 후보 | 시험하는 것 | 설명문 |
|---|---|---|
| A | 음악 없음 — 무대의 환경음만(11.6절) | (곡 없음. 환경음 하나와 E3 후보를 겹쳐 듣는다) |
| B | 비올 드론 — 박도 퉁김도 없음 | `Instrumental tension bed for a sword duel. A bass viol and a tenor viol hold long, low sustained notes with slow bow swells in D minor. No rhythm, no pulse, no percussion, no plucked notes. Quiet and tense, the high frequencies left empty. About 150 seconds, seamless loop.` |
| C | 낮은 류트 — 고르지 않은 홑음 | `Instrumental duel underscore. A lute plays sparse, irregular single low notes in D minor, never settling into a steady beat, over a very soft viol drone. Tense but restrained. No percussion, no fast runs, no melody. About 150 seconds, seamless loop.` |

시험하는 법: 후보마다 위에 E3 후보(`duel_tell` · `duel_tell_heavy`)를 고르지 않은 간격으로 겹쳐 듣는다(A02의 듣기 판). **상대의 신호가 한 번이라도 묻히면 그 짝은 떨어진다.**
고르면 굳는 것: 4.3절 3 · 6의 짝, 결투에서 류트가 맡는 자리, `mus_duel`이 있고 없음.

**M2 영업**(`mus_counter`)

| 후보 | 시험하는 것 | 설명문 |
|---|---|---|
| A | 펼친 화음 — 말 밑에 깔림 | `Instrumental background loop. A single lute plays gentle, unhurried arpeggios in D major at about 72 BPM, low and soft, leaving space for speech. Occasional soft bass viol notes. No melody that demands attention, no percussion. Dry, small wooden room. About 150 seconds, seamless loop.` |
| B | 가벼운 파반 — 조금 더 가락 | `Instrumental background loop. A light lute pavane in D dorian at about 80 BPM, with a bass viol doubling the bass line. Calm and friendly, a shopkeeper's morning. No percussion. Dry, close. About 150 seconds, seamless loop.` |

시험: 웅얼거림(V1)과 사연 글을 함께 둘 때 귀가 글을 놓치지 않는가. 굳는 것: 영업의 밀도.

**M4 정산의 짧은 곡**(띠 셋 — 같은 후보 글자로 셋을 만든다)

| 띠 | A 류트 한 구절 | B 류트 + 비올 화음 |
|---|---|---|
| 전액(80 이상) | `Short instrumental cue, about 5 seconds. A bright lute flourish rising to a resolved D major chord. Satisfied and modest, not triumphant. No percussion, no brass.` | `Short instrumental cue, about 5 seconds. A lute strums a warm D major chord and a bass viol swells under it, content and modest. No percussion, no brass.` |
| 그 아래 | `Short instrumental cue, about 4 seconds. A lute phrase that settles on an open fifth on D, neither happy nor sad.` | `Short instrumental cue, about 4 seconds. A lute and a viol meet on a quiet open fifth on D, neutral and calm.` |
| 보수 없음 | `Short instrumental cue, about 4 seconds. A lute phrase that falls and stops on an unresolved D minor chord, a little wry.` | `Short instrumental cue, about 4 seconds. A low viol note sinks under a muted lute chord in D minor, a little wry, not tragic.` |

시험: 셋이 귀로 갈리는가, "전액"이 승리 팡파르로 들리지 않는가(결정 6007), 별 소리(`settle_star_up` · `_down`)와 겹쳐도 어지럽지 않은가. 굳는 것: 4.2절 정산 줄.

**M5 폐점**(`mus_closing`)

| 후보 | 시험하는 것 | 설명문 |
|---|---|---|
| A | 고요한 저녁 | `Instrumental loop, evening. A lute plays a quiet, slow tune in D minor at about 60 BPM while a bass viol sustains underneath. Tired and content, the end of a working day, counting coins by candlelight. No percussion. Dry, close. About 120 seconds, seamless loop.` |
| B | 홀로 남은 류트 | `Instrumental loop. A solo lute plays slow broken chords in D dorian at about 58 BPM, intimate and a little lonely, as if playing for oneself after closing. No other instruments. About 120 seconds, seamless loop.` |

**M6 장 · 막의 순간**(`sting_chapter` · `sting_act`)

| 후보 | 큐 | 시험하는 것 | 설명문 |
|---|---|---|---|
| A | `sting_chapter` | 비올이 묻고 류트가 답함 | `Short instrumental motif, about 8 seconds. A tenor viol plays a slow four-note phrase in D minor, and a lute answers with the same four notes. Solemn and quiet, like opening an old book. No percussion.` |
| B | `sting_chapter` | 류트 홀로, 긴 여운 | `Short instrumental motif, about 8 seconds. A solo lute plays a slow, grave phrase in D minor ending on a long ringing low D. No other instruments.` |
| A | `sting_act` | 같은 물음과 답을 낮은 비올이 받쳐 길게 | `Short instrumental motif, about 13 seconds, a turning point between two acts of a long story, heavier and slower. A tenor viol plays a slow four-note phrase in D minor, a bass viol enters beneath it with a long low note, and a lute answers with the same four notes, ending on a long ringing low D. Solemn and quiet, like closing one old book and opening the next. No percussion.` |
| B | `sting_act` | 류트 홀로, 같은 구절을 한 옥타브 아래로 되풀이 | `Short instrumental motif, about 13 seconds, a turning point between two acts of a long story, heavier and slower. A solo lute plays a slow, grave phrase in D minor, then repeats it an octave lower and lets a low D ring for a long time. No other instruments.` |

장과 막은 같은 후보 글자로 짝지어 고른다(장 A면 막 A) — 막이 장의 동기를 낮고 길게 되풀이해 들려야 둘이 한 이야기의 소리로 묶인다. 막의 곡은 새 막의 첫 장이 열리는 폐점에서 난다(6135).

M1의 동기를 잇고 싶으면 M1을 고른 뒤 설명문에 그 가락을 말로 적어 다시 만든다(도구가 오디오로 동기를 받는지는 확인 필요 — 받더라도 넣는 것은 우리 곡뿐, 3절).

### 11.3 효과음 축

★E1 · ★E2 · ★E3 · E4의 후보 설명문은 10.3절의 대표 열쇠 줄이다. 대표 열쇠를 만들어 고르고, 고른 글자로 그 축의 나머지 열쇠를 만든다.

| 축 | 대표 열쇠 | A | B | C | 고르면 굳는 것 |
|---|---|---|---|---|---|
| ★E1 칼끼리 | `duel_block` · `duel_block_closed` · `duel_spike` | 밝은 쇠 그대로 | 쇠 + 류트 몸통의 따뜻한 울림 | 먹먹한 쇠 | 5절 "칼끼리" 줄, E1 열쇠 다섯(`duel_block` · `duel_block_closed` · `duel_my_blocked` · `duel_spike` · `duel_meet`)의 글자. `duel_disarm`은 따로 고른다 |
| ★E2 받아냄 | `duel_parry` | 쇠만 | 쇠 + 류트 한 음 | 류트의 배음 | 결투에서 류트가 "받아낸 순간"의 것인지(4.3절 6), E2 열쇠 넷의 글자, 그 열쇠의 높이 흔들기(9.6절 3) |
| ★E3 신호 | `duel_tell` · `duel_tell_heavy` · `duel_tell_shove` | 나무 두드림 | 숨 + 가죽 | 비올의 짧은 활 | H1의 음색, M3의 짝, E3 열쇠 다섯의 글자 |
| E4 살 · 옷 | `duel_hit_dealt` · `duel_graze_dealt` | 리넨 · 누빈 천 | 가죽 · 모직 | — | 인물 옷의 재질 소리(6절 "가죽 · 천" 줄), E4 열쇠 다섯의 글자 |

시험: E1은 `duel_block`과 `duel_block_closed`를 나란히(열림 · 닫힘이 갈리는가), E2는 `duel_parry` 후보마다 E1의 A · B · C(`duel_block` · `duel_spike`) 곁에서 — 3 × 3 짝(패리가 막기 · 송곳과 소리부터 다른가, 어느 E1 글자와 짝일 때 갈리는가), E3는 M3 위에서 `duel_tell_heavy`와 `duel_tell_shove`를 나란히(무겁게 들어 올림 대 낮게 웅크림이 갈리는가), E4는 넣은 쪽과 맞은 쪽(`_dealt` · `_taken`)을 나란히(눈을 감고 누가 맞았는지 아는가).

### 11.4 UI · 가게 축

**★U1 종이 · 깃펜**: 10.3절의 `ui_button` · `ui_panel_open` · `counter_accept`의 A · B를 나란히 듣는다. 시험: 필사본 그림이 떠오르는가, 스무 번 눌러도 거슬리지 않는가, 웅얼거림과 겹쳐도 글을 덮지 않는가. 고르면 굳는 것: U1 열쇠(10.1의 축 칸)의 글자, UI 소리의 크기(7.2절 −18 · −20).

**U2 동전 · 나무 · 류트**: `settle_coin` · `counter_haggle_agreed` · `settle_rep_up`의 A · B. 고르면 굳는 것: 결투 밖의 기쁨에 류트 음을 쓰는가(5절 "결투 밖" 줄), U2 열쇠의 글자.

### 11.5 웅얼거림 축 ★V1

묶음 `mid`를 하나씩 만들어 비교한다. 고른 길로 나머지 묶음을 만든다.

| 후보 | 만드는 길 | 시험하는 것 | 설명문 |
|---|---|---|---|
| A | Sound Effects로 음절 하나씩 8~12번 | 가장 싸다 — 음절이 고르고 한 사람처럼 들리는가 | `A single short nonsense syllable like "bah" spoken by a middle-aged man in a warm, neutral tone, no real word, very short.` (+ 효과음 꼬리에서 `no voices.`를 뺀다) |
| B | 목소리 설계 + 말하기로 뜻 없는 글을 읽혀 음절로 자름 | 한 목소리가 고르게 유지되는가, 자르는 품 | 목소리 설계: `A middle-aged shopkeeper from an old Italian city, warm, slightly husky, speaking softly and briskly.` 읽힐 글: `ba, mo, ne, ti, la, ro, pe, du, ka, se, lo, mi.` |
| C | 닫힌 입의 허밍 음절 | 사람 목소리보다 악기에 가까운 결이 류트와 어울리는가 | `A single short closed-mouth hum syllable like "mm" or "hm", a warm middle-aged voice, no words, very short.` (+ 꼬리에서 `no voices.`를 뺀다) |

- 뜻 없는 글을 읽히는 것이 도구의 이용 조건에 맞는지 · 잘 되는지는 확인 필요.
- 시험: 사연 한 장(280자 어림)을 8.4절의 흐름(40자/초 · 쉼)으로 흘릴 때 8.3절의 규칙(빠르기 10, 시간 문, ±1반음, 앞 두 음절 피함)으로 날 음절을 이어 붙여 들어 본다(메인이 듣기 판에서 이어 붙인다 — 글자의 때는 대본으로 계산 — 음절의 때는 `scripts/murmur.gd`의 `schedule_text`, 6104). 짧은 대답 한 줄도 함께. 10초를 이어 들어도 거슬리지 않는가가 이 축의 문턱이다.
- 고르면 굳는 것: 8.1절의 "만드는 길", 묶음의 수, 음절의 길이 띠.

### 11.6 환경음 축 A1

머리 줄은 "설명문(+ 효과음 꼬리, `no voices.`는 `no clear speech.`로 바꾼다)".

| 자리 | A 낱소리 있음 | B 고요한 꼴 |
|---|---|---|
| `amb_counter` | `Quiet interior ambience of a small wooden shop in an old stone city: faint street murmur through a closed door, an occasional distant cart wheel on cobblestones, a soft creak of wood. No music, no animals. About 60 seconds, seamless loop.` | `Near-silent interior room tone of a small wooden shop: a very soft, steady hush, now and then a single faint creak of a floorboard or a shelf. No street sounds, no music, no animals. About 60 seconds, seamless loop.` |
| `amb_alley` 뒷골목 | `Back-alley ambience in an old stone city at dusk: soft wind between plastered walls, an iron shop sign creaking softly on its bracket now and then, a slow water drip, very distant muffled voices. No crowd, no music, no animals. About 60 seconds, seamless loop.` | `Very quiet narrow alley at dusk: a low, steady breeze between close walls, and once or twice a faint creak of a hanging iron sign. No voices, no crowd, no music, no animals. About 60 seconds, seamless loop.` |
| `amb_court` 안뜰 | `Enclosed stone courtyard at dusk: gentle wind in a single big tree, a well chain creaking once, a far-off bell. No crowd, no music, no animals. About 60 seconds, seamless loop.` | `Very quiet enclosed stone courtyard at dusk: leaves rustling faintly in a single tree, a soft steady breeze. No bells, no voices, no music, no animals. About 60 seconds, seamless loop.` |
| `amb_piazza` 광장 | `An empty town square after sunset: open wind, a stone fountain trickling softly nearby, a distant church bell tolling once, faint footsteps far away. No crowd, no cheering, no music, no animals. About 60 seconds, seamless loop.` | `A quiet town square after sunset: only a stone fountain trickling steadily and a soft open breeze. No bells, no footsteps, no voices, no music, no animals. About 60 seconds, seamless loop.` |

- 후보는 자리마다 둘: A는 그림에 보이는 물건의 낱소리를 하나씩 품고(뒷골목 쇠 간판 · 안뜰 우물과 나무 · 광장 분수 — 무대 그림 프롬프트의 5행, 세 무대 모두 해 질 녘), B는 낱소리를 거의 뺀 고요한 꼴이다(6136). `amb_court` B는 두레박(나무 부딪는 소리)을 뺀 잎 소리 · 바람뿐이다 — 어떤 E3에도 남는 안전판(계획 A05 검토 design 비차단 1).
- 시험: ① 반복 이음이 들리는가. ② 구경꾼 · 환호로 들리는 것이 없는가(결정 190). ③ 상대의 신호를 가리지 않는가. ④ **결투의 낱소리(종 · 사슬 · 두레박 · 간판)가 E3로 고른 신호의 음색과 닮지 않았는가 — 닮으면 그 후보는 떨어진다**(결투 중 낱소리를 예비 동작의 소리로 잘못 들으면 원칙 4가 깨진다). 그래서 A1은 E3 · M3를 고른 뒤 그 위에서 듣는다 — M3-A(음악 없음)를 고르면 환경음이 결투의 유일한 바탕이다. ⑤ 낱소리는 60초에 한두 번, 반복 점 근처에 없는가.
- 무대의 때가 그림과 다르면 설명문의 때를 고친다. 새 무대는 `amb_<무대 파일 이름>`(9.5), 제 파일 전에는 `StageData.ambience`로 빌린다(6132).

### 11.7 1차 축 2차 후보(2026-12-09 — 1차에서 모두 떨어진 넷)

글자는 1차와 겹치지 않게 D부터 잇는다. 1차 설명문은 지우지 않는다(1절). 생성 설정은 1차와 같다(6161). 판은 후보 폴더의 `듣기판-2차.html`(만든 스크립트 `_도구\gen_round2.ps1` · `build_board2.js`, 기록은 `gen2.tsv`).

**★M1 2차** — "긴장은 있되 약간 가볍게"(희망참 · 밝음 · 무거움을 모두 피함)

| 후보 | 시험하는 것 | 설명문 |
|---|---|---|
| D | 살금살금 — 류트의 짧은 구절과 쉼, 비올이 마른 활로 답함 | `Instrumental only, no vocals. A sly, quietly tense Renaissance lute tune in D minor at about 84 BPM: short plucked phrases with small pauses, as if someone is tiptoeing, and a bass viol answering with short, dry bowed notes. Suspenseful but light-footed, with a wry smile, like a duel being arranged in a back room. Not hopeful, not heavy, not bright. Dry, close recording. No percussion, no choir, no orchestra, no modern instruments. About 100 seconds, ending on the home chord so it can loop.` |
| E | 절제한 갈리아르드 — 세 박의 춤, 비올의 초조한 낮은 선 | `Instrumental only, no vocals. A restrained Renaissance lute galliard in D minor at about 100 BPM in a lilting triple meter, kept quiet and taut; a tenor viol plays a low, nervous counter-line underneath. Light on its feet but with an edge of danger, never cheerful, never grand, never sad. Small room, close microphones. No percussion, no choir, no orchestra, no modern instruments. About 100 seconds, loopable.` |
| F | 고양이와 쥐 — 류트의 낮은 되풀이 위에 비올이 놀림 | `Instrumental only, no vocals. A lute repeats a soft, insistent low two-bar figure in D dorian at about 90 BPM, while a treble viol adds short, teasing phrases above it. Tension like a game of cat and mouse, playful rather than dark, not triumphant, not melancholic. Dry, close recording. No percussion, no choir, no orchestra, no modern instruments. About 100 seconds, loopable.` |

**★M3 2차** — 1차 A · B · C를 새 E3 위에서 다시 듣고, D를 더한다.

| 후보 | 시험하는 것 | 설명문 |
|---|---|---|
| D | M1 메모의 결을 결투 바탕으로 — 비올의 끊긴 구절, 박 없음(4.3절 1), 류트 없음(4.3절 6) | `Instrumental duel underscore, no vocals. A tenor viol and a bass viol play quiet, sly, broken phrases in D minor: short bowed figures separated by rests, irregular, never forming a steady beat, with a hint of wry humor under the tension. Light and restrained, not dark, not heavy. No percussion, no plucked notes, no lute, no melody that demands attention, the high frequencies left empty. About 150 seconds, seamless loop.` |

**★E3 2차** — 1차 B에서 숨을 모두 빼고, 부드럽고 또렷하게(효과음 꼬리 그대로). 길이 `duel_tell` 0.5초 · `_heavy` 1.0초 · `_shove` 0.7초.

| 열쇠 | D 가죽만 | E 옷자락(밀치기는 구두 끌기) | F 발 구름(펜싱의 아펠) |
|---|---|---|---|
| `duel_tell` | `A single crisp, quiet creak of a leather glove tightening on a sword grip, short and clean, soft attack, not harsh.` | `One short, soft swish of a heavy wool sleeve flicking once, quick and clean, quiet.` | `A single short, soft stamp of a leather shoe on a stone floor, a fencer's appel, crisp, dry and quiet.` |
| `duel_tell_heavy` | `Two slow, deep creaks of a stiff leather doublet stretching as both arms are raised high, deliberate, clear but quiet, not harsh.` | `A slow, heavy swoosh of a thick wool cloak swept upward and back, then a short leather creak, deliberate, quiet.` | `Two slow, heavy stamps of a leather boot on a stone floor, one after the other, deliberate and weighty, not loud.` |
| `duel_tell_shove` | `One low, short scuff of a leather boot planting firmly on stone with thick padded cloth compressing, pressing downward, soft and dull.` | `A low, short drag of a leather boot sole scraping forward on stone, dull and pressing, quiet.` | `A low, dull sliding stamp of a leather boot pushing forward on stone, short and pressing, quiet.` |

- F는 걸음(`duel_step` · `duel_withdraw` — 6절 "돌 · 자갈")과 같은 재질이다. F를 고르면 걸음 소리를 다른 결로 옮긴다(신호와 닮으면 원칙 4가 깨진다).
- E3를 고르면 10.3절 H1의 나머지 열쇠(`duel_tell_dive` · `duel_tell_charge` · `duel_feint` · `duel_withdraw`)를 그 글자로 다시 적는다. → E를 고름(6171): 10.3절 H1 표에 E 줄.

**★V1 2차** — 목소리 대신(사용자 "웅얼거림 자체를 바꿈", 결정 6166). 들쭉날쭉을 줄이려고 후보마다 같은 설명문으로 네 번 만든다(`V1-<글자>-01~04`), 판에서 "한 소리만"(첫 장 하나를 높이만 바꿔 씀)과 견준다. 효과음 꼬리는 `no voices.`까지 그대로.

| 후보 | 만드는 길 | 설명문 |
|---|---|---|
| D | 류트의 짧은 퉁김 | `A single soft plucked lute note in the middle register, short, damped by the palm right after the pluck, gentle attack.` |
| E | 깃펜 긁음(U1-A 서명과 같은 재질) | `One short, quick scratch stroke of a goose-quill pen on parchment, light and dry.` |
| F | 나무 피리 짧은 음 | `A single very short, soft note on a wooden recorder, slightly breathy, middle register, gentle.` |

- V1 2차에서 하나를 고르면 8절(말소리)의 "음절"을 그 소리로 읽고 8.1절 묶음의 만드는 길을 고친다 — 흐름 규칙(8.3)과 목소리 표의 높이 · 빠르기 칸(8.2, A04)은 그대로 쓴다. D(류트)를 고르면 카운터에서 류트가 말과 음악 둘 다를 맡으니 M2(영업)와 겹치지 않는지를 2차 축에서 본다.

**2차 판 결과**(사용자 2026-12-09, 결정 6168~6172): M1 = E(메인 테마와 영업), M3 = C(평소) · B · D(예외 결투), E3 = E, V1 = E. 2절 표에 한 줄씩. M1-D는 결투의 앞뒤(칼을 들기 전 · 결과 패널) — 맞붙는 동안은 M3(6170 → 6173). 예외 결투는 기존 의뢰에서 골랐다(6174): B = `story/sheath_adele` · `story/hearing_anselmo` · `story/scar_nino` · `story/edict_anselmo` · `variants/sister_sword`, D = `throw_match` · `variants/throw_bet` · `variants/after_baker`(과 그 상태 사본) · `chains/carnival_1~3` · `variants/clara_mask`(과 사본). 곡을 고르는 칸과 거는 코드는 다음 계획(A07).

## 12. 고르는 절차

1. **만들기(메인 — ElevenLabs CLI, 사용자 2026-12-09, 결정 6160)**: 11절의 축에서 후보마다 설명문을 그대로 넣어 한 번씩 만든다(메인은 소리를 판정하지 않으니 여러 번 돌려 고르지 않는다 — 다시 만들기는 사용자가 판에서 청할 때). 설정은 `C:\godot\bravi-sound-samples\생성기록.tsv`에 파일마다 한 줄(모델 · 길이 · 프롬프트 영향 · 반복 · 형식 · 날짜 · 넣은 글), 만든 스크립트는 그 폴더의 `_도구\`.
2. **두기**: 작업 트리 밖 `C:\godot\bravi-sound-samples\<축>\<축>-<후보>.<확장자>`(예: `E1\E1-B-duel_block.wav`, 10.3절 열쇠는 `keys\<열쇠>-<후보>.wav`). 저장소에 올리지 않는다(결정 6012, 사용자 2026-12-09).
3. **듣기 판(메인)**: 메인이 스크래치패드에 축마다 HTML 한 장(후보를 나란히, 같은 크기로 맞춰, M3는 E3를 겹쳐, E1 · E2 · E4는 견줄 열쇠를 곁에 — E2는 E1의 A · B · C와 짝지은 3 × 3 칸으로, V1은 음절을 이어 붙여)을 만들어 `start`로 띄운다. 메인은 소리를 판정하지 않는다 — 고르는 것은 사용자의 귀다.
4. **고르는 기준**(축마다 이 차례로 본다):
   1. 읽기를 가리지 않는가 — 상대의 신호가 묻히지 않고, 정답이 다른 신호(열림 · 닫힘, 패리 · 송곳, 큰 공격 · 밀치기)가 소리부터 갈린다(원칙 4). 여기서 떨어지면 다른 기준을 보지 않는다.
   2. 재질이 맞는가 — 6절의 표와 그림의 그 물건이 떠오르는가.
   3. 류트의 방인가 — 따뜻하고 마르고 가까운가, 영화식 · 전자 소리가 섞이지 않았는가.
   4. 하루에 여러 번 들어도 거슬리지 않는가(원칙 1 — 되풀이의 손맛). 결투 밖 소리는 "스무 번".
   5. 사용자의 마음에 드는가.
5. **굳히기(메인)**: 고른 결과를 2절 표에 한 줄(축 · 후보 · 날짜 · 생성 설정 · 굳힌 절 · 사용자의 말), 그 축이 굳힌 절의 "고르면 굳는다"를 값으로 고치고, `DECISIONS.md`에 한 줄. 떨어진 후보의 설명문은 지우지 않는다(1절).
6. **넣기**: 고른 글자로 그 축의 열쇠를 만들어 9.2절대로 다듬고 9.5절의 자리에 넣고 MANIFEST에 적는다. 게임에서 들리는 것은 거는 코드(A03 · A04)가 선 뒤다.
7. **게임에서 듣기(사용자)**: 넣은 소리를 결투 · 카운터에서 듣고 `final`로 올리거나 다시 만든다. 창의 확인 에이전트는 소리를 듣지 못한다.

## 13. 다음 계획으로 넘기는 것

- **A02 고를 판**: 1차 축(★) 일곱(E1에 `duel_spike`, E3에 `duel_tell_shove`까지) → 2절 표 → 2차 축과 10.1의 나머지 열쇠 → 넣기.
- **A03 거는 코드**(A02와 나란히): 코어 사건 · 화면의 순간 → 10.1의 열쇠, 9.7절의 버스와 숙임, 설정 화면의 음량 칸을 새 버스에 잇는 법, 음악 · 환경음 재생기(장면 넘김의 교차 페이드, 4.2절의 큐), 9.6절 3의 변주, 파일이 없으면 조용함(9.6절 4), `duel_disarm` B를 고르면 칼이 떨어지는 때, `duel_opp_swing`이 타격 상태에 들어서는 순간에 나는지(9.6절 2). 그리고 게임에 남은 옛 소리 체계를 걷어 내는 차례. → 계획 A03에서 섬(결정 6040~6061).
- **A04 웅얼거림**(A03 · A06 뒤 — Voice 버스 · 숙임 · 재생 길과 글자 사건에 기댄다): 목소리 데이터(묶음 · 높이 · 빠르기)와 인물에 다는 칸, 높이를 `pitch_scale`로 걸 때의 길이(8.2절), 이름에서 고른 기본 목소리, A06의 글자 사건(`TextFlow`의 신호 넷 · 그룹 `text_flow` — 6073)에 음절을 거는 법(8.3절), 카운터 · 흥정 · 정산에 연결(8절). → 계획 A04에서 섬(결정 6100~).
- **A05 환경음 · 장 · 막의 순간**: 무대 셋과 카운터의 환경음(11.6절), 장 · 막의 짧은 곡(M6). → 계획 A05에서 섬(결정 6130~).
- **A06 글의 흘림**(소리 없이 선다 — A02 · A03과 나란히, A04 앞): 인물이 하는 말의 흐름 · 건너뛰기 · 다시 보는 글 · 속도 설정과 새 글자의 사건(8.4절) → 계획 A06에서 섬(결정 6070~).
- 이 문서의 "확인 필요": ElevenLabs의 출력 형식(WAV) · 상업 이용 조건 · Sound Effects의 길이 범위와 반복 · Eleven Music의 길이 범위 · 템포와 조성을 지키는지 · 오디오로 동기를 받는지 · 뜻 없는 글을 읽히는 일, 카운터 방의 바닥이 그림에 보이는지. 확인하면 9절 · 6절과 이 줄을 고친다.

