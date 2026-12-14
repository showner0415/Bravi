# 계획 101b: 아델레의 바뀜 그림 — 공증인 견습(의뢰인)

- 버전: v1.1 (2026-12-14) — 고침: tech T1(작업 1 ①을 파일 sha가 아니라 디코드한 화소의 같음으로) · 권고(8079 — 출력 알파 = 원본 알파, 합성은 RGB만). 메인이 고침(결정 7110).
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리(2막 로드맵 `docs/plans/097-act2-roadmap.md`)의 곁 계획(382행 "바뀜 그림" 줄 — 099가 아델레를 고름, 몫 2768 235행 "0~3 · 0~6"). 단계를 넘지 않는다. 그림 곁 세션이 맡고, 이 계획의 결정은 모두 **메인이 대신 고름 · 임시**다. 사용자에게 막는 물음은 없다(판 101b는 기본값으로 지나간다).
- 번호: 결정 **8073~8087**(106b 8058~8072 다음 — 작업 0 ②가 8073 이후 Grep 0을 다시 본다). **새 테스트 ID 없음** — T77 · T167 ③ · T455 ③ · T866의 표와 의뢰인 찍기 수만 고친다.
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `art-101b`(머리 `b59b60d` = `art-106b` 끝). 모든 경로는 이 나무 기준. 차례표 이름 `art101b`. 작업 폴더 `%TEMP%\bravi-101b\`.
- 시작 수: 의뢰인 그림 서른넷(`assets/art/clients/*.png`), `NO_PORTRAIT` 0, 깜빡임 장 스물(`BLINK_BOXES`), 의뢰인 찍기 28. `scripts/` 0줄.

## 근거

- **그림 꾸러미** `docs/style/act2-faces.md` 340~353행(099 결정 2786): 구분 "바뀜 그림 — 의뢰인", **바꿀 칸만** 소품(서류 꾸러미 · 잉크병 끈) · 소매 토시, **그대로 둘 것** 체형 · 머리 · 망토(`--ad-cloak`), 한 번의 놀라움 "판을 받아 적는 쪽 — 공증인 견습 — 이 되어 다시 온다". 쓰는 파일은 6장 열쇠 `circuit_adele.tres`의 `client_portrait`와 `PORTRAITS` 줄.
- **지금 그림**: `assets/art/clients/adele.png`(450×675, sha256 `02f225dd…a6f0326`, MANIFEST 69행 — 원본 `docs/style/basis/client-adele.png`, 프롬프트 `prompts/067-A1a-client-adele.txt`) · 감은 눈 장 `blink/adele.png`(MANIFEST 74행, sha256 `61fe5fc6…33f6ec`, `docs/style/tools/blink-adele.psd1` — 눈 지우기 상자 `163,262,201,278;218,261,257,277`, 선 `#2D1A10` 굵기 3). 명세 1748~1753행: 팔짱(두 팔뚝을 가슴 앞에 포갬, 두 손은 맞은편 위팔에), 땋은 머리 하나가 **보는 쪽 왼쪽** 어깨 앞으로 가슴까지, 망토 `--ad-cloak` `#3B585A`(184° · Y 0.32 — 대표 면), 드레스 소매 `--ad-sleeve` `#7A6A58` / `#665747`(Y 0.42 / 0.35), 머리털 `#5A4632`, 머리끈 `--sc-strap` `#6B4A32`, 표정 "가늠"(눈을 반쯤 덮은 반원). 소품은 지금 없다.
- **같은 사람의 새 그림 규칙**: `docs/rules/art-and-folders.md` 32행(결정 7344 — 사용자 판 S-P "사람의 체형을 그대로"): 기존 그림의 몸 · 머리 · 옷을 그대로 쓰고 표정 · 소품만 손질, **생성은 그것으로 안 될 때만**, 굳은 확인은 기존 그림과의 견줌(허용 상자 밖 바뀐 화소 …)과 눈 확인의 "다른 곳을 모두 적어라". 본보기: G05(`facetouch.ps1` — 원 그림의 바이트 사본에 허용 상자 안만 씀, `-Verify`의 `outside_changed`, 보고서 `docs/reports/G05-pippo-face.md` — 판 S-F에서 사용자가 도구로 그린 획(T1 · T2)보다 **생성 장의 획을 얹은 G2**를 골랐다), G02(`partsclient.ps1 -Overlay` — 손으로 그린 접은 종이를 사용자가 "넣는다"로 받음), 칠 옮김 `recolor-zanobi.ps1`(잰 칠에 가까운 화소만 그 차이만큼 옮김 — 선 · 그림자가 그대로 남는다).
- **데이터에서 읽은 사실**(넷 모두 `load_steps=8`, 8행 `[ext_resource type="Texture2D" path="res://assets/art/clients/adele.png" id="6_portrait"]`, `client_portrait = ExtResource("6_portrait")`):

| 파일 | `client_name` | 날 |
|---|---|---|
| `data/commissions/story/sheath_adele.tres` | 니노의 누이 아델레 | 1장 열쇠(5일차~) |
| `data/commissions/variants/notary_adele_kept.tres` · `_failed` · `_declined` | **공증인 견습 아델레** | 1막 끝 뒤(`data/tales/notary_adele_*.tres` `from_day = 60`, 088b 결정 2654) |
| `data/commissions/story/circuit_adele.tres` | **공증인 견습 아델레** | 6장 열쇠(82일차~, 101) |

- **테스트에서 읽은 사실**: `tests/counter_art_tests.gd` — `PORTRAITS`(9~57행; 22행 `sheath_adele`, 50행 `notary_adele_*` 셋, 54행 `circuit_adele` — 모두 `"adele.png"`), 61행 `RENAMED`(`"adele.png": ["니노의 누이 아델레", "공증인 견습 아델레"]` — 088b), 62행 `NO_PORTRAIT`(빔), 63 · 64행 `NEW_THREE`. **T167 ①(240~254행)은 `client_name` 하나에 그림 하나를 단언한다** — 같은 "공증인 견습 아델레"의 넷 가운데 하나만 새 그림이면 "[①] 공증인 견습 아델레의 그림이 둘"로 깨진다. `tests/chapter_tests.gd` T455 ③(1299행)이 `circuit_adele`의 그림을 `"adele.png"`로 단언하고 1300행이 `circuit_adele`의 이름이 `notary_adele_kept`와 같은 글임을 단언한다(101이 일부러 같은 직함으로 묶음). 250행(1장 `sheath_adele` → `adele.png`)은 그대로. `tests/ambient_motion_tests.gd` 21~43행 `BLINK_BOXES`(22행 `"adele.png": Rect2i(160, 261, 99, 18)`), 581~610행 `_check_blink_art`(blink/의 장마다 같은 이름의 원 그림과 상자 밖 바이트 같음 · 상자 안 알파 같음), 732~739행(장마다 `has_blink`). `scripts/ui/client_motion.gd` 148~156행: 감은 눈 장은 **그림 폴더의 `blink/` 아래 같은 파일 이름** — 새 그림은 제 이름의 감은 눈 장이 있어야 깜빡인다. `tests/client_shots.gd` 3행 머리 주석 · 10~39행 `SHOTS`(38행 `counter-pasqua`가 끝, 25행 `counter-adele` = `sheath_adele`), `tests/run_client_shots.ps1` 6 · 7 · 8행 주석 · 27행 `$count = 28`. `tests/ui_shots.gd` 192 · 2654~2658행 `counter-ch6-key`(82일차 열쇠 손님 아델레 — **이 장은 새 그림으로 달라진다**). 다른 테스트(`modifier_tests` T510의 시험 의뢰 · `pair_tests` · `hold_tests` · `sequel_tests` · `stage6_tests` T198 ⑨)에 아델레 그림 단언 없음(Grep). golden · `event_digest`에 그림 칸 없음(106b).
- **카운터의 자리**(`scripts/day_ui.gd` 30 · 41행): 그림 450×675가 화면 (80, 120) 300×450에 선다(2/3배). 카운터 앞 띠의 윗선 화면 y 540 = **그림 630행** — 그 아래는 묻힌다. 106b에서 파스콰의 열쇠 끝이 윗선에 닿아 살짝 묻혔다(BACKLOG 106b-4).
- **곁 세션의 몫**(097 2768 235행): 바뀜 그림 0~3명 · 몫 0~6 — 099가 아델레 · 니노(118b) 둘을 골랐다. 이 계획은 그 가운데 **생성 상한 3**. 3절(399행): 넘겨받은 의뢰 파일은 그림 줄, 테스트는 그림 표만. 5절(410~416행): 뼈대가 `art-101b`를 합친다.

## 목표와 범위

**확인할 결과**:

1. "공증인 견습 아델레"로 서는 네 판(1막 끝 뒤 판 셋 · 6장 열쇠)이 새 그림 `adele_notary.png`로 선다. 1장의 "니노의 누이 아델레"(`sheath_adele`)는 1막 그림 그대로. 그림 서른다섯, 그림 빠짐 0.
2. 새 그림은 1막 그림과 **같은 사람 · 같은 몸**이다: 바뀐 화소가 모두 정한 영역(팔뚝 · 소품 자리) 안이고, 얼굴 · 머리 · 땋은 머리 · 망토 · 실루엣(알파)은 한 화소도 바뀌지 않는다 — 도구가 잰 수 0으로 보인다.
3. 바뀐 칸만으로 "판을 받아 적는 사람"이 읽힌다: 두 팔뚝의 토시, 팔짱 아래 끼운 서류 꾸러미, 그 끈에 매달린 작은 잉크병. 소품이 카운터 앞 띠에 묻히지 않는다.
4. 새 그림도 깜빡인다(감은 눈 장 — 1막 장과 눈 상자 안이 같은 바이트).
5. 판정 · 채점 · 일정 · 사연 글 · `scripts/` 0줄. check.ps1 OK, 마지막 트리의 `-Full` OK, 의뢰인 찍기 28 → 29.

**범위 밖**: 표정 · 자세의 변경(꾸러미가 바꾸지 않음), 의뢰의 글 · 이름 · 다른 칸, `docs/story/`(읽기만), 니노의 바뀜 그림(118b), 1막 그림 `adele.png` · `blink/adele.png`(0바이트 변경).

## 설계 결정

모두 **메인이 대신 고름 · 임시**다. 실행 중에 정한 값(좌표 · 잰 색 · 문턱 · 쓴 장)은 그 결정의 덧줄(`8075a` 꼴)로 DECISIONS에 적는다.

8073. **범위 — 그림 하나, 의뢰 넷 · 파일 이름 `adele_notary.png`**:
- 새 그림을 쓰는 의뢰: `circuit_adele` + `notary_adele_kept` · `_failed` · `_declined`. 까닭: ① T167 ①(결정 874 — 이름 하나에 그림 하나)이 같은 `client_name` "공증인 견습 아델레"의 넷을 한 그림으로 묶는다. `circuit_adele`만 바꾸면 T167 ①이 깨지고, 그것을 피하려면 이름(뼈대의 글)이나 T167의 규칙(테스트 논리)을 고쳐야 하는데 둘 다 이 계획이 건드리지 않는 것이다. ② 101이 1300행으로 "6장 열쇠의 이름 = 1막 끝 뒤 판의 이름"을 일부러 묶었다 — 같은 직함 = 같은 모습이 그 뜻에 맞는다. ③ 판 셋은 `from_day = 60`(1막 끝 뒤)이고 직함이 이미 "공증인 견습"이다 — 새 모습이 이야기와 어긋나지 않는다(088b S1: 1장 끝 뒤 공증인 사무소 앞에 줄을 섬).
- 꾸러미의 "쓰는 파일" 밖(판 셋)을 고치는 것은 106b가 뼈대의 의뢰 여덟을 고친 꼴(그림 줄만)과 같다. 고침은 파일마다 **8행의 경로 한 줄**(`adele.png` → `adele_notary.png`)뿐 — `load_steps` · id · `client_portrait` 줄은 그대로. 판 101b 물음 ①로 띄운다(막지 않음).
- `sheath_adele`(1장, "니노의 누이 아델레")는 `adele.png` 그대로 — 바뀜의 앞 모습.
- 파일 이름: `adele_notary.png`(+ `blink/adele_notary.png`). 직함(= `client_name`)에 매인 그림이라 막 번호(`act2`)보다 직함 낱말이 맞다 — 판 셋은 60일차(1막 끝)부터 선다. 118b가 같은 꼴(`nino_<직함>.png`)을 쓸 수 있다.
- `RENAMED`의 아델레 줄은 **그대로 둔다**(0줄): 이제 `adele.png`에는 이름 하나만 붙어 쓰이지 않지만, 지우면 뼈대 합침에서 겹칠 줄만 늘고, 되돌릴 때(한 그림으로) 그대로 맞는다. 60행 주석도 그대로.
- 버린 길: `circuit_adele`만 바꾸기(T167 ①) · 6장의 이름을 "공증인 견습 아델레" 밖으로 가르기(뼈대의 글) · T167에 예외 명단 더하기(테스트 논리).

8074. **길 — 원 그림의 바이트 위에 바꿀 칸만 얹는다(생성은 소품에만, 안 될 때만)**:
- 새 그림 = `adele.png`의 바이트 사본. 쓰는 곳은 **영역(Zone)** 안뿐이고 그 밖은 구성으로 같은 바이트다(G05 `facetouch.ps1`의 꼴). 영역은 ① 두 팔뚝의 토시 자리 ② 소품(꾸러미 · 끈 · 잉크병) 자리 — 작업 0이 adele.png에서 잰 상자. **지킴(Protect)** = 얼굴 상자(clientmeasure의 얼굴 상자 + 2px — 눈썹 · 눈 · 입 · 깜빡임 상자 (160, 261, 99, 18) 포함) · 머리털 · 땋은 머리 · 망토의 두건 말림 · 두 손. 영역과 지킴이 겹치면 도구가 멈춘다. **알파는 어디서도 바뀌지 않는다**(소품은 몸의 실루엣 안 — 망토 · 드레스 앞에만 둔다) — 그래서 틀(T167 ③) · 구멍 · 미끄러짐 상자가 1막 그림과 같다.
- **토시 = 칠 옮김(0장)**: 영역 ① 안의 팔뚝 다각형(드레스 몸판도 같은 토프라 상자가 아니라 팔을 따라 그린 다각형)에서 잰 소매 칠(`--ad-sleeve` 둘)에 가까운 화소만 새 칠로 그 차이만큼 옮긴다(`recolor-zanobi.ps1`의 방법 — 테두리 선 · 그림자 경계 · 팔 모양이 그대로 남는다 = 체형 그대로). 팔뚝 양 끝(손목 쪽 · 팔꿈치 쪽)에 원래 소매가 좁게 남도록 옮기는 띠를 팔뚝 가운데로 줄이고, 그 두 경계에 선 색 짧은 선 하나씩을 그린다 — 소매 위에 덧낀 통으로 읽히게.
- **소품 = 손 그림 먼저(0장)**: 도구가 4배 층에 다각형 · 타원 · 선(칠 · 그림자 칠 · 테두리)을 그려 영역 ② 안에만 얹는다. 꾸러미는 팔짱 **뒤**에 끼운 것이라 팔 화소(소매 · 토시 · 살 · 그 테두리 — 잰 칠 부류를 2~3px 키운 가림)에는 그리지 않는다. 화풍(선 굵기 · 선 색 · 그림자 한 단)은 작업 0이 adele.png에서 잰 값을 쓴다.
- **생성 길(소품만 — 판 S0의 화풍 물음이 걸릴 때만)**: 결정 8077 · 8084. 생성 장은 원 그림의 화소를 바꾸지 않는다 — 생성 장의 화소는 **영역 ② 안에서 원 그림과 달라진 곳만**(얼굴 덩이로 맞춘 뒤) 붙는다. 토시는 생성 길에서도 칠 옮김 그대로.
- 까닭: ① 규칙 32행 — 생성은 손질로 안 될 때만, ② 토시는 "같은 팔에 다른 칠"이라 칠 옮김이 체형을 바이트로 지키는 유일한 길, ③ 소품은 화면에서 60~80px짜리 단순한 꼴(종이 묶음 · 작은 병)이라 손 그림이 넘을 수 있고 G02의 접은 종이가 받아들여졌다, ④ 그러나 G05에서 사용자가 도구의 획보다 생성 장의 획을 골랐다 — 그래서 판 S0의 눈 확인에 **화풍 물음(ⓔ)** 을 두고 걸리면 생성으로 간다.
- 버린 길: 통째로 새로 생성(판 S-P에서 버려진 길 — 체형 · 머리 · 옷이 달라짐) · `partsclient.ps1`(아델레는 상대가 아니라 파츠가 없다) · 생성 장의 토시(생성이 팔 모양을 다시 그려 체형이 바뀐다) · `facetouch.ps1`의 `Stamp`(선 색 한 가지만 얹는다 — 칠 있는 소품을 못 붙인다).

8075. **꼴 — 바뀌는 칸의 자리와 모양**(시안 — 판 S0이 좌표를 닫는다):
- **토시**: 두 팔뚝(포갠 팔)의 소매 위, 팔꿈치 쪽 끝에서 손목 쪽 끝 사이. 양 끝에 원래 소매(`--ad-sleeve`)가 3~6px(450 공간) 남고, 경계마다 선 색 선 하나(굵기는 잰 테두리 굵기). 천의 주름 표시로 짧은 그림자 칠 줄 둘까지(작업 0이 잰 소매 그림자 경계가 그대로 남으면 더하지 않는다). 손 · 손가락은 그대로(지킴).
- **서류 꾸러미**: 보는 쪽 **오른쪽**(땋은 머리의 반대쪽) 팔꿈치 쪽에서 팔짱 뒤에 가로로 끼운 접은 종이 묶음. 팔짱 위로 조금, 팔꿈치 바깥으로 조금 나와 보인다(두께는 종이 셋~넷의 엇갈린 가장자리 선). 끈 하나가 꾸러미를 한 번 가로로 묶는다. 글자 · 봉랍 · 표지 없음(장부 · 책으로 읽히지 않게 — 프루덴차의 닫힌 장부와 가른다).
- **잉크병 끈**: 꾸러미를 묶은 끈의 남은 끝이 아래로 늘어지고, 그 끝에 **작고 납작한 잉크병** 하나(둥근 몸 · 짧은 목 · 마개)가 꾸러미 아래쪽 앞에 매달린다. 바이블 4절의 "소품 하나"는 꾸러미 · 끈 · 병을 한 덩이로 센다(병이 꾸러미의 끈에 달림).
- **자리의 자(굳은 확인)**: 소품 덩이(꾸러미 · 끈 · 병의 합)의 아래 끝 ≤ **600행**(화면 y 520 — 앞 띠 윗선 630행보다 30행 위, BACKLOG 106b-4의 교훈), 위 끝 ≥ 턱 + 0.4 Fh(턱 · Fh는 clientmeasure), 얼굴 상자와 겹침 0, 실루엣 밖 0(알파 0인 화소에 그리지 않음 — 도구가 막음).
- 넣지 않는 것: 깃펜 · 펜(니노의 소품 — 067 · 118b), 책 · 장부(프루덴차), 두루마리 · 봉랍(안셀모), 글자 · 숫자, 칼 · 피 · 붕대, 장갑, 열쇠, 가방(타데오).

8076. **색**(규칙: 034 348 · 106b 8062 — 서른넷 의뢰인의 대표 면과 점유 10% 이상의 큰 면끼리 색조 차 ≥ 20° 또는 Y 차 ≥ 0.08, S ≤ 40%, Y ≥ 0.30, 신호 구역 밖. 아델레의 대표 면은 망토 그대로라 바뀌지 않는다):
- **토시** `--ad-oversleeve` 시안 바랜 쪽빛 회색 리넨 `#6E7588` / 그림자 `#5C6273`(224° · S 19% · Y 0.458 / 0.384). 망토 `#3B585A`(184° · 0.32)와 색조 40° · Y 0.14, 소매 `#7A6A58`(31° · 0.42)와 색조 167°, 꾸러미 종이와 Y 0.37 — 셋 다 한눈에 갈린다. 흰 · 크림 리넨은 붕대로 읽힐 수 있고(바이블 4절 — 붕대 없음) 꾸러미 종이와 붙는다. **토시의 점유가 10% 이상이면**(작업 0 ⑤가 지금 소매 부류의 점유로 어림) 규칙에 걸어 106b의 표로 잰다 — 가장 가까운 큰 면은 타데오 `#475A63`(199° · 0.34 — 색조 25° · Y 0.12)와 루치아 `#8C7BA0`(268° — 44°). 10% 아래면 규칙 밖 소품 칠이다.
- 대안(0장, 판 S0 · 판 101b 물음 ②): 바랜 생리넨 `#B5AE9C` / `#9C9584`(43° · S 14% · Y 0.68) — 붕대로 읽히면 버린다.
- **꾸러미 종이** `--cl-ribbon` `#E2D3B4` / 그림자 `#C9B995`(안셀모 두루마리의 칠 — 있는 줄), **끈** `--sc-strap` `#6B4A32`(아델레의 머리끈과 같은 칠), **잉크병** `--st-wood` `#4A3A2C`(Y 0.24 — 종이 앞에서 Y 0.59 차), 마개는 `--sc-strap`. 테두리 · 선은 작업 0이 잰 adele.png의 테두리 칠.
- 새 칠은 `--ad-oversleeve`(+`-sh`) 하나 — 명세 팔레트 표(222행 `--pq-copper` 뒤)에 먼저, 바이블 8절에 옮긴다(결정 195). 접두 `--ad-`는 067의 것 — 새 이름은 Grep 0.
- 잰 값으로 굳힌다: 손 그림 길은 칠이 명세의 hex 그대로라 판 S0이 부류 덩이로만 본다. 생성 길은 생성 장의 소품 칠을 재서 명세의 칠과 채널 차 ≤ 24가 아니면 영역 ② 안만 칠 옮김(0장).

8077. **몫 — 생성 기준 1 · 상한 3(손 그림이 판 S0을 넘으면 0)**:
- 손 그림 길(8074)은 0장이다. 생성은 판 S0의 눈 확인 ⓔ(화풍)만 걸렸을 때 소품에만 쓴다: 기준 **1장**, 다시 그리기 **2** = **상한 3**(097 2768 바뀜 그림 몫 0~6 안 — 나머지는 118b 니노).
- 돌리기 전에 메인이 사용자에게 알린다(묻지 않음): "생성 1장(소품만, 상한 3), 모델 `gpt-6.2-sol` · 추론 `high`"와 판 S0의 손 그림 장 한 장(`start`로 띄우기만). 호출마다 이번 · 쓴 장 · 남은 몫을 `%TEMP%\bravi-101b\gen-log.md`에 먼저 적고 한 줄로 알린다. `docs/style/GENERATION.md`로는 C2에서 옮긴다.
- Codex 설정의 기본 모델이 다른 것(`gpt-6.2-astra` · `medium` — 106b 보고서 3번)으로 바뀌어 있으니 **첫 호출 전에 `-DryRun`** 으로 명령에 `-m gpt-6.2-sol` · `model_reasoning_effort=high` · `read-only` · `--image` 하나가 있는지 본다(`run-codex.ps1` 29 · 30행이 고정). 호출 뒤 세션 기록의 모델 · 추론을 `gen-log.md`에 적는다.
- 막힌 호출은 장으로 세지 않는다. 같은 프롬프트로 한 번 더, 또 막히면 손 그림 길로 돌아간다(8084 ④).

8078. **프롬프트(생성 길만 — 쓸 때 C1b)**: `docs/style/prompts/101b-adele-notary-props.txt`(한 장 길, 영어 · ASCII · 큰따옴표 없음, 게임 · 작가 · 다른 작품 이름 없음).
- **넣는 그림은 하나**: 판 S0의 손 그림 장(450×675)을 1024×1536으로 키워 바탕 `#D8D8D8`에 얹은 장 — `docs/style/generated/in/101b-in-client-adele-notary.png`(로컬, `bake026.ps1`의 꼴). `run-codex.ps1`의 `--image`는 **참고 그림**이고 화소를 지키는 편집이 아니다 — 모델은 장 전체를 다시 그린다. 그래서 프롬프트가 "같게 두라"고 해도 이 계획은 생성 장의 영역 밖 화소를 쓰지 않는다(8079 `Paste` — 영역 ② 안의 달라진 곳만).
- 블록: 본보기 `prompts/067-A1a-client-adele.txt`의 화풍 · 선 · 그림자 · 색 둘째 줄 · `Background:`를 글자 그대로. `Image:` 줄은 "the attached picture is the finished character; redraw it the same, and redraw the bundle of folded papers, its cord and the small ink bottle in the same hand-drawn style as the rest" 꼴, `Subject:`는 067의 줄 + 소품 한 문장(꾸러미 · 끈 · 병 — 8075의 말), 색 첫째 줄은 067의 줄 + 종이 · 끈 · 병의 hex.
- 없어야 할 말(바꾸는 줄에서 Grep — 막는 구절 · Do not add 안 · 칠 줄의 hex는 세지 않음): `quill` · `pen` · `feather` · `book` · `ledger` · `scroll` · `seal` · `wax` · `letter`(글자의 뜻) · `writing` · `text` · `sword` · `blade` · `knife` · `blood` · `red` · `bandage` · `glove` · `armor` · `bracer` · `wine` · `potion` · `lantern` · `judge` · `duel` · `notary`(직함 — 034 막힘의 꼴로 사연 낱말을 쓰지 않는다).
- Do not add(시안): `a quill` · `a pen` · `a book` · `a scroll` · `a wax seal` · `lettering` · `a sword` · `gloves` · `armor` · `jewelry` · `blood`.

8079. **도구 — `docs/style/tools/clientprops.ps1`(새 파일, 구현자)**: 의뢰인 그림 450×675의 바이트 사본에 영역 안만 쓴다. ASCII · 저장소 밖 `-Out`만 · 같은 입력 → 같은 바이트(`facetouch.ps1` 머리 1~8행의 약속을 따른다).
- 입력: `-Src <450 png> -Spec <.psd1> -Out <dir>`. `.psd1` 열쇠: `Zone`(쓸 수 있는 상자 `x0,y0,x1,y1;…` — 포함) · `Protect`(Zone과 겹치면 멈춤) · `Recolor`(`@{ Poly; From = 'hex,hex'; To = 'hex,hex'; Thr; Thr2 }` — `recolor-zanobi.ps1` 7~21행의 차이 옮김, 다각형 안만: 드레스 몸판도 소매와 같은 토프 칠이라 팔뚝을 따라 그린 다각형으로 가른다) · `Behind`(`@{ Poly; Classes = 'hex,…'; Tol; Grow }` — 다각형 안의 — **원 그림에서** 그 칠 부류(소매 · 살 — 테두리 칠은 넣지 않는다: 망토의 주름 선이 꾸러미 위로 남는다. 팔의 테두리는 Grow가 덮는다) 화소를 Grow만큼 키운 가림, 도형은 그 위에 그리지 않음. 차례는 Recolor → Shapes) · `Shapes`(차례대로 `@{ Kind = 'Poly'|'Ellipse'|'Line'; Pts; Fill; Line; Width }`, 4배 층에서 그려 덮임 비율로 합성 — `facetouch.ps1`의 `Arcs` 꼴) · `LineColor`. 알파 0인 화소에는 쓰지 않는다. **모든 화소에서 출력 알파 = 원본 알파이고 합성은 RGB만 한다**(가장자리의 반투명 화소에 도형이 겹쳐도 `alpha_changed=0`). 새 장과 원본의 견줌은 모두 디코드한 화소 기준이다(`Save`가 PNG를 다시 쓰니 파일 바이트는 다를 수 있다) — 파일 sha256이 같아야 하는 곳은 같은 도구로 두 번 돌린 결과와 판의 장 = 넣은 장뿐.
- 출력: `final.png`, `report.txt`(`zone=` · `recolor_px=` · `shape_px=` · `written_box=`), 그리고 끝에 스스로 다시 읽어 `outside_zone_changed=` · `protect_changed=` · `alpha_changed=`.
- `-Verify -Base <원 그림> -Img <장> -Spec <.psd1>`: 위 세 값과 `rederive=same|diff`(Spec으로 다시 만든 바이트와 같은가).
- `Paste`(생성 길에만 — 그때 C1c로 더함): `@{ Src = <바탕을 지운 생성 장>; FaceHint; Tol = 24; Close = 3; Grow = 2 }` — `facetouch.ps1` `Stamp`의 얼굴 덩이 맞춤(116~136행)으로 생성 장을 450 공간에 맞춘 뒤, 원 그림과 채널 차 > `Tol`인 화소를 닫고(Close) 키운(Grow) 덩이 ∩ Zone ∖ Protect ∖ Behind에만 생성 장의 화소를 놓는다. `report.txt`에 `ALIGN=OK|WARN` · `scale_rel` · `paste_px` · `seam_mean` · `seam_p95`(붙인 덩이 바깥 3px 고리에서 맞춘 생성 장과 원 그림의 채널 차).
- 저장소의 다른 도구는 고치지 않는다. `docs/style/tools/README.md`에 한 줄(덧붙임).
- 버린 길: `facetouch.ps1`에 열쇠를 더함(깜빡임 장 스무 개가 그 도구의 바이트 약속에 기대 있다 — 건드리지 않는다) · 작업 폴더의 일회용 스크립트(MANIFEST의 출처가 다시 만들 수 없게 된다).

8080. **판(굳은 확인과 눈 확인)**: 아래 "판" 절.
- 영역 밖 바뀐 화소 0은 **두 도구가 따로 잰다**: `clientprops.ps1 -Verify`의 `outside_zone_changed=0 · protect_changed=0 · alpha_changed=0 · rederive=same`, 그리고 있는 도구 `facetouch.ps1 -Verify -Base assets\art\clients\adele.png -Img <장> -Allow <Zone 상자들>`의 `outside_changed=0`(G05의 자 — 색 인자는 주지 않는다, `allow_hits`는 INFO). 둘 중 하나라도 0이 아니면 넣지 않는다.
- 재기는 `docs/style/tools/clientmeasure.ps1`(`-Pal`로 아델레의 칠 + 새 칠 — 표에 아델레 줄이 없으면 067 명세의 칠로 `-Pal`): 얼굴 상자 · 턱 · Fh · 머리 위 솟음 · 어깨 · 굵은 팔뚝(867d) · d2 · 구멍 · 소품 덩이(`prop`)의 상자 · 점유. **1막 그림과 새 그림을 같은 자로 재어** 소품 · 토시 줄 밖의 값이 모두 같아야 한다(바이트가 같으니 다르면 도구의 잘못).
- 그림 준비(재기 · 판 합성 · Spec 좌표 고침)는 `sonnet` 하위 에이전트가 하고 **판 하나마다 새로** 부른다. 재기 출력은 `%TEMP%\bravi-101b\measure-<판>.txt`로 돌려 판정 줄만 받는다. **메인은 장을 Read하지 않는다** — 사용자에게 보일 장은 `start`로 띄운다.

8081. **깜빡임 — 같은 덮개로 다시 짓는다(0장, 눈 판정 없음)**:
- 얼굴이 바이트로 같으니(8074 · 8080) 1막 장의 덮개를 그대로 쓴다: `facetouch.ps1 -Src assets\art\clients\adele_notary.png -Overlay docs\style\tools\blink-adele.psd1 -Out <작업 폴더>`. 새 `.psd1`을 두지 않는다(그 파일의 머리 주석은 1막 그림의 sha를 적은 채 둔다 — MANIFEST의 새 줄이 출처를 적는다).
- 굳은 확인: ① `-Verify -Base adele_notary.png -Img final.png -Allow 160,261,258,278 -Protect <없음>` → `outside_changed=0`, ② 깜빡임 상자 (160, 261, 99, 18) 안의 바이트가 `blink/adele.png`의 같은 상자와 같다(sonnet의 견줌 줄), ③ 알파 같음. 셋이면 G10 W2의 눈 판정은 하지 않는다(1막 장이 이미 받은 눈 — 7442 · 7443).
- 하나라도 어긋나면 깜빡임 없이 넣는다(장 · 표 줄 없음, BACKLOG 101b-n) — T866은 장이 있는 사람만 본다(7445).
- 파일: `assets/art/clients/blink/adele_notary.png`, `tests/ambient_motion_tests.gd` `BLINK_BOXES`의 `"adele.png"` 줄 바로 다음에 `"adele_notary.png": Rect2i(160, 261, 99, 18),`(이름순 — `.` < `_`), MANIFEST blink 줄 모음(74행 아델레 blink 줄 다음).

8082. **데이터 · 테스트**(아래 "테스트" 절):
- 의뢰 넷마다 **한 줄** — 8행 `path="res://assets/art/clients/adele.png"` → `path="res://assets/art/clients/adele_notary.png"`. `load_steps` · id `6_portrait` · `client_portrait` 줄 · 다른 칸 0줄. `sheath_adele.tres` 0줄.
- 새 테스트 ID 없음. T77 `PORTRAITS`의 값 넷, T167 ③ `NEW_THREE` 하나와 주석, T455 ③ 한 줄, T866 `BLINK_BOXES` 한 줄, 의뢰인 찍기 28 → 29. `RENAMED` · `NO_PORTRAIT` 0줄(8073).
- **판정 · 뇌 · 채점 · 일정 · 상대 파일 · 날 파일 · 이야기(`data/tales/`) · 장(`data/story/`) · `scripts/` · `tests/duel_stats.gd` · `tests/story_tables.gd` · `tests/character_tests.gd` · 골든 · 노트 0줄.**

8083. **확인 — Q01의 꼴**(아래 "확인" 절):
- 자동 확인은 메인이 `tests/check.ps1`을 **전경으로** 돌려 요약만 읽는다. `PARTIAL`이면 같은 명령을 다시. verifier는 부르지 않는다.
- **UI 장 `counter-ch6-key`는 달라지는 것이 맞다**(82일차 카운터에 새 그림의 아델레가 선다). 그 밖의 UI 장이 다르면: 그 장의 설명 줄(`ui_shots.gd`의 반환 글)과 판 S5의 장으로 "공증인 견습 아델레가 서는 장"인지 본다 — 그렇다면(1막 끝 뒤 60일차~의 카운터) 받아들이고 덧줄 8083a에 장 이름을 적는다. 아니면 G05의 길(`-NoCache`로 그 장만 다시 — 흔들림인지)이고, 그래도 다르면 멈춘다. 데이터의 바뀜이 그림 경로 넷뿐이라 아델레가 서지 않는 장이 달라질 까닭이 없다.
- 의뢰인 찍기는 check.ps1이 고르지 않는다(`impact.psd1`의 Ignore — 106b 8069) — 판 S5의 playtester가 창에서.
- 새 PNG의 `.import`(그림 · 감은 눈 장)는 첫 check.ps1의 가져오기가 만든다. **커밋할 트리(`.import` 포함)에서 `-Full`을 한 번 더**(087b 2529).

8084. **걸리면**:
- ① 영역 밖 바뀐 화소 · 알파 · 지킴 · `rederive` 가운데 하나라도 0 / same이 아니면 도구의 잘못이다 — 그림으로 넘기지 않고 도구를 고친다(구현자, 같은 C1의 덧커밋).
- ② 판 S0의 굳은 확인(소품 자리 · 실루엣 · 부류 덩이)이나 눈 확인 ⓐ~ⓓ · ⓕ가 걸리면 Spec의 좌표 · 칠만 고쳐 다시(0장, 세 번까지). 세 번에 넘지 못하면 멈추고 사용자에게 판의 장과 걸린 줄을 넘긴다(이 계획의 몫으로 풀지 않음).
- ③ 눈 확인 **ⓔ(화풍 — 오려 붙인 그림 같음)만** 걸리면 생성 길(8077 · 8078): C1b(프롬프트) → C1c(`Paste`) → 생성 1장 → 판 S1. S1에서 `ALIGN=WARN`이거나 `seam_p95` > 24이거나 눈 확인이 걸리면 다시 그리기(상한 3 안 — 직전 장을 넣는 `Change:` 한 줄: 꼴이 커짐 → `The bundle is small and tucked behind her folded arms.`, 병이 술병 → `The ink bottle is small, round and squat with a short neck.`, 글자 → `The papers are plain with nothing written on them.`, 토시 쪽까지 다시 그려 팔이 달라짐 → 영역이 막으니 붙이지 않는다).
- ④ 몫 안에서 생성 길이 넘지 못하면 **손 그림 장(판 S0의 ⓔ만 걸린 장)을 넣는다** — 다른 굳은 확인을 다 넘은 장이니 게임에 해가 없다. ⓔ의 걸림은 판 101b 물음 ③과 BACKLOG 101b-n으로.
- ⑤ 토시가 붕대 · 갑옷 · 팔찌로 읽히면(ⓒ) 대안 칠 `#B5AE9C`로 한 번(0장), 그래도면 쪽빛 회색으로 두고 띠 선을 끈 매듭 꼴로 바꾼다(0장). 자의 한계로 넘기지 않는다.

8085. **고름 — 판 101b는 막지 않는다**: 그림이 하나라 메인이 판 S0(+S1)의 판정으로 넣는다. 판 101b(HTML 한 장 — "판" 절)는 띄우고 기다리지 않으며, 물음은 답이 없으면 기본값으로 지나간다:
- ① "공증인 견습 아델레"의 넷(1막 끝 뒤 판 셋 · 6장 열쇠)이 새 그림, 1장만 1막 그림 — 기본 "이대로". 대안 "6장부터만" — 뼈대가 6장의 `client_name`을 가르는 일이 먼저라 뼈대 몫으로 넘긴다(BACKLOG 101b-n, 이 계획은 경로 셋을 되돌리는 덧커밋만).
- ② 토시의 칠(쪽빛 회색) — 기본 "이대로". 대안 "생리넨" `#B5AE9C`(0장 칠 옮김 — 그림 · 감은 눈 장 · MANIFEST sha256의 덧커밋).
- ③ 소품의 그림(손 그림이면: 생성으로 다시 그릴까 / 생성이면: 이대로) — 기본 "이대로". 대안은 남은 몫 안의 생성(같은 계획의 덧커밋), 몫이 없으면 BACKLOG.
- ④ 같은 사람으로 보이는가(얼굴 · 머리 · 망토가 바이트로 같음을 판에 적는다) — 기본 "이대로".
- 버린 길: 후보 둘과 막는 판 — 바뀜 그림은 바꿀 칸이 정해져 있어 고를 거리가 좁다.

8086. **커밋의 차례**: C0(계획) → C1(`clientprops.ps1` · README — 코드만, Godot 0 · 생성 0) → [판 S0 — 저장소를 고치지 않는다] → C1b · C1c(생성 길만, 그 호출 전에) → C2(Spec `.psd1` · 그림 · 감은 눈 장 · `.import` · 데이터 · 테스트 · MANIFEST · 명세 · 바이블 — V3 `-Full` OK 트리) → C3(문서 · HANDOFF "합칠 수 있음"). 그림을 게임에 넣는 일(작업 6~8)은 판 S0(+S1)이 닫힌 뒤다.

8087. **애셋 기록**: `assets/MANIFEST.md` 의뢰인 절 69행 다음에 그림 줄(파일 · 쓰는 의뢰 넷 · 450×675 · 상태 `edited` · 출처 = `art/clients/adele.png`(sha256) + `docs/style/tools/clientprops.ps1 -Spec docs/style/samples/101b-client-adele-notary.psd1`(+ 생성 길이면 생성 원본 · 프롬프트 · thread) · Zone 상자 · "영역 밖 바뀐 화소 0 · 알파 같음 · 얼굴 바이트 같음" · 칠 · sha256 · 밉맵 끔), 74행 다음에 blink 줄(상태 `edited`, 출처 = `adele_notary.png` + `facetouch.ps1 -Overlay docs/style/tools/blink-adele.psd1`, "눈 상자 밖 바뀐 화소 0 · 알파 같음 · 눈 상자 안이 `blink/adele.png`와 같은 바이트", sha256). 생성 길이면 원본을 `docs/style/basis/client-adele-notary-props.png`로 올리고 `basis/README.md`에 한 줄("메인이 대신 고름 — 101b"), `docs/style/GENERATION.md`에 "계획 101b" 절. 손 그림 길이면 GENERATION.md에 "계획 101b — 0장(손 그림 길)" 한 줄. 명세에 팔레트 줄과 "계획 101b의 줄" 절(Zone · 지킴 · 칠 · 꼴 · 판정 줄 — 수치는 이 계획 그대로), 바이블 4절 "의뢰인" 문단(183행) 끝에 한 줄 · 8절 팔레트에 새 칠, 쓸 만한 배운 것이 있으면 13.8에 한 줄.

## 판

작업 폴더 `%TEMP%\bravi-101b\`. 판의 장은 sonnet 에이전트가 만들고, 메인은 판정 줄만 받는다.

| 판 | 무엇을 나란히 | 굳은 확인(수) | 눈 확인(새 sonnet 에이전트 — S5만 playtester) |
|---|---|---|---|
| **S0** 손 그림(0장 — 작업 3) | ① 1막 `adele.png` · 새 장 나란히(450, 그리고 소품 · 팔뚝의 4배 조각) ② 바뀐 화소 지도(원 그림과 다른 화소를 한 색으로 — Zone 상자 선 · 지킴 상자 선을 겹침) ③ 카운터 합성(방 + 의뢰인 자리 (80, 120) 300×450 + 앞 띠, 게임 크기) ④ 서류를 든 의뢰인 줄 — 프루덴차(장부 · 편지) · 안셀모(두루마리) · 타데오(가방) · 니노(깃펜) · 피포 · 새 장 ⑤ 토시 칠 둘(시안 · 대안)의 팔뚝 조각 | **A 바이트**: `clientprops -Verify` `outside_zone_changed=0 · protect_changed=0 · alpha_changed=0 · rederive=same`, `facetouch -Verify … -Allow <Zone>` `outside_changed=0`, 두 번 돌린 `final.png`의 sha256 같음. **B 자리**: 소품 덩이 아래 끝 ≤ 600행 · 위 끝 ≥ 턱 + 0.4 Fh · 얼굴 상자와 겹침 0. **C 부류 덩이**: 종이(`--cl-ribbon` 부류) · 병(`--st-wood` 부류) · 토시(`--ad-oversleeve` 부류) 덩이가 각각 있다. 토시 부류 화소 ≥ 1막 그림의 영역 ① 안 소매 부류 화소의 50%, 두 팔뚝 모두에 덩이. 소매 부류가 팔뚝마다 양 끝에 남음(INFO). 붉은 덩이(345~15° · S ≥ 55%) 0. 소품 · 토시 점유 각각 기록(10% 이상이면 8076의 규칙). **D 같은 자**: clientmeasure의 얼굴 상자 · 턱 · Fh · 머리 위 솟음 · 어깨 · d2 · 구멍이 1막 그림과 같다(굵은 팔뚝은 같거나 INFO) | ⓐ "두 장의 다른 곳을 모두 적어라"(규칙 32행 — 이름은 가린다): 토시 · 꾸러미 · 끈 · 잉크병 밖의 다름이 0. ⓑ 새 장만 보고 "무엇을 하는 사람인가" — 서기 · 기록 · 공증 쪽으로 읽힘. ⓒ 토시가 붕대 · 갑옷 · 팔찌 · 장갑으로 읽히지 않는다. ⓓ 꾸러미가 책 · 장부 · 편지 한 장으로, 병이 술병 · 약병 · 등불 · 무기로 읽히지 않고, 글자 · 봉랍 · 깃펜이 없으며 ④의 다섯과 소품이 겹쳐 보이지 않는다. ⓔ **화풍**: 얹은 것이 같은 손으로 그린 것처럼 보인다(선 굵기 · 선 색 · 그림자 한 단 · 가장자리) — "오려 붙인 그림 같다"면 걸림. ⓕ 카운터 합성에서 소품이 앞 띠에 묻히지 않고 얼굴 · 땋은 머리를 가리지 않는다 |
| **S1**(생성 길만 — 작업 4) | 생성 원본 · 바탕 지운 장 · 맞춘 장 · `Paste` 뒤 장 · 바뀐 화소 지도 · 이음매 4배 조각 · 카운터 합성, S0의 ④ | S0의 A~D + `ALIGN=OK` · `scale_rel` 1 ± 0.03 · `seam_mean` ≤ 8 · `seam_p95` ≤ 24 · 붙인 덩이에 회색 바탕(d2) 20화소 이상 0 | S0의 ⓐ~ⓕ(ⓔ는 다시) + 이음매가 보이지 않는다(4배 조각) |
| **W** 감은 눈(8081 — 0장) | 새 그림 · 감은 눈 장 · 1막 감은 눈 장의 눈 상자 4배 조각 | `-Verify` `outside_changed=0`(Allow 160,261,258,278) · 눈 상자 안 바이트가 `blink/adele.png`와 같음 · 알파 같음 | 없음(1막 장의 눈을 그대로 씀) |
| **판 101b** 띄움(막지 않음 — 8085) | `%TEMP%\bravi-101b\board-101b.html` 한 장: 1막 · 새 장 카운터 합성(게임 크기) 나란히, 바뀐 화소 지도, 팔뚝 · 소품 조각, 토시 칠 둘, 사연 첫 문장(6장 열쇠 · 1막 끝 뒤 판 하나), 굳은 확인 요약(A~D 수 · 길 — 손 그림 / 생성 · 쓴 장), 눈 확인 한 줄, 감은 눈 나란히, 8085의 물음 넷과 기본값. 맨 아래 서른다섯 한 줄 | — | 메인이 `start`로 띄우고 기다리지 않고 작업 6으로 간다. 답이 오면 8085의 길 |
| **S5** 게임(작업 8 — playtester) | 의뢰인 찍기 스물아홉(창 — `-Shots`) + UI 장 `counter-ch6-key`(창 — `run_ui_shots.ps1 -Filter counter-ch6-key`) + V1이 다르다고 낸 다른 UI 장 | `RESULT: OK (CLIENT SHOTS OK 29, 1280x720, …)`, `portrait,` 29줄이 모두 (80, 120) 300×450 ± 2 | `counter-adele-notary` · `counter-adele`(1장) · `counter-ch6-key`: 새 아델레가 이름 글 · 말풍선과 다투지 않고, 꾸러미 · 병이 앞 띠 위에 보이며, 1장 장은 1막 그림 그대로. 다른 UI 장이면 "공증인 견습 아델레가 서는가"(8083). `RESULT:`가 실패면 C2 전에 고친다. 눈에 걸린 것은 그림을 바꾸지 않고 판 101b 줄로 |

## 테스트(결정 8082 — 새 ID 없음)

줄 번호는 지금 트리의 것이고, 구현자 지시문에는 **상수 이름과 열쇠**로 적는다(뼈대와 합칠 때도 이름으로 맞춘다 — 106b의 tech 권고).

| ID · 파일 | 고침 |
|---|---|
| T77 · `tests/counter_art_tests.gd` `PORTRAITS` | 값 넷: `"notary_adele_kept.tres"` · `"notary_adele_failed.tres"` · `"notary_adele_declined.tres"`(50행) · `"circuit_adele.tres"`(54행)의 `"adele.png"` → `"adele_notary.png"`. `"sheath_adele.tres": "adele.png"`(22행)는 그대로. 열쇠 · 줄 수 그대로(T77의 의뢰 수 = `PORTRAITS` + `NO_PORTRAIT` 그대로) |
| T167 ① · 같은 파일 `RENAMED` · `NO_PORTRAIT` | 0줄(8073). 넷이 한 그림이라 ①이 지나고, `adele.png`에는 이름 하나만 남는다 |
| T167 ③ · 같은 파일 `NEW_THREE` · 바로 위 주석 | 배열 끝에 `"adele_notary.png"`. 주석 끝 "…, 106b의 둘." → "…, 106b의 둘, 101b의 하나(아델레의 바뀜 그림)." |
| T455 ③ · `tests/chapter_tests.gd` 6장 블록(1299행) | `kc.client_portrait.resource_path.get_file() == "adele.png"` → `"adele_notary.png"`, 글 "[③] 열쇠 의뢰의 그림이 adele.png가 아니다" → "… adele_notary.png가 아니다". 1300행(이름이 `notary_adele_kept`와 같음) · 250행(1장 → `adele.png`) 그대로 |
| T866 · `tests/ambient_motion_tests.gd` `BLINK_BOXES` | `"adele.png"` 줄 바로 다음에 `"adele_notary.png": Rect2i(160, 261, 99, 18),`(8081 — 깜빡임을 붙이지 못했으면 0줄) |
| T176 · T198 ⑨ · T510 | 고침 0 — 폴더의 PNG를 다 보고(d2), 그림이 하나 늘어도 문턱(≥)만 본다, 시험 의뢰에 아델레 없음 |
| 찍기 · `tests/client_shots.gd` `SHOTS` | 끝(`counter-pasqua` 다음)에 `["counter-adele-notary", "res://data/commissions/story/circuit_adele.tres"],`. 머리 주석 "의뢰인 스물여덟의" → "의뢰인 스물아홉의", "106b가 둘을 더했다" → "106b가 둘을, 101b가 아델레의 바뀜 그림 하나를 더했다" |
| 찍기 · `tests/run_client_shots.ps1` | `$count = 29`. 머리 주석의 "(28 shots - … plan 106b two)" → "(29 shots - … plan 106b two, plan 101b one)", "CLIENT SHOTS OK 28" → "29", "twenty-eight" → "twenty-nine"(두 곳). ASCII · BOM 없음 |

## 작업 목록

차례대로 한다. 완료 확인은 메인의 diff · 파일 읽기, 재기 도구의 판정 줄, check.ps1의 요약이다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기**(고치지 않는다). ① 가지 `art-101b`, `git status` 깨끗, 머리 `b59b60d`(또는 그 뒤의 C0). 아델레 다섯 의뢰의 8행 · `client_name`을 Grep(근거 표와 같은가). ② 이 나무와 공용 `stage6-content`(`git grep` — 읽기만)에서 8073~8087 · `adele_notary` · `--ad-oversleeve` · `101b-` · `clientprops`가 없는가. ③ `adele.png` · `blink/adele.png` · `basis/client-adele.png`의 SHA-256(앞 둘이 MANIFEST 69 · 74행과 같은가), `~/.codex/config.toml`의 해시. ④ **재기**(sonnet 에이전트 — `%TEMP%\bravi-101b\task0.md`): `clientmeasure.ps1`로 adele.png의 얼굴 상자 · 턱 · Fh · 머리 위 솟음 · 어깨 · 굵은 팔뚝 · d2 · 구멍(`-Pal`은 명세 1753행의 칠), 소매 부류(`#7A6A58` / `#665747`)의 덩이 · 상자 · **점유**(토시가 10%를 넘을지 — 8076)와 그 가운데 팔뚝이 아닌 드레스 몸판 덩이의 자리, 두 손 · 땋은 머리 · 두건 말림 · 망토 위쪽의 상자, 테두리 칠과 굵기(팔 · 망토의 바깥 선), 팔짱 아래 · 보는 쪽 오른쪽 팔꿈치 둘레의 빈 망토 · 드레스 자리(꾸러미 · 병이 들어갈 곳 — 600행 위). 이것으로 **Zone · Protect 상자, Recolor · Behind 다각형, Shapes 첫 좌표의 시안**(`spec-v0.psd1`)을 낸다. ⑤ 토시 점유가 10% 이상이면 `--ad-oversleeve` 시안을 106b의 색 표(`%TEMP%\bravi-106b\` — 없으면 `clientmeasure` 대표 면 줄로 서른넷을 다시 잼)에 견준다. ⑥ `check.ps1 -DryRun`("확인" 절). ⑦ 뼈대와 겹침 명령("합치는 쪽에 알릴 것") | `%TEMP%\bravi-101b\task0.md` · `spec-v0.psd1` | 일곱 답이 기록에 있다. 영역이 지킴과 겹치지 않는 시안이 섰다. 시안이 규칙에 걸리면 옮긴 값과 까닭(8076a) |
| 1 | **도구 `clientprops.ps1`**(구현자 — Sonnet, 8079의 명세를 지시문에 그대로. `Paste`는 아직 쓰지 않는다). `docs/style/tools/README.md`에 한 줄 | `docs/style/tools/clientprops.ps1` · `README.md` | 구현자 보고 + 메인의 실행 넷(모두 저장소 밖 `-Out`): ① 빈 Spec(Zone만) → `clientprops -Verify`가 `outside_zone_changed=0 · protect_changed=0 · alpha_changed=0`이고 `facetouch.ps1 -Verify -Allow <Zone>`가 `outside_changed=0 · inside_changed=0`(디코드한 화소가 `adele.png`와 모두 같음 — 파일 sha는 견주지 않는다) ② `spec-v0.psd1` → `outside_zone_changed=0 · protect_changed=0 · alpha_changed=0` ③ 두 번 돌린 sha256 같음 · `-Verify` `rederive=same` ④ Zone과 Protect가 겹친 Spec · 저장소 안 `-Out`은 멈춤. ASCII(비 ASCII 바이트 0) |
| 2 | **C1 커밋** — 1의 파일(Godot 0 · 생성 0) | — | `git status` 깨끗 |
| 3 | **판 S0(0장)**. sonnet 준비 에이전트가 `spec-v0.psd1`로 그리고 판 S0의 장과 굳은 확인을 낸다(`measure-S0.txt` · `board-S0.png`), 새 sonnet 눈 에이전트가 ⓐ~ⓕ. 걸린 줄은 8084 ②의 길로 Spec만 고쳐 다시(세 번까지 — 판마다 새 에이전트). 토시 칠 둘(시안 · 대안)을 ⑤에 함께 보이고 ⓒ로 고른다 | 작업 폴더의 `spec-v<n>.psd1` · `final.png` · `board-S0*.png` · `measure-S0*.txt` | A~D 모두 PASS, ⓐ~ⓓ · ⓕ PASS. ⓔ PASS → 작업 5로(생성 0장). ⓔ만 FAIL → 작업 4. 그 밖의 FAIL이 셋째에도 남음 → 멈춤(8084 ②) |
| 4 | **(생성 길만) 알림 → C1b · C1c → 생성**(8077 · 8078 · 8084 ③). 사용자에게 장 수를 알리고 판 S0 장을 `start`로 띄운다(물음 아님 — 그 자리에서 반대하면 멈추고 이 계획을 고친다). 프롬프트를 쓰고 C1b, 구현자가 `Paste`를 더하고 메인의 실행 ①~④를 다시 + `Paste`가 Zone 밖에 놓지 않음을 `-Verify`로 → C1c. `-DryRun` 확인 뒤 생성 1장 → 바탕 지우기(`measure.ps1`) → `Paste`가 얼굴 덩이로 450 공간에 맞춤(`fitclient.ps1`을 거치지 않음 — `facetouch.ps1` `Stamp`의 꼴) → 판 S1(새 sonnet 둘). 걸리면 다시 그리기(상한 3). 그 밖에는 저장소를 고치지 않는다 | 로컬 `docs/style/generated/101b-adele-notary-props*.png`, 작업 폴더의 `measure-S1*.txt` · `board-S1*.png` · `gen-log.md` | 판 S1의 판정 줄. 호출 전후 `git status` 깨끗(C1b · C1c 뒤). 쓴 장 ≤ 3. 넘지 못하면 8084 ④ |
| 5 | **판 101b 띄움**(8085). sonnet 에이전트가 `board-101b.html`을 만들고(감은 눈 칸은 작업 6 뒤에 채워 다시 띄움) 메인이 `start`로 띄운다. 기다리지 않는다 | `%TEMP%\bravi-101b\board-101b.html` | 띄웠다는 기록이 `gen-log.md`(없으면 `task0.md` 끝)에 있다 |
| 6 | **그림 · 감은 눈 장을 게임에**. 넣을 Spec → `docs/style/samples/101b-client-adele-notary.psd1`, 저장소 경로의 Spec으로 다시 돌린 `final.png` → `assets/art/clients/adele_notary.png`(판에서 본 장과 sha256 같음). 판 W(8081) → `assets/art/clients/blink/adele_notary.png`. 생성 길이면 원본을 `basis/`에 · `basis/README.md` 한 줄. MANIFEST 두 줄 · 명세(팔레트 줄 · "계획 101b의 줄") · 바이블(4절 한 줄 · 8절 칠) · GENERATION.md(8087) | 위 파일 | 해시 대조. `adele.png` · `blink/adele.png` · `basis/client-adele.png`의 해시가 작업 0 ③과 같다(1막 그림 0바이트 변경). 판 W 세 값 |
| 7 | **데이터 · 테스트**(구현자 — Sonnet, Edit로만, 다시 읽지 않기, 세션 폴더 밖이라 고칠 범위를 한 번 Read, 새 이름 Grep). 의뢰 넷의 8행 한 줄씩(8082 — 지시문에 파일 넷의 경로 · "8행의 경로 낱말만, `load_steps` · id · 다른 줄 0"), "테스트" 절의 표(상수 이름 · 열쇠로) | `data/commissions/story/circuit_adele.tres` · `data/commissions/variants/notary_adele_kept.tres` · `_failed` · `_declined`, `tests/counter_art_tests.gd` · `chapter_tests.gd` · `ambient_motion_tests.gd`(붙였을 때) · `client_shots.gd` · `run_client_shots.ps1` | 의뢰마다 diff 한 줄, `sheath_adele.tres` diff 0, 메인이 `adele_notary.png`를 `data/`에서 Grep(넷). 테스트 diff가 표의 줄뿐. `run_client_shots.ps1`은 ASCII · BOM 없음. `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `tests/golden/` diff 0 |
| 8 | **V1 → `.import` 봄 → V2(판 S5) → V3 `-Full` → C2 커밋**("확인" 절). C2 = Spec · 그림 · 감은 눈 장 · `.import` · (생성 길이면 원본 · `basis/README.md`) · MANIFEST · 명세 · 바이블 · GENERATION.md · 의뢰 넷 · 테스트. V3 뒤에 트리를 고치면 V3를 다시 | — | "확인" 절의 기대 요약. C2의 트리가 V3가 OK를 낸 트리와 같다 |
| 9 | **문서 → C3 커밋 → 멈춤**. 아래 "커밋" 절의 C3. 곁 세션의 HANDOFF에 "합칠 수 있음 · 끝 커밋"을 적고, 다음 곁 계획은 사용자가 고른다(109b · G06b · 104b2 · 106b2 — 메모리의 곁 갈래 줄) | 문서 | `docs/style/tools/check027.ps1`의 못 찾은 수 0. 10장 형식의 보고. `git status` 깨끗 |

## 확인(결정 8083)

명령은 모두 `C:\godot\bravi-arttools`에서, check.ps1은 전경(PowerShell timeout 600000)이고 요약만 읽는다. 이 기계는 매 명령의 같은 줄 앞에 `$env:BRAVI_CHECK_FG_SEC='480';`를 건다.

- **작업 0 ⑥**: `$env:BRAVI_CHECK_FG_SEC='480'; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn art101b -DryRun` → Godot 0. `check:` 줄의 바탕(믿는 트리 — 106b의 V3 `-Full` 트리면 좁게 고른다)과 바뀐 경로를 적고 V1의 기대 수를 그에 맞춘다.
- **V1**(작업 7 뒤): `$env:BRAVI_CHECK_FG_SEC='480'; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn art101b -Budget 300` → 기대 요약: `import: OK`, 고른 테스트 ALL PASS(`counter_art_tests`(T77 · T167 · T176) · `chapter_tests`(T455) · `ambient_motion_tests`(T866) · 의뢰 폴더를 읽는 테스트 — 수는 그 실행의 고름 줄 그대로), `storygold` · `storygold100` SAME, UI는 `counter-ch6-key`만 diff(8083 — 다른 장이 diff면 8083의 길), 마지막 줄 `CHECK: OK`. `PARTIAL`이면 같은 명령을 다시. 끝나면 메인이 `git status`로 새 `.import`(그림 · 감은 눈 장)를 보고 `uid=` · `mipmaps/generate=false`를 Grep(`assets/art/clients/adele.png.import`와 같은 꼴).
- **V2 = 판 S5**(playtester): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name art101b -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받은 뒤 이름을 넘긴다. playtester는 ① `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_client_shots.ps1 -Shots %TEMP%\bravi-101b\shots`를 한 번(창) 돌려 `RESULT: OK (CLIENT SHOTS OK 29, 1280x720, …)`와 `portrait,` 29줄을 보고 ② `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_ui_shots.ps1 -Filter counter-ch6-key -Shots %TEMP%\bravi-101b\ui`(V1이 다르다고 낸 장이 더 있으면 `-Filter`에 쉼표로 더함)를 한 번, ③ "판" 절 S5의 눈 확인. 끝나면(실패해도) 메인이 `-Release`.
- **V3**(C2 직전, `.import`가 든 마지막 트리): `$env:BRAVI_CHECK_FG_SEC='480'; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn art101b -Full -Budget 300`을 OK까지(PARTIAL이면 다시) → 기대 요약: 테스트 ALL PASS(수는 106b의 V3 `-Full`(k1-4f849ca)과 같음 — 새 ID 0) · 스모크 · 카운터 · 걸음 골든(`storygold` · `storygold100` · `storygold500`) SAME · 상대 57 · 패턴 · UI(V1 트리를 바탕으로 SAME, 또는 V1과 같은 장만 diff) · `CHECK: OK`. 이 트리로 C2를 만든다. C3는 문서만이라 더 돌리지 않는다.
- 돌리지 않는 것: verifier · 봇 단계(`-Bots` — 새 상대 · 새 규칙이 아니다) · 녹화(`run_motion_reel.ps1` — 깜빡임은 T866이 덮고, 녹화 장면의 손님은 피포 · 베아트리체).
- 다르면: 테스트 FAIL은 `fail:` 줄과 `logs:`의 걸음 로그로 원인을 좁혀 고치고(그림 · 데이터 · 테스트 표 안), 골든이 다르면 멈춘다(그림은 걷기 · 기록에 닿지 않아야 한다). UI diff는 8083의 길.

## 커밋

- C0 — 계획(메인).
- C1 — `docs/style/tools/clientprops.ps1` · `docs/style/tools/README.md` 한 줄(Godot 0 · 생성 0).
- C1b · C1c — 생성 길만: 프롬프트 · `Paste`(그 호출 전에).
- C2 — Spec `.psd1` · 그림 · 감은 눈 장 · `.import` · (원본 · `basis/README.md`) · MANIFEST · 명세 · 바이블 · GENERATION.md · 의뢰 넷 · 테스트. V3(`-Full`) OK 트리.
- C3 — 문서:
  - `docs/DECISIONS.md` 끝에 "계획 101b" 절 8073~8087(+ 덧줄 · 실행 줄 — 길(손 그림 / 생성), 쓴 몫, Zone 상자, 잰 점유, 토시 칠, 판 S0 회수, 깜빡임, UI diff 장, V1 · V3 요약).
  - 보고서 `docs/reports/101b-adele-act2-portrait.md`(4번에 "메인이 대신 고른 것"과 판 101b의 물음 넷).
  - `docs/rules/commissions.md` 16행 `client_portrait` 문단 끝에 한 문장: "계획 101b가 공증인 견습 아델레의 바뀜 그림 `adele_notary.png`(1막 그림의 바이트 위에 토시 · 서류 꾸러미 · 잉크병만 얹음)를 더해 그림 서른다섯 — 같은 사람이라도 직함(`client_name`)마다 그림 하나(T167 ①), 1장의 니노의 누이 아델레는 `adele.png`."
  - `docs/style/act2-faces.md` 353행(adele "쓰는 파일") 끝에 "— **101b 끝**(결정 8073, 그림 `adele_notary.png` — `circuit_adele` · `notary_adele_*` 셋)" 한 구절(덧붙임만).
  - `docs/HANDOFF_BOARDS.md` — 판 101b의 줄(물음 넷 · 기본값 · 띄운 HTML 경로).
  - `docs/BACKLOG.md` — 새 줄이 있으면 `101b-n`(판 S0 ⓔ로 넘긴 손 그림 · 깜빡임을 못 붙임 · 물음 ①의 "6장부터만"이 오면 뼈대 몫).
  - `docs/PROGRESS.md` 끝, 이 곁 세션 폴더의 `docs/HANDOFF.md`(그림 곁 문단 — "101b 끝 · 가지 `art-101b` 끝 커밋 · 합칠 수 있음 · 판 101b 열림", 앞 문단은 `docs/HANDOFF_HISTORY.md` 머리로). `CLAUDE.md` · 로드맵 097의 `b` 끝 표시는 뼈대가 합칠 때 단다(097 413행).
  - 긴 문서(DECISIONS · PROGRESS · BACKLOG · HANDOFF)는 통째로 읽지 않는다 — 끝 몇 줄 · Grep한 자리만.

## 합치는 쪽에 알릴 것(뼈대 — C3의 HANDOFF 문단에 옮긴다)

뼈대(작업 폴더 `C:\godot\bravi-096e2`, 가지 `story-109` 이후)가 `art-101b`를 합칠 때 겹칠 수 있는 파일. `art-101b`는 `art-106b`(= `tools-art` · `art-100b` · `art-104b` · 뼈대 `story-106`)를 통째로 담는다. **메인이 작업 0 ⑦ 또는 C3 전에 볼 명령**(읽기만, 결과는 HANDOFF 문단에 한 줄로 — 가지 이름이 다르면 먼저 `git -C C:\godot\bravi-arttools branch --list "story-1*"`):

`git -C C:\godot\bravi-arttools diff --stat story-106 story-109 -- data/commissions/story/circuit_adele.tres data/commissions/variants/notary_adele_kept.tres data/commissions/variants/notary_adele_failed.tres data/commissions/variants/notary_adele_declined.tres tests/counter_art_tests.gd tests/chapter_tests.gd tests/ambient_motion_tests.gd tests/client_shots.gd tests/run_client_shots.ps1 tests/ui_shots.gd assets/MANIFEST.md docs/style/STYLE_SPEC.md docs/STYLE_BIBLE.md docs/style/act2-faces.md docs/rules/commissions.md`

- 데이터: 의뢰 넷의 8행 경로 낱말 하나. **`notary_adele_*` 셋은 꾸러미가 넘긴 파일이 아니다**(088b의 판) — 뼈대가 그 파일의 그림 줄을 고쳤다면 이 계획의 값(`adele_notary.png`)이 이긴다, 글 줄은 3방향. 뼈대가 "공증인 견습 아델레"로 서는 새 의뢰를 더했다면 합친 나무에서 그 그림 줄도 `adele_notary.png`여야 T167 ①이 지난다.
- `tests/counter_art_tests.gd`: `PORTRAITS`의 값 넷(열쇠로 맞춤), `NEW_THREE`(덧붙임 — 두 쪽 다 남김), `RENAMED` · `NO_PORTRAIT` 0줄(뼈대의 것 그대로). 줄 번호가 아니라 상수 이름으로.
- `tests/chapter_tests.gd` T455 ③의 `circuit_adele` 그림 한 줄 — 뼈대가 T455를 고쳤으면 이 한 줄만 3방향.
- `tests/ambient_motion_tests.gd` `BLINK_BOXES`(덧붙임), `tests/client_shots.gd` · `run_client_shots.ps1`(찍기 수 — 합친 나무에서 다시 셈).
- UI: `counter-ch6-key`의 장이 새 그림으로 달라진다 — 뼈대 쪽 `-Full`의 바탕이 이 장을 diff로 내는 것이 맞다.
- 그림 · 기록: `assets/art/clients/adele_notary.png` · `blink/adele_notary.png`(+ `.import`), `assets/MANIFEST.md`, `docs/style/`(명세 · GENERATION · samples · tools(`clientprops.ps1` 새 파일) · (prompts · basis)), `docs/STYLE_BIBLE.md` 4 · 8절 — 덧붙임끼리는 두 쪽을 다 남긴다.
- 0줄: `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `sheath_adele.tres` · `tests/duel_stats.gd` · `tests/impact.psd1` · `tests/story_tables.gd` · 골든.

## 위험

- **R1 T167 ①이 깨진다**(같은 직함에 그림 둘): → 넷을 한 번에 바꾼다(8073), V1의 T167이 잡는다. 뼈대가 같은 직함의 의뢰를 더하면 합칠 때 그 줄도(위 절).
- **R2 손 그림 소품이 오려 붙인 그림처럼 보인다**(G05에서 도구 획이 졌다): → 판 S0 ⓔ, 걸리면 생성 길(상한 3), 그래도 안 되면 손 그림 장을 넣고 판 101b ③.
- **R3 토시가 붕대 · 갑옷 · 팔찌로 읽힌다**: → 쪽빛 회색(흰 · 크림 아님) · 양 끝에 원래 소매가 남음 · 경계 선, 판 S0 ⓒ, 대안 칠(8084 ⑤). 자의 한계로 넘기지 않는다.
- **R4 소품이 앞 띠에 묻힌다**(106b-4): → 아래 끝 ≤ 600행 굳은 확인 · S0 ③ 카운터 합성 · S5.
- **R5 꾸러미가 팔 뒤로 안 들어가고 팔 테두리에 틈 · 겹침이 남는다**: → `Behind`의 부류 + Grow(2~3px, 작업 0이 잰 테두리 굵기), S0 4배 조각 · ⓔ. 고치는 것은 Spec 좌표뿐(0장).
- **R6 도구가 영역 밖을 건드린다**(구현자의 실수): → 두 도구의 따로 잰 0(8080), 두 번 돌린 해시, 1막 그림 해시 대조(작업 6). 0이 아니면 그림으로 넘기지 않는다(8084 ①).
- **R7 아델레가 서지 않는 UI 장이 달라진다**: → 8083의 길(흔들림 확인 뒤 멈춤).
- **R8 감은 눈 장이 1막 장과 다르게 나온다**(덮개의 지우기가 같은 행의 상자 밖 살빛을 읽는다): → 그 행(261~278)은 얼굴 안이라 지킴 상자에 들고 바이트가 같다 — 판 W ②가 잰다. 어긋나면 깜빡임 없이 넣는다(8081).
- **R9 생성 장이 1막 그림과 맞지 않는다**(편집이 아니라 다시 그림 — 8078): → 얼굴 덩이 맞춤 · `ALIGN` · 이음매 수, 영역 밖은 원래 바이트라 몸은 바뀌지 않는다. 맞지 않으면 다시 그리기 또는 8084 ④.
- **R10 뼈대와 겹친다**: 위 "합치는 쪽에 알릴 것".

## 되돌리기

- 쉽다. 그림을 빼면: 의뢰 넷의 8행을 `adele.png`로, `PORTRAITS` 값 넷 · T455 ③ 한 줄을 되돌리고, `NEW_THREE` · `BLINK_BOXES` · 찍기 한 줄을 빼면 지금과 같다(`RENAMED`를 건드리지 않았으니 그대로 맞는다). 그림 · 감은 눈 장 · Spec · 도구는 남아도 해가 없다(T167 ②가 "어느 의뢰도 쓰지 않는다" INFO).
- 칠만 바꾸는 것(판 101b ②)은 Spec의 `To` 한 칸 → 같은 도구로 다시(0장) — 그림 · 감은 눈 장 · MANIFEST sha256의 덧커밋.
- "6장부터만"(판 101b ①의 대안)은 뼈대가 6장의 이름을 가른 뒤 `notary_adele_*` 셋의 8행과 `PORTRAITS` 값 셋을 되돌리는 덧커밋.

## 넘기는 것

- **뼈대**: 다음 계획의 작업 0에서 `art-101b`를 합친다(097 413행). 위 "합치는 쪽에 알릴 것".
- **6장 이후 · 11장의 글(121 — 11장 증인 후보)**: 글이 아델레를 그릴 때 이 그림을 따른다 — 1막의 망토 · 땋은 머리 · 팔짱 그대로, 두 팔뚝에 쪽빛 회색 토시, 팔짱 뒤에 끈으로 묶은 서류 꾸러미, 그 끈에 매달린 작은 잉크병. 깃펜은 없다.
- **118b(니노의 바뀜 그림 — 펜 · 장부 · 손의 자세)**: `clientprops.ps1`(Zone · Recolor · Shapes · Behind · `Paste`)을 그대로 쓸 수 있다. 다만 "손의 자세"는 팔 모양을 바꾸므로 영역이 몸에 닿는다 — 이 계획의 "알파 0바이트 변경"은 거기서 성립하지 않을 수 있다(118b가 정함). 아델레의 소품(꾸러미 · 잉크병)과 니노의 펜 · 장부가 한 화면에서 겹쳐 보이지 않게 그 계획이 견준다.

## 사용자 결정 필요

- **꼭 정할 것 없음**(결정 8073~8087은 메인이 대신 고름 · 임시).
- **알림(묻지 않음)**: 소품은 손 그림 먼저(0장). 판 S0의 화풍 물음이 걸릴 때만 생성 1장(상한 3), `gpt-6.2-sol` · `high` — 첫 호출 전에 판 S0의 장 한 장을 띄운다. 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다.
- **판 101b(막지 않음 — 답이 없으면 기본값)**: ① 공증인 견습 아델레의 넷(1막 끝 뒤 판 셋 + 6장 열쇠)이 새 그림, 1장만 1막 그림 — 기본 이대로(대안 "6장부터만"은 뼈대가 6장의 이름을 갈라야 함) ② 토시 칠 쪽빛 회색 — 기본 이대로(대안 생리넨, 0장) ③ 소품의 그림 — 기본 이대로(대안 남은 몫의 생성) ④ 같은 사람으로 보이는가 — 기본 이대로. 답에 따라 달라지는 것: ①은 의뢰 셋 · `PORTRAITS` 값 셋의 덧커밋(+ 뼈대의 일), ②는 그림 · 감은 눈 장 · MANIFEST sha256의 덧커밋, ③은 생성 1장과 같은 덧커밋.
- 단계: 9장의 단계를 넘지 않는다(진행 중 ① 2막 로드맵의 곁 계획).
