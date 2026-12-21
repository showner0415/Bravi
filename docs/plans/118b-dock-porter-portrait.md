# 계획 118b: 의뢰인 그림 하나 — 부두 짐꾼(10장 곁 `draft_oddone`)

- 버전: v1 (2026-12-21)
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리(2막 로드맵 097)의 곁 계획. 뼈대 118(결정 3070)이 남긴 그림 한 장(BACKLOG 118-1). 단계를 넘지 않는다. 결정은 모두 **메인이 대신 고름 · 임시**이고, 사용자에게는 멈춤 조건과 판 118b(막지 않음)에서만 묻는다.
- 사용자가 고름(2026-12-21): 119b 물음 ① (나) — "부두 짐꾼은 곁 계획 118b로". 그 뒤 "곁 계획 118b로".
- 번호: 결정 **8338~8353**(계획) · 실행 덧줄은 **8354부터**(119b가 8337까지 — DECISIONS 6359행 "다음 빈 결정 8338"). DECISIONS에 낱숫자 8354 · 8357 · 8368이 해시 · 수 안에 있으니 작업 0 ②는 줄머리 꼴(`^- 83(3[89]|[4-6]\d)[a-z]?\. `)로 Grep한다. **새 테스트 ID 없음**(T77 · T167 ③ · T472 ③ · T866의 표와 의뢰인 찍기 수만).
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `art-118b`(`art-119b` 1bcdd28에서 냄). 모든 경로는 이 나무 기준. 차례표 이름 `art118b`. 작업 폴더 `%TEMP%\bravi-118b\`.
- 전제: 1bcdd28 트리의 check가 OK(119b V3 `-Full` OK k1-e675beb는 C2 트리, C3은 문서만 — 작업 0 ⑦의 `-DryRun`이 바탕을 보인다). OK가 아니면 시작하지 않는다.
- 시작 수: 의뢰인 그림 마흔둘, `NO_PORTRAIT` 하나(`draft_oddone`), `BLINK_BOXES` 29, 의뢰인 찍기 36. **끝 수**: 그림 마흔셋, `NO_PORTRAIT` 0(`[]`), 깜빡임 30(붙이면), 찍기 37.

## 근거

- **판과 사람**(결정 3070, DECISIONS 6286행 · BACKLOG 118-1 1446행): 10장 곁 `data/commissions/story/draft_oddone.tres` — `client_name = "부두 짐꾼"`(이름 없는 직함, `tests/story_tables.gd`의 `UNNAMED`, 인물 노트 · 꾸러미 없음), 상대 18 빈첸차 4단, 받아 주기 여섯(먼저 댄 칼 35), 뒷골목, 늘 해냄 걷기 194일차(10장 첫날 192 + 2). 1행 `load_steps=7`, 마지막 ext_resource 7행 `5_stage`, sub 하나, `stage =` 24행.
- **사연에서 읽는 꼴**(이 사람의 유일한 출처): "부두에서 짐 지는 사람이오." · "짐삯을 떼먹은 큰 배 쪽" · "먼저 칼을 대면 부두에선 겁쟁이 칼이라 하오" · 거절 "짐삯은 내 등으로 지고 말지." · 흥정 "짐 한 짝 값을 더 얹으리다." / "짐꾼 삯이 그뿐이오." — 하오체, 등으로 짐을 지는 몸, 셈은 짐 한 짝, 덤덤하고 체념 섞인 우스개.
- **틀은 119b**(`docs/plans/119b-domenico-ricciarda-portraits.md` v1.1 · 보고서 3 · 5번): 이미 정한 것은 다시 설계하지 않고 번호로 가리킨다 — 좁힌 색 규칙 **8312**(견줌 줄끼리만 굳음, ⓐ~ⓔ의 정의) · 같은 날 무리 판은 INFO **8333** · 판정의 차례(블라인드 → 뜻을 알려 준 물음 → 수의 자)와 공통의 자 **8322** · 눈 높이 **8320** · 깜빡임의 길 **8325** · 걸리면의 사다리 **8327** · 장 수와 알림 **8315** · 상한 없음 **8306** · 근소한 자를 메인이 넘기지 않음(8334 · 8335의 꼴) · 생성 모델 **8336**(`gpt-6.3-astra` · 추론 `high`).
- **119b가 남긴 것**(BACKLOG 1521~1527): 119b-5 ① 자의 가장자리 화소(콧수염 표지 · 얼굴 상자 안 소품 1px) ② `face-props`가 갈색 눈썹을 나무 부류로 잡음 ③ `m\m119.ps1` 원본의 `colour-spec`이 이름표 값을 썼다 — **이 계획의 사본은 잰 색을 쓰는지 먼저 본다**. 119b-6 도구는 저장소 밖 `%TEMP%\bravi-119b\`(지금 있음 — `color35.ps1` · `window-scan.ps1` · `rowlib.ps1` · `m\m119.ps1` · `m\m119g*.ps1` · `gen.ps1` · `run-codex-119b.ps1` · `recolor-111b.ps1` · `boards-g3.ps1` · `hands-g3.ps1` · `eye.ps1` · `w2.ps1` · `w3.ps1` · `m\boards-s0-119b.ps1` · `sketch\render.ps1`). 119b-n ⑤: `tests/chapter_tests.gd` 1775행 `sc.client_portrait == null`은 118b가 그림 이름 단언으로.
- **앞 곁 계획에서 배운 것**(계획에 못 박음): ① 블라인드에 뜻을 안 알려 준다 — 119b S0에서 가로로 든 긴 물건이 "총 · 석궁", 얼굴 감싼 머릿것이 "수녀"로 읽혔다. ② 허리의 것은 카운터 윗선 아래로 묻힌다(116b 카탈도) — 소품과 든 손은 어깨 · 가슴 · 팔꿈치 높이. ③ 손가락 수 · 주먹 꼴 · 팔과 몸통의 이음은 늘 눈 판정(8306). ④ 굽은 몸은 생성이 편다(13.8) — 표지로 두지 않는다. ⑤ 자는 생성 전에 좋은 쪽 · 나쁜 쪽 사본으로 시험(판 K).
- **데이터에서 읽은 사실**: 이 판의 그림을 단언하는 테스트는 `chapter_tests.gd` 1775행(T472 ③ "곁 의뢰에 그림이 있다") 하나. `tests/ui_shots.gd`는 10장 열쇠(`draft_nino`, 3067행)만 부르고 `draft_oddone` 0 — UI 장은 SAME이 기대(작업 0 ①이 다시 Grep). 194일차는 날 파일이 없고(`data/days/` 190 · 191 · 196~ 뿐) 이야기의 `from_day = 194`도 0 — 늘 해냄 골든 194일차의 다른 두 판 `draper_gown`(포목상 에밀리오) · `first_blood_usurer_s2`(대금업자 비토리오)는 무리 판(`variants/`, 이야기 없음).
- **이름이 겹치는 것**: 품팔이 토마소의 판 `porter_price` · `porter_stage`(`data/tales/` · `variants/`)가 이미 `porter`를 쓴다 — 그림 파일 이름은 `porter.png`가 아니라 **`dock_porter.png`**(Grep `dock_porter` · `--dp-` 0).

## 목표와 범위

**확인할 결과**:

1. 194일차 10장 곁에 색 도형으로 서던 「부두 짐꾼」이 제 그림으로 서고, `NO_PORTRAIT`가 빈다(그림 마흔셋).
2. 블라인드(뜻을 안 알려 준 새 sonnet)가 카운터 합성 한 장에서 **"짐을 나르는 일꾼"을 첫째 후보로**, 든 것을 **자루 · 짐**으로 읽는다 — 군인 · 용병 · 산적 · 도둑으로, 든 것을 무기로 읽지 않는다.
3. 같은 품팔이 토마소, 같은 부두의 일꾼 카탈도, 같은 판의 빈첸차와 실루엣 · 머리 · 소품 · 색으로 한눈에 갈린다(견줌 줄 — 8341).
4. 손이 손가락 수 · 주먹 꼴 · 팔과 몸통의 이음에서 눈 판정을 넘는다.
5. 감은 눈 장이 붙어 깜빡인다(눈 점이 작아 걸리면 없음 — 8349).
6. 판정 · 채점 · 일정 · 사연 글 · `scripts/` 0줄. check.ps1 OK, 마지막 트리의 `-Full` OK, 의뢰인 찍기 36 → 37.

**범위 밖**: 사연 · 한마디 · 의뢰의 다른 칸, 인물 노트(`docs/story/characters.md` — 이름 없는 사람이라 노트를 만들지 않는다, 3070), `tests/story_tables.gd`의 `UNNAMED`, 이미 받은 그림의 다시 재기, 저장소 도구(`docs/style/tools/`) 고침(106b-8), 색 규칙의 문장(8312 그대로), `CLAUDE.md` · 로드맵 097의 끝 표시(뼈대가 합칠 때), 빈첸차의 의뢰인 그림(BACKLOG 114b-10).

## 의뢰 → 그림 표(결정 8338)

| 의뢰 파일 | 그림 파일 | 생성 |
|---|---|---|
| `story/draft_oddone.tres` | `dock_porter.png`(새) | 1장부터 |

## 견줌 줄(결정 8341 — 8312의 ⓐ~ⓔ)

| ⓐ 같은 판의 상대 | ⓑ 같은 연계 | ⓒ 짝 · 피할 이웃(꾸러미가 없어 이 계획이 정함) | ⓓ 같은 날의 고정 판 | ⓔ |
|---|---|---|---|---|
| 빈첸차(18 — `vincenza-front.png`의 대표 면 + 큰 면) | 없음(한 판뿐) — 대신 **같은 장의 열쇠 의뢰인 니노**(`draft_nino` 192일차, `nino.png`)를 이 자리에 넣는다 | 짝(실루엣이 꼭 갈림): **토마소**(`tomaso.png` — 같은 품팔이) · **카탈도**(`cataldo.png` — 같은 부두 · 넓은 어깨 굵은 팔 일꾼, ㉥ 나루). 피할 이웃: **비토리오**(`vittorio.png` — `usurer_wharf`에서 부두 짐꾼의 빚을 받으러 빈첸차와 맞섬) · **우고**(`ugo-front.png` — 사연 둘째 문단의 순례길 용병, 가죽 밤색) | 없음(194일차 날 파일 · `from_day = 194` 0 — 작업 0 ⑤가 다시 Grep). 늘 해냄 194일차의 무리 판 에밀리오 · 비토리오는 INFO(8333) | 없음 |

- 견줌은 새 사람 → 줄 한 방향(8312). 견줌 줄 밖의 가장 가까운 셋은 판에 INFO로 적는다(어림: 리차르다 `#62628F` 240° · Y 0.397 — 색조 17° · Y 0.07, 옛 규칙이면 걸렸을 값).
- 니노를 ⓑ에 넣는 까닭(메인이 대신 고름): 10장의 두 판이 이틀 사이에 서고 같은 장 소식 · 증인 줄에 함께 나온다. 되돌리기 쉽다(한 줄을 지우면 INFO).

## 인물의 꼴(결정 8339 · 8340)

한 장 길(후보 a · b 없음). 시안은 스케치가 정하고, 판 S0의 블라인드가 굳힌다.

| 칸 | 기본(메인이 대신 고름) | 견줌 줄과 가르는 것 |
|---|---|---|
| 나이 · 몸 | 서른여덟 안팎의 **키 크고 큰 남자** — 아주 넓고 두꺼운 어깨, 굵은 목, 넓고 수수한 얼굴, 굵은 팔뚝과 큰 손(키 큰 쪽 — 머리 꼭대기 y INFO, 목표 ≤ 40) | 토마소(작고 마른 젊은이) 대 크고 두꺼움. 카탈도(40대 · 넓은 어깨)와 몸이 닮을 수 있다 — 머리 · 옷 · 소품으로 가른다(아래) |
| 머리 | **두피에 붙게 짧게 깎은 아주 짙은 머리**, 수염 없이 민 턱 · 뺨(모자 · 쓰개 · 머리띠 없음) | 카탈도(짧은 곱슬머리 · 다듬은 수염) · 토마소(헝클어진 머리) · 도메니코(잿빛 머리 · 콧수염) · 람베르토(대머리 · 흰 수염) · 빈첸차(머릿수건) · 우고(흰 머리 · 수염)와 다 갈림 |
| 옷 | **바랜 청회색 삼베 웃옷**(대표 면 — 둥근 목, 헐렁한 긴 소매를 팔뚝 가운데까지 걷음). 앞치마 · 조끼 · 띠 없음 | 카탈도(청록 짧은 웃옷 · 맨팔) · 빈첸차(녹주황 돛천 앞치마 · 가죽 조끼) · 토마소(기운 셔츠 · 새끼 띠) · 니노(이끼빛 저고리) · 비토리오(포도주빛 옷 · 털깃) · 우고(가죽 밤색 조끼) |
| 소품 ① **기본** | **어깨에 멘 짐 자루**: 보는 쪽 왼어깨에 두툼하게 접은 짙은 잿빛 가죽 **어깨 받침**(짐 받침)이 얹히고, 그 위에 주둥이를 묶은 삼베 자루 하나가 어깨를 가로질러 머리 옆 · 조금 뒤에 눕는다(자루 꼭대기는 머리 꼭대기보다 낮게, 머리 폭의 1.3배쯤). 묶은 주둥이가 어깨 앞으로 늘어지고 **보는 쪽 왼손이 윗가슴 높이에서 그 주둥이를 쥔다**(팔꿈치는 아래로 굽고 팔뚝이 위로). 보는 쪽 오른팔은 옆구리에 느슨히 늘어져 손은 그림 아래(109b2 람베르토의 꼴) | 한눈에 "짐을 지는 사람"(사연 "짐 지는 사람" · "내 등으로 지고"). 긴 물건 · 쇠가 없어 무기로 읽힐 거리가 적다. 카탈도의 삿대(세운 긴 장대) · 삯 주머니(허리의 작은 주머니), 토마소의 두 손에 쥔 모자와 꼴이 다르다 |
| 소품 ② 대안(판 S0에서 ①이 두 번 걸리면 사용자에게) | **손갈고리와 어깨 받침**: 가로 나무 손잡이에 짧게 굽은 쇠 갈고리(부두 하역꾼의 손갈고리)를 보는 쪽 왼손이 가슴 높이에서 쥐고, 어깨에 접은 가죽 받침 | 부두 일꾼의 표지는 세지만 **무기(갈고리 칼 · 해적)로 읽힐 위험**이 크고 쇠 덩이가 "칼 없음" 자에 걸린다 — 기본에서 뺀다 |
| 표정 | **무던함**(새 줄 — 8343) | 아래 |

- **버린 길**: 멜대 · 장대(카탈도의 삿대와 겹치고, 가로로 든 긴 물건은 119b S0에서 "총"), 밧줄 타래 · 팔뚝에 감은 밧줄(빈첸차 `--vc-rope`의 표지 — 같은 판 상대), 등짐 지게(정면에서 등 뒤가 안 보임), 허리의 짐 끈 · 허리에 찬 갈고리(카운터 윗선 아래), 이마 띠 · 머릿수건(해적 · 빈첸차의 머릿수건), 나무 궤짝(몸을 가리고 나무 소품 부류와 겹침), 두 손으로 가슴 앞에 안은 자루(농부 · 방앗간으로 읽힘 — 짐꾼은 어깨에 멘다).
- 얼굴이 가려지지 않는다(G8): 자루 · 주둥이 · 쥔 손은 얼굴 상자(눈썹 윗줄 아래 — 111b 8125) 밖. 자루는 어깨선 위 · 머리 옆에 있어 얼굴 상자의 가로 범위 밖이다.
- 그리지 않는다: 칼 · 칼날 · 칼자루 · 갈고리 · 쇠붙이 · 피 · 상처 · 흉터 · 붕대 · 글자 · 문장 · 배지 · 보석 · 장갑 · 모자 · 쓰개 · 수염 · 앞치마 · 조끼 · 밧줄. 붉은 덩이 0(색조 345~15° · S ≥ 55%).
- 허리의 것: 없음. 든 것과 든 손은 팔꿈치 높이 위(카운터 윗선 자 — 8322).

## 설계 결정

모두 **메인이 대신 고름 · 임시**. 실행 중에 정한 값은 덧줄(`8342a` 꼴)이나 8354부터의 실행 줄로 DECISIONS에 적는다.

8338. **범위 — 새 그림 하나 · 의뢰 하나**: 위 "의뢰 → 그림 표". 파일 이름 `dock_porter.png`(토마소의 `porter_*` 판과 헷갈리지 않게 — 근거). `RENAMED` 고침 0(이름 하나 · 그림 하나). 되돌리기 쉽다 — 그림 · `.import` · 원본 · 감은 눈 장 · 덮개 · MANIFEST · `basis/README.md` 줄, 의뢰의 세 줄, `PORTRAITS` 줄을 `NO_PORTRAIT`로, `NEW_THREE` · `BLINK_BOXES` · 찍기 한 줄씩, `chapter_tests.gd` 1775행을 되돌린다.

8339. **꼴 — 위 표**: 키 크고 큰 남자 · 짧게 깎은 짙은 머리 · 민 턱 · 바랜 청회색 삼베 웃옷(걷은 긴 소매). 카탈도와 몸이 닮는 것을 받아들이고 머리(맨 턱 · 깎은 머리 대 곱슬머리 · 수염) · 옷(긴 소매 대 맨팔) · 소품 · 색으로 가른다 — 짐꾼은 몸이 곧 표지라 작게 그리면 토마소와 같은 품팔이로 섞인다.

8340. **소품 — ① 어깨에 멘 짐 자루(기본)**: 위 표. 메인이 ①로 시작하고, 판 S0의 블라인드가 **두 번** 걸리면(첫째 후보가 짐 나르는 일이 아님 · 든 것이 무기 · 도둑의 보따리) 멈춤 조건 ⑧로 사용자에게 소품을 묻는다(①을 고쳐 한 번 더 / ② 손갈고리 / 다른 것). 한 번 걸리면 0장 고침(S0 고침): 자루를 더 둥글고 불룩하게 · 묶은 주둥이를 크게 · 어깨 받침을 두껍게, 농부로 읽히면 자루를 어깨 더 위로 · 받침을 보이게, 도둑으로 읽히면 표정의 반쪽 웃음을 줄인다(8343).

8341. **견줌 줄 — 위 절의 표**: ⓐ 빈첸차 · ⓑ 니노(같은 장 — 메인이 고름) · ⓒ 토마소 · 카탈도 · 비토리오 · 우고 · ⓓ 없음(무리 판 INFO — 8333) · ⓔ 없음. 견줄 그림: 의뢰인 그림이 있으면 그것(`tomaso.png` · `cataldo.png` · `vittorio.png` · `nino.png`), 없으면 결투 전신(`vincenza-front.png` · `ugo-front.png`).

8342. **색**(규칙 8312 — 견줌 줄만 굳음. 시안의 여유는 팔레트 값의 어림이고 작업 0 ⑤가 잰 값으로 다시 셈한다 — 085b 2449a):
- **대표 면(웃옷)** 시안 **바랜 청회색** `#6E7891`(223° · S 24 · Y 0.469), 그림자 `#5C6579`. 여유(어림): 빈첸차 `--vc-slate` 215° · Y 0.35 — 8° · **Y 0.12**(Y로 갈림), 우고 `--ug-cloak` 206° · Y 0.61 — 17° · **Y 0.15**, 카탈도 `--cd-tunic` 173° — 50°, 니노 `--ni-coat` 124° — 99°, 빈첸차 앞치마 20° · 조끼 · 생베 48° · 밧줄 39°, 토마소 조끼 `7F5835` 28° · 셔츠 40°, 비토리오 옷 0° · 털깃 35°, 우고 조끼 28° — 모두 150° 이상. 창(어림): 색조 218~245° × Y 0.43~0.53(색조 226° 아래는 우고 망토, 235° 아래는 빈첸차 머릿수건과 Y로 갈려야 함). 생성이 창 밖으로 옮기면 칠 옮김(8351 ②).
- **대안**(멈춤 조건 ⑦ · 판 118b): 바랜 올리브 `#7E7F5E`(62° · S 26 · Y 0.488) — 생베 14° · Y 0.20, 밧줄 23°, 니노 62°, 토마소 셔츠 22°. INFO 도메니코 앞치마 7° · 0.06.
- **자루**(소품) 시안 생삼베 `#A39A86`(41° · S 18 · Y 0.606), 그림자 `#8A826F` — **점유 10% 아래가 목표**(어깨 위 자루). 10%를 넘으면 규칙에 든다: 빈첸차 밧줄 `--vc-rope` 39° · 0.56(2° · 0.05 — 걸림) · 생베 48° · 0.69(7° · 0.08 경계) → 자루만 칠 옮김, 창은 작업 0 ⑤가 함께 고른다(119b 셔츠 8318의 꼴).
- **작은 면(규칙 밖)**: 어깨 받침 짙은 잿빛 가죽 `#5F574C` / `#4F483F`(빈첸차 조끼 `#5E4636`보다 잿빛), 머리털 `#3A3430` / `#2E2926`, 살 `EBC49F` / `C98E66`.
- 새 색은 명세 팔레트 표에 먼저(`--dp-smock` / `-sh` · `--dp-sack` / `-sh` · `--dp-pad` / `-sh` · `--dp-hair` — 254행 `--dm-hair` 뒤, 접두 `--dp-` Grep 0), 바이블 8절 팔레트(428행 `--dm-hair` 뒤)에 옮긴다(결정 195).

8343. **표정 새 줄 「무던함」**: 눈썹 — 굵고 짧은 수평 곧은 막대 둘이 눈에서 조금 떨어져(안쪽 · 바깥 끝 높이 같음, 미간은 막대 길이쯤으로 넓다) / 눈 — **가로로 조금 납작한 둥근 점 둘**(높이가 폭의 0.7쯤 — 볕에 가늘게 뜬 눈, 정면, 눈 높이는 코 중간보다 위) / 입 — 두 눈 사이 폭의 다문 곧은 선, **보는 쪽 왼쪽 끝만 조금 올라감**(덤덤한 반쪽 웃음).
- 표의 모든 줄(바이블 4절 50 + 명세만의 줄 — 작업 0 ⑥이 센다)과 눈썹 · 눈 · 입 가운데 둘 이상 다르다(067 1710). 눈(납작한 점)은 어느 줄과도 다르고, 입(넓은 선 + 한쪽 끝 오름)은 자신 있는 미소(짧은 선) · 응시(다문 곧은 선, 한쪽 끝 아주 조금)와 폭이 다르다 — 작업 0 ⑥이 줄마다 다른 칸 수를 표로 내고, 한 칸만 갈리는 줄이 있으면 0장으로 시안을 고친다(덧줄 8343a).
- 이름 "무던함"은 바이블 · 명세 어느 표에도 없다(Grep 0 — "우직"은 멧돼지의 표정 낱말이라 쓰지 않는다).
- 걸림 읽힘: 납작한 눈이 졸림 · 술 취함 · 의심으로, 반쪽 웃음이 능청 · 비웃음 · 도둑으로 읽히면 — S0이면 0장으로 눈을 덜 납작하게(0.8) · 입꼬리를 덜 올림, 생성 뒤면 `Change:`. 눈썹 들림 ≤ 0.03 Fh는 굳은 확인(8322 그대로).
- 명세 표정 표에 먼저, 바이블 4절 표(167행 옹고집 뒤)와 설명 한 줄(188행 뒤)에 옮긴다.

8344. **프롬프트**: 파일 `docs/style/prompts/118b-dock_porter.txt`, 본보기 **`119b-domenico.txt`**(남자 의뢰인 · 한 손 소품 · 첫 장 통과, 25줄). 바꾸는 줄은 119b 8321의 여덟(5 · 9 · 10 · 14 · 15 · 17 · 19 · 22행), 나머지는 글자까지 같다(diff — 작업 3이 다시 셈). `He` / `His`. 영어 · ASCII · 큰따옴표 없음, F11의 세 구절, 게임 · 작가 · 다른 작품 이름 없음. `Subject:`에 사연(결투 · 빚 · 판 · 큰 배)을 쓰지 않는다(034). 이름이 없으니 `Subject:`는 `A dock porter of about thirty-eight …`로 시작한다.
- 굵은 구절(시안 — 작업 3이 다듬고 아래 "없어야 할 말"로 다시 Grep):
  - `Subject:` `A dock porter of about thirty-eight in a Renaissance-era Italian harbour town, a tall, big man with very broad, heavy shoulders, a thick neck and a broad, plain face, seen from the front. His forearms and hands are broad and strong. His very dark hair is cropped short, close to the scalp, and his chin and cheeks are clean-shaven; nothing covers his head. He wears the plain working clothes of a harbour porter of this town and time: a loose, faded blue-grey hemp smock with a round neck and long sleeves rolled up to the middle of his forearms. A thick folded pad of dark grey leather lies on his shoulder on the viewer's left, and on it rests one plump hemp sack, its neck tied shut, lying across the top of that shoulder beside his head and a little behind it, lower than the top of his head. The tied neck of the sack hangs forward over the front of his shoulder, and his hand on the viewer's left holds it there at the height of his upper chest, the elbow bent down. His other arm, on the viewer's right, hangs relaxed at his side, its hand below the bottom of the picture. The whole sack stays inside the picture with a margin and clear of his face.`
  - 손의 자리(9행) — 119b-domenico의 손 · 팔 문장 꼴 그대로(손가락 넷과 엄지 · 자연스러운 쥔 주먹 · 어깨에서 나와 끊기지 않는 팔)에 이 꼴: 쥔 손은 주둥이를 감싸 쥔 주먹(네 마디가 한 줄 · 엄지가 앞으로 감음), 굽은 팔은 어깨 → 팔꿈치(아래) → 팔뚝(위로) → 손, 늘어뜨린 팔은 어깨에서 곧게 내려와 몸에서 조금 떨어짐. `Both hands and everything they hold are at the height of the elbows or higher` 대신 `The hand that holds the sack and the whole sack are at the height of the chest or higher.`
  - 표정(14행): `His eyebrows are two thick, short, straight level bars set a little above his eyes, both ends at the same height, with a wide gap between them. His eyes are small solid dots, a little flattened sideways as if narrowed against the sun, looking straight at the viewer, set level with the middle of his nose. His mouth is a closed straight line as wide as the space between his eyes, with only its end on the viewer's left turned up a little. His character shows in the expression: easygoing and patient, used to heavy loads, with a dry little half smile, not sly, not sleepy, not drunk and not angry.`
  - 디테일(15행): 자루의 묶은 주둥이 · 자루의 몇 줄 접힌 주름 · 어깨 받침의 접힌 가장자리 · 걷은 소매 · 손가락 선. 천 결 · 기운 자국 · 얼룩 없음.
  - 칠(17행) · 색 첫째 줄(22행): 8342의 값 — `faded blue-grey 6E7891 with shadow 5C6579 for the smock`, `hemp A39A86 with shadow 8A826F for the sack`, `dark grey leather 5F574C with shadow 4F483F for the shoulder pad`, `very dark grey 3A3430 with shadow 2E2926 for the hair`, 살 그대로.
- **없어야 할 말**(바꾼 줄에서 — 막는 구절 `No …` · `nothing …` · `no <말>` · `not <말>` · Do not add 목록 · 칠 줄의 hex는 세지 않는다, 낱말 앞머리로): 119b 8321의 공통 목록(명세 2494행 — 116b 공통 · 083b 목록 · `weapon` … `tan`) 그대로, 그리고 `sword` · `scabbard` · `hook` · `pole` · `oar` · `rope` · `cord` · `coil` · `barrel` · `crate` · `bundle` · `loot` · `bag` · `purse` · `pouch` · `grain` · `flour` · `miller` · `farmer` · `sailor` · `pirate` · `bandana` · `scarf` · `kerchief` · `headband` · `beard`(`no beard`만 — 쓰지 않으면 0) · `moustache` · `stubble` · `apron` · `vest` · `belt` · `orange` · `rust` · `teal` · `navy` · `brown` · `thief` · `drunk`(`not drunk` 막는 구절만) · `smirk` · `grin`. (`sack` · `hemp` · `porter` · `harbour` · `pad` · `leather` · `smock` · `blue-grey` · `cropped` · `clean-shaven` · `tied`는 그의 꼴이라 쓴다.)
- 일곱째 Do not add(19행, 시안): 본보기의 머리(`hatching` … `foreign costume,`)는 그대로, 뒤를 `a sword, a knife, a dagger, any weapon, a hook, a pole, an oar, a rope, a barrel, a crate, a hat, a cap, a scarf, a headband, a beard, a moustache, gloves, armor, an apron, a vest, a belt, a badge, an emblem, jewelry, lettering, a wax seal, a flame, blood, letters, numbers or writing anywhere.`로.
- 명세 끝(2503행 뒤)에 "# 계획 118b의 줄" 절(견줌 줄 · 바꾸는 줄 · 새 색 · 표정 한 줄 · 판정 줄의 수 — 119b 절의 꼴). 바이블 13.3 표의 "의뢰인" 줄 그대로.

8345. **자와 판정의 차례** — 8322 그대로(블라인드 → 뜻을 알려 준 물음(손가락 수 · 주먹 꼴 · 팔과 몸통의 이음은 늘) → 수의 자, ①②가 걸리면 ③을 돌리지 않고 다시 그리기). 이 사람만의 것:
- **블라인드의 굳은 줄**: 좋음 — 직업 첫째 후보가 짐 나르는 일(짐꾼 · 하역꾼 · 부두 일꾼 · 인부 · 품팔이 · 짐 나르는 일꾼), 든 것 첫째 후보가 자루 · 짐 · 포대. **걸림** — 직업 첫째가 군인 · 용병 · 산적 · 해적 · 도둑 · 깡패이거나 짐 나르는 일이 아님(농부 · 방앗간 · 상인 · 대장장이 · 수도자 — 둘째 후보에만 있으면 INFO), 든 것 첫째 후보가 무기 · 훔친 보따리. 블라인드에게 "든 것마다 첫째 · 둘째 후보"를 적게 한다(109b2-1).
- **뜻을 알려 준 물음의 굳은 줄**: 8322의 늘 하는 셋 + 꼴 표의 옷 · 머리 · 소품이 맞음, 수염 · 모자 · 쇠 · 밧줄 · 앞치마 없음, 자루가 실제로 어깨에 실린 꼴(떠 있지 않음 — 8145), 표정이 "덤덤 · 참을성"으로 읽히고 졸림 · 술 취함 · 능청 · 비웃음이 아님(8343), **카탈도 · 토마소와 나란히 같은 사람 · 같은 옷으로 보이지 않음**, 빈첸차와 나란히 같은 집안 옷으로 보이지 않음.
- **공통의 수의 자**(8322 그대로): 틀(T167 ③), Fh 153.4~207.6, 얼굴 상자 안 소품 0(G8), d2 20화소 이상 덩이 0, 바탕 불투명 0, 눈 높이(8320), 눈썹 들림 ≤ 0.03 Fh, 붉은 · 신호 구역 덩이 0, 카운터 윗선 자(쥔 손 · 자루 덩이마다 가운데 y ≤ 590 · 덩이 화소의 70% 이상이 y < 630 — 스케치 ≤ 560), 대표 면 잰 색이 시안 ± (색조 4° · Y 0.03)(밖이면 칠 옮김), 견줌 줄 규칙(`color35 -Row`, 칠 옮김 뒤 **잰 색**으로 — 119b-5 ③).
- **표지**(가장 가까운 부류가 이긴다 — 106b-6. 자루 · 어깨 받침 · 살빛 · 머리털과 겹치는 부류는 그 확인에서 빼고 덧줄 — 085b 2452a. 어깨 받침 `#5F574C`는 빈첸차 조끼 `#5E4636`와 채널 차가 작아 판 K에서 먼저 본다): ① 카탈도(`--cd-tunic`) · 빈첸차(`--vc-apron` · `--vc-slate` · `--vc-vest`) · 토마소 조끼(`7F5835`) 부류 덩이 0. ② **수염 없음**: 코 아래 · 입 둘레 · 턱 아래 머리털 부류 0(카탈도 가름). ③ **짧은 머리 · 맨머리**: 머리털 부류 덩이가 머리 윗선 위로 ≤ 0.12 Fh, 머리 위 머리털 밖 부류 덩이 0(모자 · 쓰개 없음). ④ **자루**: 자루 부류 덩이 1 · 얼굴 상자와 겹침 0 · 자루 맨 윗행 ≥ 머리 꼭대기 행(머리보다 솟지 않음) · 자루 가운데 y ≤ 어깨선 + 0.3 Fh(어깨에 실림) · 틀 여유 ≥ 16px · 폭 INFO(어림 ≥ 0.9 Fw) · 점유 INFO(≥ 10%면 견줌 줄 규칙에 든다 — 8342). ⑤ **쇠 · 칼 없음**: 금속 회색 부류(`--c-steel` `#CFC8BA` ± 24) 덩이 0. ⑥ **긴 소매**: 보이는 팔의 살 덩이는 팔뚝 아래쪽 · 손만(어깨 아래 살 덩이 0) — INFO. ⑦ 키: 머리 꼭대기 y INFO(목표 ≤ 40 — 큰 쪽). ⑧ 납작한 눈: 눈 점 덩이 높이 ÷ 폭 0.55~0.85(INFO — 깜빡임 8349의 지름과 함께).
- **판 K — 자 시험**(작업 2, 0장 — 119b 8322 판 K의 꼴): ① **좋은 쪽** — 받은 그림 `domenico.png` · `cataldo.png` · `lamberto.png`에 공통의 자(색 두 줄을 뺀 것 — 시안은 이 사람에게만 있다)가 PASS, 견본 스케치에 공통(스케치 값) + 표지 전부 PASS. ② **나쁜 쪽**(스케치를 0장으로 고친 사본, 작업 폴더에만) — (가) 턱수염을 그린 장 → ② FAIL, (나) 웃옷을 `--cd-tunic`으로 칠한 장 → ① · 견줌 줄 FAIL, (다) 쥔 손과 자루 주둥이를 y 620으로 내린 장 → 카운터 윗선 FAIL, (라) 쥔 손에 쇠 갈고리를 그린 장 → ⑤ FAIL. 좋은 쪽이 걸리거나 나쁜 쪽이 통과하면 자가 틀렸다 — 고치고(덧줄 8354~) 다시, 고칠 수 없는 자는 눈 확인 줄로(멈춤 조건 ④).
- **도구**: `%TEMP%\bravi-119b\`의 사본(근거 줄의 목록)을 `%TEMP%\bravi-118b\`로 복사해 이름 · 경로 · 사람 · 표지만 바꿔 쓴다. 복사한 뒤 박힌 `bravi-119b` · `bravi-116b` · `bravi-109b2` 경로 Grep 0, `gen.ps1`의 호출 폴더 이름은 `dock_porter-1-plan118b` 꼴, `colour-spec`이 **잰 색**을 쓰는지 확인(119b-5 ③ — 이름표 값이면 고친다), `face-props`의 나무 부류가 짙은 머리털 · 어깨 받침을 잡는지 판 K에서 본다(119b-5 ②). 사본이 지워졌으면 저장소 `docs/style/tools/clientmeasure.ps1` 위에 새로 쓰고 `task0.md`에 적는다. 손질은 `cutpocket.ps1`(닫힌 틈 — 굽은 팔과 몸통 사이 · 자루와 머리 사이) · `fitclient.ps1`(1024×1536 → 450×675).
- 그림 준비(지우기 · 손질 · 재기 · 칠 옮김 · 판 합성)와 눈 판정은 `sonnet` 하위 에이전트가 **판 하나마다 새로**, 재기 출력은 `%TEMP%\bravi-118b\measure-<판>.txt`로 돌려 판정 줄만 받는다. 지시문에 "문서는 Edit로만". **메인은 장을 Read하지 않는다** — 사용자에게 보일 장은 `start`로 HTML 판을 띄운다.

8346. **판 S0(생성 전) · 판 118b(넣은 뒤)**:
- **판 S0**(작업 2 뒤): 굳은 확인 · 블라인드 · 뜻을 알려 준 물음을 스케치가 넘으면 **메인이 대신 판정**하고(106b · 111b · 116b의 꼴) `%TEMP%\bravi-118b\board-S0.html`(스케치 · 카운터 합성 300×450 at (80, 120) · 견줌 줄의 짝 줄 · 큰 면 색조 × Y 점 그림 · 표정과 가장 가까운 줄 · 판 K 요약 · 사연 첫 문장)을 `start`로 띄우고 **기다리지 않는다**. 같은 자리에서 생성 알림(8347). 블라인드가 두 번 걸리면 멈춤 조건 ⑧, 견줌 줄로 창이 없으면 멈춤 조건 ⑦.
- **판 118b**(작업 5 · 7 뒤, 막지 않음 — 답이 없으면 이대로): `%TEMP%\bravi-118b\board-118b.html` — 카운터 합성 · 450 장 · 짝 줄(토마소 · 카탈도 · 빈첸차 나란히), 굳은 확인 요약(PASS 수 · 칠 옮김 · 쓴 장), 블라인드 한 줄, 손 셋의 판정, 잰 색 겹침, 감은 눈 나란히, 맨 아래 "그림 마흔셋 · `NO_PORTRAIT` 0" 한 줄. 물음(기본 모두 "이대로"): ① 짐꾼으로 읽히는가 ② 카탈도 · 토마소와 갈리는가 ③ 손 · 자루 ④ 색. 답에 따라: 색이면 0장 덧계획 118b2, 꼴 · 얼굴 · 손 · 소품이면 새 장(장 수는 사용자가 — 8306).

8347. **장 수 · 알림** — 8315 그대로(상한 · 몫 없음 8306). **첫 돌림 1장.** 메인이 호출마다 **그 앞에** 사용자에게 한 줄로 알린다("이번 1장 — 부두 짐꾼 n째, 이 계획에서 쓴 장 n, 모델 `gpt-6.3-astra` · 추론 `high`"), 첫 알림은 판 S0을 띄우는 자리에서. 호출마다 `%TEMP%\bravi-118b\gen-log.md`에 먼저 적는다. 막힌 호출(거름)은 장으로 세지 않고 같은 프롬프트로 `-Try 2` 한 번, 또 막히면 멈춤 조건 ③. 다시 그리기는 걸린 줄의 `Change:` 문장만 고친 온 프롬프트(`118b-dock_porter-2.txt` · `-3` …, 그 호출 **전에** 덧커밋 C1b · C1c …). **연속 세 장이 걸리면** 넷째를 돌리지 않고 멈춤 조건 ①. 생성이 도는 동안 저장소를 고치지 않는다(호출 전후 `git status` 깨끗 · `~/.codex/config.toml` 해시 같음). 호출은 사본 `gen.ps1`(`-Plan 118b -G dock_porter [-Try n] -TimeoutSec 540` — 안에서 `docs/style/tools/run-codex.ps1`을 `&`로, `-m gpt-6.3-astra -c model_reasoning_effort=high -s read-only`를 호출마다)을 **전경으로**.

8348. **데이터 · 테스트**(아래 "테스트" 절): `draft_oddone.tres` 세 줄 — 1행 `load_steps=7` → `8`(숫자와 `format` 사이 띄어쓰기 하나), 7행 `5_stage` 다음 새 8행 `[ext_resource type="Texture2D" path="res://assets/art/clients/dock_porter.png" id="6_portrait"]`, `stage = ExtResource("5_stage")` 줄(지금 24행 — 새 줄 뒤 25행) 바로 다음에 `client_portrait = ExtResource("6_portrait")`. 다른 칸 0줄. `tests/chapter_tests.gd` T472 ③ 한 줄(109b2 8309의 꼴). 판정 · 뇌 · 채점 · 일정 · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `scripts/` · `tests/story_tables.gd` · `tests/duel_stats.gd` · `tests/impact.psd1` · 골든 · 노트 0줄. 검토는 tech 하나 — 판정 · 조건 · 일정에 닿는 줄 0(`client_portrait`는 카운터 · 정산의 그림만 바꾼다 — T77).

8349. **깜빡임 — 넣는다**(G10의 길, 0장 — 8325 그대로): 꼴 7442 · 7443, 굵기 6에서 시작 · 선 색은 눈 점의 가장 어두운 화소(111b-7). **납작한 점 눈**이라 손질본의 눈 점 높이가 4px 아래면 W1을 돌리지 않고 없음(8325a의 꼴 — 덧줄). 굵은 눈썹이 눈에서 떨어져 있어 덮개 상자는 두 눈을 한 상자로 잡아도 되지만, W1이 눈썹 화소를 잡으면 두 눈 따로(116b 카탈도의 길). W2 덧물음: "감은 선이 납작한 눈과 같아 보여 깜빡임이 안 보이지 않는가 · 졸음으로 읽히지 않는가". 두 번 걸리면 깜빡임 없음(BACKLOG 118b-n). 파일 `docs/style/tools/blink-dock_porter.psd1`, `assets/art/clients/blink/dock_porter.png`(저장소 경로로 다시 돌린 장이 W2가 본 장과 sha256 같음), `BLINK_BOXES` 이름순 — `"dock_porter.png"`는 29행 `"concetta.png"` 뒤 · 30행 `"domenico.png"` 앞, `Rect2i(x0, y0, x1 − x0 + 1, y1 − y0 + 1)`(W1 allow 합).

8350. **확인 — Q01의 꼴**(아래 "확인" 절): 메인이 `$env:BRAVI_CHECK_FG_SEC='480'` 뒤 `tests\check.ps1 -Turn art118b -Budget 300`을 **전경으로**, `PARTIAL`이면 같은 명령을 다시. 새 PNG의 `.import`(그림 · 감은 눈)는 첫 check의 가져오기가 만들고, `.import`가 든 트리에서 `-Full`을 한 번 더. 의뢰인 찍기 V2(verifier — `RESULT:` 줄과 `portrait,` 줄 수만) + `counter-dock_porter.png`를 새 sonnet이 눈으로(INFO). 봇 · `-Long` · 녹화는 안 돌린다(그림 칸은 걷기 · 기록에 닿지 않는다).

8351. **걸리면** — 8327 그대로: ① 지우기 · `cutpocket.ps1` → ② 칠 옮김(대표 면 · 자루의 **잰 색만** 걸리고 꼴은 통과일 때 — `recolor-111b.ps1`의 사본 `recolor-118b.ps1`에 색 값만, 0장, 테두리 · 살 · 머리털 · 눈 · 눈썹 · 다른 소품은 건드리지 않음) → ③ 배율 손질(Fh만 — `fitclient.ps1` 위에 k′ ∈ [0.85, 1.25], 덧줄) → ④ 다시 그리기(걸린 줄의 `Change:` 한 문장 — 아래) → ⑤ 넘지 못하면 그림 없이(`NO_PORTRAIT`에 남김 · 찍기 그대로 · BACKLOG 118b-n).
- `Change:` 문장(그 문장도 8344의 없어야 할 말을 Grep): 무기 · 해적으로 읽힘 → `He holds only the tied neck of the soft hemp sack; there is nothing hard or metal in his hand.` · 농부로 읽힘 → `The sack rests high on his shoulder on a thick leather pad, the way harbour porters carry loads.` · 도둑 · 능청으로 읽힘 → `He looks plain, patient and honest; his mouth is almost straight, with only a very small lift at one end.` · 졸림 · 술 취함 → `His eyes are small round dots, only a little narrowed, and he looks wide awake.` · 수염이 생김 → `His chin, cheeks and upper lip are clean-shaven.` · 카탈도처럼 보임 → `His hair is cropped very short and he has no beard; his sleeves are long, rolled only to the middle of the forearms.` · 자루가 머리보다 솟음 · 틀 밖 → `The sack lies low across the top of his shoulder, lower than the top of his head, and stays inside the picture.` · 눈이 낮음 → 8320의 문장 · 손 셋 → `Each hand has one thumb and four fingers that wrap around what it holds, and each arm joins the shoulder naturally.` · 카운터 윗선 → `The hand that holds the sack and the whole sack are at the height of the chest or higher.` 견줌 줄의 그림은 넣는 그림으로 넣지 않는다(닮게 끌린다).

8352. **커밋의 차례**: C0p(계획 — 메인) → [판 S0 — 메인이 판정 · 띄움] → C1(견본 스케치 · 명세 · 바이블(팔레트 · 표정 · "계획 118b의 줄") · 프롬프트, 생성 0 · Godot 0) → [생성 — 호출 전후 `git status` 깨끗] → C1b · C1c …(다시 그리기 프롬프트 — 쓸 때만, 그 호출 전에) → C2(그림 · 감은 눈 장 · `.import` · 원본 · 덮개 · MANIFEST · `basis/README.md` · GENERATION · 의뢰 · 테스트 — V3 `-Full` OK 트리) → C3(문서). 넣기 · 깜빡임 · 데이터 · 테스트(작업 6~8)는 생성 · 손질이 끝난 뒤.

8353. **애셋 기록 · 문서**: `assets/MANIFEST.md` 의뢰인 절 112행(`clients/domenico`) 뒤 한 줄(파일 · 쓰는 의뢰 · 450×675 · `generated` · 원본 `docs/style/basis/client-dock_porter.png` · 프롬프트 · thread · 손질(칠 옮김 · k′) · sha256 · 굳은 확인의 PASS · 블라인드 한 줄 · 밉맵 끔 · 모델 `gpt-6.3-astra`), blink 줄은 121행(`blink/domenico`) 뒤(상태 `edited`). 원본을 `docs/style/basis/`에 올리고 `basis/README.md` 82행 뒤에 한 줄("메인이 대신 고름 — 118b"). `docs/style/GENERATION.md` 끝(1365행 "### 계획 119b" 절 뒤)에 "### 계획 118b"(쓴 장 · 호출 · 판 K · 재기 · 칠 옮김 · 견줌 줄 · 배운 것 — `gen-log.md`에서). 바이블 4절 "의뢰인" 문단(198행) 끝에 한 구절, 표정 표 · 설명 줄, 8절 팔레트, 쓸 만한 배운 것이 있으면 13.8에 한 줄. `docs/style/act2-faces.md`(C3, 덧붙임만): 16행 "차례" 끝에 ` · dock_porter`, 파일 끝(`## nino` 절 뒤)에 짧은 절 `## dock_porter`(이름 없음 · 구분 의뢰인 · 곁 계획 118b · 노트 없음 — 결정 3070, `UNNAMED` · 그림 명세 = 이 계획의 꼴 표 · 견줄 상대 · 피할 이웃 = 8341 · **쓰는 파일** `data/commissions/story/draft_oddone.tres` — **118b 끝**(결정 8338, 그림 `dock_porter.png`)). `docs/style/tools/README.md`는 안 고친다(106b-8).

## 판

작업 폴더 `%TEMP%\bravi-118b\`. 판의 장 · 재기는 sonnet 그림 준비 에이전트가(판 하나마다 새로, 출력은 파일, 판정 줄만), 메인은 판정 줄만 받는다.

| 판 | 무엇을 | 굳은 확인(수) | 눈 확인(새 sonnet) |
|---|---|---|---|
| **K** 자 시험(작업 2, 0장) | 좋은 쪽 — 받은 그림 셋 · 스케치, 나쁜 쪽 — 고친 스케치 넷(8345) | 좋은 쪽 전부 PASS · 나쁜 쪽 그 줄 FAIL | 없음 |
| **S0** 스케치(작업 2, 0장) | 스케치의 카운터 합성 · 견줌 줄의 짝 줄 · 색 점 그림 · 표정 | 공통의 자(스케치 값) + 표지 + 견줌 줄 규칙(8342 시안) + 표정 둘 이상 다름(8343) | 블라인드(8345) → 뜻을 알려 준 물음(손 셋은 스케치라 INFO) |
| **판 S0** 띄움(8346) | `board-S0.html` | — | 메인이 판정 · `start`, 기다리지 않음(블라인드 두 번 걸림이면 멈춤 ⑧) |
| **G** 생성 장(작업 5 — `G-dock_porter-1` 꼴) | 원본 · 지운 장 · 450 손질본 · 카운터 합성 · 짝 줄 | 블라인드 → 뜻 → 공통의 자 + 표지 + 견줌 줄, 0장 손질 뒤(8351) | 8345의 차례 그대로 |
| **판 118b** 띄움(8346) | `board-118b.html` | — | 메인이 `start`, 기다리지 않음 |
| **W1 · W2** 감은 눈(8349) | G10 계획 70~81행 그대로 | `-Verify` `outside_changed=0 · foreign_color=0 · allow_hits=other:0,protect:0` | ⓐ~ⓔ + 덧물음. 붙임 / 고침 / 뺌 |
| **S5** 찍기(V2) | 의뢰인 찍기 서른일곱(창) | `RESULT: OK (CLIENT SHOTS OK 37, …)`, `portrait,` 37줄이 (80, 120) 300×450 ± 2 | `counter-dock_porter` — INFO |

## 테스트(결정 8348 — 새 ID 없음)

줄 번호는 1bcdd28 트리의 것이다 — 구현자는 **이웃 줄 · 상수 이름**으로 자리를 찾는다.

| ID · 파일 | 고침 |
|---|---|
| T77 · `tests/counter_art_tests.gd` `PORTRAITS` | 76행(`"lastsheath_1.tres": "domenico.png", …`) 뒤 · 77행 `}` 앞에 한 줄(탭 하나): `"draft_oddone.tres": "dock_porter.png",  # 118b(8338)` |
| T77 · 같은 파일 78 · 84 · 88행 | 78행 끝 "(087b가 다시 비웠다)." → "(087b가 다시 비웠고 118b가 또 비웠다)." 84행 → `## 118이 한 판의 의뢰인 부두 짐꾼(draft_oddone)을 그림 없이 더했고 118b가 그림을 넣어 PORTRAITS로 옮겼다(결정 3070 · 8338).` 88행 → `const NO_PORTRAIT: Array[String] = []`(타입 그대로 — 109b2 때 이 꼴로 PASS, 줄 끝 주석 없음) |
| T167 ③ · 같은 파일 89 · 90행 | 89행 끝 "… 119b의 둘." → "… 119b의 둘, 118b의 하나(부두 짐꾼)." `NEW_THREE` 끝(`"domenico.png"` 뒤)에 `, "dock_porter.png"` |
| T167 ① · 87행 `RENAMED` · T176 · T198 ⑨ | 고침 0 — 폴더의 PNG를 다 보고(d2), `PORTRAITS + NO_PORTRAIT` 합(T77의 수 검사)은 그대로 |
| T472 ③ · `tests/chapter_tests.gd` 1775행 | `_expect(errs, sc.client_portrait == null, "[③] 곁 의뢰에 그림이 있다")` → `_expect(errs, sc.client_portrait != null and sc.client_portrait.resource_path.get_file() == "dock_porter.png", "[③] 곁 의뢰의 그림이 dock_porter.png가 아니다")`(1654행 람베르토 줄의 꼴 — 109b2 8309). 테스트 이름(40행)은 그대로 |
| T866 · `tests/ambient_motion_tests.gd` `BLINK_BOXES`(21~51행) | 붙였을 때만 29행 `"concetta.png"` 뒤에 `"dock_porter.png": Rect2i(…),`. 붙이지 않으면 고침 0 |
| 찍기 · `tests/client_shots.gd` | 46행(`counter-domenico`) 뒤 한 줄 `["counter-dock_porter", "res://data/commissions/story/draft_oddone.tres"],`. 3행 머리 주석 "의뢰인 서른넷" → "의뢰인 서른일곱", "… 109b2가 하나를 더했다" → "… 109b2가 하나를, 119b가 둘을, 118b가 하나를 더했다"(119b가 못 고친 주석을 함께 맞춤) |
| 찍기 · `tests/run_client_shots.ps1` | 27행 `$count = 37`. 6행 "(34 shots … plan 109b2 one)" → "(37 shots … plan 109b2 one, plan 119b two, plan 118b one)", 7행 "CLIENT SHOTS OK 34" → "37" · "thirty-four" → "thirty-seven", 8행 "thirty-four" → "thirty-seven"(ASCII · BOM 없음 — 119b가 못 고친 주석을 함께) |

## 작업 목록

차례대로 한다. 완료 확인은 메인의 diff · 파일 읽기, 재기 도구의 판정 줄, check.ps1의 요약이다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기**(고치지 않는다 — sonnet 하나, 기록 `%TEMP%\bravi-118b\task0.md`). ① 가지 `art-118b`, `git status` 깨끗, 머리 1bcdd28 또는 그 뒤의 C0p, `git log --oneline --first-parent -5`. `draft_oddone.tres`를 다시 Grep(`client_name` · `load_steps=7` · ext_resource id · sub 하나 · `stage =` 줄), `tests/ui_shots.gd` · 카운터 찍기 테스트에 `draft_oddone` 0. ② 이 나무와 공용 `stage6-content`(`git grep` — 읽기만)에서 결정 줄머리 `^- 83(3[89]\|[4-6]\d)[a-z]?\. `(8338~) · `dock_porter` · `--dp-` · `118b-` · `무던함`이 없는가. ③ `~/.codex/config.toml`의 해시, 의뢰인 마흔둘 · `basis/` 짝 전신(빈첸차 · 우고)의 SHA-256. ④ 도구 사본(8345) · 박힌 경로 Grep 0 · `colour-spec`이 잰 색을 쓰는지(119b-5 ③), `color35` · `window-scan`의 `-Row`, 감싸개는 넣는 그림의 해시 · `git-before.txt` · `git-after.txt`를 남기고 안에서 `run-codex.ps1`을 `&`로. ⑤ **견줌 줄과 색**: ⓓ를 다시 센다(`data/days/day_194.tres` 없음 · `data/tales/`의 `from_day = 194` 0 · `data/story/`의 194일차 판). 견줌 줄 여섯(빈첸차 · 우고 전신, 니노 · 토마소 · 카탈도 · 비토리오 의뢰인 그림)의 큰 면을 재어 표로(119b `table37` + 리차르다 · 도메니코가 있으면 그대로). 8342 시안(웃옷 · 그림자 · 자루 · 대안 올리브)의 견줌 줄 판정(굳음)과 견줌 줄 밖 가장 가까운 셋(INFO), `window-scan -Row`로 웃옷(색조 200~260° × Y 0.35~0.60)과 자루(색조 20~80° × Y 0.40~0.75)의 통과 창, 가장 얇은 여유. ⑥ 바이블 4절 표 · 명세에만 있는 표정 줄을 센다(어림 51), 무던함과 줄마다 다른 칸 수. ⑦ `check.ps1 -DryRun`("확인" 절) | `task0.md` | 일곱 답이 기록에 있다. ⑤가 시안을 옮기면 옮긴 값과 까닭(덧줄 8342a). 창이 없으면 멈춤 조건 ⑦. ⑥이 한 칸만 갈리는 줄을 내면 시안 고침(8343a) |
| 1 | **견본 스케치**(0장). `docs/style/samples/118b-client.html` — 스케치 하나(몸은 `116b-clients.html`의 카탈도 넓은 어깨 · 굵은 팔을 키 큰 쪽으로, 머리는 짧게 깎은 짙은 머리 · 민 턱, 옷은 걷은 긴 소매의 청회색 웃옷, 보는 쪽 왼어깨에 어깨 받침 + 자루 · 쥔 손, 오른팔은 늘어뜨림, 220×390 틀) + 칠 토글(웃옷 청회색 / 올리브). `docs/style/tools/bake026.ps1`로 `docs/style/generated/in/118b-in-client-dock_porter.png`(1024×1536, 바탕 `#D8D8D8`, 로컬 — 커밋하지 않음) | 견본 하나, 로컬 in 하나 | 구운 장의 크기 · 바탕(그림 준비 sonnet의 판정 줄) |
| 2 | **판 K → 판 S0 → 판 S0 띄움**(0장 — 8345 · 8346). 판 K의 좋은 쪽 · 나쁜 쪽(나쁜 쪽 사본은 작업 폴더에만), 걸리면 자를 고쳐 다시(덧줄 8354~). 판 S0(그림 준비 sonnet + 블라인드 + 뜻을 알려 준 물음 — 각각 새 sonnet), 걸리면 스케치 고침(0장, 8340 · 8343의 S0 고침), **블라인드 두 번 걸림이면 멈춤 조건 ⑧**. 통과하면 `board-S0.html`을 만들어 메인이 `start`로 띄우고 생성 알림 한 줄(8347) | `measure-K.txt` · `measure-S0.txt` · `board-S0*.png` · `board-S0.html` | 판 K: 좋은 쪽 전부 PASS · 나쁜 쪽 그 줄 FAIL. 판 S0의 굳은 확인 · 블라인드 · 눈 확인을 스케치가 넘는다. 메인의 판정 줄이 `gen-log.md`에 있다 |
| 3 | **명세 · 바이블 · 프롬프트**. ① 명세 팔레트 254행(`--dm-hair`) 뒤에 `--dp-` 넷(8342 — 작업 0 ⑤가 옮긴 값), 명세 표정 표에 무던함, 명세 끝(2503행 뒤)에 "# 계획 118b의 줄"(8344 끝) ② 바이블 4절 표(167행 옹고집 뒤) 한 줄 · 표정 설명 한 줄(188행 뒤) · "의뢰인" 문단(198행) 끝의 한 구절, 8절 팔레트(428행 `--dm-hair` 뒤)에 새 색 ③ 프롬프트 `118b-dock_porter.txt`(8344). 마른 실행(사본 `gen.ps1 -DryRun` — 호출 0) | `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md` · `docs/style/prompts/118b-dock_porter.txt` | ASCII · 큰따옴표 0 · 금지 이름 0 · 8344의 없어야 할 말 0(낱말 앞머리 Grep — 막는 구절 `not drunk` 만 예외). 본보기 `119b-domenico.txt`와 diff가 8344의 줄뿐. F11 세 구절. `docs/style/tools/check027.ps1`의 못 찾은 수가 HEAD와 같다. 마른 실행 명령에 `gpt-6.3-astra` · `high` · `read-only`, `--image` 하나(in 해시가 작업 1과 같음), `{WORKDIR}` 남음 0 |
| 4 | **C1 커밋** — 1 · 3의 파일(생성 0 · Godot 0) | — | `git status` 깨끗 — 생성 전 조건 |
| 5 | **생성**(8347). 호출마다 메인이 한 줄 알리고 `gen-log.md`에 먼저 적은 뒤 사본 `gen.ps1`을 전경으로. 장마다 지우기 → 판 G(블라인드 → 뜻 → 수의 자, 8345) → 0장 손질의 사다리(8351) → 다시 잼. 걸리면 `118b-dock_porter-2.txt`(8351의 문장) → **C1b** → 다음 장. 연속 세 장이 걸리면 멈춤 조건 ①. 받을 장이 서면 `board-118b.html`을 만들어 메인이 띄운다(기다리지 않음 — 감은 눈은 작업 7 뒤 채워 다시 띄움) | 로컬 `docs/style/generated/118b-dock_porter(-n).png`, 작업 폴더의 손질본 · `measure-G-dock_porter-n.txt` · `board-G-*.png` · `gen-log.md` · `board-118b.html` | 받은 장 하나가 판 G의 굳은 줄 전부 PASS(블라인드 · 손 셋 포함). 호출 전후 `git status` 깨끗 · 설정 해시 같음. 쓴 장이 `gen-log.md`와 알림 수와 같다 |
| 6 | **그림을 게임에**. 손질본 → `assets/art/clients/dock_porter.png`(판 G에서 본 장과 같은 해시), 원본 → `docs/style/basis/client-dock_porter.png`, `basis/README.md` 한 줄, `assets/MANIFEST.md` 한 줄, `gen-log.md`를 `docs/style/GENERATION.md` "### 계획 118b"로(8353) | 위 파일 | 해시 대조. 다른 의뢰인 마흔둘 · 짝 전신의 해시가 작업 0 ③과 같다 |
| 7 | **감은 눈 장**(8349 — W1 → W2 → 필요하면 W3, 0장). 붙이면 덮개 · 장 · MANIFEST blink 줄 | `docs/style/tools/blink-dock_porter.psd1`, `assets/art/clients/blink/dock_porter.png`, MANIFEST | `-Verify` 세 값 0, W2 "붙임"(아니면 없음과 까닭을 `gen-log.md`에). 저장소 경로로 다시 돌린 장의 sha256이 W2가 본 장과 같다 |
| 8 | **데이터 · 테스트**(구현자 — Sonnet, Edit로만, 다시 읽지 않기, 세션 폴더 밖이라 고칠 범위를 한 번 Read, 새 이름 Grep). `draft_oddone.tres` 세 줄(8348 — 지시문에 `load_steps=8` · 새 8행의 글자 · id `6_portrait` · "`client_portrait`는 `stage =` 줄 바로 다음" · "숫자와 `format` 사이 띄어쓰기 하나"를 못박음), "테스트" 절의 표 | `data/commissions/story/draft_oddone.tres`, `tests/counter_art_tests.gd` · `chapter_tests.gd` · `ambient_motion_tests.gd`(붙였을 때) · `client_shots.gd` · `run_client_shots.ps1` | 의뢰 diff 세 줄, 1행을 메인이 `load_steps=8 format=3`으로 Grep, `6_portrait`가 파일 안에 둘(정의 · 쓰임). 테스트 diff가 표 · 주석 · 찍기 줄과 1775행뿐. `run_client_shots.ps1`은 ASCII · BOM 없음. `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `tests/golden/` · `tests/story_tables.gd` · `tests/impact.psd1` diff 0 |
| 9 | **V1 → `.import` 봄 → V2(S5) → V3 `-Full` → C2 커밋**("확인" 절). V3 뒤에 트리를 고치면 V3를 다시 | — | "확인" 절의 기대 요약. C2의 트리가 V3가 OK를 낸 트리와 같다 |
| 10 | **문서 → C3 커밋 → 멈춤**. 아래 "커밋" 절의 C3. 곁 세션의 HANDOFF에 "합칠 수 있음 · 끝 커밋"을 적고, 다음 곁 계획은 사용자가 고른다(114b2 · 109b4 · G06b · 판 118b의 답이 부르면 118b2) | 문서 | `check027.ps1`의 못 찾은 수가 C1 때와 같다. 10장 형식의 보고. `git status` 깨끗 |

## 확인(결정 8350)

명령은 모두 `C:\godot\bravi-arttools`에서, 매 명령 앞에 `$env:BRAVI_CHECK_FG_SEC='480'`, check.ps1은 전경(PowerShell timeout 600000)이고 요약만 읽는다.

- **작업 0 ⑦**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn art118b -DryRun` → Godot 0. `check:` 줄의 바탕과 바뀐 경로를 적는다.
- **V1**(작업 8 뒤): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn art118b -Budget 300` → 기대: `import: OK`, 고른 테스트 ALL PASS(`counter_art_tests`(T77 · T167 · T176) · `chapter_tests`(T472) · `stage6_tests`(T198 ⑨) · `ambient_motion_tests`(T866 · T875) · 의뢰 폴더를 읽는 테스트 — 수는 그 실행의 고름 줄 그대로), 걷기 골든 SAME, UI SAME, `CHECK: OK`. `PARTIAL`이면 같은 명령을 다시. 끝나면 `git status`로 새 `.import`(그림 · 감은 눈)를 보고 `uid=` · `mipmaps/generate=false`를 Grep(`domenico.png.import`와 같은 꼴).
- **V2 = 판 S5**(verifier): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name art118b -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 이름을 넘긴다. verifier는 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_client_shots.ps1 -Shots %TEMP%\bravi-118b\shots`를 한 번 돌려 `RESULT:` 줄과 `portrait,` 줄 수만 본다. 끝나면(실패해도) `-Release`. `sleep` 폴링 없음. `RESULT:`가 실패면 C2 전에 고친다(찍기 표 · 데이터 안). 그 뒤 새 sonnet이 `shots\counter-dock_porter.png`를 본다(이름 글 · 말풍선과 다툼, 자루 · 쥔 손이 카운터 앞 띠(y 540)에 묻힘, 눈이 코 중간보다 낮아 보임 — INFO, 걸린 것은 그림을 바꾸지 않고 HANDOFF_BOARDS 판 118b 줄 · BACKLOG 118b에 덧붙임). 창을 못 띄우면 막지 않고 BACKLOG 118b-n.
- **V3**(C2 직전, `.import`가 든 마지막 트리): `… check.ps1 -Turn art118b -Full -Budget 300`을 OK까지(PARTIAL이면 다시) → 기대: 테스트 ALL PASS(수는 바탕과 같음 — 새 ID 0) · 스모크 · 카운터 · 걷기 골든 SAME · 상대 · 패턴 · UI SAME · `CHECK: OK`. C3는 문서만이라 더 돌리지 않는다.
- 다르면: 테스트 FAIL은 `fail:` 줄과 `logs:`의 걸음 로그로 좁혀 그림 · 데이터 · 테스트 표 안에서 고친다(이 판의 그림을 단언하는 줄이 더 있으면 그림 이름 단언으로, 덧줄에). 골든 · UI가 다르면 멈춘다.

## 멈춤 조건(메인이 대신 받지 않고 사용자에게 선택창으로 묻는다)

1. **연속 세 장이 걸림**(8347): 넷째를 돌리지 않는다. 판(`board-G-dock_porter.html` — 세 장의 카운터 합성 · 걸린 줄 · 블라인드 · 손 셋)을 띄우고 묻는다: 한 장 더(어떤 `Change:`로) / 걸린 줄을 적고 한 장을 받음 / 자를 고침 / 소품을 ②로 / 그림 없이(8351 ⑤).
2. **자 · 눈 판정을 못 넘은 장을 받고 싶을 때**(근소한 수의 자 등): 메인이 넘김으로 받지 않는다 — 같은 판으로 묻는다(8334 · 8335의 꼴). 넘기는 것은 INFO 줄뿐.
3. **생성 도구의 거름에 막힘** — 같은 프롬프트로 `-Try 2` 한 번(장으로 안 셈), 또 막히면 멈춤.
4. **판 K에서 자를 고쳐도 좋은 쪽이 걸리거나 나쁜 쪽이 통과** — 생성 전에 멈춘다(그 줄을 눈 확인으로 옮길지 묻는다).
5. **check.ps1이 백그라운드로 넘어가 꺼짐** — 전경 명령을 그대로 다시. 메모리 부족으로 거듭 꺼지면 멈춰 보고한다.
6. 골든 · UI 장이 달라짐(V1 · V3).
7. **작업 0 ⑤에서 견줌 줄로도 웃옷의 창이 없음** — 대안 올리브(8342)와 나란히 스케치 칠 두 장을 띄워 색을 묻는다(답 전에는 C1 · 생성 0).
8. **판 S0의 블라인드가 두 번 걸림**(스케치를 0장으로 한 번 고친 뒤에도 — 8340): 판 S0을 띄우고 소품을 묻는다 — ①을 고쳐 한 번 더(어떻게) / ② 손갈고리와 어깨 받침(무기 읽힘 · 쇠 자의 예외를 알고) / 다른 것(사용자가 말함). 답 전에는 C1 · 생성 0. 답이 꼴을 바꾸면 표지 · 판 K를 새 꼴로 다시(119b 8330 · 8331의 꼴 — 덧줄).

## 커밋

- C0p — 계획(메인).
- C1 — 견본 스케치 · 명세 · 바이블 · 프롬프트(생성 0 · Godot 0). 판 S0 뒤.
- C1b · C1c … — 다시 그리기 프롬프트(쓸 때만, 그 호출 전에).
- C2 — 그림 · 감은 눈 장 · `.import` · 원본 · 덮개 · `basis/README.md` · MANIFEST · GENERATION · `draft_oddone.tres` · 테스트. V3(`-Full`) OK 트리.
- C3 — 문서:
  - `docs/DECISIONS.md` 끝에 "계획 118b" 절 8338~8353(+ 덧줄 · 8354부터의 실행 줄 — 판 S0의 판정, 쓴 장, 판 K에서 고친 자, 잰 색 · 칠 옮김, 깜빡임 붙임/뺌, V1 · V3 요약, 합치는 쪽에 알릴 것, 다음 빈 결정).
  - 보고서 `docs/reports/118b-dock-porter-portrait.md`(4번에 "메인이 대신 고른 것"과 판 118b의 물음).
  - `docs/rules/commissions.md` 16행 — 표 칸 끝(마지막 ` |` 앞)의 "… `NO_PORTRAIT`에는 `draft_oddone`(부두 짐꾼 — 곁 계획 118b) 하나가 남았다." 뒤에 " 계획 118b가 부두 짐꾼(`dock_porter.png`)을 더해 그림 마흔셋 — `NO_PORTRAIT`는 비었다." 한 문장(덧붙임만).
  - `docs/HANDOFF_BOARDS.md` — 판 118b(물음 넷 · 기본값 · 띄운 HTML 경로)와 판 S0의 판정 한 줄.
  - `docs/BACKLOG.md` — 118-1 끝에 "→ **118b 끝**(결정 8338, 그림 `dock_porter.png` — 닫는 표시는 뼈대가)" 한 구절, 119b-n ⑤에 "→ 118b가 그림 이름 단언으로" 한 구절, 새 줄 `118b-1~`(넘긴 INFO · 깜빡임을 뺐으면 그 까닭 · 창 찍기 눈 판정의 걸림), **`118b-n`**(아래 "합치는 쪽에 알릴 것").
  - `docs/style/act2-faces.md` 16행 차례 · 파일 끝의 `## dock_porter` 절(8353).
  - `docs/PROGRESS.md` 끝, 이 곁 세션 폴더의 `docs/HANDOFF.md`(그림 곁 문단 — "118b 끝 · 가지 `art-118b` 끝 커밋 · 합칠 수 있음 · 판 118b 열림 · 다음 빈 결정") · `docs/HANDOFF_HISTORY.md`.
  - `CLAUDE.md` · 로드맵 097은 고치지 않는다(뼈대가 합칠 때).

넘지 못하면(8351 ⑤) C2에서 그림 · 데이터 · 테스트 줄이 빠지고 `NO_PORTRAIT`에 `draft_oddone`이 남는다(C3의 수도 그만큼 — 그림 마흔둘 · `NO_PORTRAIT` 하나 · 찍기 36, 1775행 0줄).

## 합치는 쪽에 알릴 것(뼈대 — C3의 HANDOFF 문단과 BACKLOG `118b-n`에 옮긴다)

- **이 가지가 담는 것**: `art-118b` = `art-119b`(1bcdd28 — `art-109b2` → `art-116b` → `art-114b` …의 곁 계획 전부 + 뼈대 `story-119` dc4c697, BACKLOG 119b-n ①) + 이 계획의 C0p~C3. 뼈대가 `art-119b`를 이미 합쳤다면 그만큼은 같은 커밋이라 겹치지 않는다.
- **겹칠 수 있는 파일** — 메인이 C3 전에 볼 명령(읽기만, 결과는 HANDOFF 문단에 한 줄로). 먼저 `git -C C:\godot\bravi-096e2 branch --list "story-12*"`로 뼈대의 지금 가지를 보고:
  `git -C C:\godot\bravi-arttools diff --stat dc4c697 <뼈대의 지금 가지> -- data/commissions/story/draft_oddone.tres tests/counter_art_tests.gd tests/chapter_tests.gd tests/ambient_motion_tests.gd tests/client_shots.gd tests/run_client_shots.ps1 assets/MANIFEST.md docs/style/STYLE_SPEC.md docs/STYLE_BIBLE.md docs/style/GENERATION.md docs/rules/commissions.md docs/style/act2-faces.md`
  - 데이터: `draft_oddone.tres`의 그림 줄 셋. 뼈대가 이 파일에 ext_resource를 더했으면 `load_steps`를 ext_resource + sub_resource + 1로 다시 세고 id가 겹치지 않게(이 계획은 `6_portrait`). 사연 · 한마디 줄은 3방향(097 414행).
  - `tests/counter_art_tests.gd`: `PORTRAITS`(덧붙임 — 두 쪽 다 남김), **`NO_PORTRAIT`는 합친 나무에서 다시 셈**(이 가지는 `[]` — 뼈대가 120 뒤 그림 없이 더한 의뢰는 남긴다), 78 · 84 · 89행 주석은 낱말 단위 3방향, `NEW_THREE`(덧붙임). 줄 번호가 아니라 상수 이름으로 맞춘다.
  - **`tests/chapter_tests.gd` T472 ③(1775행)을 "곁 의뢰에 그림이 없다"에서 "그림이 `dock_porter.png`다"로 고쳤다**(뼈대 118의 테스트 — 109b2 8309 · T470 ③과 같은 꼴). 뼈대가 T472를 고쳤으면 3방향.
  - `tests/ambient_motion_tests.gd` `BLINK_BOXES`(덧붙임), `tests/client_shots.gd` · `run_client_shots.ps1`(찍기 수 — 합친 나무에서 다시 셈. 119b가 못 고친 머리 주석의 수도 이 가지에서 맞췄다).
  - 그림 · 기록: `assets/art/clients/dock_porter.png` · `blink/`(+ `.import`), `assets/MANIFEST.md`, `docs/style/`(명세 · GENERATION · prompts · samples · basis · tools의 덮개 · `act2-faces.md` 차례와 끝 절), `docs/STYLE_BIBLE.md` 4 · 8절, `docs/rules/commissions.md` 16행 — 덧붙임끼리는 두 쪽을 다 남긴다.
- **합칠 때 달 것**(이 계획은 0줄로 둔다): `CLAUDE.md` 9장의 118b 끝 표시, 로드맵 097의 118 줄 "곁 118b" · 곁 계획 표의 118b 끝 표시, BACKLOG 118-1의 닫는 표시.
- **글(뼈대의 뒤 판 · 3막)**: 부두 짐꾼을 글로 다시 부를 때 그림의 꼴을 따른다 — 키 크고 어깨가 아주 넓은 서른 후반의 남자, 두피에 붙게 깎은 짙은 머리 · 민 턱, 걷은 긴 소매의 바랜 청회색 삼베 웃옷, 어깨 받침 위에 멘 삼베 자루, 덤덤한 반쪽 웃음. 이름을 붙이면(`UNNAMED`에서 빼면) `RENAMED`가 아니라 `client_name`과 `PORTRAITS`의 줄을 함께 본다.
- 0줄: `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `tests/duel_stats.gd` · `tests/impact.psd1` · `tests/story_tables.gd` · 골든 · UI 장.

## 위험

- **R1 자루가 농부 · 방앗간의 곡식 자루나 도둑의 보따리로 읽힌다**: → 어깨 받침 위에 멘 꼴(짐꾼의 짐 지는 법) · 블라인드의 굳은 줄(첫째 후보), S0 고침(8340), `Change:`(8351), 두 번이면 멈춤 ⑧.
- **R2 카탈도와 같은 사람으로 보인다**(넓은 어깨 · 굵은 팔 · 부두): → 머리(깎은 머리 · 민 턱 대 곱슬머리 · 수염)를 표지 ② ③으로, 옷(긴 소매 대 맨팔) · 색(청회색 대 청록 50°) · 소품, 뜻을 알려 준 물음의 굳은 줄(나란히), 판 K 나쁜 쪽 (가) (나).
- **R3 갈고리(대안 ②)가 무기로 읽힌다**: → 기본에서 뺐다. 사용자가 ②를 고르면 블라인드 · 금속 자의 예외를 그 답과 함께 다시 정한다(덧줄).
- **R4 자루가 머리보다 솟거나 틀 위 4줄 · 얼굴 상자에 닿는다**: → 프롬프트 `lower than the top of his head` · 표지 ④ · `Change:`.
- **R5 굽은 팔 · 쥔 손이 걸린다**(팔꿈치 아래 · 팔뚝 위의 꼴, 주둥이를 감싼 주먹): → 9행의 손 · 팔 문장(119b-domenico의 꼴), 뜻을 알려 준 물음의 손 셋, 연속 세 장이면 멈춤 ①.
- **R6 납작한 점 눈이 졸림 · 술 취함 · 의심으로 읽히고, 눈 점이 작아 깜빡임이 서지 않는다**: → 표정 문장의 막는 구절, `Change:`, 표지 ⑧(INFO), 깜빡임은 지름 4px 아래면 없음(8349) — 판 118b에 적는다.
- **R7 반쪽 웃음이 능청 · 비웃음 · 도둑으로 읽힌다**: → `not sly`, S0 · `Change:`로 입꼬리를 줄임.
- **R8 자루가 점유 10%를 넘어 빈첸차의 밧줄 · 생베와 걸린다**: → 크기를 머리 폭 1.3배쯤으로, 넘으면 자루만 칠 옮김(창은 작업 0 ⑤).
- **R9 청회색 웃옷이 견줌 줄 밖의 리차르다(쪽빛)와 비슷해 보인다**: → INFO(8312 — 견줌 줄 밖), 판 118b ④에서 사용자가 보면 대안 올리브(0장 덧계획 118b2).
- **R10 도구 사본의 잰 색 · 부류 문제**(119b-5 ② ③): → 작업 0 ④ · 판 K에서 먼저 본다.
- **R11 구현자가 `load_steps` · id · 1775행을 잘못 쓴다**: → 지시문에 못박고 메인이 V1 전에 Grep.
- **R12 뼈대와 겹친다**(`draft_oddone.tres` · `chapter_tests.gd`는 뼈대의 파일): 위 "합치는 쪽에 알릴 것".

## 되돌리기

- 쉽다. 8338의 되돌리기 — C2를 되돌리면 `NO_PORTRAIT`에 `draft_oddone`이 돌아오고 1775행이 "그림 없음" 단언으로 돌아간다. C1의 명세 · 바이블 줄(팔레트 · 표정 · 계획 절)은 기록이라 남겨도 게임에 닿지 않는다.
- 색만 바꾸는 것(판 118b)은 칠 옮김 0장 — 그림 파일 · 감은 눈 장(같은 덮개로 다시 돌림) · MANIFEST sha256 · 팔레트 줄을 바꾸는 덧계획 118b2.

## 사용자 결정 필요

- **꼭 정할 것 없음**(위임 — 꼴 · 소품 · 색 · 견줌 줄 · 파일 이름은 메인이 대신 고름, 8338~8343). 검토 전 물음도 없다.
- **멈춤 조건 ①~⑧**: 생기면 그때 선택창. 이 계획에서 가장 생기기 쉬운 것은 ⑧(블라인드가 자루를 짐으로 못 읽음 → 소품을 ①을 고쳐 / ② 손갈고리 / 다른 것)과 ②(근소한 자의 장을 받을지).
- **판 118b(막지 않음 — 답이 없으면 이대로)**: ① 짐꾼으로 읽히는가 ② 카탈도 · 토마소와 갈리는가 ③ 손 · 자루 ④ 색(청회색 · 대안 올리브). 색이면 0장 덧계획 118b2, 꼴 · 얼굴 · 손 · 소품이면 새 장(장 수는 사용자가).
- 단계: 9장의 단계를 넘지 않는다(진행 중 ① 2막 로드맵의 곁 계획).
