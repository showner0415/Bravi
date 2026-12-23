# 계획 R13i2b: 새 의뢰인 둘의 그림 — 밀짚 장수 젬마 · 거리 악사 풀비오

- 버전: v1 (2026-12-23)
- 개발 단계: CLAUDE.md 9장 — 진행 중 ② 규칙 갈래 여섯째 묶음(로드맵 `docs/plans/R13-commission-play-roadmap.md`), R13i2의 같은 번호 덧계획. 단계를 넘지 않는다. 다음은 같은 번호 R13j라 `/clear` 자리가 아니다(200k 규칙만).
- 작업 나무: `C:\godot\bravi-r02b`, 가지 `R13i2b-client-portraits`(R13i2 끝 `9366e99` 위). 차례표 이름 `rules`. 작업 폴더 `%TEMP%\bravi-R13i2b\`(저장소 도구는 `BRAVI_STYLE_WORK`를 이 폴더로 두고 부른다 — `docs/style/tools/paths.ps1`).
- 번호: 결정 **5496~5508**(5509는 남김). **새 테스트 ID 없음** — T77 · T167 ③의 표와 의뢰인 찍기 수만 고친다(합 그대로).
- 검토: tech 하나(그림 · 도구 · 테스트만). 사연 · 조건 · 일정 · 채점 · `scripts/` 0줄. **1회차(v1): tech APPROVE — 차단 0.** 비차단 권고 하나는 메인이 아래 두 줄로 적는다.
  - (권고 — 작업 2 · D7) 프롬프트의 일곱째 `Do not add`에 "본보기의 공통에 더한다"의 **공통 = 바이블 13.3 블록의 고정 목록**(`hatching` … `fabric patterns`, 이국풍을 막는 말)이다 — 본보기 `087b-taddeo.txt` 19행의 그 사람 몫(`a hat, a cap, …, tools, a book`)은 옮기지 않는다(풀비오의 천 모자 · 류트와 부딪힌다). 작업 2의 완료 확인에 한 줄: 풀비오의 `Do not add`에 `a hat` · `a cap` · `tools`가 0, 젬마의 `Do not add`에 `straw`가 0(Grep).
  - (작업 0 ③ — 메인이 봄, 2026-12-23) 이 컴퓨터의 Codex는 `%APPDATA%\npm\codex.cmd`가 아니라 PATH의 `codex.exe`(`%LOCALAPPDATA%\Programs\OpenAI\Codex\bin`, codex-cli 0.166.0)다. `docs/style/tools/run-codex.ps1` 38행 뒤에 아트 갈래 나무(`C:\godot\bravi-arttools`, G06c)와 같은 한 줄 — npm 자리에 없으면 `(Get-Command codex).Source` — 을 더해 C1에 넣는다(모델 · 추론 · 인자 0줄). 087b 작업 폴더(`%TEMP%\bravi-087b`)는 이 컴퓨터에 없다 — D8의 길(준비 에이전트가 새로).

## 근거

- `docs/plans/R13i2-easy-boards.md` 291~301행 "R13i2b에 넘기는 것"(본 087b의 차례 · 장 2 · 몫 4 · 생김새 두 줄 · 고칠 줄 ①~⑧ · 검토 tech 하나), 279행 W4(늦으면 3 · 9일차에 색 도형 — 판 R18이 그림으로 보려면 R13j 앞), 281행 W7. 결정 5495(`docs/DECISIONS.md` 5122행), BACKLOG R13i2-1(1154행).
- 본: `docs/plans/087b-relic-physician-portraits.md` · `docs/reports/087b-relic-physician-portraits.md`. 087b에서 쓴 것: 2장 / 몫 4, 다시 그리기 0, 판 S1a 20/21 · S1b 22/23(둘 다 자의 한계로 넘김), V1의 첫 가져오기가 `.import` 둘을 만들어 트리가 바뀌어 남은 걸음을 V3 `-Full`로 갈음 — **이 계획은 `.import`를 check 앞의 의뢰인 찍기(가져오기를 두 번 한다)에서 만들어 check를 한 번으로 줄인다**(D11). 2457a: 다시 그리기 프롬프트는 그 호출 전 덧커밋, 1행 `load_steps=8 format=3`의 띄어쓰기.
- 화풍: 바이블 4절 "의뢰인" 문단(`docs/STYLE_BIBLE.md` 171행 — 성격은 표정 · 옷 하나 · 소품 하나, 칼 · 피 · 상처 · 붕대 없음, 허리 위, G8 511행), 표정 표 110~148행(37줄) + 명세에만 있는 "난처"(`docs/style/STYLE_SPEC.md` 1668행) = 38줄, 087b 명세 절 2127~2156행(공통 · 없어야 할 말 · 새 색 · 판정 줄). 색 규칙(034 348 · 085b 2449 · 087b 2523): 의뢰인들의 대표 면과 점유 10% 이상의 큰 면, 서로와 색조 차 ≥ 20° 또는 Y 차 ≥ 0.08, S ≤ 40%, Y ≥ 0.30, 신호 구역(S ≥ 55% · V ≥ 85%) 밖, 목표 색조 30° 또는 Y 0.10. Y는 감마 값 그대로의 Rec.709(`clientmeasure.ps1` 39행).
- **087b 뒤에 바뀐 것**: 문밖 얼굴 자르기 — `scripts/commission/door_strip.gd` 23행 `FACE_REGION := Rect2(0.12, 0.0, 0.76, 0.507)`(결정 5474, 450×675에서 x 54~396 · y 0~342)와 UI 장 `door-faces`(`tests/ui_shots.gd` 1406행 — 폴더의 PNG를 다 늘어놓는다, 11칸 × 150px 줄이라 33장은 셋째 줄 끝까지 찬다). 087b의 판에는 없던 칸이라 이 계획의 굳은 확인에 더한다(D8).
- 이 나무에서 읽은 사실(작업 0 ①이 머리가 움직였으면 다시 Grep):

| 파일 | 지금 |
|---|---|
| `data/commissions/variants/straw_credit.tres` | 1행 `load_steps=7 format=3]`, ext_resource 3~7행(`1_commission` · `2_condition` · `3_disarm` · `4_opponent`(opponent_06 베아트리체) · `5_stage`), `stage =` 26행, `client_portrait` 없음 |
| `data/commissions/variants/busker_song.tres` | 1행 같음, 3~7행(`3_flourish`), `stage =` 23행, `client_portrait` 없음 |
| `tests/counter_art_tests.gd` | `PORTRAITS` 9~47행(46행이 087b의 줄, 47행 `}`), 48행 주석 "(087b가 다시 비웠다)", 49행 R13i2 주석, 50행 `NO_PORTRAIT`(둘), 51행 T167 ③ 주석(끝 "087b의 둘."), 52행 `NEW_THREE`(스물하나, 끝 `"taddeo.png"`) |
| `tests/client_shots.gd` | 3행 머리 주석("의뢰인 스물여섯", "087b가 둘을 더했다"), `SHOTS` 10~37행(36행 `counter-taddeo`, 37행 `]`) |
| `tests/run_client_shots.ps1` | 6 · 7 · 8행 주석(26 · twenty-six), 27행 `$count = 26` |
| `assets/art/clients/` | PNG 31장(+ `.import` 31) — 아고스티노 · 베아트리체 · 굴리엘모 포함 |
| `assets/MANIFEST.md` | 의뢰인 절 40~70행(68 · 69행이 087b, 70행 베아트리체) |
| `tests/impact.psd1` | 41행 `clients` 규칙 `assets/art/clients/*` → UI `counter-` · `door-faces`(`.png` · `.import` 다 덮음 — 줄 0), 38행 `commissions` 규칙 `data/commissions/*` → `storygold` · `storygold100` · UI(`counter-r13i2` · `door-faces` 등), 53 · 58행의 손 규칙. 11행 `tests/client_shots.*` · `run_client_shots.ps1`은 Ignore(check가 찍기를 돌리지 않는다). 16행 `CacheKeyDrop`은 `*.md` · `*.txt`만 — **PNG(`docs/style/basis/` 포함) · HTML 견본 · `.tres` · 테스트는 열쇠에 든다**. `docs/style/.gdignore`가 있어 원본 PNG는 가져오지 않는다 |
| 도구 · 본보기 | `docs/style/tools/` — `bake026.ps1` · `clientmeasure.ps1` · `cutpocket.ps1` · `fitclient.ps1` · `measure.ps1` · `run-codex.ps1` · `check027.ps1` · `recolor-marzia.ps1` 있음. `docs/style/samples/087b-clients.html`, `docs/style/prompts/085b-lucia.txt` · `087b-taddeo.txt` · `083b-sandro-2.txt`(다시 그리기 꼴) 있음. 짝 줄의 원본 `basis/beatrice-front.png` · `client-beatrice.png` · `ferruccio-front.png` · `client-ferruccio.png` 있음 |

- `tests/stage6_tests.gd` 350~376행 T198 ⑨는 `NO_PORTRAIT`를 빠짐으로 세지 않는다 — 비면 둘이 그림으로 센다(고침 0). `tests/character_tests.gd`의 사본 견줌에 `straw_credit` · `busker_song` 사본 없음(Grep 0). 인물 노트 `docs/story/characters.md` 577~603행(`## gemma` · `## fulvio`)은 고치지 않는다(시험이 읽어 열쇠에 든다).

## 목표와 범위

**확인할 결과**:

1. 3일차 `straw_credit`(젬마)와 9일차 `busker_song`(풀비오)의 카운터 · 문밖 · 정산이 색 도형 대신 제 사람의 그림으로 선다. `NO_PORTRAIT`가 다시 빈다(그림 33, 그림 빠짐 0).
2. 젬마가 밀짚을 엮어 파는 다부진 젊은 장사꾼으로 읽히고, 루치아 · 넬라 · 체칠리아 · 베아트리체(같은 판의 상대)와 한눈에 갈린다.
3. 풀비오가 류트를 안은 마른 거리 악사로 읽히고, 광대 · 페루초(기운 납작한 모자) · 피포 · 레안드로 · 로렌초와 한눈에 갈린다.
4. 판정 · 일정 · 사연 · 채점 · `scripts/` 0줄. 의뢰인 찍기 `CLIENT SHOTS OK 28`, check.ps1 한 번 `CHECK: OK`(UI의 diff는 기대한 장만).

**범위 밖**: 사연 · 한마디 · 의뢰의 다른 칸, 인물 노트, 판을 더 주는 것(BACKLOG R13i2-2 — 스토리 갈래), 상대 베아트리체의 그림, 판 R18(R13m), `tests/impact.psd1`(줄 0이 기대 — ⑧).

## 의뢰 → 그림 표 (결정 5496)

| 의뢰 파일 | `client_name` | 서는 날 | 상대 | 그림 파일 |
|---|---|---|---|---|
| `variants/straw_credit.tres` | 밀짚 장수 젬마 | 3일차 | 베아트리체(06) 1단 | `gemma.png` |
| `variants/busker_song.tres` | 거리 악사 풀비오 | 9일차 | 베아트리체(06) 3단 | `fulvio.png` |

## 생김새 — 스케치가 정하는 시안 (결정 5498 · 5499)

사람마다 **한 장**(후보 a · b 없음). R13i2 296 · 297행의 두 줄이 바탕이고, 아래 고친 곳은 D3 · D4가 까닭을 적는다. 판 S0에서 메인이 서른하나 · 상대 베아트리체와 나란히 놓고 닫는다.

| 사람 | 실루엣 · 몸 · 옷 | 소품 · 몸짓 | 표정(새 줄 시안 — D6) | 가까운 짝과 가르는 것 |
|---|---|---|---|---|
| **젬마**(밀짚 장수) | 스물 안팎 · **작고 다부진 몸**(어깨가 넓적하고 팔이 굵다) · 둥근 얼굴 · 수염 없음. **쓰개 없이** 귀 뒤로 넘긴 짧은 밀빛 머리(귀가 보인다, 땋지 않음 · 묶지 않음). **눈썹은 다른 의뢰인처럼 짙은 갈색**(밝은 머리색을 따르지 않는다 — D3). 무늬 없는 **연한 파랑 무명 원피스**(앞이 닫힘 · 장식 없음), 두 소매를 **팔꿈치까지 걷어** 크림 소매 끝이 접혀 보이고 그 아래 맨 팔뚝 | **엮은 밀짚 띠 한 타래** — 납작하게 엮은 밀짚 띠를 둥근 고리로 여러 번 감은 타래를 **보는 쪽 왼쪽 팔뚝에 걸었다**(팔을 허리 앞으로 굽혀 받친다, 타래는 허리 높이 · 얼굴 상자 밖 · 틀 안). 보는 쪽 오른손은 타래 위에 얹어 띠의 풀린 끝을 쥔다 | **셈** — 보통 굵기의 수평 곧은 막대 둘(안쪽 · 바깥 끝 높이 같음) / 점 둘과 각 점 아래의 짧은 곧은 아래 눈꺼풀 선(똑바로 봄) / 꼭 다문 짧은 곧은 선과 그 바로 아래의 더 짧은 가로선 하나(안으로 문 아랫입술) | **루치아**(가장 가까움 — 젊은 · 둥근 얼굴 · 무늬 없는 원피스 · 걷은 소매 · 앞에 든 작은 물건): 짙은 묶음 머리 + 크림 머리띠 대 짧은 밀빛 맨머리, 마른 몸 대 다부진 몸, 두 손 앞의 북 · 실패 대 팔뚝의 타래, 라일락 대 연한 파랑. **넬라**(걷은 소매 · 굵은 팔뚝): 머릿수건 · 풀빛 몸판 · 어깨의 방망이 대 맨머리 · 파랑 · 타래. **체칠리아**(밀짚 챙): 젬마에게 챙 · 모자 0. **아델레**(땋은 머리 · 청록 망토). **베아트리체**(같은 판의 상대 · 의뢰인 그림 — 모자 · 리본 · 깃털 · 핀): 젬마에게 넷 다 0. 색 이웃 이네스 · 굴리엘모(청회) |
| **풀비오**(거리 악사) | 서른 안팎 · **키 크고 마른 사내**(좁은 어깨 · 긴 목) · **긴 얼굴** · 수염 없음 · 짧은 짙은 머리. **한쪽으로 처진 납작한 천 모자**(부드러운 천 덩이가 **보는 쪽 왼쪽 귀 위로** 처진다 — 페루초의 모자는 보는 쪽 오른쪽으로 기운 얇은 납작 모자라 반대쪽 · 다른 칠로 가른다, 챙 · 깃털 · 방울 없음, 모자는 저고리의 따뜻한 반쪽과 같은 칠). **두 빛 반반 저고리** — 가슴 가운데 세로 솔기로 갈려 **보는 쪽 왼쪽 반이 따뜻한 빛, 오른쪽 반이 옅은 빛**(소매도 같은 쪽 빛을 따른다), 목에 좁은 크림 깃 | **작은 류트** — 둥근 배 꼴 몸통(가운데 작은 둥근 소리 구멍 하나 · 줄은 가는 안쪽 선 넷 · 무늬 없음)을 가슴 앞 보는 쪽 왼쪽에 비스듬히 안고, **목과 꺾인 줄감개는 보는 쪽 오른쪽 아래로** 뻗어 허리 옆에서 끝난다(틀 안 · 얼굴 상자 밖 · 어깨선 아래). 보는 쪽 왼손은 몸통의 줄 위에, 오른손은 목을 쥔다 | **흥** — 높이 든 가는 짧은 수평 곧은 막대 둘(안쪽 · 바깥 끝 높이 같음) / 위로 굽은 짧은 선 둘(웃어 감은 눈) / 크게 벌린 넓은 반달(위가 곧고 아래가 둥글다, 안은 선 색, 이는 보이지 않는다) | **페루초**(모자 꼴이 가장 가까움): 학생 모자 · 열린 가운 · 황토 · 책 대 반대로 처진 천 모자 · 반반 저고리 · 류트. **피포**(반가면 · 납작한 장인 모자 · 겨자 갈색). **레안드로**(멋 부린 젊은 사내 — 분칠 가발 · 연보라 · 손수건). **로렌초**(뾰족 턱수염 · 챙 모자 · 붉은 띠). **가스파로**(짙은 조끼 · 붉은 목수건 · 주사위 — 거리의 사내). **타데오**(마른 · 긴 얼굴): 맨머리 · 청회 · 가방. **베아트리체**(같은 판의 상대). 색 이웃 오르솔라(자두) · 조반나 비단(장밋빛) · 체칠리아(장밋빛 흙색) · 레안드로 둘째 면(크림) |

- 얼굴이 가려지지 않는다(G8). 타래 · 류트 · 손은 얼굴 상자 밖이고, **문밖 자르기(x 54~396 · y 0~342) 안에 얼굴 상자가 온전히 든다**(D8).
- 둘 다: 칼 · 칼집 · 피 · 상처 · 붕대 · 글자 · 십자 · 동전 · 배지 · 문장 · 갑옷 · 장갑 · 보석을 그리지 않는다.
- 젬마에게 모자 · 챙 · 머릿수건 · 땋은 머리 · 리본 · 깃털 · 핀 · 앞치마 · 가위 · 낫 · 바구니를, 풀비오에게 깃털 · 가면 · 반가면 · 방울 · 광대 모자 · 가발 · 턱수염 · 콧수염 · 칼 · 동전 · 챙을 두지 않는다.

## 설계 결정

모두 계획의 시안 · 임시다(같은 번호 덧계획 — 사용자 답 "새 사람 둘 + 새 그림" 안). 실행 중에 정한 값(잰 색 · 표정 줄 · 문턱 · 쓴 장)은 그 결정의 덧줄(`5500a` 꼴)로 DECISIONS에 적는다.

5496. **D1 범위 — 둘, 의뢰 둘**: 위 표. 한 사람 = 한 그림(T167 ①). 되돌리기: 쉽다 — 한 사람을 빼면 그 그림 · `.import` · 원본 · MANIFEST 한 줄, 그 의뢰의 세 줄, `PORTRAITS` 줄을 `NO_PORTRAIT`로, `NEW_THREE` · 찍기 한 줄.

5497. **D2 몫과 차례**: 그림 **2장**(사람마다 1) + 다시 그리기 **2** = **몫 4**(R13i2 294행 그대로).
- 다시 그리기 둘은 사람과 상관없이(한 사람에 둘까지). 쓰는 때: 판 S1에서 그 장이 굳은 확인에 걸렸고, 눈 에이전트가 "자의 한계"가 아니라고 하고, 칠 옮김(D12 ②)으로 풀리지 않을 때.
- 차례는 게임에서 먼저 서는 사람부터: 젬마(3일차) → 풀비오(9일차).
- 첫 호출 전에 메인이 사용자에게 **알린다(묻지 않음)**: "2장(사람마다 1), 몫 4(다시 그리기 2), 모델 `gpt-6.2-sol` · 추론 `high`"와 판 S0의 짝 줄 한 장(`start`로 띄우기만). 호출마다 이번 · 쓴 장 · 남은 몫을 `%TEMP%\bravi-R13i2b\gen-log.md`에 먼저 적고 한 줄로 알린다. 저장소의 `GENERATION.md`로는 생성이 다 끝난 뒤(C2)에 옮긴다.
- 막힌 호출은 장으로 세지 않는다. 같은 프롬프트로 한 번 더, 또 막히면 그 사람을 멈추고 D12 ④.

5498. **D3 젬마의 꼴**: 위 표. 본보기 `prompts/085b-lucia.txt`(여 · 한 장 길)의 차례 · 블록 그대로, 바꾸는 줄은 명세 2131행의 목록(`Subject:` · 구도 둘째 · 셋째 · 둘째 항목 끝의 표정 문장 · 셋째 항목 · 다섯째 항목 · 일곱째 Do not add · 색 첫째 줄 — 파일의 5 · 9 · 10 · 14 · 15 · 17 · 19 · 22행). `She` / `Her`.
- R13i2 296행에서 **고친 둘**: ① **코 위 주근깨 · 볕에 그은 얼굴을 뺀다** — 바꾸지 않는 화풍 블록의 Do not add에 `freckles`가 있고(13.3 블록 — 사람마다 바꾸지 않는다), 살빛 `EBC49F`는 `clientmeasure.ps1`이 얼굴 상자를 잡는 부류라 바꾸면 자가 어긋난다. 밖에서 일하는 사람은 걷은 소매 · 굵은 팔뚝 · 타래가 말한다. ② 눈썹은 머리색이 아니라 **짙은 갈색** — 자가 눈썹을 "얼굴 상자 안의 짙은 덩이"로 잡는다(`clientmeasure.ps1` 103행). 밝은 머리의 의뢰인은 처음이라 작업 0 ⑤가 머리털 부류를 `-Pal`로 따로 준다.
- 타래는 팔뚝에 건다(R13i2 "한쪽 팔뚝에 둥글게 감아 건") — 가슴 앞에 두 손으로 내밀면 루치아의 몸짓과 겹친다.
- 버린 길: 밀짚 모자(체칠리아의 챙 · 상대 베아트리체의 가게), 등에 진 밀짚 단(베네데토의 등 짐), 앞치마(클라라 · 굴리엘모), 땋은 머리 · 머릿수건(아델레 · 넬라).
- S0의 고침(0장, 고치면 덧줄 5498a): 타래가 밧줄 · 바구니 · 모자로 읽히면 띠의 엮은 결(짧은 V 안쪽 선)을 굵게, 고리 수를 셋으로 줄인다. 타래의 점유가 10%를 넘으면 줄인다.

5499. **D4 풀비오의 꼴**: 위 표. 본보기 `prompts/087b-taddeo.txt`(남 · 한 장 길) 그대로, 바꾸는 줄은 D3과 같은 목록(구도 둘째는 줄 위의 손과 목을 쥔 손, 셋째는 류트 전체 · 줄감개까지 틀 안). `He` / `His`.
- R13i2 297행에서 **고친 셋**: ① 류트의 목은 "보는 쪽 아래로" → **보는 쪽 오른쪽 아래로**(목을 쥔 손이 그의 왼손이라 보는 쪽 오른쪽이다 — 목이 얼굴 · 틀 위쪽에서 멀어진다), ② 모자가 처지는 쪽을 **보는 쪽 왼쪽**으로 정한다(페루초의 반대), ③ 저고리의 옅은 반쪽은 "크림"이 아니라 **잰 값이 허락하는 옅은 빛**(D5 — 크림 `#E2D3B4` 부류는 레안드로 둘째 면 `#DFD7CC`와 손셈 색조 7° · Y 0.016이라 큰 면이 되면 규칙에 걸린다).
- 반반 저고리는 광대의 얼룩옷으로 읽힐 수 있다 — 방울 · 뾰족 모자 · 두건 · 마름모 무늬 · 다리 없음으로 막고 눈 확인에 둔다(R4).
- 버린 길: 깃털 꽂은 모자(R13i2 두지 않음 · 상대 베아트리체의 표지), 등에 멘 류트(얼굴 · 틀 위쪽에 목이 걸림), 붉은 반쪽(가스파로 · 로렌초의 붉은 표지), 보라 · 자두 반쪽(레안드로 · 오르솔라).
- S0의 고침(0장, 덧줄 5499a): 목이 아래로 뻗은 류트가 어색하거나 무기 · 국자로 읽히면 목을 수평에 가깝게(보는 쪽 오른쪽, 좌우 4열 밖) 올린다. 류트의 점유가 10%를 넘으면 몸통을 줄인다.

5500. **D5 색 — 말이 아니라 잰 값으로**(085b 2449a):
- 작업 0 ⑤가 서른하나의 대표 면 · 점유 10% 이상의 큰 면을 도구로 잰 표를 만들고, 아래 시안을 그 표로 판정한다. 시안의 여유는 087b 계획 · 보고서에 적힌 **잰 hex에서 손으로 셈한 값**이라 믿지 않는다. 걸리면 판 S0 전에 사다리의 다음 칸으로 옮기고 까닭을 5500a에 적는다.
- **젬마 원피스**(대표 면) 시안 연한 파랑 `#AFC4D8`(209° · S 19% · Y 0.757), 그림자 `#98AABB`. 손셈 이웃: 굴리엘모 `#9CA7AD`(201° · Y 0.647) Y 0.110, 이네스 `#627381`(207° · 0.441) Y 0.316, 라파엘레 둘째 면 `#6E7A8F`(218° · 0.474) Y 0.28. 사다리: ① 209° 언저리에서 Y 0.73~0.80(굴리엘모와 ≥ 0.08 — 목표 0.10) ② 220~235° 같은 Y ③ 둘 다 막히면 S0 전에 멈추고 표의 빈 자리를 덧줄에 적어 메인이 고른다(파랑을 버리는 것은 생김새를 바꾸는 일 — 보고서 3번).
- **풀비오 따뜻한 반쪽 + 모자** 시안 바랜 장밋빛 벽돌 `#A27470`(5° · S 31% · Y 0.492), 그림자 `#8E6562`. 손셈 이웃: 조반나 비단 `#D9AAA9`(Y 0.706) Y 0.214, 라파엘레 앞치마(생성 뒤 잰 값 `#785541`, 22° · Y 0.357) 17° · Y 0.135. 오르솔라(354°) · 체칠리아 · 세라피나는 작업 0 ⑤가 잰다. 사다리: ① 0~12°에서 Y 0.45~0.55 ② 345~355° ③ 막히면 ①의 D5 ③과 같이.
- **풀비오 옅은 반쪽** 시안 옅은 볏짚 빛 `#D9DBAE`(63° · S 21% · Y 0.844), 그림자 `#C2C498`. 손셈 이웃: 레안드로 둘째 면 `#DFD7CC`(34° · 0.847) 29°, 클라라 `#778152`(73° · 0.484) Y 0.36. 흰 앞치마(굴리엘모)처럼 채도가 거의 없는 면과는 색조가 흔들려 Y로만 본다 — 작업 0 ⑤가 따로 적는다. 사다리: ① 58~70° Y 0.80~0.88 ② 옅은 회녹 150~170° Y 0.80~0.86(베아트리체 `#618070` · 산드로 `#769E85`와 Y로) ③ 막히면 ①의 D5 ③.
- 셋은 서로와도 규칙을 지킨다(젬마 209° ↔ 풀비오 5° · 63°).
- 점유 10% 아래여야 하는 것(판 S0이 잰다 — 넘으면 줄이거나 규칙에 건다): 젬마의 머리털 `--gm-hair` 시안 `#B99A68` · 타래 `--gm-straw` 시안 `#D8BE84`(머리털과 채널 차 ≥ 24 — 한 부류로 붙지 않게), 소매 끝 `--cl-ribbon`, 풀비오의 류트 `--sc-knob` `#8A6440`(갈색 줄 22~41°가 087b의 잰 표에서 빽빽하다 — 큰 면이 되면 거의 확실히 걸린다), 깃 `--cl-ribbon`, 머리털 `--sa-hair`.
- 새 색은 명세 팔레트 표(208행 뒤)에 먼저 `--gm-dress` / `-sh` · `--gm-hair` · `--gm-straw` · `--fv-warm` / `-sh` · `--fv-light` / `-sh`(Grep 0 — 작업 0 ②가 다시), 바이블 8절(355행 뒤)에 옮긴다(결정 195).

5501. **D6 표정 새 줄 둘**(위 표의 셈 · 흥):
- 표 38줄(바이블 37 + 난처 — 작업 0 ⑥이 센다)과 새 둘끼리 **눈썹 · 눈 · 입 가운데 둘 이상이 다르다**(067 1710). 새 둘끼리는 셋 다 다르다.
- 가까운 줄 — **셈**: 다짐(눈썹이 같다 — 눈: 세로로 긴 점 대 아래 눈꺼풀, 입: 양 끝 눌림 대 아랫입술 선), 응시(눈이 같다 — 눈썹: 안쪽이 내려온 낮은 막대 대 수평 보통 막대, 입), 가늠 · 채점 · 집중(입 · 눈), 난처(눈썹 · 눈). 입의 아랫입술 선이 게임 크기에서 사라져도 다짐 · 가늠과는 눈으로 하나 더 갈려야 한다 — S0에서 표로 본다. **흥**: 들뜸(입이 같다 — 눈썹: 호 대 곧은 막대, 눈: 점 대 웃어 감은 눈), 자부 · 순박 · 능청(눈이 같다 — 눈썹 높이 · 꼴, 입: 다문 입 대 벌린 반달), 경계 · 질색(높이 든 막대가 같다 — 눈 · 입), 허세(눈 · 입 크기). 화남(이를 드러낸 네모)과는 이가 보이지 않는 것으로 가른다.
- **눈썹 들림은 굳은 확인이다**(085b 2450a · 087b 2524): 두 사람 모두 안쪽 끝이 바깥 끝보다 높은 양 ≤ 0.03 Fh(스케치 ≤ 0.025 Fh). 셈이 언짢음 · 화남으로 읽히면 입의 아랫입술 선을 빼고 눈썹을 조금 올린다, 흥이 당황으로 읽히면 눈썹을 조금 낮춘다 — 스케치에서는 0장, 생성 뒤면 `Change:` 한 줄(D12 ③).
- 눈썹이 V자가 아니다. 화남은 쓰지 않는다. 명세 표정 표에 먼저, 바이블 4절 표(148행 뒤)와 설명 한 줄(159행 뒤)에 옮긴다 — 표는 37 → 39줄(난처까지 40).

5502. **D7 프롬프트**:
- 파일 둘: `docs/style/prompts/R13i2b-client-gemma.txt` · `R13i2b-client-fulvio.txt`. 이름은 R13i2 298행 ⑤의 `R13i2b-<id>.txt`에서 **`R13i2b-client-<id>.txt`로 바꾼다** — 저장소의 `docs/style/tools/run-codex.ps1`(11행 `prompts\$Plan-$G-$Name.txt`)을 `-Plan R13i2b -G client -Name gemma`로 그대로 부르려고(085b · 087b의 작업 폴더 감싸개가 이 컴퓨터에 없어도 된다). 되돌리기 쉽다(이름만).
- 다시 그리기는 `R13i2b-client-<id>-2.txt` · `-3.txt`(`-Name gemma-2`) — 직전 그림과 스케치를 넣고 `Change:` 한 줄(`083b-sandro-2.txt`의 꼴).
- 모두 영어 · ASCII · 큰따옴표 없음, F11의 세 구절(`new, original illustration` · `line weight` · `Do not add` — 바이블 608행), 게임 · 작가 이름 없음. `Subject:`에 사연(결투 · 외상 · 빚 · 놀림 노래 · 결투장 · 모자 가게)을 쓰지 않는다(034 막힘) — 젬마는 `a young straw seller`, 풀비오는 `a street musician`.
- 굵은 구절(시안 — 작업 2가 다듬는다): 젬마 머리 `her short wheat-blond hair is tucked behind her ears; nothing covers her head`, 눈썹 `her eyebrows are dark brown, much darker than her hair`, 옷 `a plain long-sleeved pale blue cotton dress, closed at the front, the sleeves rolled up to the elbows showing folded cream cuffs and her sturdy bare forearms`, 타래 `a coil of flat woven straw band, wound round in a few loops, hung over her forearm on the viewer's left in front of her waist; her other hand rests on the coil and holds its loose end`. 풀비오 모자 `a soft flat cloth cap that droops down over his ear on the viewer's left, the same warm color as the left half of his doublet`, 저고리 `a plain doublet divided down the middle of the chest by one straight seam: the half on the viewer's left is a faded warm rose brown, the half on the viewer's right is a pale straw color; each sleeve matches its half`, 류트 `a small plain lute with a round pear-shaped body and one small round sound hole, held slanting across his chest on the viewer's left; its neck and bent-back pegbox point down toward the viewer's right and end beside his waist`.
- **없어야 할 말**(바꾸는 줄에서 Grep — 막는 구절 `No …` · `Nothing covers …` · Do not add 목록 안은 세지 않는다, 낱말 앞머리로): 둘 다 087b 명세 2134행의 공통 목록(083b 목록 + `skull` … `jewel`)에 `coin` · `debt` · `duel`을 더한다. 젬마는 `hat` · `brim` · `bonnet` · `headscarf` · `kerchief` · `scarf` · `braid` · `plait` · `ribbon` · `feather` · `pin` · `apron` · `basket` · `scissors` · `sickle` · `freckle` · `tan` · `lilac` · `purple` · `green`, 풀비오는 `feather` · `plume` · `bell` · `jester` · `fool` · `harlequin` · `motley` · `diamond` · `mask` · `wig` · `powder` · `beard` · `goatee` · `moustache` · `brim` · `red` · `crimson` · `scarlet` · `plum` · `purple` · `lilac` · `gold` · `cream`(옅은 반쪽이 크림 부류로 끌리지 않게 — 깃은 `pale collar`).
- 일곱째 Do not add(시안): 본보기의 공통에 젬마는 `a hat` · `a brim` · `a headscarf` · `a braid` · `a ribbon` · `a feather` · `pins` · `an apron` · `scissors` · `a sickle` · `a basket`, 풀비오는 `a feather` · `bells` · `a mask` · `a jester hat` · `a diamond pattern` · `a wig` · `a beard` · `coins` · `a hat brim`.
- 명세에 "계획 R13i2b의 줄" 절(2156행 뒤 — 공통 · 사람마다 · 없어야 할 말 · 새 색 · 표정 둘 · 판정 줄)을 더한다. 바이블 13.3 "의뢰인" 블록은 그대로.

5503. **D8 판(굳은 확인과 눈 확인)**: 아래 "판" 절. 087b의 판정 줄(명세 2153행)에 **문밖 자르기 칸**을 더한다 — 450×675 손질본에서 얼굴 상자가 `FACE_REGION`(x 54~396 · y 0~342) 안에 온전히, 그 칸의 위 4줄은 머리 · 모자가 잘려도 된다(INFO). 스케치 단계에서 문턱을 서른하나에 견줘 맞추고, 맞출 수 없으면 그 줄을 어떻게 바꿀지 적고 멈춘다(054 871의 길).
- 재기 `docs/style/tools/clientmeasure.ps1`(표에 없는 사람은 `-Pal`), 손질 `cutpocket.ps1`(닫힌 틈 — 젬마의 타래 고리 안 · 팔과 몸 사이, 풀비오의 류트 목과 몸 사이 · 팔 고리) · `fitclient.ps1`(450×675). 모든 의뢰인 자는 450×675 손질본에서.
- 그림 준비(지우기 · 손질 · 재기 · 칠 옮김 · 판 합성)는 `sonnet` 하위 에이전트가 하고 **판 하나마다 새로** 부른다. 재기 출력은 `%TEMP%\bravi-R13i2b\measure-<판>.txt`, 메인은 판정 줄만 받는다. 087b의 작업 폴더 도구(`%TEMP%\bravi-087b\` — `s0measure.ps1` · `color.ps1` · `boards-s0.ps1` · `sd-comp.ps1` 등)가 이 컴퓨터에 있으면 복사해 이름만 바꾸고, 없으면 준비 에이전트가 작업 폴더에 새로 쓴다(저장소 도구는 고치지 않는다). 087b-1의 배운 것(`s0measure.ps1` 눈썹 들림 부호 · PowerShell 변수 대소문자)을 지시문에 적는다.
- **메인은 장을 Read하지 않는다.** 사용자에게 보일 장은 `start`.

5504. **D9 고름 — 사용자 판 없음**: 사람마다 한 장이라 메인이 판 S1의 판정으로 넣는다. 판 S-D는 **띄우기만 하고 막지 않는다**. 사용자가 반대하면 남은 몫 안에서 그 사람만 다시(C2 뒤면 그림 파일 · MANIFEST의 sha256 · 원본 줄만 바꾸는 덧커밋 — 확인은 D11의 V1 · V2를 그 트리에서 다시), 몫이 없으면 BACKLOG 한 줄.

5505. **D10 데이터 · 테스트**(아래 "고칠 줄" 표, R13i2 298행 ①~⑧):
- 의뢰 둘마다 세 줄 — 1행 `load_steps=7 format=3]` → `load_steps=8 format=3]`(**`8`과 `format` 사이 띄어쓰기 하나** — 2457a), 7행 뒤에 `[ext_resource type="Texture2D" path="res://assets/art/clients/<gemma|fulvio>.png" id="6_portrait"]`(이 나무의 `relic_1.tres` 8행과 같은 꼴 — uid 없음), `stage = ExtResource("5_stage")` 줄(26행 · 23행) 바로 다음에 `client_portrait = ExtResource("6_portrait")`. 다른 칸 0줄.
- 새 테스트 ID 없음. T77 · T167 ③의 표와 주석, 의뢰인 찍기 26 → 28. `tests/impact.psd1` 0줄(⑧ — 41행이 덮는다).
- **판정 · 뇌 · 채점 · 일정 · 상대 · 날 · 이야기 · 노트 · `scripts/` · 골든 0줄.**

5506. **D11 확인 — Godot 걸음 둘, `-Full` 없음**(아래 "확인" 절):
- 메인은 Godot를 돌리지 않는다(이 세션의 모델 사정 — 사용자 2026-12-22). `-DryRun`만 메인이고, Godot 걸음은 verifier에게 **한 명령씩** 맡겨 요약 줄만 받는다.
- **V1 = 의뢰인 찍기(창)를 check 앞에**: `run_client_shots.ps1`은 가져오기를 두 번 한 뒤 찍는다(29~31행) — 새 PNG 둘의 `.import`가 여기서 생긴다. 그래서 **V2 check는 `.import`가 든 마지막 트리에서 한 번**으로 끝난다(087b의 V1 → `.import` → V3 두 번을 하나로). 찍기는 check보다 짧고 데이터 · 그림의 오류를 먼저 잡는다.
- **V2 = `check.ps1 -Turn rules -Budget 300`, `-Full` 아님**: ① 계획 번호가 바뀌는 커밋이 아니다(다음 R13j — `docs/rules/workflow.md` 29행의 `-Full` 주기는 번호가 바뀔 때). ② 바뀐 경로가 모두 표 안이다 — `data/commissions/variants/*`(38 · 53 · 58행 규칙 + 역색인), `assets/art/clients/*`(41행), `tests/counter_art_tests.gd`(제 파일), `tests/client_shots.*` · `run_client_shots.ps1`(Ignore), `docs/*` · `*.md`(Ignore). `Full` 목록(18~26행)에 닿는 것 0. ③ 바탕(R13i2 끝)이 "믿는" 트리면 고른 걸음만이고, 아니면 check가 스스로 전부로 넓힌다(작업 0 ⑦의 `-DryRun`이 알려 준다 — 넓으면 시간만 늘고 계획은 그대로).
- **열쇠**: `.tres` · 테스트 · PNG(원본 포함) · `assets/MANIFEST.md`(시험이 읽는다 — `ninth_opponent_tests` · `sound_file_tests`)는 열쇠에 든다. 그래서 **C2의 모든 파일(MANIFEST의 sha256 줄 · 원본 PNG까지)을 V1 앞에 다 넣고**, V2가 시작된 뒤에는 `.md` 말고는 고치지 않는다. C3의 문서(`.md`)는 열쇠에서 빠져 다시 돌리지 않는다.
- 돌리지 않는 것: `-Full` · 봇 단계(`-Bots` — 새 상대 · 새 규칙이 아니다) · playtester(사용자가 청할 때만 — 087b의 판 S5 창은 verifier의 찍기 + sonnet 눈 판정으로 바꾼다) · `tale_walk_100`.

5507. **D12 걸리면**:
- ① 굳은 확인에 걸린 줄을 눈 에이전트가 "자의 한계"라 하면 메인이 넘기고 판 S-D와 덧줄에 적는다. 넘기지 않는 줄: 젬마의 "모자 · 챙 · 머릿수건 · 리본 · 깃털 · 핀 부류 0", 풀비오의 "깃털 · 방울 · 가면 · 수염 부류 0", 두 사람의 눈썹 들림, 문밖 자르기 칸.
- ② 대표 면 · 큰 면의 **잰 색만** 걸리면(꼴은 통과) 다시 그리지 않고 칠을 옮긴다(바이블 13.8 — `docs/style/tools/recolor-marzia.ps1`을 작업 폴더에 `recolor-R13i2b.ps1`로 복사해 색 값만 바꿔 쓴다, 0장). 테두리 · 살 · 머리털 · 소품은 건드리지 않는다. 옮긴 뒤 같은 판을 다시 잰다.
- ③ 아니면 다시 그리기(D2 — 직전 그림과 `Change:` 한 줄). 젬마: 모자 · 챙 → `Nothing covers her head; her short hair is tucked behind her ears.`, 땋음 → `Her hair is short and loose, not braided.`, 밝은 눈썹 → `Her eyebrows are dark brown.`, 타래가 바구니 · 밧줄 → `The straw is a flat woven band wound in a few round loops over her forearm.`, 셈이 화남 → `Her eyebrows are level and her mouth is a short closed line; she looks settled, not angry.`. 풀비오: 깃털 · 방울 → `There is nothing on his cap.`, 광대 → `He is a plain street musician; the doublet is two plain halves with no pattern.`, 수염 → `He is clean-shaven.`, 류트가 틀 밖 → `The whole lute and its pegbox stay inside the picture.`, 이가 보임 → `His open mouth shows no teeth; it is filled with the dark line color.`. 화풍이 어긋나면 `basis/client-lucia.png`(젬마) · `client-taddeo.png`(풀비오)를 둘째 그림으로 더한다.
- ④ **한 사람만 넘는 길**: 몫 안에서 넘지 못한 사람은 그림을 두지 않는다 — 그 의뢰는 `NO_PORTRAIT`에 남고(색 도형), 49행 주석은 그 사람만 적게 고치고, 그 사람의 "고칠 줄"(의뢰 세 줄 · `PORTRAITS` · `NEW_THREE` · 찍기 줄 · MANIFEST · 원본 · README · 바이블 · 명세의 그 사람 줄)은 하지 않는다. 찍기는 27(`$count = 27`), V2의 UI diff 기대에서 그 사람의 `counter-r13i2-*` 장이 빠진다. BACKLOG R13i2-1은 닫지 않고 그 사람만 남기게 고친다, HANDOFF_BOARDS 판 R18 물음에 "그 사람은 도형"(W4). 다른 계획의 몫을 당겨 쓰지 않는다. 둘 다 못 넘으면 C2가 없다 — 데이터 · 테스트 0줄, Godot 걸음 0, C1(프롬프트 · 견본)과 C3(문서)만.

5508. **D13 커밋의 차례와 애셋 기록**:
- C0(계획 — 메인) → C1(견본 · 명세 · 바이블 · 프롬프트, 생성 0 · Godot 0) → [생성 — 호출 전후 `git status` 깨끗, `run-codex.ps1`의 `git_same`] → C1b(다시 그리기 프롬프트 — 쓸 때만, **그 호출 전에** 덧커밋, 2457a) → C2(그림 · `.import` · 원본 · README · MANIFEST · GENERATION.md · 의뢰 둘 · 테스트 셋 — V2 OK 트리) → C3(문서). 생성이 도는 동안 저장소를 고치지 않는다 — 넣기 · 데이터 · 테스트는 모든 생성 · 다시 그리기 · 칠 옮김이 끝난 뒤.
- `assets/MANIFEST.md` 의뢰인 절 69행 뒤에 두 줄(파일 · 쓰는 의뢰 · 450×675 · `generated` · 원본 · 프롬프트 · thread · 손질(칠 옮김을 했으면 그 색) · sha256 · 굳은 확인의 PASS/넘긴 줄 · 밉맵 끔 — 68 · 69행의 꼴). 원본 둘을 `docs/style/basis/client-gemma.png` · `client-fulvio.png`로, `basis/README.md`에 한 줄씩(68행의 꼴). `docs/style/GENERATION.md` 1138행 087b 절 뒤에 "계획 R13i2b" 절(몫 · 호출 · 재기 · 칠 옮김 · 배운 것 — `gen-log.md`에서). 바이블 4절 "의뢰인" 문단(171행) 끝에 둘의 한 줄, 표정 설명 한 줄, 쓸 만한 배운 것이 있으면 13.8에 한 줄.

## 판

작업 폴더 `%TEMP%\bravi-R13i2b\`. 판의 장은 sonnet 에이전트가 만들고, 메인은 판정 줄만 받는다.

| 판 | 무엇을 나란히 | 굳은 확인 | 눈 확인(새 sonnet 에이전트) |
|---|---|---|---|
| **S0** 스케치(0장) | ① 스케치 둘을 카운터 방 합성(의뢰인 자리 (80, 120) 300×450)에 서른하나와 한 줄로 ② 한 색 실루엣 줄 ③ 짝 줄 — 젬마 스케치 · `beatrice-front.png` · `client-beatrice.png` · 루치아 · 넬라 · 체칠리아 · 아델레 · 클라라 / 풀비오 스케치 · `beatrice-front.png` · 페루초(의뢰인) · 피포 · 레안드로 · 로렌초 · 가스파로 · 타데오 ④ 문밖 자르기 줄(스케치 둘과 서른하나를 `FACE_REGION`으로 잘라 104px — `door-faces`와 같은 꼴) ⑤ 표정 둘과 표 38줄 | 054의 ⓐ 얼굴 높이(클라라 · 비토리오 평균 ±15%) · ⓒ 틀(위 4줄 · 위쪽 450행 좌우 4열 불투명 0 — 모자 · 류트 · 타래 포함) · ⓓ 구멍 0 · ⓔ 얼굴 상자 안 소품 0 · D5의 색(대표 면 · 10% 넘는 면, 점유 10% 아래여야 하는 것) · D6 표정의 둘 이상 다름 · 눈썹 들림 ≤ 0.025 Fh · 문밖 자르기 칸(D8) · 사람마다의 표지(아래) | 둘이 서른하나와 섞이지 않는다. 젬마가 루치아와 같은 판에서 다른 사람이고 밀짚 장사꾼으로 읽히며 모자 장수 · 양봉가로 읽히지 않는다, 타래가 밧줄 · 바구니 · 모자로 읽히지 않는다(안 읽히면 5498의 고침). 풀비오가 악사로 읽히고 광대 · 학생(페루초)으로 읽히지 않는다, 류트가 무기 · 국자로 읽히지 않는다(5499의 고침). 셈이 언짢음 · 화남으로, 흥이 당황 · 비웃음으로 읽히지 않는다. 문밖 칸에서 두 얼굴이 읽힌다 |
| **S1a** 젬마 · **S1b** 풀비오(생성 뒤, 사람마다) | 생성 원본 · 지운 장 · 450 손질본 · 카운터 합성 · 문밖 자르기, 그 사람의 짝 줄(S0 ③) | 034 작업 4(H3 · H4 · H5 · K1 · K2′ · K3′ · K5 · K6 · G8) + S0의 줄을 잰 색으로 + d2 20화소 이상 덩이 0(필요하면 `cutpocket.ps1`) + 눈썹 들림 ≤ 0.03 Fh + 문밖 자르기 칸 + 사람마다의 표지 | S0의 눈 확인 그대로 + 둘 다 칼 · 피 · 글자 · 동전 없음, 풀비오의 벌린 입에 이가 없음 |
| **S-D** 띄움(막지 않음 — D9) | `board-SD.html` 한 장: 사람마다 카운터 합성(게임 크기) · 문밖 칸, 둘 곁에 상대 베아트리체 전신, 젬마 곁에 루치아, 풀비오 곁에 페루초, 사연 첫 문장, 굳은 확인 요약(PASS 수 · 넘긴 줄 · 칠 옮김), 눈 확인 한 줄, 잰 색 겹침(젬마 ↔ 굴리엘모 · 이네스, 풀비오 ↔ 오르솔라 · 조반나 비단 · 레안드로 둘째 면). 맨 아래 서른셋 한 줄 | — | 메인이 `start`로 띄우고 기다리지 않고 작업 6으로 간다 |
| **S5** 게임(V1 — verifier 찍기 + sonnet 눈) | 의뢰인 찍기 스물여덟(창 — `-Shots`) | `RESULT: OK (CLIENT SHOTS OK 28, 1280x720, …)`, `portrait,` 28줄이 모두 (80, 120) 300×450 ± 2 | 새 sonnet이 `counter-gemma.png` · `counter-fulvio.png` 두 장만 본다: 이름 글 · 말풍선과 다투지 않는다, 타래 · 류트가 카운터 앞 띠에 묻히지 않는다, 모자 윗끝이 위 벽 줄 안. 눈에 걸린 것은 그림을 바꾸지 않고 HANDOFF_BOARDS의 판 S-D 줄로. 창에서 미끄러져 들어오는 흐름 · 쪽 넘김은 "확인 못 한 것" |

**사람마다의 표지**(S0 · S1의 굳은 확인. 서른하나 · 베아트리체에 견주는 문턱은 작업 0 ⑤의 표로 고친다. 부류는 채널 차 24 안이고, 살빛 · 나무와 겹치는 부류는 그 확인에서 빼고 덧줄에 적는다 — 2452a의 꼴):
- **젬마**: 머리 위 솟음 ≤ 0.25 Fh, 머리 위에 머리털 부류(`--gm-hair`) 밖 색 0(쓰개 없음). 상대 베아트리체의 모자 · 리본 · 깃털 부류(`beatrice-front.png`에서 잰 값) 덩이 0. 머리털 덩이가 어깨선 아래로 내려가지 않는다(땋은 머리 · 긴 머리 0). 눈썹 덩이 둘이 짙다(선 부류 — 자가 잡는다). 걷은 소매: 크림 부류 덩이 둘이 팔꿈치 높이에, 그 아래 살빛 팔뚝 덩이 둘. 타래: `--gm-straw` 부류 덩이가 허리 높이(위 끝이 턱 + 1.2 Fh보다 아래) · 얼굴 상자와 겹침 0 · 폭 0.6~1.2 Fw · 점유 < 10%. 대표 면의 잰 Y가 D5 판정의 값 ± 0.04.
- **풀비오**: 수염 부류 0(입 · 턱 둘레에 머리털 부류 덩이 0). 모자 덩이가 따뜻한 반쪽 부류, 머리 위 솟음 ≤ 0.35 Fh(INFO 0.25 넘음), 모자 덩이의 무게 중심이 얼굴 상자 중심보다 보는 쪽 왼쪽. 깃털 · 방울 부류 덩이 0(모자 위 · 둘레에 대표 면 · 머리털 · 선 밖 덩이 0). 저고리: 가슴 가운데 세로선 좌우의 칠이 다른 부류(따뜻한 반쪽 · 옅은 반쪽 각각 점유 ≥ 10% 면 둘 다 D5의 규칙에 건다). 류트: `--sc-knob` 부류 덩이가 어깨선 아래 · 얼굴 상자와 겹침 0 · 점유 < 10%, 목 덩이의 긴 축이 보는 쪽 오른쪽 아래로(기울기 20~70°). 얼굴 높이 ÷ 폭 INFO(젬마의 값과 나란히 — 긴 얼굴은 눈이 본다).
- 셈의 아랫입술 선 · 흥의 웃어 감은 눈은 눈 확인(작은 선이라 재지 않는다).

## 고칠 줄 (결정 5505 — 새 ID 없음)

| ID · 파일 | 고침 |
|---|---|
| ① `data/commissions/variants/straw_credit.tres` | 1행 `load_steps=8 format=3]`, 7행 뒤 `[ext_resource type="Texture2D" path="res://assets/art/clients/gemma.png" id="6_portrait"]`, 26행(`stage =`) 뒤 `client_portrait = ExtResource("6_portrait")` |
| ① `data/commissions/variants/busker_song.tres` | 1행 같음, 7행 뒤 `…/fulvio.png" id="6_portrait"]`, 23행(`stage =`) 뒤 `client_portrait = ExtResource("6_portrait")` |
| T77 · ② `tests/counter_art_tests.gd` `PORTRAITS` | 46행(087b의 줄) 뒤에 한 줄: `"straw_credit.tres": "gemma.png", "busker_song.tres": "fulvio.png",` |
| T77 · 같은 파일 48~50행 | 50행을 `const NO_PORTRAIT: Array[String] = []`(타입 그대로), 49행(R13i2 주석)을 지움, 48행 끝 "(087b가 다시 비웠다)" → "(087b · R13i2b가 다시 비웠다)" |
| T167 ③ · 같은 파일 51 · 52행 | 52행 끝에 `"gemma.png", "fulvio.png"`, 51행 끝 "087b의 둘." → "087b의 둘, R13i2b의 둘." |
| T176 · T198 ⑨ | 고침 0(폴더의 PNG를 다 본다 / `NO_PORTRAIT`가 비면 둘이 그림으로 센다) |
| ③ `assets/art/clients/gemma.png` · `fulvio.png` | 판에서 본 손질본과 같은 해시. `.import`는 V1의 가져오기가 만든다(밉맵 끔 — `lucia.png.import`의 `mipmaps/generate=false`와 같은 꼴인지 메인이 Grep) |
| ⑦ `tests/client_shots.gd` | 36행 뒤 두 줄 `["counter-gemma", "res://data/commissions/variants/straw_credit.tres"],` · `["counter-fulvio", "res://data/commissions/variants/busker_song.tres"],`. 3행 "의뢰인 스물여섯" → "스물여덟", "087b가 둘을 더했다" → "087b가 둘을, R13i2b가 둘을 더했다" |
| ⑦ `tests/run_client_shots.ps1` | 27행 `$count = 28`. 6행 "(26 shots - … plan 087b two)" → "(28 shots - … plan 087b two, plan R13i2b two)", 7행 "CLIENT SHOTS OK 26" → "28" · "twenty-six" → "twenty-eight", 8행 "twenty-six" → "twenty-eight"(ASCII · BOM 없음) |
| ⑧ `tests/impact.psd1` | 0줄(41행이 덮는다). V2의 `-DryRun`이 새 파일을 "unknown"으로 치면 그때 한 줄을 더하고 덧줄 5505a |

## 작업 0 (메인 — Godot 없이, 고치지 않는다)

계획을 쓰며 확인한 것은 "근거"의 표다. 메인이 실행 앞에 다시 보거나 새로 볼 것:

1. 가지 `R13i2b-client-portraits`, 머리가 `9366e99`(또는 그 위의 이 계획 커밋), `git status` 깨끗. 머리가 움직였으면 "근거" 표의 줄 번호를 Grep으로 다시.
2. 번호 — 다섯 나무에서 5496~5508이 비었는지(메인이 확인한다 했다), `gemma.png` · `fulvio.png` · `--gm-` · `--fv-` · `R13i2b-client-`가 다른 나무에 없는지(이 나무는 Grep 0). 스토리 나무(`C:\godot\bravi` 등)의 `counter_art_tests.gd` · `client_shots.gd` · `run_client_shots.ps1` · MANIFEST 의뢰인 절이 이 나무와 다른 줄(그쪽의 새 의뢰인 · `NO_PORTRAIT`)을 `git diff --stat`(읽기만)으로 — "스토리 갈래에 알릴 것"의 수에 쓴다.
3. Codex — `%APPDATA%\npm\codex.cmd`가 있고, `~/.codex/config.toml`의 해시를 적는다. 서른하나 · `beatrice-front.png` · `ferruccio-front.png`의 SHA-256(작업 6에서 그대로인지 본다).
4. 도구 — 087b 작업 폴더(`%TEMP%\bravi-087b\`)와 그 도구가 이 컴퓨터에 있는지(없으면 D8의 길 — 준비 에이전트가 새로). Edge(`bake026.ps1` 10행)가 있는지. `run-codex.ps1 -DryRun`의 명령은 C1 뒤 작업 2의 완료 확인에서 본다.
5. **색 표**(sonnet 에이전트 — 판 하나): 서른하나의 대표 면 · 점유 10% 이상의 큰 면을 450 손질본에서 잰 표(085b `color.ps1`의 꼴, 작업 폴더), `beatrice-front.png`의 모자 · 리본 · 깃털 색, D5 시안 셋의 규칙 판정과 가장 얇은 여유, 사다리에서 옮겼으면 그 값. 젬마의 밝은 머리털 부류를 `-Pal`로 줄 값.
6. 표정 줄 수 — 바이블 4절 표(110~148행)와 명세의 난처(1668행)를 센다(어림 38).
7. `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -DryRun` → Godot 0, `check:` 줄의 바탕(R13i2 끝이 믿는 트리인지). 바탕이 없어 "전부"로 고르면 그 줄을 적고 V2의 기대를 "전부"로 맞춘다.

기록은 `%TEMP%\bravi-R13i2b\task0.md`. 5의 표가 판 S0의 바탕이다. 넘을 수 없는 문턱이 있으면 그 줄을 어떻게 바꿀지 적고 멈춘다.

## 작업 목록

차례대로. 완료 확인은 메인의 diff · Grep, 재기 도구의 판정 줄, verifier의 요약 줄이다.

| # | 누가 | 작업 | 대상 | 완료 확인 |
|---|---|---|---|---|
| 0 | 메인(+ sonnet 하나 — ⑤) | 위 "작업 0" | `%TEMP%\bravi-R13i2b\task0.md` | 일곱 답이 기록에 있다 |
| 1 | sonnet 준비 · sonnet 눈(판 S0) | **견본 스케치와 판 S0**(0장). `docs/style/samples/R13i2b-clients.html` — 스케치 둘(`087b-clients.html`의 손, 220×390 틀). `bake026.ps1`(087b의 굽기 부름 꼴 — `GENERATION.md` 087b 절 · 견본 머리)로 1024×1536 · 바탕 `#D8D8D8`을 구워 `docs/style/generated/in/R13i2b-in-client-<gemma\|fulvio>.png`(로컬 — git이 무시). 시안의 색 · 표정 줄 · 표지 문턱 · 타래 · 류트의 자리를 고친다 | 견본 하나, 로컬 `in/R13i2b-*` 둘, `board-S0*.png` · `measure-S0.txt` | 판 S0의 굳은 확인과 눈 확인을 스케치 둘이 넘는다(몫을 쓰기 전에 여기서 닫는다) |
| 2 | 구현자(Sonnet — 글 파일만) 또는 메인 | **명세 · 바이블 · 프롬프트**. 명세 팔레트(208행 뒤) 새 색, "계획 R13i2b의 줄" 절(2156행 뒤), 바이블 4절 표정 두 줄(148행 뒤) · 설명 한 줄(159행 뒤) · "의뢰인" 문단(171행) 끝 한 줄, 8절 팔레트(355행 뒤). 프롬프트 둘(D7) | `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md`, `docs/style/prompts/R13i2b-client-gemma.txt` · `R13i2b-client-fulvio.txt` | ASCII · 큰따옴표 0 · 금지 이름 0 · D7의 없어야 할 말 0(Grep). 바꾸지 않은 블록이 본보기(`085b-lucia.txt` · `087b-taddeo.txt`)와 글자까지 같다(diff — 바뀐 줄은 5 · 9 · 10 · 14 · 15 · 17 · 19 · 22). F11 세 구절. `check027.ps1`의 못 찾은 수 0. `run-codex.ps1 -Plan R13i2b -G client -Name gemma -Images <스케치> -DryRun`의 `cmd.txt`에 `gpt-6.2-sol` · `model_reasoning_effort=high` · `-s read-only` · `--image` 하나(마른 실행이 만든 `codex\client-gemma-1` 폴더는 지우고 진짜 호출은 `-Try 1`부터) |
| 3 | 메인 | **C1 커밋** — 1 · 2의 파일(생성 0 · Godot 0) | — | `git status` 깨끗 — 생성 전 조건 |
| 4 | 메인(생성) · sonnet(판마다 새로) | **알림 → 생성 2장**(D2의 차례). 첫 호출 전에 사용자에게 장 수를 알리고 판 S0의 짝 줄 한 장을 `start`(알림이지 물음이 아니다 — 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다). 호출: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\docs\style\tools\run-codex.ps1 -Plan R13i2b -G client -Name gemma -Try 1 -Images C:\godot\bravi-r02b\docs\style\generated\in\R13i2b-in-client-gemma.png -Phrases 'new, original illustration','line weight','Do not add' -TimeoutSec 540`(전경 — 도구의 600초 안). 한 장이 나오면 지우기 → `cutpocket.ps1`(필요하면) → `fitclient.ps1` 450×675 → 판 S1(그 사람, 새 sonnet). 걸리면 D12(칠 옮김 → 다시 그리기, 몫 4 안). 다시 그리기 프롬프트는 그 호출 전에 C1b | 로컬 `docs/style/generated/`의 생성 원본, 작업 폴더의 손질본 · `measure-S1<a\|b>.txt` · `board-S1<a\|b>.png` · `gen-log.md` | 판 S1a · S1b의 판정 줄. 결과의 `git_same` · `cfg_same` · `model gpt-6.2-sol` · `effort high` · `f11` 셋 True. 쓴 장 ≤ 4 |
| 5 | sonnet · 메인 | **판 S-D 띄움**(D9). sonnet이 `board-SD.html`을 만들고 메인이 `start`. 기다리지 않는다 | `%TEMP%\bravi-R13i2b\board-SD.html` | 띄웠다는 기록이 `gen-log.md`에 |
| 6 | 메인 | **그림을 게임에**. 손질본 → `assets/art/clients/<gemma\|fulvio>.png`, 원본 → `docs/style/basis/client-<id>.png`, `basis/README.md` 두 줄, `assets/MANIFEST.md` 두 줄(sha256까지), `gen-log.md` → `docs/style/GENERATION.md` "계획 R13i2b"(D13) | 위 파일 | 판에서 본 장과 해시가 같다. 작업 0 ③의 해시(서른하나 · 원본)가 그대로 |
| 7 | 구현자(Sonnet — Edit로만, 다시 읽지 않기, Godot · 커밋 안 함) | **데이터 · 테스트** — "고칠 줄" 표 ① · ② · ⑦. 지시문에 "둘 다 ext_resource id `6_portrait`, 1행은 `load_steps=8 format=3]`(8과 format 사이 띄어쓰기 하나), `client_portrait`는 `stage =` 줄 바로 다음(straw 26행 · busker 23행), straw는 `gemma.png` · busker는 `fulvio.png`, `run_client_shots.ps1`은 ASCII · BOM 없음"을 못박는다 | 의뢰 둘, `tests/counter_art_tests.gd` · `client_shots.gd` · `run_client_shots.ps1` | 의뢰마다 diff 세 줄, 1행을 메인이 Grep(`load_steps=8 format=3` 둘). 테스트 diff가 표 · 주석 · 찍기 줄뿐. `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/day_schedule.tres` · `docs/story/characters.md` · `tests/impact.psd1` · 골든 diff 0 |
| 8 | 메인 → verifier | **V1(찍기) → `.import` 봄 → V2(check) → C2**("확인" 절). C2 = 그림 둘 · `.import` 둘 · 원본 둘 · README · MANIFEST · GENERATION.md · 의뢰 둘 · 테스트 셋(다시 그리기 프롬프트는 C1b에 이미). V2 뒤에 `.md` 밖의 파일을 고치면 V2를 다시 | — | "확인" 절의 기대. C2 트리가 V2가 OK를 낸 트리와 같다(`git status` — 새로 생긴 파일 0) |
| 9 | 메인 | **문서 → C3 커밋**. 아래 "문서" 절. HANDOFF 규칙 갈래 문단 "다음은 R13j"(같은 번호 — `/clear` 자리 아님, 200k 규칙만) | 문서 | `check027.ps1`의 못 찾은 수 0. 10장 형식의 보고. `git status` 깨끗 |

## 확인 (결정 5506 — 메인은 `-DryRun`만, Godot 걸음은 verifier가 한 명령씩)

- **작업 0 ⑦ · V2 직전 `-DryRun`**(메인): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -DryRun` → Godot 0. V2 직전의 것은 고른 테스트 · 걸음 · UI 장을 적어 둔다 — 기대: `counter_art_tests`(T77 · T167 · T176) · `stage6_tests`(T198 ⑨) · `character_tests` · `ninth_opponent_tests` · `sound_file_tests`(MANIFEST) · 의뢰 폴더 · 두 의뢰를 읽는 테스트(`flourish_tests` · `disarm_tests` · `score_script_tests` · `chapter_tests` 등 — 수는 그 줄 그대로), 걸음 `storygold` · `storygold100`, UI `counter-*` · `door-faces` · `select-*` 등. 표가 모르는 경로가 있어 "전부"면 멈추고 ⑧의 줄을 본다.
- **V1 = 판 S5의 찍기**(작업 7 뒤, C2의 모든 파일이 든 트리): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name rules -MaxWaitSec 0`을 **백그라운드로** 걸어 "TURN"을 받은 뒤 verifier에게 이름 `rules`와 한 명령을 넘긴다: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\run_client_shots.ps1 -Shots C:\Users\<사용자>\AppData\Local\Temp\bravi-R13i2b\shots`(메인이 `%TEMP%`를 풀어 적는다). 받을 것: `RESULT:` 줄, `portrait,` 줄 수와 상자 밖 수, `counter-gemma.png` · `counter-fulvio.png`의 경로. 기대: `RESULT: OK (CLIENT SHOTS OK 28, 1280x720, error lines 0, warning lines <n>)`. 끝나면(실패해도) 메인이 `wait_turn.ps1 -Name rules -Release`. 이어서 메인이 `git status`로 새 `assets/art/clients/gemma.png.import` · `fulvio.png.import`를 보고 두 파일에서 `uid=` · `mipmaps/generate=false`를 Grep, 새 sonnet이 두 장을 판 S5의 눈 확인으로 본다.
  - 어긋나면: `FAIL (import step …)`이면 오류 줄로 데이터 · 그림을 고쳐 V1을 다시(싸다). `portrait` 상자 밖이면 그림이 아니라 장면 문제 — 멈추고 보고. 다른 세션 때문에 차례를 못 받으면 기다린다(`sleep` 폴링 없음).
- **V2 = check 한 번**(V1 OK · `.import` 둘이 든 트리): verifier에게 한 명령 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-r02b\tests\check.ps1 -Turn rules -Budget 300`. 마지막 줄이 `CHECK: PARTIAL`이면 **같은 명령을 다시**(캐시에서 이어 감). 받을 것: 요약의 `key` · `import` · `tests` · 걸음 · `ui:` 줄과 마지막 줄, 그리고 `logs:` 폴더의 `compare.txt`에서 `diff`인 단위 이름만.
  - 기대: `import: OK`, 고른 테스트 ALL PASS, `storygold` · `storygold100` same(그림은 걷기 · 기록에 닿지 않는다), `ui:`의 diff는 **`counter-r13i2-straw` · `counter-r13i2-crowd`(도형 → 그림) · `door-faces`(31 → 33장)** 안, 마지막 줄 `CHECK: OK`.
  - 어긋나면: 테스트 FAIL은 `fail:` 줄과 걸음 로그로 원인을 좁혀 고치고(그림 · 데이터 · 테스트 표 안) V2를 다시(새 열쇠라 처음부터 — 그래서 V1에서 먼저 거른다). 골든 diff면 멈춘다. 기대 밖의 UI diff면 085b 2455의 길 — 새 sonnet이 바탕 장과 기계로 견줘 2387a의 세 상자(그만두기 · 멈춤의 "N일차" 숫자, 설정의 음량 값) 안이면 누출로 받고 5506a에 적는다, 밖이면 멈춘다.
- **수**: Godot 걸음 둘(V1 한 번 + V2가 OK까지 — PARTIAL은 같은 걸음의 이어 감). C3는 문서만이라 열쇠가 같다 — 돌리지 않는다.

## 문서 (C3)

- `docs/DECISIONS.md` "계획 R13i2b" 절 5496~5508(+ 덧줄 · 실행 줄 — 쓴 몫, 잰 색, 눈썹 들림, V1 · V2 요약).
- 보고서 `docs/reports/R13i2b-client-portraits.md`(10장 형식 — 2번에 V1 · V2의 줄과 "확인 못 한 것": 창의 흐름 · 쪽 넘김 · 정산 화면 · 손맛, 3번에 D3 · D4가 R13i2의 생김새에서 고친 것과 프롬프트 이름(D7), 4번에 판 S-D).
- `docs/rules/commissions.md` 17행 — "…`NO_PORTRAIT`를 087b가 다시 비웠다." 뒤에 "R13i2가 `straw_credit` · `busker_song`을 `NO_PORTRAIT`에 넣었다가 계획 R13i2b가 젬마 · 풀비오를 더해 그림 서른셋 — `NO_PORTRAIT`를 R13i2b가 다시 비웠다."
- `docs/BACKLOG.md` — R13i2-1 닫음(1154행 — "R13i2b가 넣음, 쓴 N / 몫 4"; 한 사람만이면 D12 ④대로 남김), 087b-1 꼴의 도구 배운 것이 있으면 새 줄.
- `docs/HANDOFF_BOARDS.md` — 판 S-D(R13i2b)의 줄(반대하면 남은 몫으로 다시), 판 R18 물음의 W4 줄("3 · 9일차의 새 얼굴 둘이 그림으로 서는가" — 넘지 못한 사람은 "도형").
- `docs/PROGRESS.md` 끝, `docs/HANDOFF.md` 규칙 갈래 문단(다음은 R13j — planner부터) · `docs/HANDOFF_HISTORY.md`(앞 문단을 머리로). CLAUDE.md 0줄(R13m이 묶어서).

## 위험

- **W1 젬마가 루치아의 쌍둥이로 읽힌다**(젊은 · 둥근 얼굴 · 무늬 없는 원피스 · 걷은 소매 · 작은 수공 물건): → 머리(짧은 밀빛 맨머리 대 짙은 묶음 + 머리띠) · 몸(다부짐 대 마름) · 소품 자리(팔뚝의 타래 대 두 손 앞) · 색(연한 파랑 대 라일락), S0 · S1 짝 줄 첫째 줄에 루치아.
- **W2 밀짚이 모자로 끌린다**(`straw`가 챙 · 모자 장수 · 베아트리체의 가게를 부른다): → 없어야 할 말 `hat` · `brim` · `bonnet`, Do not add, 젬마의 표지 "머리 위에 머리털 밖 색 0 · 베아트리체 부류 0"(자의 한계로 넘기지 않는다). 타래가 바구니 · 밧줄이면 5498의 고침.
- **W3 밝은 머리**: 눈썹이 머리색을 따라 옅어지면 자가 눈썹을 못 잡고 표정이 흐리다 → 프롬프트 "dark brown eyebrows", `-Pal`의 머리털 부류, 걸리면 `Change:` 한 줄. 머리털과 타래가 한 부류로 붙으면 S0에서 타래를 밝게.
- **W4 풀비오가 광대로 읽힌다**(반반 저고리 = 얼룩옷, 처진 모자 = 광대 모자): → 무늬 · 방울 · 두건 · 뾰족 끝 없음, 없어야 할 말 `jester` · `motley` · `harlequin` · `diamond`, 눈 확인. 페루초로 읽히면 처진 쪽 · 칠 · 류트.
- **W5 류트가 큰 면이 된다**(나무 갈색 22~41°는 087b의 잰 표에서 빽빽해 거의 확실히 걸린다): → "small lute", S0이 점유를 재고 10%를 넘으면 스케치에서 줄인다(0장). 생성이 키우면 칠 옮김이 아니라 다시 그리기(꼴이 걸린 것).
- **W6 옅은 반쪽 · 연한 파랑의 자리가 없다**: 손셈의 여유(레안드로 둘째 면과 29°, 굴리엘모와 Y 0.110)는 잰 값이 아니다 → 작업 0 ⑤의 표와 D5의 사다리, 사다리 끝이면 멈춤.
- **W7 생성이 색을 옮긴다**(083b 2381a — 약 9°): → 칠 옮김(D12 ② — 0장)이 먼저. 옅은 반쪽은 레안드로 쪽으로 9° 옮기면 20° 아래 — 걸리면 칠 옮김.
- **W8 벌린 입**: 흥의 반달이 이를 그리면 화남 · 비웃음으로 읽힌다 → "no teeth, filled with the dark line color", 걸리면 `Change:`.
- **W9 문밖 칸**: 긴 얼굴 · 처진 모자가 `FACE_REGION` 위로 넘치거나 얼굴이 칸 아래에 걸린다 → D8의 굳은 확인(S0에서 닫는다). 087b 뒤 처음 거는 칸이라 서른하나의 값을 작업 0 ⑤가 함께 적는다(INFO — 기존 그림은 고치지 않는다).
- **W10 닫힌 틈(d2)**: 타래 고리 안 · 팔과 몸 사이, 류트 목과 몸 사이 → `cutpocket.ps1`, T176.
- **W11 이 컴퓨터가 느리다**(네 세션이 차례를 나눔 — check 한 번이 한 시간 넘을 수 있다): → V1을 check 앞에(찍기가 짧고 `.import`를 만든다), C2의 모든 파일을 V1 앞에, V2 뒤에는 `.md`만. PARTIAL은 같은 명령을 다시. 대기가 길어도 메인이 직접 돌리지 않는다. PC가 대기 모드로 들면 verifier가 끝나지 않는다 — 시간이 길면 메인이 Kernel-Power 506/507부터 본다.
- **W12 몫 4가 모자란다**: → 칠 옮김 · 자의 한계로 몫을 아끼고(넘기지 않는 줄 빼고), 넘지 못한 사람은 D12 ④.
- **W13 구현자가 1행을 `load_steps=8format=3`으로 쓴다**(2457a): → 지시문에 못박고 메인이 V1 전에 Grep.

## 사용자 결정 필요

없음. 알림 둘(묻지 않음):
- **생성 장 수**: 2장(사람마다 1), 몫 4(다시 그리기 2), `gpt-6.2-sol` · `high`. 첫 호출 전에 판 S0의 짝 줄 한 장을 띄운다 — 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다.
- **판 S-D 띄움**(넣기 전 두 그림, 막지 않음): 반대하면 남은 몫으로 그 사람만 다시(덧커밋), 몫이 없으면 BACKLOG.

## 스토리 갈래에 알릴 것

- 그쪽 가지(`story-120` 등)에서도 `tests/counter_art_tests.gd`(`PORTRAITS` · `NO_PORTRAIT` · `NEW_THREE`) · `tests/client_shots.gd`(`SHOTS`) · `tests/run_client_shots.ps1`(`$count` · 주석) · `assets/MANIFEST.md` 의뢰인 절 · `docs/style/basis/README.md` · `GENERATION.md` · 명세 · 바이블 4 · 8절이 바뀌어 있을 수 있다. **합칠 때 표는 행의 합집합, `$count`와 머리 주석의 수는 두 쪽이 더한 장의 합**(26 + 이 계획 2 + 그쪽이 더한 수), `NO_PORTRAIT`는 두 쪽의 남은 줄의 합(이 계획은 비움), `NEW_THREE`는 합집합. 수는 작업 0 ②의 `git diff --stat`으로 보고서에 적는다.
- 새 파일: `assets/art/clients/gemma.png` · `fulvio.png`(+ `.import`), `docs/style/basis/client-gemma.png` · `client-fulvio.png`, `docs/style/prompts/R13i2b-client-*.txt`, `docs/style/samples/R13i2b-clients.html`. 새 팔레트 이름 `--gm-*` · `--fv-*`.
- 글이 두 사람을 그릴 때(R13i2-2의 판 · 인물 노트 S1~S4) 그림의 꼴을 따른다: 젬마는 쓰개 없는 짧은 밀빛 머리 · 연한 파랑 원피스 · 걷은 소매 · 팔뚝의 밀짚 띠 타래(주근깨 · 볕에 그은 얼굴은 그림에 없다 — D3), 풀비오는 보는 쪽 왼쪽으로 처진 천 모자 · 장밋빛 · 볏짚 빛 반반 저고리 · 작은 류트(깃털 · 방울 · 가면 없음).

## 넘기는 것

- **R13j**(같은 번호 — planner부터): 이 계획의 C2 트리가 V2 OK라 믿는 바탕이 된다. 다음 의뢰인 그림은 이 계획의 색 표(작업 0 ⑤ + 새 셋)를 바탕으로 쓴다 — 큰 면의 빈 자리가 연한 파랑(209° · Y 0.76) · 장밋빛 벽돌(5° · Y 0.49) · 옅은 볏짚(63° · Y 0.84)으로 더 좁아졌다(잰 값은 5500a).
- **R13m**(판 R18): W4의 물음 — 3 · 9일차의 새 얼굴 둘이 그림으로 서는가(이 계획 뒤 "도형"은 넘지 못한 사람만).
