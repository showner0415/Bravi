# 계획 G02: 바르톨로 의뢰인 그림(BACKLOG 076-1)

- 버전: v1 (2026-12-11)
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리의 곁 세션(그림 곁 갈래 G, 결정 7300 · 7308, 메모 "뼈대 하나 + 곁 세션"). 단계를 넘지 않는다. 사용자에게 막는 물음은 판 S-P의 a / b 하나다.
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `tools-art`(G01 끝 위). 차례표 이름 `arttools`. 작업 폴더 `%TEMP%\bravi-G02\`. 모든 경로는 이 트리 기준이다.
- 번호: 결정 **7320~7331**(G 갈래 몫 7300~7399, G01이 7308까지 씀 — 작업 0 ②가 7320 이후 Grep 0을 본다). 새 테스트 ID 없음. 이 계획은 테스트 · 데이터 · `scripts/`를 고치지 않는다.

## 근거

- 발판: `docs/plans/G01-art-tools.md` 130~139행(G02 준비)과 결정 7308(일 나눔 — 곁 세션은 그림까지, 뼈대 세션은 `fathers_sword_3`의 두 칸 · 사연 · 그림 빠짐 테스트). BACKLOG 715행 076-1.
- 본뜬 계획: `docs/plans/080b-client-portraits.md`의 브루노 · 로렌초 줄(결정 2304 "같은 사람" — 넣는 그림 둘, 큰 면의 잰 색이 올린 전신과 채널 차 12 안, 색이 다른 의뢰인과 붙어도 같은 사람이 먼저고 실루엣으로 가름; 2306 후보 a · b는 소품 · 몸짓만 다름), `docs/plans/087b-relic-physician-portraits.md`의 판 · 작업 · 확인의 꼴(S0 스케치 0장 → 생성 → 판 S1 → 판 → 게임에 넣기, 눈썹 들림의 굳은 확인, 다시 그리기 프롬프트는 생성 전 덧커밋, 칠 옮김 0장이 다시 그리기보다 먼저).
- 080b에서 고른 것(MANIFEST 61 · 62행): 브루노 **a**(군모를 두 손으로 가슴 앞에), 로렌초 **a**(손을 가슴에). 그래서 바르톨로는 모자를 가슴에 쥐는 몸짓을 쓰지 않는다.
- 바르톨로의 겉모습(명세 `docs/style/STYLE_SPEC.md` C-FIG2 609행, `prompts/023-R1i-bartolo-front.txt` 5 · 14 · 17행): 단추 달린 저고리 `#5C6F7E` / 그림자 `#4A5A67`, 작은 수수한 깃 · 소매 끝 양피지 `#E9D8B4`, 살빛 `#EBC49F`, 머리털과 수염은 선과 같은 짙은 갈색으로 칠함, 전신의 표정은 "여유롭되 거만하지 않게"(바이블 150행, 결정 212 · 215). 전신 `docs/style/basis/bartolo-front.png`는 벽돌색 `#A5533F` 낮은 모자와 긴 깃털을 쓰고 있다 — 게임에서 모자는 의뢰가 씌울 때만이라 결투 화면의 그는 대개 맨머리다(`assets/art/opponents/bartolo/head.png`). 잰 저고리는 `#6E7A82` 204°(명세 1345행). 콧수염이 따로 있는지는 노트 · 명세에 없다 — 작업 0이 본다.
- 노트(`docs/story/characters.md` 44~57행): 겉 — 이겨서 체면을 세우는 것, 걸핏하면 결투장을 내고 아버지 칼을 찾자 들떠서 또 낸다. 속 — 아버지의 빚과 이름을 제 손으로 갚는 것(번 돈이 다 빚으로 간다). 장점이 곧 약점 — "놓지 않는 손". 그를 의뢰인으로 세우는 판 `fathers_sword_3`은 받아 주기 × 바르톨로 자신(080b 2302 — "제 결투장을 받아 달라고 제가 돈을 내는 판"). 이 계획은 노트를 고치지 않는다.
- 데이터에서 읽은 사실(고치지 않음): `data/commissions/chains/fathers_sword_3.tres` 6행 `opponent_01`, 8행 `[ext_resource type="Texture2D" path="res://assets/art/clients/gasparo.png" id="6_portrait"]`, 19행 `client_name = "노름꾼 가스파로"`, 26행 `client_portrait = ExtResource("6_portrait")`. 같은 연계의 `fathers_sword_1`은 이네스(`ines.png`) — 누이.
- 테스트에서 읽은 사실(고치지 않음): `tests/impact.psd1` 38행 규칙 `clients` — `assets/art/clients/*` → UI `counter-`만(테스트 · 걸음 없음), 역색인이 `PORTRAIT_DIR`(`res://assets/art/clients/`)를 읽는 `counter_art_tests`를 고른다. `docs/*` · `*.md`는 `Ignore`(8행). `tests/counter_art_tests.gd` 247~253행: 어느 의뢰도 쓰지 않는 PNG는 `INFO T167`로 **적기만** 한다(실패 아님). 255행 ③ 틀 확인은 `NEW_THREE`에 든 파일만. 287~312행 T176은 폴더의 PNG를 **모두** 본다 — `bartolo.png`도 d2 20화소 이상 덩이 0이어야 한다. `client_shots.*` · `run_client_shots.ps1`은 Ignore(11행) — 찍기 줄은 뼈대 세션 몫이다.
- 얼굴 자: `docs/style/tools/clientmeasure.ps1` — 안 B(결정 7305): 옛 키 `Fh` · `rise`와 새 키 `chin_join` · `Fb_j` · `Ft_j` · `Fh_j` · `rise_j`(7304), `-Hint 'chin=<행>;top=<행>'`(450×675 행, 새 키만 덮음, `eye=` 없음 — 7306). 옛 창 `Fh` 153.4~207.6.
- 함정: BACKLOG 087b-1(859행) — 작업 폴더 재기 스크립트의 눈썹 들림 부호가 거꾸로, `$Fb` / `$fb` 이름 겹침.
- 확인의 꼴: `docs/rules/workflow.md` 25~31행(check.ps1의 고름 · 캐시 · 번호가 바뀌는 커밋 앞 `-Full` · 600초 안).

## 목표와 범위

**확인할 결과**:

1. `assets/art/clients/bartolo.png`(450×675)가 결투 화면의 바르톨로와 같은 사람으로 읽힌다 — 같은 머리털 · 수염 · 저고리 색, 칼과 모자 없이. 이네스 · 가스파로 · 브루노와 한 줄에 놓아도 섞이지 않는다.
2. 원본 `docs/style/basis/client-bartolo.png`, `basis/README.md` 한 줄, `assets/MANIFEST.md` 한 줄, `docs/style/GENERATION.md` "계획 G02" 절이 그림과 같은 해시 · 같은 생성 기록을 가리킨다.
3. 게임은 바뀌지 않는다 — 그림을 부르는 데이터가 아직 없다. check.ps1 OK, 마지막 트리의 `-Full` OK(테스트 · 골든 · UI 장 SAME, `INFO T167: … bartolo.png는 어느 의뢰도 쓰지 않는다` 한 줄이 더해짐).
4. 뼈대 세션이 받아 갈 목록(아래 "뼈대 세션에 넘길 것")이 보고서와 HANDOFF G 문단에 있다.

**범위 밖**(뼈대 세션 `C:\godot\bravi-096e2`의 몫 — 이 계획은 건드리지 않는다): `data/commissions/` · `data/days/` · `data/tales/` · `scripts/` · `tests/`의 모든 파일, 사연 · 한마디 · `client_name`, 노트 `characters.md`, 076 계획의 표.

## 인물의 꼴 — 스케치가 정하는 시안(결정 7322~7325)

| 칸 | 시안 |
|---|---|
| 몸 · 옷(a · b 같음) | 올린 전신 그대로의 사람, 허리 위: 단추 달린 저고리와 작은 수수한 깃 · 소매 끝, 머리털 · 수염은 전신과 같은 꼴(작업 0이 적은 그대로). **맨머리** — 모자 · 깃털 없음. 칼 · 칼집 · 칼띠 없음 |
| a — 결투장 | 글자 없는 접은 종이 한 장을 한 손으로 내민다(가슴 높이, 얼굴 밖), 다른 손은 허리에. "걸핏하면 결투장을 낸다" |
| b — 돈주머니 | 끈을 묶은 작은 가죽 돈주머니를 두 손으로 가슴 아래에 쥔다(동전 · 글자 없음). "제 판을 제 돈으로 산다" · 빚 |
| 표정 **들뜸**(시안 — 판 S0이 표와 견줘 고침) | 눈썹 — 둘 다 같은 높이로 조금 든 굵은 곧은 막대(안쪽 끝이 바깥보다 높지 않다) / 눈 — 전신과 같은 크기의 둥근 점(같은 사람의 표지) / 입 — 이를 보이지 않는 넓은 위로 휜 호(수염이 입을 가리면 수염 아래 짧은 호). 전신(한쪽 눈썹 · 비뚠 웃음)과 눈썹 · 입이 다르고, 거만하지 않다 |
| 색 | 새 색 없음. 저고리 `--c-doublet` `#5C6F7E` / `#4A5A67`, 깃 · 소매 끝 · 결투장 `#E9D8B4`, 돈주머니 `#6B5440`(명세에 이미 있는 값 — `--c-legs` 기록 값), 살빛 `#EBC49F`, 머리털 · 수염 · 눈썹 선 색 |

버린 길(결정 7324): 아버지 칼 · 빈 칼집을 든다(의뢰인은 칼을 들지 않는다 — 바이블 4절 168행, 칼집도 칼로 읽힌다), 모자를 가슴에 쥔다(브루노 a와 같은 몸짓), 장부(세라피나 · 라파엘레의 버린 길 — 080b 2305), 전신의 벽돌색 모자를 쓴다(결투 화면의 맨머리와 다르고, 모자는 의뢰의 것).

## 설계 결정

모두 **메인이 대신 고름 · 임시**이고, 판 S-P의 a / b만 사용자 몫이다.

7320. **범위 — 그림 하나와 그 기록까지**: `assets/art/clients/bartolo.png`(+ Godot가 만드는 `.import`), `docs/style/basis/client-bartolo.png`, `basis/README.md` · `assets/MANIFEST.md` 한 줄씩, `docs/style/GENERATION.md` "계획 G02", 명세 · 바이블의 이 사람 줄 · 프롬프트 · 견본 스케치. 데이터 · 테스트 · 사연은 뼈대 세션(7308). 그림이 먼저 들어가도 부르는 의뢰가 없어 게임은 같다(T167 ②는 INFO). 되돌리기 쉽다 — C2를 되돌리면 끝(부르는 데이터가 없으니 깨질 것이 없다).

7321. **몫과 장 수**: S0 스케치 **1장은 로컬 굽기**(`bake026.ps1` — Codex 호출 0). Codex 생성은 후보 **a · b 2장**, 다시 그리기 **많아야 2장** → **몫 4**(사용자에게 알리는 수: "그림 3장 = 스케치 1(생성 아님) + 후보 2, 생성은 많아야 4"). 다시 그리기는 두 때만:
- ① 판 S1에서 a · b **둘 다** 굳은 확인에 걸렸고, 칠 옮김(7329 — 0장)으로 풀리지 않으며 자의 한계가 아닐 때(새 sonnet 눈이 장을 보고 판정) — 하나.
- ② 판 S-P에서 사용자가 "다시"를 고를 때 — 하나.
- 막힌 호출(시간 넘김 · 그림 없음)은 장으로 세지 않고 같은 프롬프트로 한 번 더, 또 막히면 그 후보를 멈춘다(080b 2303). a · b가 다 멈추면 ①로 간다. 몫 4를 다 쓰고도 넘지 못하면 그림을 넣지 않고 BACKLOG 076-1에 까닭을 적고 끝낸다(뼈대 세션은 가스파로 그림 그대로).
- 호출마다 메인이 `%TEMP%\bravi-G02\gen-log.md`에 이번 · 쓴 장 · 남은 몫을 먼저 적고 한 줄로 알린다. 모델 `gpt-6.2-sol` · 추론 `high`를 호출마다 명시(`run-codex.ps1`이 붙인다 — 마른 실행으로 본다).

7322. **같은 사람 — 넣는 그림 둘**(080b 2304의 꼴): `in-1` = 이 계획의 허리 위 스케치(`docs/style/generated/in/G02-in-client-bartolo-<a|b>.png`, 구도 · 맨머리의 머리털 꼴), `in-2` = `docs/style/basis/bartolo-front.png`(사람 · 화풍). 프롬프트의 본보기는 `docs/style/prompts/080b-bruno-a.txt`(두 장 꼴) — 바꾸는 줄은 `Subject:` · 구도 둘째 · 셋째 항목 · 둘째 항목 끝의 표정 문장 · 셋째 항목(디테일) · 다섯째 항목(칠) · 일곱째 Do not add · 색 첫째 줄뿐이고, 나머지 블록은 글자까지 같다. `Subject:`는 R1i의 `Subject:`에서 "duelist" · 모자 · 깃털 · 바지 · 신 · "He holds a rapier."를 빼고 "shown from the waist up as a customer at a counter. He holds no sword. His head is bare: no hat and no feather."를 더한다. 맨머리를 세게 적는다(전신은 모자를 썼다 — 위험 R1).

7323. **같은 사람의 굳은 확인**: 저고리의 잰 색이 `bartolo-front.png` 저고리의 잰 색과 채널 차 **12 안**. 머리털 · 수염 덩이가 선 색 부류로 있고(수염 덩이 폭은 작업 0이 전신에서 잰 Fw 비의 0.7~1.3배), 콧수염 유무가 전신과 같다. 눈 확인은 판 S1에서 전신 · 게임 `head.png`와 나란히.

7324. **후보 a · b의 축**(080b 2306): 몸 · 옷 · 표정 · 색은 같고 소품 · 몸짓 한 줄(구도 둘째 항목과 `Subject:` 마지막 문장)만 다르다 — a 결투장, b 돈주머니(위 표). 고르지 않은 후보의 원본 · 손질본은 로컬 `docs/style/generated/`에 남긴다(커밋하지 않음 — 뒤집으면 생성 0장으로 파일 하나를 바꾼다).

7325. **표정 "들뜸"**: 바이블 4절 표정 표 · 명세에만 있는 줄(작업 0 ⑥이 센다 — 어림 36)과 **눈썹 · 눈 · 입 가운데 둘 이상이 다르다**(067 1710). 눈썹 안쪽 끝 들림 ≤ 0.025 Fh(스케치) · ≤ 0.03 Fh(생성 — 087b 2524, 근심으로 읽히지 않게). V자 눈썹 · 이를 드러낸 입 없음. 명세 표정 표에 먼저 적고 바이블 4절에 옮긴다(C1). 걸리는 줄이 있으면 판 S0에서 메인이 시안을 고치고 까닭을 적는다.

7326. **색 — 새 색 없음, 겹침은 적기만**: 바르톨로의 저고리는 이미 정해진 같은 사람의 색이다. 의뢰인 서른하나와의 겹침(특히 이네스 — 080b 표의 206° Y 0.42, 저고리 204°)은 작업 0 ⑤가 재어 판 S-P에 적고, 색을 바꾸지 않는다(080b 2304 — 같은 사람이 먼저, 실루엣 · 수염 · 남녀로 가른다). 남매라 닮은 색은 노트와도 어긋나지 않는다.

7327. **재기의 길**: 얼굴은 `clientmeasure.ps1`의 옛 키 · 새 키를 같이 적는다. 얼굴 높이 창은 `Fh` 또는 `Fh_j`가 153.4~207.6 안이면 통과. 수염 · 앞머리가 얼굴 아래 · 위 끝을 흐리면 `-Hint 'chin=<행>;top=<행>'`로 한 번 더 잰다 — 행은 sonnet 에이전트가 행별 살빛 · 머리털 화소 수 표(파일)에서 고르고 까닭 한 줄을 `measure-*.txt`에 남긴다(눈대중 금지). 그래도 창 밖이면 장을 보고 자의 한계인지 적는다(브루노 a 149의 꼴 — 넘김을 판 S-P에 적는다). 작업 폴더에 재기 스크립트를 새로 쓰거나 087b 것을 복사하면 BACKLOG 087b-1의 두 함정을 먼저 고친다(들림은 안쪽 끝이 바깥보다 높을 때 양수, `$Fb` 같은 대소문자만 다른 변수 이름 0 — Grep `-CaseSensitive`로 본다).

7328. **판 S-P — 사용자가 고른다**(막는 판, 한 번): 띄울 것 `%TEMP%\bravi-G02\board-SP.html` 한 장(메인은 `start`로 띄우고 장을 Read하지 않는다). 답은 a / b / 다시(한 줄 까닭). "다시"면 7321 ②.

7329. **칠 옮김이 다시 그리기보다 먼저**(087b 2530 ②의 길): 꼴은 다 넘었는데 저고리 색만 채널 차 12를 넘으면, 저고리 부류의 칠 · 그림자를 전신의 잰 값으로 옮기는 화소 손질(0장)을 먼저 한다. 옮긴 양을 `measure-S1*.txt`와 MANIFEST "손질" 칸에 적는다.

7330. **확인**: 아래 "확인" 절 — check.ps1 V1(그림을 넣은 뒤, `.import`를 만든다) → V2 `-Full`(`.import`가 든 C2 트리, `docs/rules/workflow.md` 29행 — G02 → 다음 번호의 커밋 앞). playtester · verifier · 의뢰인 찍기는 돌리지 않는다(찍기 줄은 뼈대 세션이 더한다).

7331. **뼈대 세션에 넘김**: 아래 "뼈대 세션에 넘길 것"의 목록을 보고서 5번과 이 트리 `docs/HANDOFF.md`의 G 문단으로 넘긴다. 뼈대 세션의 HANDOFF에 옮기는 것은 공용에 합칠 때 메인이 한다. 곁 세션은 뼈대 쪽 파일을 고치지 않는다.

## 판

작업 폴더 `%TEMP%\bravi-G02\`. 판의 장과 재기는 sonnet 에이전트가 만들고(판 하나마다 새로, 재기 출력은 파일로), 메인은 판정 줄만 받는다. 눈 확인도 새 sonnet 에이전트가 장 경로와 볼 것을 받아 판정 줄만 돌려준다.

| 판 | 무엇을 나란히 | 굳은 확인 | 눈 확인 |
|---|---|---|---|
| **S0** 스케치(0장) | ① 스케치 a · b를 카운터 방 합성(의뢰인 자리 (80, 120) 300×450)에 의뢰인 서른하나와 한 줄로. ② 한 색 실루엣 줄. ③ 짝 줄 — 스케치 a · b · `basis/bartolo-front.png` · 게임 `head.png` · 이네스 · 가스파로 · 브루노 · 비토리오 · 굴리엘모. ④ 표정과 표 36줄(작업 0 ⑥의 수) | 054의 ⓐ 얼굴 높이(7327의 창) · ⓒ 틀(위 4줄 · 위쪽 450행 좌우 4열 불투명 0 — 내민 결투장 포함) · ⓓ 구멍 0 · ⓔ 얼굴 상자 안 소품 0 · 표정 둘 이상 다름 · 눈썹 들림 ≤ 0.025 Fh(7325) · 사람의 표지(아래) | 서른하나와 섞이지 않는다. 결투의 바르톨로(맨머리)와 같은 사람으로 읽힌다. 들뜸이 거만 · 화남으로 읽히지 않는다. a의 종이가 편지 · 장부가 아니라 내미는 한 장으로, b의 주머니가 주먹 · 공이 아니라 돈주머니로 읽힌다 |
| **S1a** · **S1b**(생성 뒤, 후보마다) | 생성 원본 · 지운 장 · 450 손질본 · 카운터 합성, 짝 줄(S0 ③) | 034 작업 4(H3 · H4 · H5 · K1 · K2′ · K3′ · K5 · K6 · G8) + S0의 줄을 잰 색으로 + d2 20화소 이상 덩이 0(필요하면 `cutpocket.ps1`) + 눈썹 들림 ≤ 0.03 Fh + 같은 사람(7323) + 사람의 표지 | 결투의 그 사람인데 칼 없이 카운터에 선 얼굴. 모자 · 깃털 · 칼 · 칼집 · 글자 · 피 없음. 소품이 위 S0의 뜻으로 읽힌다 |
| **S-P** 사용자 고름(막는 판 — 7328) | `board-SP.html` 한 장: 후보 a · b의 카운터 합성(게임 크기), 곁에 결투의 전신(`bartolo-front.png`)과 게임 `head.png`, 이네스 · 가스파로 의뢰인 그림, 굳은 확인 요약(PASS 수 · 넘긴 줄과 까닭 · 칠 옮김), 눈 확인 한 줄, 잰 색 겹침(이네스 등 — 7326), 한 줄 "부를 의뢰: `fathers_sword_3`(받아 주기 × 바르톨로 자신) — 의뢰인 글은 뼈대 세션이 쓴다", 메인 추천과 까닭 | — | 사용자: **a / b / 다시(한 줄 까닭)**. 덧물음(막지 않음): 결투의 그 사람으로 읽히는가 |

**사람의 표지**(S0 · S1의 굳은 확인 — 문턱은 작업 0 ⑤의 표로 고친다. 부류는 채널 차 24 안):
- 맨머리: 머리 위 덩이에 머리털 · 살빛 · 선 부류 밖 색 0, 벽돌색 `#A5533F` 부류 덩이 0, 깃털(양피지 부류의 머리 위 덩이) 0. `rise_j`는 INFO(맨머리 · 머리털 꼴은 전신의 모자 아래라 문턱을 두지 않는다 — 082b-5의 같은 까닭).
- 칼 없음: 길이 ≥ 1.5 Fh의 곧은 막대 덩이 0, 금속 회색 `#CFC8BA` 부류 덩이 0.
- a: 양피지 부류의 종이 덩이가 얼굴 상자 밖, 점유 < 10%, 안의 글자 화소 0(선 색의 가는 접힘 줄 셋 이하만).
- b: `#6B5440` 부류 주머니 덩이 폭 0.4~0.9 Fw, 얼굴 상자 밖, 위 끝이 턱 + 0.8 Fh보다 아래, 점유 < 10%, 안에 금빛 · 동전 원 0.

## 작업 목록

차례대로 한다. 완료 확인은 메인의 diff · 파일 읽기, 재기 도구의 판정 줄, check.ps1의 요약이다. 편집은 작업마다 작게 나눠 커밋 묶음에 모은다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기**(고치지 않음). ① 가지 `tools-art`, `git status` 깨끗, 머리가 G01 끝(또는 이 계획 C0). ② 이 트리와 `C:\godot\bravi-096e2`에서 7320~7331 · `bartolo.png`(clients) · `client-bartolo` · `G02-`가 없는가(Grep). ③ `~/.codex/config.toml`의 해시, 의뢰인 서른하나 · `bartolo-front.png` · `head.png`의 SHA-256. ④ 감싸개: 087b의 `%TEMP%\bravi-087b\gen.ps1` · `run-codex-087b.ps1`이 남았으면 `%TEMP%\bravi-G02\`로 옮겨 이름 · 경로 · `-Name bartolo-a\|bartolo-b` · `-Plan G02` · 넣는 그림 둘로 바꾸고, 없으면 `docs/style/tools/run-codex.ps1`을 부르는 감싸개를 새로 쓴다(넣는 그림의 해시 · `git-before.txt` · `git-after.txt` · `-TimeoutSec 170`). 재기 스크립트를 옮기면 7327의 두 함정을 먼저 고친다. ⑤ **표**(sonnet 에이전트 — `clientmeasure.ps1`, 출력은 파일): 서른하나의 Fh · Fw · 대표 면, `bartolo-front.png`의 저고리 · 머리털 · 수염 꼴과 잰 색, `head.png`의 머리털 꼴, 콧수염 유무(눈 판정 한 줄), 이네스 등과의 색 차. 사람의 표지 문턱을 수로. ⑥ 바이블 4절 표정 표 · 명세에만 있는 표정 줄을 센다. ⑦ `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -DryRun`("확인" 절) | `%TEMP%\bravi-G02\task0.md` | 일곱 답이 기록에 있다. 넘을 수 없는 문턱이 있으면 그 줄을 어떻게 바꿀지 적고 멈춘다 |
| 1 | **견본 스케치와 판 S0**(0장). `docs/style/samples/G02-client-bartolo.html` — 스케치 a · b(080b `samples/080b-clients.html`의 손, 220×390 틀, 맨머리의 머리털은 `head.png`의 꼴). `docs/style/tools/bake026.ps1`로 `docs/style/generated/in/G02-in-client-bartolo-<a\|b>.png`(1024×1536, 바탕 `#D8D8D8`, 로컬). 판 S0(sonnet 준비 · 새 sonnet 눈). 표정 줄 · 표지 문턱 · 소품의 자리를 고친다 | 견본 하나, 로컬 `in/G02-*` 둘, `board-S0*.png` · `measure-S0.txt` | 판 S0의 굳은 확인과 눈 확인을 스케치 둘이 넘는다(몫을 쓰기 전에 닫는다) |
| 2 | **명세 · 바이블 · 프롬프트**. 명세에 "계획 G02의 줄" 절(바꾸는 줄 · 표정 한 줄 · 판정 줄, 새 색 없음), 명세 표정 표에 "들뜸" 한 줄, 바이블 4절 표정 표 한 줄 · "의뢰인" 문단에 바르톨로 한 구절(30KB 넘는 파일 — Grep으로 자리를 찾아 그 범위만). 프롬프트 둘 `docs/style/prompts/G02-bartolo-a.txt` · `G02-bartolo-b.txt`(7322) | `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md`, 프롬프트 둘 | ASCII · 큰따옴표 0 · 금지 이름 0 · `hat` · `feather` · `rapier` · `sword`가 "no …" 꼴 밖에 0(Grep). 바꾸지 않은 블록이 `080b-bruno-a.txt`와 글자까지 같다(줄 diff). F11 세 구절. `docs/style/tools/check027.ps1`의 못 찾은 수 0. 마른 실행(`run-codex.ps1 -DryRun`)의 명령에 `gpt-6.2-sol` · `high` · `read-only`, `--image` 둘 |
| 3 | **C1 커밋** — 1 · 2의 파일(생성 0 · Godot 0) | — | `git status` 깨끗 — 생성 전 조건 |
| 4 | **알림 → 생성 2장**(7321). 첫 호출 전에 사용자에게 "그림 3장 = 스케치 1(생성 아님) + 후보 2, 생성은 많아야 4, `gpt-6.2-sol` · `high`"를 알리고 판 S0의 스케치 줄 한 장을 `start`로 띄운다(알림 — 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다). a → b. 한 장이 나오면 지우기 → `cutpocket.ps1`(필요하면) → `fitclient.ps1` 450×675 → 판 S1(그 후보, 새 sonnet). 걸리면 7329(칠 옮김) → 7321 ①. **다시 그리기 프롬프트(`G02-bartolo-<a\|b>-2.txt`)는 그 호출 전에 C1b로 덧커밋**. 그 밖에는 저장소를 고치지 않는다 | 로컬 `docs/style/generated/G02-bartolo-<a\|b>.png`, 작업 폴더의 손질본 · `measure-S1<a\|b>.txt` · `board-S1<a\|b>.png` · `gen-log.md` | 판 S1a · S1b의 판정 줄. 호출 전후 `git status` 깨끗. 쓴 장 ≤ 4 |
| 5 | **판 S-P**(7328). sonnet 에이전트가 `board-SP.html`을 만들고 메인이 `start`로 띄워 묻는다. "다시"면 7321 ② → 판 S1 → 같은 꼴의 작은 판 S-P2 | `board-SP.html`, `answer-SP.md` | 고른 후보가 `answer-SP.md`에 있다 |
| 6 | **그림을 게임 폴더에**. 고른 손질본 → `assets/art/clients/bartolo.png`(판에서 본 장과 같은 해시), 원본 → `docs/style/basis/client-bartolo.png`, `docs/style/basis/README.md` 한 줄, `assets/MANIFEST.md` 한 줄(브루노 61행의 꼴 — 상태 `generated`, 손질 · sha256 · 넘긴 줄 · "`.import`는 밉맵 끔" · "부르는 의뢰는 뼈대 세션이 바꾼다(`fathers_sword_3`)"), `gen-log.md`를 `docs/style/GENERATION.md` "### 계획 G02" 절로(087b 1138행의 꼴) | 위 파일 | 해시 대조. 기존 의뢰인 서른하나 · `bartolo-front.png` · `head.png`의 해시가 작업 0 ③과 같다 |
| 7 | **V1 → `.import` 봄 → V2 `-Full` → C2 커밋**("확인" 절). C2 = `bartolo.png` · `.import` · 원본 · `basis/README.md` · MANIFEST · GENERATION. V2 뒤 트리를 고치면 V2를 다시 | — | "확인" 절의 기대 요약. C2의 트리가 V2가 OK를 낸 트리와 같다 |
| 8 | **문서 → C3 커밋 → 멈춤**. "커밋" 절의 C3. 번호가 바뀌니 HANDOFF 커밋 뒤 멈추고 `/clear`를 청한다(CLAUDE.md 11장) | 문서 | `check027.ps1`의 못 찾은 수 0. 10장 형식의 보고. `git status` 깨끗 |

## 확인(결정 7330 — 메인의 check.ps1만)

명령은 모두 `C:\godot\bravi-arttools`에서, 전경(timeout 600000)이고 요약만 읽는다. `PARTIAL`이면 같은 명령을 다시.

- **표가 이 경로를 아는가**(작업 0에서 읽어 둔 사실): 더해지는 경로는 `assets/art/clients/bartolo.png` · `.png.import`(`tests/impact.psd1` 38행 `clients` 규칙 — 표가 안다), `docs/style/*` · `docs/*`(8행 Ignore), `assets/MANIFEST.md`(`*.md` Ignore)뿐이다. 모르는 경로가 없으니 전부로 넓어지지 않는다. 표를 고칠 일이 없다(뼈대 파일 0줄). 작업 0 ⑦의 DryRun이 다른 고름을 내면 그 줄을 `task0.md`에 적고 V1의 기대를 그에 맞춘다 — 표는 고치지 않는다.
- **작업 0 ⑦**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -DryRun` → Godot 0, 바뀐 경로가 Ignore뿐이라 `select: nothing to run (docs / ignored paths only)`(G01 3-5와 같은 줄), `check:` 줄의 바탕 커밋을 적는다.
- **V1**(작업 6 뒤): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 450` → 기대 요약: `import: OK`, 고른 테스트(`counter_art_tests` 등 역색인이 고른 것 — 수는 그 실행의 고름 줄 그대로) ALL PASS, 로그에 `INFO T167: res://assets/art/clients/bartolo.png는 어느 의뢰도 쓰지 않는다`와 `INFO T176 bartolo.png: … 20화소 이상 덩이 0`, UI `counter-*` SAME(부르는 의뢰가 없으니 화면이 같다), 마지막 줄 `CHECK: OK`. 끝나면 메인이 `git status`로 새 `assets/art/clients/bartolo.png.import`를 보고 `uid=`와 `mipmaps/generate=false`를 Grep(`lucia.png.import` 26행과 같은 꼴).
- **V2**(C2 직전, `.import`가 든 마지막 트리 — workflow.md 29행): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Full -Budget 450`을 OK까지 → 기대 요약: 빠른 층 + 통계 층 ALL PASS(수는 바탕 커밋의 `-Full` 줄과 같다), 걸음 · 골든 SAME, UI SAME, `CHECK: OK`. 이 트리로 C2를 만든다. C3는 문서만(Ignore)이라 더 돌리지 않는다.
- 다르면: T176 FAIL(d2 덩이)은 `cutpocket.ps1`로 손질본을 고쳐 작업 6부터. T167 · 다른 테스트 FAIL이나 골든 · UI DIFF는 그림 하나가 낼 수 없는 결과다 — 멈추고 `fail:` 줄 · `logs:`를 보고에 적는다(바탕이 다른 세션의 변경을 품었는지부터 본다).
- 돌리지 않는 것: verifier · playtester · 의뢰인 찍기(`run_client_shots.ps1` — 찍기 줄이 아직 없다, 뼈대 세션이 더하고 돌린다) · 봇 단계.

## 커밋

- C0 — 이 계획(메인).
- C1 — 견본 스케치 · 명세 · 바이블 · 프롬프트 둘(생성 0 · Godot 0).
- C1b — 다시 그리기 프롬프트(쓸 때만, 그 호출 전에).
- C2 — `assets/art/clients/bartolo.png` · `.import` · `docs/style/basis/client-bartolo.png` · `basis/README.md` · `assets/MANIFEST.md` · `docs/style/GENERATION.md`. V2(`-Full`) OK 트리.
- C3 — 문서: `docs/DECISIONS.md` 7320~7331(+ 실행 줄 — 쓴 장 · 잰 색 차 · 눈썹 들림 · 힌트 · V1 · V2 요약), 보고서 `docs/reports/G02-bartolo-client-portrait.md`, `docs/BACKLOG.md` 076-1 줄 끝에 "그림 섰음(G02, `assets/art/clients/bartolo.png`) — 남은 것은 뼈대 세션의 `fathers_sword_3` 두 칸 · 사연 · 테스트"(줄은 닫지 않는다 — 닫는 것은 뼈대 세션), `docs/PROGRESS.md` 끝, `docs/HANDOFF.md`의 G 문단(G02 끝 · 뼈대 세션에 넘길 목록 · 다음 G 번호 또는 "할 것 없음") — 번호가 바뀌니 `/clear`를 청한다.

## 위험

- **R1 생성이 전신의 모자를 그대로 그린다**(`in-2`가 모자를 썼다): → `Subject:` · 구도 · 칠 항목 · Do not add에 맨머리를 세 번(7322), 스케치가 맨머리, 표지의 모자 덩이 0. a · b 둘 다 모자를 쓰면 칠 옮김으로 못 고치니 다시 그리기 하나(7321 ①) — 그 프롬프트는 게임 `head.png`를 셋째 넣는 그림으로 곁들인 세 장 꼴로 바꿔 맨머리의 머리털을 보여 준다(명세에 이름 붙은 세 장 블록은 없다 — `prompts/032-H1h-player-hand.txt`의 `Task:` 줄 꼴로 경로 셋, 구도 항목에 셋째 그림의 쓰임 한 줄. C1b).
- **R2 결투의 그 사람으로 안 읽힌다**(수염 · 머리털 꼴이 달라짐): → 같은 사람의 굳은 확인(7323), 판 S1 · S-P에 전신 · `head.png`를 나란히. 걸리면 다시 그리기의 `Change:` 한 줄.
- **R3 수염이 얼굴 자를 흐린다**(턱 · 입이 수염 밑): → 새 키 `Fh_j`와 힌트(7327), 그래도 밖이면 자의 한계로 넘기고 판 S-P에 적는다(브루노 a의 길).
- **R4 이네스와 색이 붙는다**: → 7326 — 색은 지키고 남녀 · 수염 · 맨머리로 가른다. 잰 차를 판 S-P에 적는다. 둘은 같은 연계(`fathers_sword_1` · `_3`)에서 다른 날에 선다.
- **R5 소품이 무기 · 글로 읽힌다**: a의 종이에 글자가 생기거나 b가 주먹으로 읽힘 → 표지(글자 화소 0 · 금빛 0), 눈 확인. 걸리면 그 후보만 버리고 다른 후보로 판 S-P(둘 다면 7321 ①).
- **R6 다른 세션과 겹친다**: 이 계획이 고치는 공용 파일은 `assets/MANIFEST.md` · `docs/style/GENERATION.md` · `STYLE_SPEC.md` · `STYLE_BIBLE.md` · `basis/README.md`와 문서(DECISIONS · BACKLOG · PROGRESS · HANDOFF). 모두 끝에 더하는 줄이라 합칠 때 줄 순서만 맞춘다. `assets/art/clients/`의 새 파일은 다른 갈래와 이름이 겹치지 않는다(작업 0 ②).

## 뼈대 세션에 넘길 것(곁 세션은 고치지 않는다 — 결정 7308 · 7331)

공용에 합친 뒤 뼈대 세션(`C:\godot\bravi-096e2`)이 한 계획 안에서 한다. 아래 줄 번호는 이 트리에서 읽은 값이니 그 트리에서 Grep으로 다시 본다.
- `data/commissions/chains/fathers_sword_3.tres` 8행 path `gasparo.png` → `bartolo.png`(id `6_portrait` · `load_steps` 그대로), 19행 `client_name`(예: "바르톨로"), 사연 · 한마디의 말씨(제 결투장을 받아 달라고 제가 돈을 내는 판 — 080b 2302). 고른 후보의 소품(a 결투장 / b 돈주머니)이 사연 첫 문장과 맞는지.
- `tests/counter_art_tests.gd` 21행 `"fathers_sword_3.tres": "gasparo.png"` → `"bartolo.png"`, `NEW_THREE`(55행)에 `"bartolo.png"`(T167 ③ 틀 확인을 받게).
- `tests/story_tables.gd` 15행 `"who": ["노름꾼 가스파로", …]`(결정 2079)와 64 · 74행의 이름 표, `tests/character_tests.gd`의 T424 셈(가스파로 · 바르톨로의 판 수가 바뀐다), `docs/story/characters.md`의 두 사람 "나오는 판".
- `tests/client_shots.gd` · `run_client_shots.ps1`에 `counter-bartolo` 한 줄과 수(창 찍기 — playtester).
- `docs/rules/commissions.md`의 의뢰인 그림 수 문장, 076 계획의 까닭 표 · 그림 표 한 줄(이야기 id · 끝 표시 · 날은 그대로 — G01 137행), BACKLOG 076-1 닫음.

## 되돌리기

- 쉽다. 부르는 데이터가 없는 동안은 C2를 되돌리면 끝이다. 뼈대 세션이 부른 뒤에는 `fathers_sword_3` 8행을 `gasparo.png`로 되돌리고 그림 파일을 지운다.
- 고른 후보를 뒤집는 것은 생성 0장 — 로컬의 다른 후보 손질본으로 `bartolo.png` · 원본 · MANIFEST 해시를 바꾼다(7324).

## 사용자 결정 필요

- **판 S-P — a / b / 다시**(막는 판, 한 번 — 7328): 띄울 것은 `%TEMP%\bravi-G02\board-SP.html` 한 장(후보 a 결투장 · b 돈주머니의 카운터 합성, 결투 전신 곁에, 이네스 · 가스파로 곁에, 굳은 확인 요약, 메인 추천). 답에 따라 `bartolo.png` 한 파일과 뼈대 세션에 넘기는 "소품이 사연과 맞는지" 한 줄이 달라진다. "다시"면 남은 몫 안에서 한 장 더 그려 작은 판 S-P2로 한 번 더 묻는다. 다른 파일은 답과 상관없이 같다.
- **알림(묻지 않음)**: 생성 2장(후보 a · b), 몫 4(다시 그리기 2), 스케치 1장은 로컬 굽기, `gpt-6.2-sol` · `high`. 첫 호출 전에 판 S0의 스케치 줄 한 장을 띄운다 — 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다.
- 메인이 대신 고른 것(보고서 4번에 적는다): 맨머리 · 칼 없음(7322), 후보의 축 결투장 / 돈주머니(7324), 표정 "들뜸"(7325), 새 색 없음 · 이네스와의 겹침은 적기만(7326), `-Full`은 `.import`가 든 C2 트리에서 한 번(7330).
- 단계: 9장의 단계를 넘지 않는다.
