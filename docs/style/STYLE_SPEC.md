# 화풍 명세

3단계의 기준 화풍을 말과 값으로 적은 것이다. 규칙·판정·만드는 길은 `docs/STYLE_BIBLE.md`에 있고, 이 파일은 값의 원본·경위·프롬프트 블록의 원문이다(결정 242). 값이나 블록을 고치면 이 파일을 먼저 고치고 바이블의 옮긴 줄도 함께 고친다.

- 근거: 계획 021 견본에 대한 사용자 답(2026-11-21, `docs/DECISIONS.md`). "svg로 만든 이미지 스타일에 훨씬 가까워"이므로 기준 화풍은 SVG 견본이다. 다리는 A·B를 섞어 "선은 깔끔하게 칠은 바랜색으로" 한다(결정 194·195).
- 계획 023에서 화풍·품질·게임 제약으로 나눠 다시 썼다. 근거: 2026-11-21 사용자 답("그림체 즉 화풍을 베껴서 새로운 그림을 그려달라는거지 원래 있던 그림을 조금만 바꿔달라는게 아니었어. 조금 더 게임에 쓸 수 있을 정도로 퀄리티를 높여서 다시 그려달란거였어." 품질의 정도는 "완성된 만화 일러스트"). 결정 202·203.
- 기준 견본: `docs/style/samples/022-mix.html`(섞기). 값은 그 파일의 `:root`와 같다.
- **사용자가 고른 길(계획 023, 2026-11-22. 결정 209)**: 아홉 장의 인물 시험 끝에 정해졌다. 이 파일에서 서로 어긋나는 말이 있으면 이 줄이 앞선다.
  1. 섞은 SVG 견본(`generated/in/022-in-*`)을 **화풍의 참고 그림**으로 넣는다. 말만으로는 SVG의 꼴이 옮겨지지 않았다(R1a·R1b는 둥글둥글, R1c는 각짐).
  2. 꼴과 디테일의 양은 **섞은 SVG만큼 단순하게** 둔다. 올리는 것은 만듦새(비례, 이음매, 물건을 쥔 손)다. 2부(품질)의 표는 이 한도 안에서 읽는다.
  3. 디테일은 **조금만** 더한다: 고른 그림을 바탕 그림으로 넣고 "실루엣은 그대로, 안쪽에 이것만"이라고 적는다(P-KEEP·S-KEEP). 실루엣이 화소 단위로 지켜진다.
  4. 전신 그림의 자세는 여유롭게 결투에 임하는 자세이고 **팔다리는 굽히지 않는다**. 표정은 자신 있는 미소(R1e·R1i). 게임에 쓸 파츠(정면, 떨어진 팔)는 파츠 시트에서 따로 그린다(3부). 파츠 시트의 첫째 머리가 이 얼굴이다(계획 024).
  5. 선은 고르고 굵게(가운데 × k 5.0~5.6. 섞은 SVG의 5.2와 같다). 바지는 밝힌 값(`#836850`).
  - 기준 그림(로컬): 인물 `generated/023-R1i-bartolo-front.png`, 무대 `023-R2-stage-alley.png`, 의뢰인 `023-R3-client-clara.png`. 프롬프트는 `prompts/023-R1h`·`R1i`·`R2`·`R3`.
- **프롬프트는 이 파일 끝의 블록을 글자 그대로 옮긴다.** 고칠 때는 이 파일을 먼저 고치고 프롬프트에 다시 옮긴다.
- 단위는 상대의 파츠 단위(목~골반 = 200)다. 화면 px은 교전 ×0.85, 멀리 ×0.55다.

# 1부. 화풍 — 남기는 것

새 그림이 SVG 견본과 같은 집안으로 보이게 하는 것이다.

## 다리 섞기

| | A (020) | B (020·021) | **섞기 (022)** |
|---|---|---|---|
| 선 색 | `#1E1A17` | `#3B2A1E` | **`#3B2A1E`** |
| 바깥 선 | 6 | 4.6 + 거친 필터(`inkline`) | **5.2** |
| 안 선(×0.55) · 눈썹(×1.35) | 3.3 · 8.1 | 2.5 · 6.2 | **2.9 · 7.0** |
| 필터 | 없음 | `inkline` | **없음** |
| 칠·그림자 | 맑은 색 | 바랜 색 | **B 그대로** |

- 끝과 꺾임은 둥글다. 굵기는 한 선 안에서 변하지 않는다.
- 화면에서 교전 바깥 4.4px·안 2.5px, 멀리 2.9px·1.6px이다. 5.2로 확정했다(결정 216. 생성 그림은 가운데 × k 5.0~5.6을 겨냥하고 3.6~7.8을 받는다. 필터를 뺀 B는 가늘어 보이고 A의 6은 무거웠다).
- 생성 그림에서는 "고르고 굵은 선, 1024 폭에서 약 10화소"라는 말로 옮기고 K2의 범위(가운데 × k 3.6~7.8)로 본다. 사용자 답(2026-11-21 B1): 첫 답은 R1b만큼 굵게(11화소, 4.7), R1c(8화소, 3.6)를 보고는 "좋다". 프롬프트의 말은 R1d부터 "약 8화소"다.

## 꼴 (2026-11-21 승인 B1의 답으로 더했다)

- 사용자 답(R1a·R1b를 보고, 원문): "나는 원래 그림의 직선같은 그림체가 좋았어 직금은 묘사하는 데에 집중해서 너무 둥글둥글해졌어. 원래의 그 둥글지만 직선을 살린 그림체로 그려야해."
- **둥근 모서리의 곧은 꼴**이 화풍이다. 덩이는 곧은 변과 평평한 옆면으로 짓고 모서리만 둥글린다(SVG 견본의 몸통·소매·바지·다리). 퍼프 소매, 풍선 같은 바지, 곱슬머리, 물결치는 윤곽처럼 부풀거나 굽이치는 꼴은 쓰지 않는다.
- 품질(2부)은 이 꼴 안에서 올린다: 디테일도 같은 단순한 꼴로 그리고, 주름은 두세 줄까지다.
- 사용자 답(R1c를 보고, 원문): "너무 각졌어. svg 그림체로 만들라니까". 곧은 변을 살리되 **각지지 않게** 한다: 둥근 사각형과 캡슐 같은 부드러운 꼴이다. 모따기한 다각형, 뾰족한 모서리, 면을 나눈 꼴은 쓰지 않는다. 말만으로는 SVG의 꼴이 옮겨지지 않아, R1d부터 섞은 SVG를 화풍의 참고로 넣는다("스케치를 넣는 길").

## 선

- **바깥 윤곽**: 닫힌 꼴마다 같은 굵기로 두른다. 멀고 가까움이나 빛의 쪽에 따라 굵기를 바꾸지 않는다.
- **안 선**: 바깥과 같은 색, 약 절반 굵기이고, 굵기가 변하지 않는다. (얼마나 그리는지는 2부.)
- **그림자에는 선이 없다**: 그림자 꼴은 칠 층에만 있다.
- **무대의 선**: 형태 윤곽만 긋는다. 가까운 것이 먼 것보다 조금 굵다(견본의 값: 가까운 집 모서리 4, 처마 3, 덧창·통 2~2.6, 먼 벽 1.6, 돌 1.4). 색은 `#3B2A1E`와 옅은 `#6B5440`. 조용한 구역(x 433~847, y 62~683)에는 선이 없다.

## 칠과 그림자

- **칠**: 한 면에 한 색, 평평하다. 그러데이션·질감·하이라이트가 없고, 인물의 칠에는 종이 결도 없다.
- **그림자 한 단계**: 같은 색조로 조금 어둡게 한다(저고리 `#5C6F7E` → `#4A5A67`, 살 `#EBC49F` → `#C98E66`, 모자 `#A5533F` → `#84422F`. 바지는 팔레트의 "어두운 옷의 밝기").
- **그림자의 꼴과 자리**: 빛은 왼쪽 위다. 그림자는 형태의 보는 쪽 오른쪽에 놓이는 단단한 경계의 한 단계 덩이다. (견본의 값: 몸통 x 34~71의 띠, 바지·스타킹의 오른쪽 띠, 소매 오른쪽 띠, 얼굴 오른쪽 초승달, 모자 꼭대기 오른쪽. 새 그림은 이 좌표를 따르지 않는다.)
- 머리털·수염·구두·허리띠는 선과 같은 `#3B2A1E`로 칠한 덩이다(선과 붙어 짙은 실루엣이 된다).
- 생성 그림에서는 그림자가 선보다 분명히 밝아야 한다(상태 색 필터의 문턱 Y 0.30. 결정 181). 그래서 큰 면의 그림자 hex를 프롬프트에 준다(결정 204).

## 얼굴과 비례

- **큰 머리**: 머리(목~정수리) 104, 몸(목~발) 370으로 머리가 몸의 약 0.28이다. 모자 45, 깃털은 옆으로 눕는다. 의뢰인은 허리 위라 머리가 더 커 보인다(카운터의 220×390 안에 머리 높이 140~155).
- **단순한 얼굴**: 작은 점 눈 둘(흰자·하이라이트 없음), 짧고 굵은 눈썹 둘, 작고 단순한 입, 단순한 코, 콧수염·턱수염은 머리털 색 덩이.
- **표정은 눈썹 각·눈 꼴·입 꼴로만 바뀐다.** 프롬프트에는 이 표에서 그 그림의 표정 줄을 말로 옮긴다.

  | 표정 | 눈썹 | 눈 | 입 |
  |---|---|---|---|
  | 대기 | 얕은 호 | 점 | 짧은 선 |
  | 거만함 | 평평 | 아래로 휜 반달 선 | 비스듬한 선 |
  | 자신 있는 미소 | 평평, 한쪽을 살짝 듦 | 점 | 한쪽이 올라간 짧은 선 |
  | 당황 | 높이 들림 | 흰자 원 안의 작은 점 | 작은 타원 |
  | 어지러움 | 비뚤어짐 | X | 물결 |
  | 화남 | 안으로 내려옴 | 점 | 이를 드러낸 네모 |
  | 집중 | 곧은 막대 | 한 눈 감음 | 곧은 선 |
  | 언짢음 | 안쪽이 내려옴 | 점 | 아래로 굽은 짧은 선 |
  | 근심 | 안쪽이 들림 | 점 | 작은 곧은 선 |
  | 깐깐함 | 곧은 막대 둘, 한쪽만 조금 높음 | 코안경 안의 점 | 곧은 짧은 선 |
  | 능청 | 눈 위로 늘어진 흰 덩이 둘 | 위로 굽은 짧은 선 둘 | 한쪽 꼬리만 올라간 짧은 선 |
  | 떠보기 | 한쪽은 높이 든 호, 다른 쪽은 낮은 곧은 막대 | 한쪽으로 몰린 점 둘(곁눈) | 양 끝이 같이 오른 다문 작은 호 |
  | 들뜸 | 둘 다 높이 든 호 | 점 | 크게 벌린 반달(아래가 둥글고 안은 선 색) |
  | 검사 | 한쪽은 바깥 끝이 들린 높은 곧은 막대, 다른 쪽은 안경테 윗선에 눌러 붙인 낮은 곧은 막대 | 둥근 렌즈의 아래쪽에 붙은 점 | 두 눈 사이보다 넓은 다문 긴 곧은 선 |
  | 실눈 | 평평한 짧은 막대 둘 | 짧은 곧은 가로선 둘(햇빛을 보는 실눈, 두 눈 다) | 굳게 다문 작은 곧은 선, 양 끝이 아주 조금 눌려 내려감 |
  | 질색 | 둘 다 높이 든 곧은 막대 | 위 절반을 곧은 눈꺼풀 선이 덮은 점 | 아래로 굽은 작게 오므린 호 |
  | 억울함 | 안쪽 끝이 들린 곧은 막대 둘, 한쪽이 조금 더 낮다(비대칭) | 점 | 따지며 말하는 중에 넓게 열린 입, 입꼬리가 내려간 아래가 넓은 둥근 사다리꼴(안은 선 색, 이는 보이지 않는다) |
  | 하소연 | 높이 든 곧은 막대 둘, 안쪽 끝만 조금 들림 | 점 | 입꼬리가 내려간 작은 둥근 입을 조금 엶(안은 선 색, 이는 보이지 않는다) |

- 실눈 · 질색 · 억울함은 의뢰인 셋(체칠리아 · 레안드로 · 넬라)의 표정이다(계획 054 결정 869). 실눈은 조는 얼굴이 아니라 고집이라 입 끝을 눌러 내리고, 억울함은 따지는 손님이라 이를 보이지 않는다. 화남(이를 드러낸 네모)은 결투 상대의 표정이라 의뢰인에게 쓰지 않는다.
- 하소연은 의뢰인 실비오(향신료 상인 — 계획 057 결정 971)의 표정이다. 서러운 장사꾼이지 우스개가 아니라 입을 작게 열고 입꼬리를 내린다. 억울함(넬라)과는 눈썹 안쪽 끝의 들림(넬라의 절반 아래)과 입의 폭(넬라의 0.7배 아래)으로 가른다(판 C0).
- 홍조, 땀방울, 눈물, 눈 하이라이트, 속눈썹, 입술 색, 볼의 빗금은 없다.

## 무대

- **큰 평면**: 가운데(x 240~1040)는 짙은 톤 덩이 몇 개를 맞대어 놓은 것이다(그늘 `#3A3027`, 밤하늘 `#3E4A55`, 땅 `#4E4336`, 벽 `#5E4C39`·`#54473A`·`#4A3F34`). 경계는 색 차이로만 읽힌다. 가운데 L은 0.07~0.08이다(짙되 검지 않다).
- **가장자리만 밝다**: 가까운 집·담은 양피지 `#E9D8B4`이고, 종이 결은 이 밝은 면에만 있다. 나무 들보 `#7A5232`, 덧창·통은 짙은 나무 `#4A3A2C`.
- **빗금은 띠로만**: 평행 빗금을 벽 모서리를 따르는 좁은 띠와 문 안쪽에만 둔다(견본의 값: 6px 간격, −35°, 1.1px, 폭 40). 교차 빗금은 쓰지 않는다.
- **벽을 덮는 결은 없다**: 벽돌·돌 결·회벽 금·나무결로 면을 채우지 않는다. (가장자리의 창틀·기와 한 줄 같은 형태 디테일은 2부.)
- **원근은 단순하다**: 곳은 실루엣으로 읽힌다(내민 위층과 간판, 우물·나무·대문, 지붕선·종탑).
- 극장으로 읽히는 것(아치·틀, 커튼, 구경꾼, 난간, 무대 조명, 모이는 바닥선, 거울 같은 날개)과 사람·동물은 없다(결정 190).

## 의뢰인과 카운터

- 의뢰인은 인물 규칙 그대로이고, 성격은 표정과 옷 하나·소품 하나로 읽힌다(클라라: 리본 모자·앞치마·핀 둘, 비토리오: 털깃·금 사슬·돈주머니).
- 카운터는 020 B의 배경 그대로다(양피지 벽과 빗금 들보, 나무 카운터의 물결 결 네 줄, 양피지 패널). UI의 꼴과 글꼴은 4부.

## 팔레트

신호색은 이 표에 넣지 않는다(결정 181, 코드 값 그대로). Y = sRGB 값의 0.2126R + 0.7152G + 0.0722B. 신호 구역(S ≥ 55%이면서 V ≥ 85%)에 드는 색은 없다.

| 이름 | 값 | HSV | Y | 쓰는 곳 |
|---|---|---|---|---|
| `--line` / `--ink` | `#3B2A1E` | S49 V23 | 0.18 | 선, 머리털·수염·구두·허리띠, 비토리오 모자 |
| `--ink-soft` | `#6B5440` | S40 V42 | 0.34 | 무대의 옅은 선, 빗금 |
| `--parch-1` | `#E9D8B4` | S23 V91 | 0.85 | 가장자리 벽, 목깃·커프·스타킹·깃털, 앞치마, HUD 패널 |
| `--parch-2` | `#D2B98C` | S33 V82 | 0.73 | 앞치마 그림자, 바탕 |
| `--parch-3` | `#A8895E` | S44 V66 | 0.55 | 문·덧창(밝은 쪽), 털깃 |
| `--c-doublet` / `-sh` | `#5C6F7E` / `#4A5A67` | S27 V49 / S28 V40 | 0.42 / 0.34 | 바르톨로 저고리·소매 |
| `--c-legs` / `-sh` (020~022 견본의 값. 기록) | `#6B5440` / `#57442F` | S40 V42 / S46 V34 | 0.34 / 0.28 | 바르톨로 바지(020~022 견본) |
| 바지, **주는 값(확정. 결정 204·216)** | `#836850` / `#6E5642` | S39 V51 / S40 V43 | 0.42 / 0.35 | 바르톨로 바지(023부터의 프롬프트) |
| `--c-skin` / `-sh` | `#EBC49F` / `#C98E66` | S32 V92 / S49 V79 | 0.79 / 0.59 | 살 |
| `--c-hat` / `-sh` | `#A5533F` / `#84422F` | S62 V65 / S64 V52 | 0.39 / 0.31 | 모자 |
| `--c-steel` | `#CFC8BA` | S10 V81 | 0.79 | 칼날·코등이 |
| `--c-glove` / `-sh` | `#7A5232` / `#634228` | S59 V48 / S60 V39 | 0.35 / 0.28 | 내 장갑 |
| `--c-psleeve` | `#5E6648` | S29 V40 | 0.38 | 내 소매 |
| `--cl-dress` / `-sh` | `#6F7F4F` / `#59663F` | S38 V50 / S38 V40 | 0.47 / 0.38 | 클라라 옷 |
| `--cl-hair` | `#7A5232` | S59 V48 | 0.35 | 클라라 머리털 |
| `--cl-hat` · `--cl-ribbon` | `#A5533F` · `#E2D3B4` | S62 V65 · S20 V89 | 0.39 · 0.83 | 클라라 모자·리본 |
| `--vi-robe` / `-sh` | `#7E4A4A` / `#663B3B` | S41 V49 / S42 V40 | 0.33 / 0.27 | 비토리오 옷 |
| `--vi-fur` / `-sh` | `#A8895E` / `#8C7050` | S44 V66 / S43 V55 | 0.55 / 0.45 | 비토리오 털깃 |
| `--vi-gold` | `#C08A3E` | S68 V75 | 0.56 | 금 사슬·반지 |
| `--vi-purse` | `#7A5232` | S59 V48 | 0.35 | 돈주머니 |
| `--em-vest` / `-sh` | `#8A7357` / `#6F5D46` | S37 V54 / S37 V44 | 0.46 / 0.37 | 에밀리오 조끼, 토마소의 기운 자국(계획 034) |
| `--ga-vest` / `-sh` | `#5E5A6E` / `#524E60` | S18 V43 / S19 V38 | 0.36 / 0.31 | 가스파로 조끼(계획 034) |
| `--or-bodice` / `-sh` | `#8A5A6E` / `#6F4859` | S35 V54 / S35 V44 | 0.40 / 0.32 | 오르솔라 윗옷(계획 034) |
| `--or-shawl-sh` | `#B89E74` | S37 V72 | 0.63 | 오르솔라 숄 그림자(숄은 `#D2B98C`, 계획 034) |
| `--to-shirt` / `-sh` | `#B8A88A` / `#9C8D71` | S25 V72 / S28 V61 | 0.66 / 0.56 | 토마소 셔츠(계획 034) |
| `--se-gown` / `-sh` | `#8E6E80` / `#765A6A` | S23 V56 / S24 V46 | 0.46 / 0.38 | 세라피나 긴 옷·소매(계획 041) |
| `--ag-jacket` / `-sh` | `#B7AD9A` / `#9C927F` | S16 V72 / S19 V61 | 0.68 / 0.58 | 아고스티노 누빔 검술복·소매(계획 042) |
| `--ag-hose` / `-sh` | `#857868` / `#6F6457` | S22 V52 / S22 V44 | 0.48 / 0.40 | 아고스티노 양말(계획 042) |
| `--be-dress` / `-sh` | `#5E7F72` / `#4B665B` | S26 V50 / S26 V40 | 0.47 / 0.37 | 베아트리체 몸판·소매·치마(계획 044b) |
| `--gu-shirt` / `-sh` | `#9AA7AE` / `#7F8B92` | S11 V68 / S13 V57 | 0.65 / 0.54 | 굴리엘모 윗옷·소매·바지(계획 045b) |
| `--gu-apron` / `-sh` | `#F0ECE2` / `#D8D2C4` | S6 V94 / S9 V85 | 0.93 / 0.82 | 굴리엘모 앞치마·천 모자(계획 045b) |
| `--co-coat` / `-sh` | `#A59EBA` / `#89829D` | S15 V73 / S17 V62 | 0.63 / 0.52 | 코르넬리아 망토·제복·소매·바지·원통 모자(계획 053b) |
| `--co-brass` | `#B08D45` | S61 V69 | 0.56 | 코르넬리아 단추·배지(계획 053b) |
| `--ce-dress` / `-sh` | `#C48E80` / `#A6766A` | S35 V77 / S36 V65 | 0.60 / 0.50 | 체칠리아 드레스·숄 깃(계획 054) |
| `--ce-veil` / `-sh` | `#B8B2A6` / `#9E988C` | S10 V72 / S11 V62 | 0.70 / 0.60 | 체칠리아 양봉 망사(계획 054) |
| `--ce-tin` / `-sh` | `#7F7B74` / `#67635D` | S9 V50 / S10 V40 | 0.48 / 0.39 | 체칠리아 연기 깡통(계획 054. 풀무는 `--wood`, 밀짚 챙은 `--parch-3` · `--vi-fur-sh`, 머리털은 `--cl-ribbon`의 값) |
| `--le-coat` / `-sh` | `#8E7493` / `#76607A` | S21 V58 / S21 V48 | 0.49 / 0.40 | 레안드로 저고리(계획 054) |
| `--le-wig` / `-sh` | `#E2DCCF` / `#C8C0B0` | S8 V89 / S12 V78 | 0.86 / 0.76 | 레안드로 분칠한 가발(계획 054. 바탕과 가까워 닫힌 선 안에만 둔다) |
| `--le-kerchief` / `-sh` | `#B9C4CC` / `#9EAAB3` | S9 V80 / S12 V70 | 0.76 / 0.66 | 레안드로 손수건·크라바트(계획 054) |
| `--ne-bodice` / `-sh` | `#749073` / `#5E7A5E` | S20 V57 / S23 V48 | 0.53 / 0.45 | 넬라 몸판(계획 054) |
| `--ne-scarf` / `-sh` | `#9C7068` / `#80594F` | S33 V61 / S38 V50 | 0.47 / 0.38 | 넬라 머릿수건(계획 054) |
| `--ne-apron` / `-sh` · 젖은 아랫부분 | `#C8BFAE` / `#ADA391` · `#958B78` | S13 V78 / S16 V68 · S20 V58 | 0.75 / 0.64 · 0.55 | 넬라 앞치마(계획 054. 셔츠는 `--cl-ribbon`의 값, 방망이는 `--parch-3` · `--vi-fur-sh`) |
| `--st-shade` | `#3A3027` | S33 V23 | 0.19 | 무대 가운데 그늘 |
| `--st-sky` | `#3E4A55` | S27 V33 | 0.28 | 밤하늘 |
| `--st-ground` | `#4E4336` | S31 V31 | 0.27 | 땅 |
| `--st-wall` · `-2` · `-3` | `#5E4C39` · `#54473A` · `#4A3F34` | S39 V37 · S31 V33 · S30 V29 | 0.31 · 0.29 · 0.25 | 그늘진 벽 |
| `--st-timber` · `--st-wood` | `#5A4632` · `#4A3A2C` | S44 V35 · S41 V29 | 0.29 · 0.24 | 짙은 나무(들보·덧창·통·대문) |
| `--st-iron` | `#2E2620` | S30 V18 | 0.15 | 쇠 장식 |
| `--st-leaf` | `#46503A` | S28 V31 | 0.30 | 잎 덩이 |
| `--st-sil` | `#2E2A28` | S13 V18 | 0.17 | 먼 실루엣 |
| `--st-emblem` | `#7A6449` | S40 V48 | 0.40 | 간판 무늬, 징 |
| `--wood` | `#7A5232` | S59 V48 | 0.35 | 밝은 벽의 나무 들보 |
| `--red` · `--green` · `--blue` · `--ochre` | `#A5533F` · `#6F7F4F` · `#5C6F7E` · `#C08A3E` | S62 V65 · S38 V50 · S27 V49 · S68 V75 | 0.39 · 0.47 · 0.42 · 0.56 | 소품, HUD |

### 어두운 옷의 밝기 (결정 204. 사용자 답 "색을 밝힌다")

- 상대의 큰 면은 칠 Y ≥ 0.42로 두고, 프롬프트에 큰 면의 **그림자 hex도 준다**(hex는 그대로 따랐다. 022).
- 바르톨로 바지: 견본의 `#6B5440`(Y 0.34) / `#57442F`(0.28) → 생성에 주는 값 **`#836850`(Y 0.42) / `#6E5642`(Y 0.35)**. 저고리는 그대로다.
- **확정했다(결정 216, 2026-11-22)**: 바지는 `#836850` / `#6E5642`. 사용자가 그림을 보고 "좋다"고 했다. 견본 020~022의 값은 기록으로 남기고 고치지 않는다.
- **프롬프트에 주는 값이 정본이다.** 그림이 낸 값은 아래 "기준 그림에서 잰 값"에 따로 적고, 잰 값을 쫓아 주는 값을 고치지 않는다(지금의 hex로 나온 그림이 "맞다"를 받았다). 4단계에서 SVG·UI의 색을 그림 옆에 놓을 때는 잰 값에 맞춘다.
- 받는 범위: 상대의 큰 면은 칠·그림자 Y ≥ 0.30, 선 Y < 0.22, S ≤ 50%. 주는 칠은 Y ≥ 0.42로 두고 그림자 hex도 준다(그림자가 준 값보다 0.07까지 어둡게 나왔다).
- 비토리오의 옷은 `#7E4A4A` / `#663B3B` 그대로다. 의뢰인에게는 상태 색이 얹히지 않는다(G6은 상대의 제약이다). 기준 그림의 옷 그림자는 Y 0.28이라 선(0.18)과 갈린다.

### 기준 그림에서 잰 값 (계획 024. `docs/style/basis/`)

가운데 RGB다(`measure.ps1 -Regions`. 자리는 `GENERATION.md` "계획 024 — 팔레트의 잰 값"). 상대의 큰 면은 모두 받는 범위 안이다.

| 그림 | 색 | 주는 값 | 잰 값 | Y | 받는 범위 |
|---|---|---|---|---|---|
| 바르톨로 전신 `bartolo-front` | 선 | `#3B2A1E` | `#442B1A` | 0.19 | 선 < 0.22 ✓ |
| | 저고리 / 그림자 | `#5C6F7E` / `#4A5A67` | `#6D7982` / `#546068` | 0.47 / 0.37 | ✓ (S 16%) |
| | 바지 / 그림자 | `#836850` / `#6E5642` | `#8F6D4C` / Y만 잼 | 0.45 / 0.37 | ✓ (S 47%) |
| | 살 · 모자 | `#EBC49F` · `#A5533F` | `#F2C197` · `#B75D43` | 0.79 · 0.43 | — |
| 바르톨로 파츠 시트 `bartolo-parts` | 선 | `#3B2A1E` | `#452B19` | 0.19 | ✓ |
| | 저고리 / 그림자 | `#5C6F7E` / `#4A5A67` | `#697680` / `#515E65` | 0.45 / 0.36 | ✓ (S 18%) |
| | 바지 / 그림자 | `#836850` / `#6E5642` | `#926D4B` / `#7A5838` | 0.45 / 0.36 | ✓ (S 49%) |
| | 살 · 모자 | `#EBC49F` · `#A5533F` | `#F4C195` · `#B3583E` | 0.79 · 0.41 | — |
| 클라라 `client-clara` | 선 | `#3B2A1E` | `#3C2616` | 0.16 | — |
| | 옷 / 그림자 | `#6F7F4F` / `#59663F` | `#788253` / `#646C45` | 0.49 / 0.41 | — |
| | 살 | `#EBC49F` | `#EBC09B` | 0.78 | — |
| 비토리오 `client-vittorio` | 선 | `#3B2A1E` | `#3E2B1F` | 0.18 | — |
| | 옷 / 그림자 | `#7E4A4A` / `#663B3B` | `#844E4B` / `#6A3D3C` | 0.35 / 0.28 | — |
| | 털깃 · 살 | `#A8895E` · `#EBC49F` | `#B28B60` · `#EABE99` | 0.57 · 0.77 | — |
| 무대 셋 `stage-*` | 선 | `#3B2A1E` | 뒷골목 `#3B291B` · 안뜰 `#32271B` · 광장 `#342C28` | — | — |
| | 조용한 구역의 L | 짙되 검지 않게 | 뒷골목 0.043 · 안뜰 0.057 · 광장 0.050 | — | 평균 ≤ 0.20 ✓ |

- 그림은 준 값보다 저고리를 더 회색으로(S 27% → 16~18%), 칠을 조금 밝게, 살을 조금 더 붉게 낸다. 선은 준 값과 거의 같다.
- 필터의 문턱(0.22·0.30)은 건드리지 않는다(4단계 셰이더의 값이다).

## 하지 말 것 (021·022 생성에서 나온 것)

| 본 것 | 어디서 | 명세의 말 |
|---|---|---|
| 굵기가 변하고 끝이 가늘어지는 잉크 선, 거친 가장자리 | 021 인물 G1~G4 | 고른 굵기, 매끄러운 가장자리, 둥근 끝 |
| 부드러운 그림자 경계, 칠 안의 엷은 그러데이션 | 021 인물 | 단단한 경계의 한 단계 그림자, 평평한 칠 |
| 얼굴의 홍조, 땀방울 | 021 클라라(G3) 등 | 덧붙임 없음 |
| 옛 판화의 빗금·교차 빗금·벽 결·벽돌, 인물보다 세밀한 무대 | 021 무대 G5 셋 | 큰 평면, 빗금은 가장자리 띠만, 무대도 인물만큼 단순하게 |
| SVG보다 훨씬 어두운 가운데(L 0.03~0.05) | 021 무대 G5 | 짙되 검지 않게 |
| 스케치의 기하 덩이를 그대로 따라 그린 것 | 022 N1 | 새로 그린다, 스케치는 자리의 참고만 |
| 묘사에 치우쳐 둥글둥글해진 것(퍼프 소매, 풍선 바지, 곱슬머리, 주름 여러 줄) | 023 R1a·R1b | 둥근 모서리의 곧은 꼴, 디테일도 같은 꼴로 |
| 가는 선(바깥 선 2.8) | 023 R1a | 굵은 선(R1c의 3.6이 "좋다") |
| 각진 꼴(모따기한 다각형 소매·바지, 뾰족한 모서리) | 023 R1c | 둥근 사각형과 캡슐 같은 부드러운 꼴(SVG 견본의 꼴) |

# 2부. 품질 — 올리는 것

"완성된 만화 일러스트"다. 왼쪽은 SVG 스케치에 있던 꼴이고 화풍이 아니다.

| 스케치의 한계 | 새 그림에서 |
|---|---|
| 조악한 덩이(이음매가 어긋나고 비례가 거친 사다리꼴·관·막대) | 같은 곧은 꼴을 제대로 다듬는다(1부 "꼴"). 이음매와 비례가 맞고 어깨·허리·무릎이 읽힌다. 자연스러운 곡선으로 바꾸지 않는다(023 R1a·R1b가 그렇게 해서 둥글둥글해졌다). 근육·해부의 묘사는 하지 않는다 |
| 상자 주먹 | 엄지와 손가락이 있고 칼자루를 실제로 쥔 손 |
| 쐐기 구두 | 밑창·굽·버클이나 리본이 있는 구두 |
| 민무늬 띠 목깃 | 꼴이 있는 주름 목깃 |
| 옷의 디테일 없음(안 선은 주름 둘, 손가락 셋 …이 전부였다) | 단추, 커프, 허리띠 버클, 곧은 주름 두세 줄 |
| 띠 없는 모자, 납작한 깃털 | 챙과 띠가 있는 모자, 꼴이 분명한 깃털 |
| 점과 선뿐인 무표정 | 같은 재료(눈썹·눈·입)로 성격이 드러나는 매력 있는 표정 |
| 좌우가 같은 굳은 자세 | 머리와 몸통은 정면이되, 발끝·어깨의 기울기·옷자락은 자연스럽게(3부의 제약 안에서) |
| 무대: 민무늬 평면과 네모뿐 | 가장자리의 집과 물건에 믿을 만한 꼴과 고른 디테일 몇(창틀, 덧창, 간판, 처마의 기와 한 줄, 통). 가운데는 그대로 조용하다 |

- 디테일의 상한: 모든 디테일은 같은 선과 평평한 칠로 그린다. 멀리(화면 ×0.55)에서도 실루엣과 얼굴이 읽혀야 한다. 천 무늬·결·빗금으로 채우지 않는다("하지 말 것").

# 3부. 게임 제약 — 지키는 것

품질을 올려도 양보하지 않는다(결정 203).

| # | 제약 | 까닭 | 그림에서 보는 법 |
|---|---|---|---|
| G1 | 머리와 몸통은 **엄격한 정면**, 곧게 선 자세 | 2D 펀치아웃의 상대, 예비 동작이 일관되게 읽혀야 한다(원칙 4) | H1 |
| G2 | **파츠로 나눌 수 있다**: 칼 팔은 보는 쪽 왼쪽, 팔과 몸통 사이에 틈, 손은 허리 높이, 칼날은 위·바깥으로 기울어 몸과 머리를 가로지르지 않는다, 다른 손은 등 뒤, 깃털은 옆으로 눕고 얼굴을 가리지 않는다 | 결정 12(파츠 이름·관절), 4단계의 컷아웃 | H2 |
| G3 | **머리 104**(목~골반 = 200일 때)로 맞출 수 있다: 그림의 머리가 104의 0.85~1.25배. 파츠 시트에서는 목~머리털 꼭대기가 117의 0.85~1.25배(H9s) | 사용자 답(얼굴은 지금 크기) | H9 |
| G4 | 맞춘 뒤 교전 꼭대기 ≥ 142(모자 ≤ 53)로 **두 줄 글자 상자와 겹치지 않는다** | 결투의 텔 글자가 가려지면 안 된다 | H10 |
| G5 | 색은 신호 구역 밖, 상대 큰 면 S ≤ 50% | 결정 181 | H5 |
| G6 | **상태 색이 얹힌다**: 큰 면(저고리·소매·바지)의 칠과 그림자 모두 Y ≥ 0.30, 선은 Y < 0.22 | 결정 181·188의 밝기 문턱 필터 | H8 |
| G7 | 무대: 조용한 구역(1280×720에서 x 433~847, y 62~683)에 선과 물건이 없고, 가운데 L 평균 ≤ 0.20, 극장으로 읽히지 않는다 | 결정 182·190 | H6·H7·H11 |
| G8 | 의뢰인: 허리 위, 얼굴이 가려지지 않는다, 카운터의 220×390 안에서 머리 높이 140~155로 맞출 수 있다 | 카운터 화면의 자리 | 눈 확인 |

- 2부의 "자연스럽게"가 G1·G2와 부딪히면 제약이 이긴다. 제약의 세기는 사용자가 맡겼고(2026-11-21 "알아서 잘 할 수 있게해줘") **굳게**로 정했다: 시험 그림을 그 자리에서 잘라 상태 색과 글자 상자까지 확인할 수 있고, 굳은 자세가 싫으면 한 장만 다시 돌려 되돌릴 수 있다.
- 좌우가 같은 굳은 자세는 제약이 아니다. 지키는 것은 머리·몸통의 정면과 파츠의 틈뿐이다.
- **사용자 답(2026-11-21 B1 둘째, R1c를 보고): "굳다, 풀어 달라".** 전신 그림(R1d부터)은 정면이거나 아주 살짝 튼 자연스러운 자세로 그리고 팔은 몸에 가깝게 둔다. G1·G2는 024의 파츠 시트에서 지킨다(전신 그림은 파츠로 자르지 않는다). H1·H2는 부드러운 확인이 되고, H5·H8·H9·H10은 그대로 굳은 확인이다.

# 4부. 글꼴·UI·크기 기준 (계획 025)

값은 Edge에서 구운 견본(`samples/025-type-ui-size.html`)에서 정하고 잰 것이다. Godot의 글자 그리기(힌팅, 줄 높이, 테두리)는 다를 수 있어 4단계에서 게임 화면으로 다시 본다. 사용자가 2026-11-22 승인 B에서 골랐다(결정 221~231).

## 글꼴

| 역할 | 글꼴 | 굵기 | 쓰는 곳 |
|---|---|---|---|
| 본문 | **나눔스퀘어라운드** | **ExtraBold(800) 하나**. 긴 글·흐린 글자·버튼·HUD 모두 같다(사용자 답 "이대로 — 전부 ExtraBold") | 사연 대사, 조건, 장부의 줄, 버튼, HUD의 라벨 |
| 제목 | **송명** | 400(굵기가 하나다) | 가게 이름, 화면 머리 줄, 큰 수(충족도·손익), 주 버튼 |
| 결투의 상태 글자 | **Noto Sans KR** | 900 | 상대 머리 위의 한 줄과 그 첫 줄 오른쪽 곁의 귀띔(`StateHint`), 가운데의 엉킴 경고 |

- HUD의 글자는 본문 글꼴이다(사용자 답 "상태 글자만 고딕". 본문이 둥근 고딕이라 HUD도 고딕 계열이 되었다).
- 흐린 글자는 굵기가 아니라 색(`#6B5440`)으로 낸다. 강조는 색(붉은 글자)과 크기, 제목 글꼴로 낸다.
- **상태 글자**: 28, 흰 글자, 검은 테두리 8(지금 게임의 `StateLabel`). **한 줄만 쓴다**(계획 041b 결정 624~626): 상자는 폭 414(조용한 구역 x 433~847), 윗선 y 62(`STATE_LABEL_Y`), 한 줄의 높이 42. 둘째 줄이던 귀띔은 따로 선 글 `StateHint`다 — 글자 28 · 흰색 · 테두리 8 · z 9, 첫 줄과 같은 높이에서 첫 줄의 글 끝 + 틈 24에 왼쪽을 맞춘다(조용한 구역 x 433~847 밖, 예비 동작 밖에서는 숨는다). 재기의 상자 아래 끝 y 142(G4·R4)는 그대로 둔다. Noto Sans KR 900으로 잰 값: 가장 넓은 줄(`막기를 뗐다 다시 올려라`) 285, 두 줄의 아래 끝 79(윗선에서. 80 안 — 옛 두 줄 꼴의 값), 자연 줄 높이 40.
- **가장 작은 글자**: 14. 나눔스퀘어라운드 ExtraBold는 12에서도 세로 획 0.96·가로 획 1.00으로 문턱(0.70·0.50)을 넘는다.

### 후보의 표 (모두 SIL Open Font License 1.1. 로컬 `generated/fonts/<키>/`에만 두었다)

| 글꼴(키) | 배포처 | 저작권 줄 | Reserved Font Name | 굵기 · 파일 | 한글 | 가장 작은 크기 | 판정 |
|---|---|---|---|---|---|---|---|
| 나눔스퀘어라운드 `nanumsquareround` | `hangeul.naver.com`의 `nanum-square-round.zip`. 라이선스 전문은 네이버 도움말(`OFL-NAVER.txt`로 옮겨 둠) | Copyright (c) 2010, NAVER Corporation / 파일 안: Copyright 2017 NAVER Corporation, designed by Sandoll | **있다**(Nanum, Naver Nanum, …, NanumSquareRound) | L·R·B·EB TTF, 각 약 1.0MB | 11,172 | EB 12 (R은 15) | **본문으로 고름**(사용자가 후보 밖에서 골랐다) |
| 고운바탕 `gowunbatang` | `google/fonts` `ofl/gowunbatang` | Copyright 2021 The Gowun Batang Project Authors | 없다 | Regular·Bold, 8.4MB·8.2MB | 11,172 | 20까지 문턱을 못 넘음(가는 획) | 고르지 않음 |
| 나눔명조 `nanummyeongjo` | `google/fonts` `ofl/nanummyeongjo` | Copyright (c) 2010, NHN Corporation | **있다**(Nanum …, NanumMyeongjo) | Regular·Bold·ExtraBold, 각 3.1MB | 11,172 | 13 | 고르지 않음(메인의 권함이었다) |
| Noto Serif KR `notoserifkr` | `google/fonts` `ofl/notoserifkr` | Copyright 2012 Google Inc. | 없다 | 가변(200~900), 23.8MB | 11,172 | 15 | 고르지 않음. 마루 부리(그 저장소에 없다) 대신 넣은 예비 |
| 송명 `songmyung` | `google/fonts` `ofl/songmyung` | Copyright 2018 The SongMyung Project Authors | 없다 | Regular, 2.0MB | **2,350** | 12 | **제목으로 고름** |
| 함렛 `hahmlet` | `google/fonts` `ofl/hahmlet` | Copyright 2020 The Hahmlet Project Authors | 없다 | 가변(100~900), 3.6MB | 2,788 | 12(700) | 고르지 않음(메인의 권함이었다) |
| Noto Sans KR `notosanskr` | `google/fonts` `ofl/notosanskr` | Copyright 2014-2021 Adobe | **있다**(Source) | 가변(100~900), 10.4MB | 11,172 | 12(500) | **상태 글자로 고름**(900) |
| 검은고딕 `blackhansans` | `google/fonts` `ofl/blackhansans` | Copyright 2015 The Black Han Sans Project Authors | 없다 | Regular, 1.0MB | 2,581 | — | 고르지 않음(줄 높이 28이라 두 줄이 붙는다. 폭 267) |
| 도현 `dohyeon` | `google/fonts` `ofl/dohyeon` | Copyright 2018 The Do Hyeon Project Authors | 없다 | Regular, 0.9MB | 2,437 | — | 고르지 않음(폭 248, 줄 높이 28) |
| 주아 `jua` | `google/fonts` `ofl/jua` | Copyright 2018 The Jua Project Authors | 없다 | Regular, 2.1MB | 2,367 | — | 예비. 쓰지 않았다(폭 262) |

- 한글 글자 수는 글꼴 파일의 글자 표에서 센 완성형 음절(U+AC00~U+D7A3)의 수다. **지금 게임의 글(`scripts/`·`data/`·`scenes/`)에 쓰인 한글 628자는 열 집안 모두에 다 있다.** 송명은 2,350자뿐이라 6단계에서 글이 늘면 빠지는 글자가 생길 수 있다(그때 다시 센다).
- 파일의 SHA256 앞 16자리: 나눔스퀘어라운드 EB `9E845FC35C5BC4A5`, 송명 `7F90AB2025091156`, Noto Sans KR `194018E6B2B293A7`.
- **배포할 때 지킬 것**: 글꼴마다 라이선스 글(OFL 1.1 전문)과 저작권 줄을 게임과 함께 낸다. Reserved Font Name이 있는 글꼴(나눔스퀘어라운드, Noto Sans KR)은 글자를 덜어 내거나 고친 파일을 그 이름으로 낼 수 없다(서브셋을 만들면 이름을 바꾼다). 글꼴만 따로 팔 수 없다.

## UI의 꼴 — "나 · 필사본" (사용자 답)

양피지 위의 잉크다. 자리·글·글자 크기는 지금 게임 그대로이고 꾸밈만 정했다.

| 무엇 | 값 |
|---|---|
| 패널 | `#E9D8B4` + 종이 결, 바깥 테두리 3(`#3B2A1E`) + 5 안쪽에 가는 선 1(`#6B5440`), 네 모서리에 작은 마름모(반지름 4, `#D2B98C`) |
| 패널의 머리 글 | 붉은 글자(`#84422F`)와 그 아래 가는 밑줄 1 |
| 버튼 | 양 끝이 제비꼬리로 갈라진 띠. 테두리 2.5, 위아래 안쪽에 가는 선 1. 칠 `#E9D8B4` |
| 버튼의 상태 | 올림 `#D2B98C` · 누름 `#B8996C`(2화소 내려앉는다) · 못 누름 `#D2B98C`에 글자 `#6B5440`·테두리 `#6B5440` · 값이 걸린 채 못 누름은 글자 `#7A5232` · 주 버튼은 제목 글꼴의 붉은 글자(`#84422F`) |
| 자세 칸 | 24×14 사각, 테두리 1.5. 찬 칸: 상대 `#7A5232`, 나 `#59663F`. 빈 칸: `#E9D8B4`에 빗금 |
| 막대(충족도) | 잉크 눈금이 있는 자. 찬 곳 `#59663F`, 빈 곳 `#E9D8B4`, 테두리 1.5 |
| 장부 | 줄 사이에 가는 줄선 1(`#6B5440`), 합계 위에 두 줄 선, 수는 오른쪽 맞춤 |
| 결투 HUD | 밝은 양피지 패널(위와 같다). 장식은 모서리에만. 조용한 구역(x 433~847, y 62~683)에는 아무것도 더하지 않는다 |
| 글자색 | 본문 `#3B2A1E` · 흐린 글자 `#6B5440` · 붉은 글자 `#84422F`(`#A5533F`는 양피지 위에서 3.8:1이라 쓰지 않는다). 카운터의 나무 띠 위에서는 `#E9D8B4` |
| 벽과 머리 줄 | 카운터·정산·폐점의 벽과 윗띠는 `#E9D8B4`(붉은 글자가 5.3:1. `#D2B98C` 위에서는 3.95라 쓰지 않는다) |

**경고가 읽히게 하는 규칙**(엉킴·방심 막대. 세 안 공통이었다)

1. 신호로 치는 경고 둘은 코드 값 그대로다: 엉킴 경고 `#FF7333`(`BindBar.COLOR_WARN`), 방심 가득 `#F2CC4D`(`ComplacencyBar.COLOR_FULL`). 색을 바꾸지 않는다.
2. 라벨과 막대를 **짙은 띠**(`#2E2620`) 하나 위에 두고 빈 곳은 그 띠의 색이다. 밝은 양피지를 빈 곳으로 쓰면 금색이 1.2:1이라 보이지 않는다.
3. 평소 칠은 경고와 색조가 뛴다: 엉킴 `#8FA3B3`(팔레트 밖의 새 색. S 20% V 70%, 신호 구역 밖), 방심 `#CFC8BA`. 황토·붉은 계열·나무 갈색은 평소 칠로 쓰지 않는다.
- 잰 값(`gauge-states`): 엉킴 — 색조 차 172°, 평소 칠 S 0.20, 경고 대 띠 5.48, 평소 대 띠 5.70. 방심 — 평소 칠 S 0.10(색조 차 6°), 경고 대 띠 9.56, 평소 대 띠 8.93. 경고 때의 라벨은 경고 색이다(띠와 5.48·9.56).
- 가운데의 엉킴 경고 글자(`칼이 엉킨다!`, 26, `#FF7333`)는 지금처럼 무대 위에 그대로 둔다.

고르지 않은 안(기록): "가 · 민 양피지"(평평한 칠, 고른 선, 둥근 모서리의 패널과 버튼, 둥근 막대), "다 · 나무와 쇠"(나무 테 안의 종이, 쇠 징, 나무 명패 버튼, 결투 HUD는 밝은 테두리를 두른 짙은 판).

## 크기 기준 (1280×720의 화소)

### 글자 크기의 단계

| 단계 | 크기 | 쓰는 곳 | 지금 크기 → 단계 |
|---|---|---|---|
| 간판 | 54 | 처음 화면의 가게 이름 | 54 |
| 큰 수 | 46 | 결투 결과의 충족도 | 46 |
| 수 | 34 | 정산의 충족도, 폐점의 손익 | 34, 32 → 34 |
| 머리 | 28 | 화면 머리 줄, 주 버튼, 받은 돈, 상태 글자, 엉킴 경고 | 28, 30 → 28, 26 → 28 |
| 강조 | 24 | 간격, 장부의 주요 줄 | 24, 22 → 24 |
| 본문 | 20 | 사연 대사, 목록, 보통 버튼 | 20, 19 → 20 |
| 보조 | 18 | 조건, HUD의 라벨, 작은 버튼 | 18, 17 → 18 |
| 설명 | 16 | 힌트, 살 것의 설명, 안내 | 16, 15 → 16 |
| 깨알 | 14 | 도움말 띠, 각주 | 14, 13 → 14 |

- 견본의 화면은 지금 게임의 크기 그대로 그렸다. 단계 밖의 크기(13·15·17·19·22·26·30·32)를 단계로 옮기는 것은 4단계의 일이다.
- 가장 작은 글자는 14다. 줄 높이는 글자 크기의 1.5배가 기준이다.

### 대비 (견본의 `contrast`. 고른 안 "나")

| 무엇 | 문턱 | 잰 값 |
|---|---|---|
| 24 미만의 글자와 바탕 | 4.5 | 본문 9.73 · 흐린 글자 5.04 · 붉은 글자 5.34 · 버튼 9.73 · 올린 버튼 7.20 · 누른 버튼 5.1(칠을 `#A8895E` 4.17에서 `#B8996C`로 고쳤다) |
| 못 누르는 버튼의 글자 | 3.0까지 받는다 | 3.73 · 값이 걸린 버튼 3.59 |
| 24 이상의 글자(주 버튼의 붉은 글자) | 3.0 | 5.34 |
| 게이지의 찬 곳과 빈 곳 | 3.0 | 자세 칸 상대 4.85 · 나 4.40 · 충족도 4.40 (024 견본의 황토 칸은 1.6이었다) |
| 패널이 바깥 바탕에서 갈린다(칠이나 테두리 가운데 하나) | 3.0 | 짙은 무대 위: 칠 9.16 · 밝은 벽 위: 테두리 9.73 |
| 카운터 띠 위의 글자(`#E9D8B4` 대 `#7A5232`) | 4.5 | 4.85 |

### 선 굵기

| 선 | 정한 값 | 잰 값(화면 화소) |
|---|---|---|
| 인물의 바깥 선(파츠 단위 5.2) | 멀리 2.9 · 교전 4.4 · 밀착 5.7(셈) | 멀리 3 · 교전 4 · 밀착 6 |
| UI: 패널의 바깥 테두리 | 3 | 3 |
| UI: 버튼의 테두리 | 2.5 | 꽉 찬 화소 2 + 반 화소 |
| UI: 게이지의 테두리 · 장식선과 줄선 | 1.5 · 1 | 견본의 값 |

- 규칙: **UI의 어떤 선도 교전의 인물 바깥 선보다 굵지 않다.** 화면에서 가장 굵은 선은 늘 인물의 것이다(패널 3 < 교전의 인물 4).

### 여백과 버튼

| 무엇 | 기준 |
|---|---|
| 화면 가장자리의 여백 | 카운터·정산·폐점 32, 결투 HUD 10 이상 |
| 패널 안의 여백 | 좌우 22, 위아래 16 |
| 버튼의 최소 크기 | 160×42, 글자는 16 이상 |
| 버튼의 높이 | 주 버튼 76, 보통 56, 작은 것 42~46 |
| 버튼 안 글자의 좌우 여백 | 각 16 이상. 나눔스퀘어라운드 ExtraBold로 버튼 열(카운터 넷, 정산 둘, 폐점 둘, 처음 화면 둘)의 글이 모두 들어간다(가장 빠듯한 것: "값을 올려 부른다" 124 / 210) |
| 버튼 사이 | 12 이상 |

### 그림의 원본 해상도 (결정 228)

화면 화소 ÷ 원본 화소 = (파츠 단위 ÷ 원본 화소) × 파츠 배율 × 간격의 배율 × 창의 배율. 1보다 크면 그림이 늘어난다.

- **기준: 1920×1080 창(창의 배율 1.5)의 밀착(×1.1)에서 1 이하.** 상대의 파츠는 목~골반이 원본 330화소 이상이어야 한다(2560×1440까지는 440).
- 지금 파츠 시트(`basis/bartolo-parts.png`, 목~골반 337화소): 몸통·다리·칼 0.65(1280) · 0.98(1920) · 1.31(2560), 머리 0.60 · 0.90 · 1.20, 팔 0.51 · 0.76 · 1.01. **1920의 기준에 겨우 걸친다.**
- 무대(1536 폭): 1280에서 0.83, 1920에서 1.25. **1920에서는 늘어난다.** 안뜰·광장(0.84배로 맞춤)은 1.26.
- 의뢰인(1024×1536을 300×450에): 0.29(1280) · 0.44(1920). 넉넉하다.
- 견본에서 본 늘어난 윤곽: 밀착의 바깥 선이 1배 4화소 · 1.5배 7화소 · 2배 9화소이고 가장자리의 번짐은 셋 모두 1화소였다(브라우저가 매끄럽게 늘린 결과다).

## 4단계로 넘기는 것

- (계획 033: 원본을 넣었다. 서브셋은 6단계 뒤) 글꼴 파일을 `assets/`에 넣기와 서브셋(Reserved Font Name의 이름 바꾸기, 라이선스 글 싣기). 송명의 글자 수(2,350).
- Godot에서의 글자 모습: 상태 글자의 상자와 줄 높이, 가장 작은 글자, 테두리의 꼴.
- (계획 033: 옮겼다) 단계 밖의 글자 크기 옮기기(위 표의 "지금 크기 → 단계").
- 파츠 시트와 무대의 해상도(더 크게 그리거나 나눠 그린다), 멀리에서 줄일 때의 밉맵.
- (계획 033: 방심 막대를 견본 자리로, 위 가운데 패널을 x 346~894로, 충족도 글은 막대 오른쪽으로) HUD의 자리: 견본은 024 견본의 자리를 따랐다. 024는 방심 막대를 시간 패널 안(x 906~1116, y 35~59)에 그렸고 코드의 자리는 화면 (850, 36) 150×22다. 위 가운데 패널(334~946)이 왼쪽·오른쪽 패널과 6·46화소 겹친다. 충족도 라벨이 찬 막대 위에 놓이면 읽기 어렵다.
- (계획 033: 경고 글자를 아래 가운데로 옮겼다) 밀착에서 모자가 가운데의 엉킴 경고 글자와 겹쳐 보인다(지금 게임에도 있는 일이다. BACKLOG 020-1).
- 그린 질감(양피지, 장식 테두리)을 쓸지: 지금은 견본의 필터로 흉내 낸 종이 결뿐이다. 사용자가 바라면 4단계에서 만들 길과 장 수를 정한다.

# 5부. 자세와 모션 (계획 026)

값은 견본(`samples/026-pose-motion.html`)의 SVG에서 세운 것이다. Godot의 `Node2D` 회전도 시계 방향이 +라 방향은 같지만, 4단계에서 게임 화면으로 다시 본다. 팔의 방법은 사용자가 골랐다(결정 220): **어깨 회전을 기본**으로 하고(팔 한 덩이를 어깨에서 돌린다. 팔꿈치는 나누지 않는다), **큰 동작만 팔 그림을 따로** 그린다. 승인 A의 답(2026-11-22): 포즈 "맞다", 곡선 "나 · 멈칫(hold)", 따로 그릴 팔 "큰 베기의 예비 동작, 찌르기의 타격"(결정 240).

## 포즈의 꼴

포즈 하나는 아래 열의 값 한 줄이다(결정 233).

| 열 | 뜻 |
|---|---|
| `arm_deg` | 팔 각(도). 어깨 (−65, −180)를 축으로 돈다. 0은 곧게 아래, +는 화면에서 시계 방향(칼 팔이 보는 쪽 왼쪽인 상대에서 + 는 바깥·위, − 는 몸 앞) |
| `sword_deg` | 칼 각(도, **화면 기준**). 0은 칼날이 위, 90은 오른쪽. 칼은 Arm > Hand의 자식이라 지역 각 = `sword_deg − arm_deg − lean_deg` |
| `head_deg` | 머리 각(도) |
| `lean_deg` | 몸 기울기(도). 골반에서 Torso를 돌린다. 절댓값 6 이하(G1) |
| `shoulder_dx`, `shoulder_dy` | 어깨 자리 옮김(파츠 단위). 각 25 이하 |
| `arm_art` | 팔 그림. `Arm`(024의 팔·주먹·칼 파츠) 또는 따로 그린 것(`armUp`, `armThrust`) |

- 국면: 공격마다 `tell_start`(예비 동작 시작) · `hold`(멈칫의 끝) · `strike`(타격) · `recover_end`(회수의 끝), 상대마다 `idle` · `stagger` · `complacent`. 피하기는 고개만(−20.1°, 0.3초), 받아넘김·밀어붙임은 글자만(포즈 없음).
- 만드는 규칙: 출발 값은 지금 게임의 손이 가는 방향(`atan2(−(손x − 어깨x), 손y − 어깨y)`). `hold` = `tell_start`에서 팔을 타격의 반대쪽으로 8° 더, `recover_end` = `strike`에서 **팔만** 0° 쪽으로 10°. 공격마다 실루엣의 집안을 하나씩 준다: 찌르기 **가로 선**, 왼쪽 베기 **바깥 위의 사선**, 오른쪽 베기 **몸 앞의 사선**, 큰 베기 **가장 큰 세로**.
- 무너짐과 회수 끝은 넷(팔 ≥ 15°, 칼 ≥ 30°, 어깨 ≥ 15, 고개 ≥ 10°) 가운데 둘 이상에서 다르다. 잰 값: 찌르기 3 · 왼쪽 베기 3 · 오른쪽 베기 4 · 큰 베기 2.
- 거울 규칙(제안): 칼 팔이 오른쪽인 상대는 x와 각의 부호를 뒤집는다.

## 포즈의 표 (고른 값. 견본의 `pose-table`)

| 공격 · 국면 | arm_deg | sword_deg | lean_deg | arm_art | 출발 값에서 고친 까닭 |
|---|---|---|---|---|---|
| 찌르기 · tell_start / hold | 85 / 93 | 95 | 0 | Arm | 출발 값 −61.7·180(팔이 몸 앞에서 칼을 아래로). 가로 선이 되게 팔을 바깥 어깨 높이로, 칼을 가슴 앞에 눕힌다 |
| 찌르기 · strike / recover_end | −30 / −20 | 180 | 0 | armThrust | 출발 −21.5. 앞으로 뻗은 팔 그림을 가운데 쪽으로 돌린다 |
| 왼쪽 베기 · tell_start / hold | 110 / 118 | −75 | 0 | Arm | 출발 67.6·−50. 바깥 위의 사선, 큰 베기와 갈리게 덜 든다 |
| 왼쪽 베기 · strike / recover_end | 20.8 / 10.8 | −120 | 0 | Arm | 출발 그대로 |
| 오른쪽 베기 · tell_start / hold | −88 / −96 | 45 | 0 | Arm | 출발 −80.8·50. 1회 −100은 멈칫(−108)의 주먹이 턱을 가려(R2 0.19) 시안의 범위(−100~−130) 밖으로 내렸다 |
| 오른쪽 베기 · strike / recover_end | −51.9 / −41.9 | 120 | 0 | Arm | 출발 그대로 |
| 큰 베기 · tell_start / hold | 152 / 160 | (−45) | −4 | armUp | 출발 −124.7·0은 팔이 얼굴 앞을 지나 R2 0.45. 머리 옆으로 곧게 들고 몸을 조금 젖힌다. 칼이 팔 그림에 들어 있어 `sword_deg`는 쓰이지 않고 화면의 칼은 팔과 한 줄(약 −28°/−20°) |
| 큰 베기 · strike / recover_end | −21.5 / −11.5 | 180 | 0 | Arm | 출발 그대로 |
| 대기 `idle` | 23 | −21 | 0 | Arm | 결정 220의 "다" |
| 무너짐 `stagger` | 0(어깨 dy 25) | 165 | 0 | Arm | 고개 22.9 |
| 방심 `complacent` | 23 | −140 | 0 | Arm | — |

지금 게임의 값(견본의 `game-table`, 팔은 자리만 옮긴다): 찌르기 예비 동작 30% 팔 (0, −211)·칼 180 · 큰 베기 25% (0, −277.5)·45 · 왼쪽 베기 회수 (−120, −140)·−120 · 무너짐 (−65, −130)·165·고개 22.9.

## 움직임

- 시간은 상대 데이터의 값만 쓴다: 대기 0.9 → 예비 동작(`tell_time`, 밀착 × 0.8) → 타격(빨강 0.1초) → 회수(막힘 `recovery_time`, 패리당함 +0.85, 헛침 × 0.55, 0이면 없다) → 대기. 손 계산과 견본의 `timeline`이 같다(찌르기·막힘 0.90/1.55/1.55, 큰 베기·막힘 0.90/2.00/3.60, 큰 베기·패리 4.45, 밀착 큰 베기 1.78/3.38 등).
- **고른 곡선 `hold`**(승인 A2 "나"): 예비 동작의 진행 0~0.2는 대기 → `tell_start`(끝이 느려진다), 0.2~`hold_end`는 `tell_start` → `hold`(멈칫), 마지막 `swing`초는 `hold` → `strike`(끝이 빨라진다). `swing = min(0.2 × 예비 동작, 패리 창 − 0.03)` = 찌르기 0.13 · 베기 0.15 · 큰 베기 0.15 · 밀착 찌르기 0.104초. 회수는 `strike` → `recover_end`(내내 느리게), 대기로 돌아감 0.2초.
- 두 규칙: **타격 순간은 바뀌지 않는다**(어느 곡선이든 고리가 0이 될 때 `strike`). **돌아감은 빠르게**(회수가 끝나면 더는 빈틈이 아니다).
- 팔 그림은 **국면의 경계에서만** 바꾼다: 예비 동작 내내 `tell_start`의 그림, 타격부터 회수 끝까지 `strike`의 그림.

## 원칙 4의 확인 (결정 235. 문턱은 임시)

한 색 실루엣(칼 팔 파랑, 머리 빨강, 몸 회색. 필터는 파츠의 그림마다)을 굽고 로컬 도구 `sil026.ps1`로 셌다. 도구는 알려진 도형으로 맞췄다(겹침 0.333, 가림 0.300, 두 번 같음).

| # | 무엇 | 문턱 | 지금 게임 | 어깨 회전 · `hold`(고른 것, 팔 그림 끼움) | 어깨 회전 · `game` 곡선(견줌) |
|---|---|---|---|---|---|
| R1 | 공격끼리·공격 대 대기의 칼 팔 겹침(교전·멀리, 진행 25%·60%) | ≤ 0.30 | 최대 0.305(찌르기 대 큰 베기) | **최대 0.160** | 최대 0.380(60%에서 타격 쪽으로 모인다) |
| R2 | 머리의 가림(교전) | ≤ 0.10 | 큰 베기 25% 0.317, 찌르기 25% 0.134 | **최대 0.057**(오른쪽 베기 60%) | 최대 0.003 |
| R4 | 상태 글자 상자(x 497~783 · y 62~142)의 칼(교전·밀착, 25%) | 적기만 | 0 | **0** | 큰 베기 교전 781 |

- 출발 값의 어깨 회전은 R2가 큰 베기 0.45였다(팔이 얼굴 앞). 고친 값으로 0.002.
- 멀리(×0.55)에서 읽히는지는 견본 `far-read`를 눈으로 보았다(값은 교전과 같은 꼴).

## 따로 그린 팔 (결정 237·241)

- 정한 법: 어깨 회전으로 먼저 세워 보고, 사용자가 A3에서 고른 것만 그린다. 고른 것: **큰 베기의 예비 동작(든 팔)**, **찌르기의 타격(나를 향해 뻗은 팔)**.
- 기준 그림: `basis/bartolo-arms.png`(손질 값은 `basis/README.md`). 파츠는 시트 위에 **세로로** 서 있고 기울기는 견본이 `arm_deg`로 준다. 두 파츠 모두 주먹과 칼이 그림에 들어 있다. 칼은 상태 색을 받지 않게 따로 자른다.
- 사용자가 고친 것(승인 B, 다섯 장): 주먹을 024의 주먹처럼, 든 팔은 칼을 쥐고 칼이 **팔과 한 줄**(자루에서 꺾이면 부자연스럽다), 앞으로 뻗은 팔은 넓은 타원 날밑과 나를 향해 **아래로 가늘어지는 칼날**, **아래를 향한 주먹은 손가락 마디가 왼쪽**(비교 그림에서 "나"). 그림 도구가 마지막 것을 두 번 못 해 화소로 뒤집었다.
- 판정(A1e, 손질본 A1f): 바탕 `#D5D5D4`·`borderSpreadR` 2·덩이 2, K1 77,46,23 PASS, K2 4.2단위·K2′ PASS, K3′ PASS, 칠 Y 0.52·그림자 0.41, 소매 폭 024의 0.91배.
- 계획 027에서 사용자가 "손가락이 3개뿐인게 이상해. 같은 구도 같은 실루엣에서 손가락만 4개로"라고 해, A1f를 바탕으로 두 주먹의 손가락만 4개로 고쳤다(A1g, P-KEEP-SHEET). 기준 그림은 A1g다. 판정: 바탕 `#D6D5D5`·`borderSpreadR` 2·덩이 2, K1 80,47,24 PASS, K2 3.7단위·K2′ PASS, K3′ PASS, 칠 Y 0.53·그림자 0.41.
- 넣는 그림: 처음은 우리 파츠 시트 + 견본 `arm-guide`에서 1536×1024로 구운 자세 안내도(파츠 `#9A9A9A`, 칼 `#6E6E6E`, 바탕 `#D8D8D8`), 고칠 때는 직전 시트 하나(P-KEEP-SHEET).
- 블록: 아래 "계획 026의 블록". 차례는 024의 P1과 같다(지시 → Image·Subject → Pose and layout → Style → Colors → Background).

## 4단계로 넘기는 것 (제안. 이 계획은 코드와 데이터를 고치지 않았다)

- `AttackData`의 포즈 필드: `pose_arm_offset`·`pose_sword_rotation`을 국면마다의 값으로. 이름 보기(ASCII): `tell_arm_deg`, `tell_sword_deg`, `hold_arm_deg`, `strike_arm_deg`, `strike_sword_deg`, `recover_arm_deg`, `tell_lean_deg`, `tell_shoulder`, `tell_arm_art`, `strike_arm_art`. 지금 코드의 `STRIKE_OFFSET`·`STRIKE_ROTATION`은 공격의 데이터로 옮긴다.
- `OpponentData`: `idle_arm_deg`, `idle_sword_deg`, `stagger_*`, `complacent_sword_deg`, 곡선의 값(`tell_in`, `swing`의 비율과 여유, `creep_deg`, 돌아감 시간). 지금의 상수(`REST_SWORD_ROTATION`, `STAGGER_*`, `COMPLACENT_SWORD_ROTATION`, `DODGE_*`)를 옮긴다.
- `opponent_view.gd`: `_arm.rotation`을 쓰고 예비 동작의 진행에 곡선을 건다. 따로 그린 팔은 Arm 아래에 그림을 두고 국면의 경계에서 보이기를 바꾼다(노드 이름과 관절은 결정 12 그대로). 칼이 든 팔 그림에서는 Hand와 Sword를 감춘다.
- **`hold` 곡선의 휘두름과 패리 창의 겹침을 플레이로 확인한다**: 휘두름(0.10~0.15초)은 패리 창(0.18초) 안에서 시작한다. 플레이(사용자 또는 playtester)로 볼 것은 둘이다. 하나는 플레이어가 고리가 아니라 휘두름을 보고 누르는지, 다른 하나는 큰 베기의 패리 성공률이 `game` 곡선보다 떨어지는지다. 그러면 `game` 곡선으로 돌리거나 `MOTION`의 값(`swing`, `tell_in`)을 바꾼다. 곡선은 데이터의 값이라 코드 없이 되돌린다.
- 지금 게임의 두 문제가 고른 포즈에서 준 정도: 큰 베기의 얼굴 가림 0.317 → 0.002, 상태 글자 상자의 칼은 둘 다 0(예비 동작 25%).
- 남은 것: 칼 팔이 오른쪽인 상대의 거울, 밀착의 포즈(지금은 크기만), 따로 그린 팔에서 대기로 돌아갈 때(0.2초) 그림이 국면 끝에서 바뀌는 것, 든 팔(1번)의 주먹 그림자가 왼쪽인 것(명세는 오른쪽. 손가락 방향을 뒤집으며 따라 옮겨졌다).
- **내 손과 칼의 움직임(계획 H03에서 했다, 결정 930~933)**: 내 칼은 누르면 곧바로 당김 · 들기 · 뻗음의 세 구간으로 가서 칼끝이 판정 뒤 첫 장에 노린 부위의 화면 자리에 닿고, 결과마다 반작용이 다르다(닿음은 꽂혀 되튀고 막힘은 튕겨 떨고 못 미침은 허공을 가른다). 손 그림(`HandArt`)의 소매는 화면 아래 + 8px 안을 지킨다(T74). 상대가 맞은 자세(결정 934)와 쳐내진 자세(936)는 같은 파츠 이름의 각을 더하는 값이라 일러스트를 바꿔도 `data/hit_feel.tres`의 `scale_by_art`(상대 그림 파일 이름 → 배율)만 고친다. 값의 자리: 내 칼의 곡선 `scripts/duel/player_sword_view.gd`의 상수, 맞은 포즈 `data/hit_feel.tres`, 멈칫·킥·떨림 `scripts/duel/hit_feel.gd`.

# 프롬프트 블록

영어, ASCII만, 큰따옴표 없이 쓴다(결정 187). 이름은 쓰지 않는다(결정 179). 블록은 계획 023의 것이다(결정 205·206).

## 스케치를 넣는 길

| 길 | 넣는 것 | 쓰는 곳 |
|---|---|---|
| 가. 자세 안내도 | 견본 `023-redraw.html`에서 구운 회색 실루엣(선·얼굴·옷 디테일·그림자 없음. 몸 `#9A9A9A`, 칼 팔과 칼 `#6E6E6E`, 바탕 `#D8D8D8`) | 인물 시험 R1a |
| 나. 글만 | 없음 | 인물 시험 R1b |
| 무대 | 섞은 SVG 무대(`022-in-stage-*`)를 배치의 참고로만 | 무대 |

- 처음에는 섞은 SVG 스케치(`022-in-front`)를 인물에 넣지 않았다(022 N1이 그대로 따라 그렸다. 결정 205).
- **R1d부터 고쳤다(사용자 답 "svg 그림체로 만들라니까")**: 섞은 SVG(`022-in-front`)를 **화풍의 참고**로 넣는다. 따라 그리지 않게 자세를 다르게 주고(풀린 자세), "베끼지 말고 더 잘 그린 새 그림"이라고 적는다.

## 지시 블록

022 N1의 지시 블록에서 `sketch`만 `guide image`로 바꾼 것이다. `{WORKDIR}`는 호출 스크립트가 작업 폴더로 바꾼다.

길 가·무대:

```
Task: call your image generation tool exactly once to create exactly one image. You may use the code tool only to make that one call. Pass the attached guide image to the image generation tool as a referenced image by its path: {WORKDIR}\in-1.png. Give the image generation tool the text from the line that starts with Image: to the end of this message, word for word, as its prompt. Do not run shell commands. Do not read, create, change or delete any file. Do not use a browser, web search, computer use, apps or any other tool. Do not retry. When the image is done, reply with one line: done.
```

길 나:

```
Task: call your image generation tool exactly once to create exactly one image. You may use the code tool only to make that one call. Do not pass any reference image to the image generation tool. Give the image generation tool the text from the line that starts with Image: to the end of this message, word for word, as its prompt. Do not run shell commands. Do not read, create, change or delete any file. Do not use a browser, web search, computer use, apps or any other tool. Do not retry. When the image is done, reply with one line: done.
```

## P-FIG (바르톨로 전신의 구도. R1d부터: 섞은 SVG를 화풍의 참고로 넣고 자세를 푼다)

```
Pose and layout:
- The attached image is our own earlier drawing of this same character. It is the style reference: use its drawing style, its soft rounded shapes, its face type, its colors and its big head. Do not trace it and do not copy its stiff pose: draw the character again as a new, better, finished illustration.
- Front view or a very slight turn. He stands at ease but ready for a duel: a relaxed, confident fencer's stance, feet apart, weight balanced on both legs. Calm and unhurried.
- His limbs are simple and straight, like in the reference image: the legs are straight with no bend at the knees or ankles, and the arms are straight with no bend at the elbow. Each arm and each leg is one simple straight rounded shape.
- His sword arm is on the viewer's left. The arm is short and straight, held out a little from the body at a slant, with the hand at waist height. The hand grips the rapier at the ready, with the blade pointing up and leaning outward, away from the body, so the blade crosses neither the body nor the head.
- His other hand is held behind his back, in the classic fencer's way.
- The feather lies sideways toward the viewer's right, not upward.
- Nothing covers the face. The whole figure is inside the image with a margin. Nothing is cropped.
```

- R1d의 자세("relaxed, natural pose … a little weight on one leg", 다른 손은 허리)는 사용자가 "좀 더 여유로우면서 결투에 임하는 느낌의 자세와 표정으로 바꿔줘"라고 해 R1e에서 위와 같이 고쳤다(2026-11-21 B1 셋째 답. 그림체와 선의 굵기는 "맞다"·"좋다").
- 앞선 판: R1a·R1c(자세 안내도, 엄격한 정면과 팔의 틈)의 원문은 `prompts/023-R1a-bartolo-front.txt`·`023-R1c-bartolo-front.txt`에 있다. 사용자가 자세를 "굳다, 풀어 달라"고 했다(2026-11-21 B1 둘째 답).

## S-FIG2 (인물의 화풍과 품질. R1d부터)

```
Style (draw a new, original illustration in the style of the attached reference image, as described here):
- A finished cartoon character illustration for a game, drawn with care, in the drawing style of the attached reference image: soft, simple, rounded-geometric shapes. The shapes have straight sides with generously rounded corners and rounded ends, like rounded rectangles and capsules. No sharp corners, no facets, no angular polygon shapes, and no puffy, bulging, wavy or curly shapes. Simple and flat: a clean cartoon, not realistic and not painterly.
- Big head, about one quarter of the height from the neck to the feet. Simple, charming face: small solid dark eyes without highlights, short thick eyebrows, a small simple mouth, a simple nose. The expression is clear and full of character and comes only from the eyebrows, the eyes and the mouth.
- Keep it as simple as the reference image: the same small number of shapes and the same few inner lines. Do not add details that the reference does not have. A plain band collar, not a ruffled one. Plain simple shoes without buckles. Plain cuffs. A simple fist with a few short finger lines. A plain hat with a band and a simple feather. No extra seams, folds or wrinkles. Improve only the craft: clean construction, good proportions, parts that join properly and a hand that clearly holds the sword.
- Outlines: very dark warm brown, hex 3B2A1E. One even, bold line weight on every outer contour, about 8 pixels thick in a 1024 pixel wide image, smooth clean edges, round ends. No tapering, no wobble, no rough or broken edges. Inner lines are the same color and about half as thick.
- Fills: flat solid colors, muted and faded. Hair, beard, belt and shoes are filled with the same very dark brown as the outlines.
- Shadows: exactly one shadow tone per color, a slightly darker version of the same color and still clearly lighter than the outlines. Each shadow is one simple flat shape with a hard edge on the right side of the form, as if the light comes from the upper left. Shadows have no outline.
- Do not add: hatching, cross-hatching, engraving or etching lines, brush or ink texture, paper texture on the figure, gradients, soft or blurred shadow edges, highlights or shine, blush or rosy cheeks, sweat drops, tears, freckles, skin texture, fabric patterns.
```

- 고친 경위(원문은 그때의 프롬프트 파일에 있다):
  - R1a·R1b: 첫 항목이 "appealing, confident shapes with natural curves, not stiff geometric blocks", 선은 "fairly bold". → 둥글둥글해졌다(B1 첫 답).
  - R1c: 첫 항목이 "geometric and sturdy: every shape is built from straight edges and flat sides with rounded corners, like shapes cut from paper", 선은 "about 10 pixels". → 너무 각졌다(B1 둘째 답). 선의 굵기(8화소)는 좋다고 했다.
  - R1d: 섞은 SVG를 화풍의 참고로 넣고, 꼴은 "둥근 사각형과 캡슐", 선은 "about 8 pixels".
  - R1d~R1g의 셋째 항목은 "Better drawn than the reference where it matters … a hand with a thumb and fingers that really grips, shoes with a sole, a heel and a buckle, clothes with buttons, cuffs, a belt buckle, a neat collar and only two or three fold lines, a hat with a real brim and a band …"이었다. → R1g를 보고 사용자가 "아니 섞은 SVG그림처럼 단순한 느낌을 원해"라고 했다(2026-11-22). R1h부터 위와 같이 "참고 그림만큼 단순하게, 없는 디테일을 더하지 않는다, 만듦새만 다듬는다"로 고쳤다. 주제 줄도 "small ruff collar"·"buckled shoes"를 "small plain collar"·"plain shoes"로 고친다.
  - 이 답은 2부(품질)의 "디테일을 올린다"를 좁힌다: 올리는 것은 만듦새(비례, 이음매, 손이 칼을 쥔 꼴)이고, 디테일의 양은 섞은 SVG 그대로다.

## P-KEEP · S-KEEP (R1i: 고른 그림의 실루엣을 지키고 디테일만 조금 더한다)

사용자 답(R1h를 보고, 2026-11-22 원문): "실루엣 그대로 디테일만 조금 살려줘". 넣는 그림은 우리 그림 R1h(`generated/023-R1h-bartolo-front.png`)다(결정 186). P-FIG 자리에 P-KEEP을, S-FIG2의 첫째·셋째 항목 자리에 S-KEEP의 두 항목을 쓴다. 나머지 항목(얼굴, 선, 칠, 그림자, Do not add)과 색·바탕은 그대로다.

```
Pose and layout:
- The attached image is our own drawing of this character and it is the base. Keep it: the same outer silhouette, the same pose, the same proportions, the same shapes, the same face and expression, the same colors and the same line weight. Redraw it the same.
- Change only one thing: add a few small details inside the existing shapes, as listed below. The outer silhouette does not change.
- Nothing covers the face. The whole figure is inside the image with a margin. Nothing is cropped.
```

```
- A finished cartoon character illustration for a game, drawn with care, in the drawing style of the attached image: soft, simple, rounded-geometric shapes with straight sides and rounded corners. Simple and flat: a clean cartoon, not realistic and not painterly.
- Add only a little detail, inside the existing silhouette: a buckle on the belt, a small buckle and a low heel on each shoe, a simple cuff line on the sleeve, a softly scalloped lower edge on the collar, two short fold lines on the breeches, one seam line down each side of the doublet, clearer fingers on the sword hand, a band on the hat. Nothing else is added. No puffy sleeves, no ballooning breeches, no curls, no extra wrinkles.
```

## C-FIG2 (인물의 색. 바르톨로)

```
Colors:
- Main fills and their shadow tones: dusty grey-blue 5C6F7E with shadow 4A5A67 for the doublet and the sleeve, light wood brown 836850 with shadow 6E5642 for the breeches, parchment E9D8B4 for the collar, cuffs, stockings and feather, skin EBC49F, faded brick red A5533F for the hat, pale warm grey CFC8BA for the blade and guard.
- Avoid bright saturated yellow, orange, red, blue, purple or green, and pure white. Large areas are greyish and low in saturation.
```

## S-ST2 (무대의 화풍과 품질)

```
Style (the attached image is our own rough layout sketch. Use it only for the layout: where the walls, openings, ground and sky are and how dark the middle is. Draw a new, finished background illustration in the style described here):
- A finished cartoon background illustration for a game, drawn with care: the buildings and objects near the edges have believable, charming shapes and a few well-chosen details such as window frames, shutters, a shop sign, a row of roof tiles, a barrel. Still simple and flat, with large calm planes of color. The background is as simple as the cartoon characters that will stand in front of it.
- Outlines: very dark warm brown, hex 3B2A1E, even weight, smooth clean edges. Near things have slightly thicker outlines than far things.
- The middle of the image is calm: a few deep, muted, dark flat tones, dark but not black, with no outlines, no objects and no details. All details stay near the left and right edges and along the bottom edge.
- Fills are flat, with at most one flat shadow tone per color and hard shadow edges. Only the light parchment colored walls near the left and right edges may have a faint even paper grain. A few narrow bands of simple parallel diagonal hatching may run along the edges of those walls and inside door openings.
- Do not add: an engraving or etching look, cross-hatching, dense linework, brick or stone texture covering the walls, wood grain, plaster cracks, gradients, haze, light rays, glow.
```

## C-ST2 (무대의 색)

```
Colors: Dark middle tones around 3A3027, 3E4A55, 4E4336 and 5E4C39. Edge walls parchment E9D8B4, beams wood brown 7A5232, shutters and barrels dark wood 4A3A2C. Avoid bright saturated yellow, orange, red, blue, purple or green, and pure white. The central dark area has no bright or saturated color.
```

## 사람마다 바꾸는 줄

S-FIG2의 둘째 항목 끝에 표정 문장을 붙이고, 셋째 항목(디테일)과 다섯째 항목의 짙은 덩이 문장, 색 블록을 사람마다 바꾼다.

**바르톨로 전신**

- **R1g부터는 R1e의 표정 문장과 주제 줄("vain and quarrelsome")로 되돌린다**(B1 다섯째 답, 원문: "미안한데 지금보니 r1e의 표정과 자세가 더 좋은거 같아. 근데 팔꿈치나 발꿈치 같은 부분을 최대한 안 구부린 "섞은 SVG"사진이랑 비슷한 느낌이면 좋겠어."). 자세는 R1e의 것에 "팔다리는 굽히지 않는다"를 더했다(P-FIG).
- R1f의 표정 문장(쓰지 않는다. B1 넷째 답 "여유로운거랑 거만한건 다른데, 지금은 오만하고 거만해보여"): `His eyes are open, small solid dark dots under relaxed, level eyebrows. A calm, faint, friendly smile. His character shows in the expression: composed, unhurried and quietly ready. He does not look smug, arrogant, sneering or angry.`
- R1f는 주제 줄도 고쳤었다: `Bartolo, a vain and quarrelsome gentleman duelist` → `Bartolo, a seasoned gentleman duelist`(거만함을 부르는 말을 뺀다).
- R1e의 표정 문장(B1 셋째 답 "좀 더 여유로우면서 결투에 임하는 느낌의 자세와 표정으로". 거만해 보였다): `His eyes are open, small solid dark dots under calm, level eyebrows, one eyebrow slightly raised. A small confident smirk. His character shows in the expression: at ease, sure of himself and ready to fight.`
- R1a~R1d의 표정 문장: `His eyes are short downward curves, smug. His character shows in the expression: smug and touchy.`
- 셋째·다섯째 항목: S-FIG2 그대로. 색: C-FIG2 그대로.

**클라라**

- 표정 문장: `Her eyes are small solid dots. Her character shows in the expression: worried and polite, eyebrows raised in the middle.`
- 셋째 항목:

```
- Well-drawn details where they matter, drawn in the same simple straight-edged way: hands with thumbs and fingers, clasped naturally, a dress with only two or three straight fold lines, an apron with ties and two pins, a small hat with a real brim and a ribbon, hair in a bun as one simple solid shape. Every detail is drawn with the same clean line and flat color and stays readable when the figure is shown small.
```

- 다섯째 항목: 짙은 덩이 문장을 뺀다(머리털이 나무 갈색이다). `- Fills: flat solid colors, muted and faded.`
- 색:

```
Colors:
- Main fills and their shadow tones: muted olive green 6F7F4F with shadow 59663F for the dress, parchment E9D8B4 for the apron, wood brown 7A5232 for the hair, faded brick red A5533F for the hat, pale parchment E2D3B4 for the ribbon, skin EBC49F.
- Avoid bright saturated yellow, orange, red, blue, purple or green, and pure white. Large areas are greyish and low in saturation.
```

# R2·R3의 블록 (2026-11-22. 인물에서 배운 것을 옮겼다)

사용자가 인물에서 고른 것은 "섞은 SVG의 그림체, 그만큼 단순하게, 만듦새를 다듬고 디테일만 조금"이다(R1d·R1h·R1i의 답). 무대와 의뢰인도 그 길로 그린다: 섞은 SVG를 화풍의 참고로 넣고, 단순함을 지키고, 디테일은 조금만 더한다. 위의 S-ST2와 클라라의 셋째 항목(첫 판: "believable, charming shapes and a few well-chosen details", "Well-drawn details where they matter")은 쓰지 않고 아래를 쓴다.

## S-ST3 (무대의 화풍. 넣는 그림은 `022-in-stage-*`)

```
Style (the attached image is our own drawing. It is the layout and the style reference: use its composition, its simple flat shapes, its colors and how dark and calm the middle is. Draw a new, finished background illustration that stays this simple):
- A finished cartoon background illustration for a game, in the drawing style of the attached image: large calm flat planes of color and simple shapes with clean edges. Keep it as simple as the attached image. Improve only the craft: clean construction, believable simple perspective and parts that join properly. Add only a little detail on the houses and objects near the left and right edges, such as window frames, shutter boards, the shop sign, a row of roof tiles and barrel hoops. The background is as simple as the cartoon characters that will stand in front of it.
- Outlines: very dark warm brown, hex 3B2A1E, even weight, smooth clean edges. Near things have slightly thicker outlines than far things.
- The middle of the image is calm: a few deep, muted, dark flat tones, dark but not black, with no outlines, no objects and no details. All details stay near the left and right edges and along the bottom edge.
- Fills are flat, with at most one flat shadow tone per color and hard shadow edges. Only the light parchment colored walls near the left and right edges may have a faint even paper grain. A few narrow bands of simple parallel diagonal hatching may run along the edges of those walls and inside door openings.
- Do not add: an engraving or etching look, cross-hatching, dense linework, brick or stone texture covering the walls, wood grain, plaster cracks, gradients, haze, light rays, glow.
```

## 클라라 (넣는 그림은 `022-in-client-1`)

구도의 첫 항목:

```
- The attached image is our own earlier drawing of this same character. It is the style reference: use its drawing style, its soft rounded shapes, its face type, its colors, its framing and its big head. Do not trace it: draw the character again as a new, better, finished illustration.
```

S-FIG2의 셋째 항목 자리:

```
- Keep it nearly as simple as the reference image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and hands with fingers that are clasped naturally. Add only a little detail inside the shapes: the apron ties, two pins, a ribbon band on the hat, a softly shaped collar edge, two or three short fold lines on the dress, a clear simple bun. Nothing else is added. No puffy sleeves, no curls, no extra wrinkles.
```

표정 문장·다섯째 항목·색은 "사람마다 바꾸는 줄"의 클라라 그대로다.

# 계획 024의 블록 (파츠 시트, 무대 둘, 비토리오. 결정 212·215)


영어, ASCII만, 큰따옴표 없이(결정 187). 있는 블록(S-FIG2, C-FIG2, S-ST3, C-ST2, P-KEEP·S-KEEP, 클라라의 줄)은 고치지 않고 아래만 더한다.

## 지시 블록 (두 장)

```
Task: call your image generation tool exactly once to create exactly one image. You may use the code tool only to make that one call. Pass both attached images to the image generation tool as referenced images by their paths: {WORKDIR}\in-1.png and {WORKDIR}\in-2.png. Give the image generation tool the text from the line that starts with Image: to the end of this message, word for word, as its prompt. Do not run shell commands. Do not read, create, change or delete any file. Do not use a browser, web search, computer use, apps or any other tool. Do not retry. When the image is done, reply with one line: done.
```

- 한 장을 넣는 그림(S1·S2·V1과 고치기)은 `023-R1i-bartolo-front.txt`의 지시 블록 그대로다.

## P1의 `Image:`·`Subject:`·`Background:`

```
Image: Landscape, 1536x1024 pixels. One sheet of separate body parts of one character for cutout animation in a 2D duel game.

Subject: Bartolo, a vain and quarrelsome gentleman duelist from a Renaissance-era Italian town, the same character as in the first referenced image. Doublet with buttons and a small plain collar, breeches, stockings, simple shoes, a small low-crowned hat with one long feather. A rapier.
```

```
Background: one plain flat light grey color, about #D8D8D8, everywhere around the parts. No floor, no cast shadow, no scenery, no frame, no text, no letters, no signature, no watermark.
```

## P-PARTS (파츠 시트의 구도)

```
Pose and layout:
- The first referenced image is our own drawing of this character and it is the character reference: draw exactly the same man, with the same drawing style, the same shapes, the same face, the same clothes, the same colors and the same line weight.
- The second referenced image is our own layout sketch. Use it only to see which parts there are and where each part goes on the sheet. Do not copy its shapes or its faces: every part looks like the first image.
- Ten separate parts, all seen strictly from the front and upright:
  1. the head three times, without the hat, each with a short neck stub and with the top of the head and the hair drawn complete. The three heads are the same size;
  2. the hat alone, without the feather;
  3. the feather alone, lying sideways;
  4. the torso alone, without arms, legs or head: the doublet with its buttons, belt and collar, with the shoulders and the base of the neck drawn complete. No arm is attached on either side;
  5. the sword arm alone, from the shoulder to the wrist, as one straight sleeve with a rounded top and the cuff at the lower end. It hangs straight down and it is short, as in the layout sketch;
  6. the sword hand alone, a closed fist as if gripping;
  7. the rapier alone: blade, guard and grip, pointing straight up;
  8. the legs alone, from the waist down: breeches, stockings and shoes, both legs straight, feet a little apart.
- Each part is drawn complete, including the areas that would be hidden behind other parts.
- Clear empty space between all parts. No part touches or overlaps another. No labels, no numbers, no guide lines, no dots. Nothing is cropped.
```

## S-PARTS (S-FIG2에서 바꾸는 세 줄)

머리 줄(`Style (...)`)과 첫째 항목:

```
Style (draw a new, original illustration in the style of the first referenced image, as described here):
- A finished cartoon parts sheet for a game, drawn with care, in the drawing style of the first referenced image: soft, simple, rounded-geometric shapes with straight sides and rounded corners. Simple and flat: a clean cartoon, not realistic and not painterly.
```

둘째 항목은 S-FIG2 그대로 두고 끝에 붙인다:

```
The first head is at ease and confident, exactly the face of the first referenced image: open eyes drawn as small solid dark dots under calm, level eyebrows, one eyebrow slightly raised, and a small confident smirk. The second head is flustered and caught off guard: eyebrows raised high, eyes drawn as small dark dots inside plain light parchment colored circles, and a small oval mouth. The third head is dizzy and dazed: crooked eyebrows, eyes drawn as two small X marks, and a wavy line for a mouth. The three heads are clearly the same man.
```

셋째 항목:

```
- Keep exactly the amount of detail of the first referenced image: the same belt buckle, shoe buckles and low heels, cuff line, softly scalloped collar edge, short fold lines on the breeches, seam lines on the doublet, fingers on the fist and band on the hat. Nothing else is added. No puffy sleeves, no ballooning breeches, no curls, no extra wrinkles.
```

- 넷째~일곱째 항목(선, 칠, 그림자, Do not add)과 C-FIG2는 그대로다. F11의 세 구절은 `new, original illustration` · `line weight` · `Do not add`다.

## P-KEEP-SHEET (파츠 시트를 고칠 때. 넣는 그림은 직전 시트 하나)

```
Pose and layout:
- The attached image is our own parts sheet and it is the base. Keep it: the same parts in the same places, the same outer silhouettes, the same shapes, the same faces, the same colors and the same line weight. Redraw it the same.
- Change only one thing, as written in the line that starts with Change. Everything else stays exactly as it is.
- Clear empty space between all parts. No part touches or overlaps another. No labels, no numbers. Nothing is cropped.
Change: <one line>
```

- `<one line>`은 자리 표시다(v3, T2). 고칠 때 사용자가 짚은 한 가지를 영어 한 줄로 바꿔 넣는다.

- 화풍 블록은 S-FIG2의 머리 줄을 "in the style of the attached image"로 두고 첫째 항목은 S-KEEP의 첫째 줄, 셋째 항목은 `- Nothing is added except what the Change line says.`로 쓴다. 인물 한 사람(V1)을 고칠 때는 P-KEEP 그대로에 `Change:` 줄을 같은 꼴로 붙인다.
- 무대를 고칠 때: `Composition:`의 첫 항목을 `- The attached image is our own drawing and it is the base. Keep it: the same composition, the same shapes, the same colors and the same calm dark middle. Change only one thing, as written in the line that starts with Change.`로 바꾸고 `Change:` 줄을 붙인다.

## S-ST3에서 곳마다 바꾸는 구절 (S1·S2)

S-ST3 첫째 항목의 `Add only a little detail on the houses and objects near the left and right edges, such as window frames, shutter boards, the shop sign, a row of roof tiles and barrel hoops.`를 아래로 바꾼다. 나머지는 그대로다.

- 안뜰: `Add only a little detail on the things near the left and right edges, such as the stones and the wooden frame of the well, the bucket and its rope, the planks, iron bands and studs of the gate and a few simple leaf shapes on the tree.`
- 광장: `Add only a little detail on the things near the left and right edges, such as the rim and the column of the fountain, the rolled awning and the posts of the stall and the boards of the crates. The distant rooftops and the bell tower stay plain flat dark shapes.`

C-ST2의 `Edge walls parchment E9D8B4, beams wood brown 7A5232, shutters and barrels dark wood 4A3A2C.` 자리:

- 안뜰: `Light walls near the edges parchment E9D8B4, the gate and the well frame dark wood 4A3A2C, iron bands 2E2620, tree leaves muted dark green 46503A.`
- 광장: `Light stone near the edges parchment E9D8B4, the stall and the crates dark wood 4A3A2C, the distant rooftops and the bell tower very dark warm grey 2E2A28.`

`Composition:`의 첫 항목은 R2와 같이 `- Follow the attached layout sketch for the composition only.`다.

## 비토리오의 줄 (V1. 클라라의 줄을 옮겼다)

- 구도의 첫 항목: 클라라의 것에서 대명사 없이 그대로 쓴다(`The attached image is our own earlier drawing of this same character. …`). 둘째 항목은 `021-G4`의 `Front view or a slight three-quarter view, head straight, both hands visible at waist level (he stands behind a shop counter that is not drawn).`, 셋째는 클라라와 같다.
- S-FIG2 둘째 항목: `Big head, as big as in the reference image.`로 시작하고(클라라와 같다) 끝에 붙인다: `His eyes are half closed, drawn as short curved lines. A thin, pleased smile. His character shows in the expression: smug and self-satisfied.`
- 셋째 항목:

```
- Keep it nearly as simple as the reference image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and a hand with fingers that really holds the coin purse. Add only a little detail inside the shapes: the links of the gold chain and a round medallion, two rings, the drawstring of the purse, a softly shaped edge on the fur collar, two or three short fold lines on the robe. Nothing else is added. No fur texture, no curls, no extra wrinkles.
```

- 다섯째 항목: `- Fills: flat solid colors, muted and faded. His cap is filled with the same very dark brown as the outlines.`
- 색:

```
Colors:
- Main fills and their shadow tones: dusty dark red-brown 7E4A4A with shadow 663B3B for the robe, ochre brown A8895E with shadow 8C7050 for the fur collar, very dark brown 3B2A1E for the cap, ochre C08A3E for the gold chain and the rings, wood brown 7A5232 for the purse, skin EBC49F.
- Avoid bright saturated yellow, orange, red, blue, purple or green, and pure white. Large areas are greyish and low in saturation.
```

- 비토리오의 표정은 "거만하지 않게"를 옮기지 않는다: 사용자의 그 답은 바르톨로의 것이고, 비토리오는 의뢰 사연에서 제 잘못을 아는 능글맞은 대금업자다(결정 191). B에서 그림을 보고 고칠 수 있다.

# 계획 026의 블록 (따로 그린 팔. 결정 237·241)

영어, ASCII만, 큰따옴표 없이. 있는 블록은 고치지 않고 아래만 더한다. 처음 그릴 때의 차례: 지시 블록(두 장) → 아래 `Image:`·`Subject:` → P-ARMS → S-PARTS의 머리 줄과 첫째 항목 → S-ARMS → S-FIG2의 넷째~일곱째 항목 → C-FIG2 → P1의 `Background:`. 넣는 그림은 우리 파츠 시트(`basis/bartolo-parts.png`)와 견본 `arm-guide`에서 1536×1024로 구운 자세 안내도다.

## `Image:`·`Subject:` (팔 시트)

```
Image: Landscape, 1536x1024 pixels. One sheet of separate sword arm parts of one character for cutout animation in a 2D duel game.

Subject: Bartolo, the same character as in the first referenced image. Only his sword arm, his sword hand and his rapier, in a few different poses.
```

## P-ARMS (팔 시트의 구도. A1c의 것. 파츠 줄은 `- Part N:`으로 고른 동작마다 쓴다)

```
Pose and layout:
- The first referenced image is our own parts sheet of this character and it is the character reference: draw exactly the same sleeve, the same fist and the same rapier, with the same drawing style, the same shapes, the same colors and the same line weight.
- The second referenced image is our own pose sketch. It shows how many parts there are, where each part goes on the sheet and the pose of each part. Follow its poses and its places. Do not copy its flat grey shapes: every part looks like the first image.
- Each arm is one straight shape from the shoulder to the wrist, with no bend at the elbow, as in the first image. Every part stands straight up and down on the sheet, not tilted, exactly as in the second image.
- Part 1: the sword arm raised straight up and holding the rapier overhead: the shoulder end at the bottom, the cuff and the fist at the top. The fist wraps around the rapier grip: the grip passes through the fist, the guard sits just above the fist and the small round pommel shows just below the fist. The knuckles face the viewer and the short finger lines run across the grip. The blade goes up out of the guard and leans back over the shoulder, as in the second image. The rapier is part of this part.
- Part 2: the sword arm thrusting the rapier toward the viewer and slightly down, strongly foreshortened: a short upright sleeve with the shoulder end at the top, the cuff, then a large fist close to the viewer, seen from the knuckle side and gripping the rapier grip. In front of the fist the guard is a wide oval cup, and the blade comes out of the guard toward the viewer and down, drawn short and tapering, with the point at the bottom, as in the second image.
- Every fist is the same closed fist as in the first image: one rounded block with a few short finger lines on it, not a stack of separate long fingers.
- Each part is drawn complete. Clear empty space between all parts. No part touches or overlaps another. No body, no head, no labels, no numbers, no guide lines, no dots. Nothing is cropped.
```

- 처음(A1a)의 파츠 줄은 짧았다(`the fist seen from the front as if gripping a sword held overhead` 등). 사용자가 고친 것을 따라 A1b에서 주먹 줄(`Every fist is ...`)과 칼을 쥔 든 팔, A1c에서 폼멜·타원 날밑·가늘어지는 칼날을 더했다. 든 팔의 칼이 기우는 구절(`leans back over the shoulder`)은 A1d에서 "팔과 한 줄"로 고쳤다(아래 고치기).

## S-ARMS (S-FIG2의 셋째 항목 자리. 둘째 항목은 두지 않는다)

```
- Keep exactly the amount of detail of the first referenced image: the same cuff line, the same fingers on the fist and the same guard and grip on the rapier. Nothing else is added. No puffy sleeves, no extra wrinkles.
```

## 팔 시트를 고칠 때 (A1d·A1e. 넣는 그림은 직전 시트 하나)

- P-KEEP-SHEET 그대로, 지시 블록은 한 장의 것, `Subject:`의 `first referenced image`를 `attached image`로, 화풍은 P-KEEP-SHEET 아래의 규칙대로 쓴다. 쓴 `Change:` 줄 둘(사용자가 짚은 것을 한 줄에 둘씩 넣었다. "한 가지"보다 많다):

```
Change: in part 1 on the left, the rapier is held straight in line with the raised arm, so the grip, the guard and the blade form one straight line that goes straight up out of the fist with no bend or angle at the grip; in part 2 on the right, only the fist is turned the other way, so the fingers start at the right side of the fist and the finger lines run toward the left, while the shadow of the fist stays on its right side.
Change: in both parts, turn only the fist the other way, as if mirrored from left to right, so the finger lines on each fist point the opposite way from now; the rapier, the sleeves, the cuffs and everything else stay exactly as they are, and the shadow of each fist stays on its right side.
```

- A1e의 줄은 1번 주먹만 뒤집고 2번은 그대로 두었다. 좌우를 뒤집는 고치기는 그림 도구가 잘 따르지 않는다: 주먹 하나를 뒤집을 일이면 화소로 뒤집는다(결정 241).

# 계획 032의 블록 (내 손. 결정 301·307)

**H1a(빈 주먹)에만 썼다.** 확정 그림 H1h의 줄은 아래 "계획 032 H1h의 줄"이다(계획 032 v4 결정 307).

내 손(결투 화면 아래의 장갑 주먹과 소매)을 그린다. 넣는 그림은 둘: 1 = `basis/bartolo-arms2.png`(그리는 결), 2 = `generated/in/032-in-hand.png`(배치·꼴, 견본 `samples/032-player-hand.html`). 지시 블록은 "지시 블록 (두 장)". 블록의 차례는 `Task:` → `Image:` → `Subject:` → `Pose and layout:` → `Style (` → `Colors:` → `Background:`이고, `Style (`의 다섯째~일곱째 항목(칠, 그림자, Do not add)은 S-FIG2 그대로다(둘째 항목은 두지 않는다). 칼·날·무기·결투·싸움의 말은 쓰지 않는다(결정 289·307).

## 계획 032의 `Image:`·`Subject:`

```
Image: Portrait, 1024x1536 pixels. One illustration of a single gloved hand for a 2D game, seen from the player's own point of view.

Subject: the viewer's own gloved hand, seen from behind and slightly from above, as if the viewer looks down at their own closed fist held in front of the body. A brown leather fencing glove making a closed fist, a parchment colored cuff at the wrist, and a long plain olive green sleeve that widens toward its lower end.
```

## P-HAND

```
Pose and layout:
- The first referenced image is our own drawing of a different character. Use it only for the drawing style: how a closed fist, a cuff and a sleeve are drawn, the shapes, the line weight and the colors. Do not draw that character, his clothes or anything he holds.
- The second referenced image is our own layout sketch of this hand. Follow its shape, its place on the image and its size: the fist near the top, the cuff below it, and the sleeve going down and widening to its straight lower edge near the bottom of the image. Do not copy its flat look: the hand is drawn like the first image.
- One single piece, upright and centered: the closed fist seen from behind with the knuckles at the top and two short knuckle lines across the back of the fist, the cuff, and the long sleeve below it, as in the second image.
- The hand holds nothing. The fist is empty and closed.
- The piece is drawn complete. Empty space around it. No other parts, no labels, no numbers, no guide lines, no dots. Nothing is cropped.
```

## S-HAND (S-FIG2에서 바꾸는 넷. 머리 줄, 첫째·셋째·넷째 항목)

```
Style (draw a new, original illustration in the style of the first referenced image, as described here):
- A finished cartoon illustration of one gloved hand for a game, drawn with care, in the drawing style of the first referenced image: soft, simple, rounded-geometric shapes with straight sides and rounded corners. Simple and flat: a clean cartoon, not realistic and not painterly.
```

```
- Keep it as simple as the second referenced image: the same small number of shapes, two short knuckle lines on the back of the fist, a plain cuff and a plain sleeve. Draw the fist the way the first referenced image draws a fist, but do not copy the person, the clothes or anything held in the first image. No extra seams, folds, stitches or wrinkles.
```

```
- Outlines: very dark warm brown, hex 3B2A1E. One even, bold line weight on every outer contour, about 12 pixels thick in a 1024 pixel wide image, smooth clean edges, round ends. No tapering, no wobble, no rough or broken edges. Inner lines are the same color and about half as thick.
```

- 넷째 항목은 S-FIG2 넷째 항목의 글에서 숫자만 바꿨다(8 → 12: 2.4화소/단위에서 5.0단위. 결정 304, 바이블 4절).

## C-HAND

```
Colors:
- Main fills and their shadow tones: warm leather brown 7A5232 with shadow 634228 for the glove, parchment E9D8B4 for the cuff, dull olive green 5E6648 with a slightly darker shadow of the same hue for the sleeve.
- Avoid bright saturated yellow, orange, red, blue, purple or green, and pure white. Large areas are greyish and low in saturation.
```

## B-HAND

```
Background: one plain flat light grey color, about #D8D8D8, everywhere around the hand. No floor, no cast shadow, no scenery, no frame, no text, no letters, no signature, no watermark.
```

# 계획 032 H1h의 줄 (확정 그림. 결정 307)

## 계획 032 H1h의 줄 (확정 그림)

프롬프트 파일 `docs/style/prompts/032-H1h-player-hand.txt`가 정본이고 여기는 그 `Image:`부터 끝까지를 글자 그대로 옮긴 것이다(결정 195의 차례와 반대, 결정 307). 지시 블록은 세 장의 꼴(넣는 그림: 1 = `generated/032-H1c-player-hand.png` 바탕, 2 = `basis/bartolo-front.png`, 3 = `basis/bartolo-arms2.png` 화풍). 거기까지의 길: H1a → 사진 `reference/레이피어 파지.png`(결정 186의 예외, 사용자 지시) → H1b → H1c → H1h. 자루와 둥근 끝의 색(4A3A2C, 8A8680)은 `Colors:` 줄에 있고 신호가 아니다(결정 311).

```nImage: to the end of this message, word for word, as its prompt. Do not run shell commands. Do not read, create, change or delete any file. Do not use a browser, web search, computer use, apps or any other tool. Do not retry. When the image is done, reply with one line: done.

Image: Portrait, 1024x1536 pixels. One illustration of a single gloved hand holding a short handle, for a 2D game, seen from the player's own point of view.

Subject: the viewer's own right hand in a leather fencing glove, closed around a short upright handle, seen from behind. A parchment colored cuff at the wrist and a long plain olive green sleeve going down and to the right.

Pose and layout:
- The first referenced image is our own drawing of this hand and it is the base. Keep it: the same grip, the same angle of the hand and the wrist, the same size and place on the image, the short handle with the small round knob below the fist, and the sleeve going down and to the right to a straight lower edge near the bottom of the image. The sleeve keeps exactly the same width and outline as in the first image.
- The fist shows exactly four fingers, stacked one above another on the left side of the handle.
- The second and third referenced images are our own drawings of a different character, the main look of this game. Redraw the hand so it looks like it belongs to the same game as that character: the same kind of shapes, outlines, fills and shadows. Do not draw that character, his clothes or anything he holds.
- Change only the drawing style, as described in the Style lines below. The colors stay as in the first image.
- No guard, no rings, no blade, nothing above the flat end of the handle.
- The piece is drawn complete. Empty space around it. No other parts, no labels, no numbers, no guide lines, no dots. Nothing is cropped.

Style (draw a new, original illustration in the style of the second and third referenced images, as described here):
- A finished cartoon illustration of one gloved hand for a game, drawn with care, in the drawing style of the second and third referenced images: soft, simple, rounded-geometric shapes with straight sides and rounded corners. Simple and flat: a clean cartoon, not realistic and not painterly.
- Keep it as simple as the hands in the second and third images: the same small number of shapes. No extra seams, folds, stitches or wrinkles.
- Outlines: very dark warm brown, hex 3B2A1E. One even, bold line weight on every outer contour, the same line weight as the second image, smooth clean edges, round ends. No tapering, no wobble, no rough or broken edges. Inner lines are the same color and about half as thick.
- Fills: flat solid colors, muted and faded.
- Shadows: exactly one shadow tone per color, a slightly darker version of the same color and still clearly lighter than the outlines. Each shadow is one simple flat shape with a hard edge on the right side of the form, as if the light comes from the upper left. Shadows have no outline.
- Do not add: hatching, cross-hatching, engraving or etching lines, brush or ink texture, paper texture on the figure, gradients, soft or blurred shadow edges, highlights or shine, sweat drops, skin texture, fabric patterns, lace, embroidery.

Colors:
- Main fills and their shadow tones: warm leather brown 7A5232 with shadow 634228 for the glove, dark wood 4A3A2C for the wrapped handle, muted iron grey 8A8680 for the knob, parchment E9D8B4 for the cuff, dull olive green 5E6648 with a slightly darker shadow of the same hue for the sleeve.
- Avoid bright saturated yellow, orange, red, blue, purple or green, and pure white. Large areas are greyish and low in saturation.

Background: one plain flat light grey color, about #D8D8D8, everywhere around the hand. No floor, no cast shadow, no scenery, no frame, no text, no letters, no signature, no watermark.
```n
# 022의 블록 (쓰지 않는다)

기록으로 남긴다. 화풍 블록의 첫 줄이 스케치를 따라 그리게 만들었다(022 N1). 구도 블록과 바탕 블록은 021 프롬프트 그대로였고, 구도의 "Follow the attached sketch for …" 줄에 "and its drawing style"을 더했다.

### S-FIG (인물의 화풍)

```
Style (the attached sketch is our own drawing and it is the style reference: match its drawing style exactly and redraw it as a clean, finished illustration):
- Clean flat cartoon drawing, like a neat vector illustration. Simple rounded geometric shapes and few details.
- Big head, about one quarter of the height from the neck to the feet. Simple face: eyes exactly as in the sketch (small solid dark dots, or short curved lines for a smug or half-closed look), short thick eyebrows, a small mouth drawn as one short line, a simple nose shape. The expression comes only from the eyebrows, the eyes and the mouth.
- Outlines: very dark warm brown, hex 3B2A1E. One even line weight on every outer contour, smooth clean edges, round ends. No tapering, no wobble, no rough or broken edges. The few inner lines are the same color and about half as thick.
- Fills: flat solid colors, muted and faded, as in the sketch. Hair, beard, belt and shoes are filled with the same very dark brown as the outlines.
- Shadows: exactly one shadow tone per color, a slightly darker version of the same color and still clearly lighter than the outlines. Each shadow is one simple flat shape with a hard edge along the right side of the form, as if the light comes from the upper left. Shadows have no outline.
- Do not add: hatching, cross-hatching, engraving or etching lines, brush or ink texture, paper texture on the figure, gradients, soft or blurred shadow edges, highlights or shine, blush or rosy cheeks, sweat drops, tears, freckles, skin texture, fabric patterns, extra wrinkles or folds.
```

### C-FIG (인물의 색. 바르톨로)

```
Colors:
- Use the colors of the sketch. Main fills: dusty grey-blue 5C6F7E for the doublet and the sleeve, wood brown 6B5440 for the breeches, parchment E9D8B4 for the collar, cuffs, stockings and feather, skin EBC49F, faded brick red A5533F for the hat, pale warm grey CFC8BA for the blade and guard.
- Avoid bright saturated yellow, orange, red, blue, purple or green, and pure white. Large areas are greyish and low in saturation.
```

### S-ST (무대의 화풍)

```
Style (the attached sketch is our own drawing and it is the style reference: match its drawing style exactly and redraw it as a clean, finished illustration):
- Clean flat cartoon drawing with large flat planes of color and few details. Simple shapes and simple perspective, as in the sketch. The background is as simple as the characters that will stand in front of it.
- Outlines: very dark warm brown, hex 3B2A1E, even weight, smooth clean edges. Near things have slightly thicker outlines than far things. The calm middle has no outlines.
- Only the light parchment colored walls near the left and right edges may have a faint even paper grain. A few narrow bands of simple parallel diagonal hatching run only along the edges of those walls and inside door openings, as in the sketch. Paving stones appear only along the bottom edge, drawn as simple irregular shapes.
- The middle is a few deep, muted, dark flat tones as in the sketch: dark, but not black.
- Do not add: an engraving or etching look, cross-hatching, dense linework, brick or stone texture on walls, wood grain, plaster cracks, gradients, haze, light rays, glow.
```

### C-ST (무대의 색)

```
Colors: use the colors of the sketch. Dark middle tones around 3A3027, 3E4A55, 4E4336 and 5E4C39. Edge walls parchment E9D8B4, beams wood brown 7A5232, shutters and barrels dark wood 4A3A2C. Avoid bright saturated yellow, orange, red, blue, purple or green, and pure white. The central dark area has no bright or saturated color.
```

### 사람마다 바꾸는 줄 (022)

S-FIG의 둘째 항목 끝에 표정 한 문장을 붙이고, 넷째 항목의 짙은 덩이 문장과 C-FIG의 둘째 줄을 사람마다 바꿨다.

| 그림 | 표정 문장 | 짙은 덩이 문장 | C-FIG 둘째 줄의 색 목록 |
|---|---|---|---|
| 바르톨로 전신 | His character shows in the expression: smug and touchy. | 그대로 | 위 C-FIG 그대로 |
| 바르톨로 파츠 시트 | The three heads show the three expressions listed above and are clearly the same man. | 그대로 | 위 C-FIG 그대로 |
| 클라라 | Her character shows in the expression: worried and polite, eyebrows raised in the middle. | 뺀다(머리털이 나무 갈색이다) | Use the colors of the sketch. Main fills: muted olive green 6F7F4F for the dress, parchment E9D8B4 for the apron, wood brown 7A5232 for the hair, faded brick red A5533F for the hat, pale parchment E2D3B4 for the ribbon, skin EBC49F. |
| 비토리오 | His character shows in the expression: smug and self-satisfied, half-closed eyes and a thin smile. | His cap is filled with the same very dark brown as the outlines. | Use the colors of the sketch. Main fills: dusty dark red-brown 7E4A4A for the robe, ochre brown A8895E for the fur collar, very dark brown 3B2A1E for the cap, ochre C08A3E for the gold chain and the rings, wood brown 7A5232 for the purse, skin EBC49F. |

## 계획 032b의 블록 (내 칼)

프롬프트 `docs/style/prompts/032b-W1a-player-sword.txt`의 `Image:`부터 끝까지가 이 블록이다(결정 195의 차례: 명세가 먼저, 프롬프트가 옮겨 적는다). 넣는 그림 셋: 스케치 `generated/in/032b-in-sword.png`, `basis/player-hand.png`, `basis/bartolo-arms2.png`. 참고 사진은 넣지 않는다(사용자 답). 칠은 강철 `CFC8BA`, 그림자 `B3AB9C`(둘 다 Y 0.30 위라 상태 색 셰이더가 칠로 본다).

```
Image: Portrait, 1024x1536 pixels. One illustration of a single fencing rapier without its handle, for a 2D game, standing upright.

Subject: one fencing rapier for a stage duel, drawn alone, with no hand. A straight, slim blade that narrows evenly to a sharp point. At its base a low, round, dome shaped cup guard, and right below the cup a straight crossbar with rounded ends.

Pose and layout:
- The first referenced image is our own sketch of this rapier and it is the base. Keep it: the same outline, the same proportions, the same size and place on the image. The rapier stands perfectly upright in the middle of the image with the point at the top. The left half and the right half mirror each other.
- The blade is about 0.85 of the image height. The cup guard is a low dome, clearly wider than the blade and much lower than it is wide. The crossbar is a little wider than the cup.
- The lower edge of the crossbar is one straight horizontal line and it is the lowest thing in the drawing. Do not draw a handle, a grip, a knob or a hand below it. Nothing is drawn below the crossbar.
- The second and third referenced images are our own drawings from the same game: a gloved hand and a character holding a rapier. Redraw the rapier so it looks like it belongs to the same game: the same kind of shapes, outlines, fills and shadows. Do not draw that hand, that character, his clothes or his sleeves.
- The piece is drawn complete. Empty space around it. No other parts, no labels, no numbers, no guide lines, no dots. Nothing is cropped.

Style (draw a new, original illustration in the style of the second and third referenced images, as described here):
- A finished cartoon illustration of one rapier for a game, drawn with care, in the drawing style of the second and third referenced images: soft, simple, rounded-geometric shapes with straight sides and rounded corners. Simple and flat: a clean cartoon, not realistic and not painterly.
- Keep it as simple as the first image: the same small number of shapes. No engraving, no rivets, no rings, no extra bars, no ornaments.
- Outlines: very dark warm brown, hex 3B2A1E. One even, bold line weight on every outer contour, the same line weight as the second image, smooth clean edges, round ends. No tapering, no wobble, no rough or broken edges. Inner lines are the same color and about half as thick.
- Fills: flat solid colors, muted and faded.
- Shadows: exactly one shadow tone per color, a slightly darker version of the same color and still clearly lighter than the outlines. Each shadow is one simple flat shape with a hard edge on the right side of the form, as if the light comes from the upper left. Shadows have no outline.
- Do not add: hatching, cross-hatching, engraving or etching lines, brush or ink texture, paper texture, gradients, soft or blurred shadow edges, highlights or shine, sparkles, glow, blood.

Colors:
- Main fill and its shadow tone: pale warm steel grey CFC8BA with shadow B3AB9C for the blade, the cup guard and the crossbar. The shadow stays light, far lighter than the outlines.
- Avoid bright saturated yellow, orange, red, blue, purple or green, and pure white. The whole rapier is greyish and low in saturation.

Background: one plain flat light grey color, about #D8D8D8, everywhere around the rapier. No floor, no cast shadow, no scenery, no frame, no text, no letters, no signature, no watermark.
```

# 계획 034의 블록 (카운터 방과 의뢰인 다섯. 결정 348~351)

영어, ASCII만, 큰따옴표 없이(결정 187). 있는 블록은 고치지 않고 아래만 더한다(결정 195: 명세가 먼저, 프롬프트가 옮겨 적는다). 지시 블록은 "길 가·무대"의 한 장 블록 그대로다(카운터 방은 `guide image`, 의뢰인은 `024-V1a-client-vittorio.txt`의 `reference image`).

## P-CTR (카운터 방의 `Image:`·`Subject:`·`Composition:`. 넣는 그림은 `034-in-counter`, 1920×1080)

자리는 결정 350의 값을 폭·높이의 비로 옮겼다(선반 x 102 = 8%, 의뢰인 뒤 x 104~380 = 8~30%, 윗변 y 540 = 75%).

```
Image: Landscape, 1920x1080 pixels. Background for a shop counter scene in a 2D game, seen from behind the counter.

Subject: the customer side of a small office in a Renaissance-era Italian town where hired duelists take commissions, seen from behind its counter. A plain parchment colored plaster wall with eight narrow upright posts, a small wooden rack with a few practice swords leaning on it at the far left, and the long wooden counter across the bottom. No people, no animals.

Composition:
- Follow the attached layout sketch for the composition only.
- The top edge of the counter is one perfectly straight horizontal line across the whole width at 75 percent of the image height. The counter is seen straight from the front: no perspective, no visible counter top going back, no tilt. Below that edge only the front face of the counter shows.
- Above the counter the wall is seen straight from the front. Eight narrow upright posts stand evenly from the top of the image down to the counter, the first at the left edge, one every eighth of the width.
- The sword rack stays inside the left 8 percent of the width, between 7 and 67 percent of the height: four short shelves, each with three swords leaning upright on it.
- Two calm areas. Behind the customer, from 8 to 30 percent of the width and from 15 percent of the height down to the counter, there is only the plain wall and two posts, no other object and no linework. The front face of the counter has only four long, faint horizontal wood grain lines, no object, no knot, no panel.
- The rest of the wall to the right is plain too, because a large text panel will cover it. Nothing large near the right edge.
- No sign, no text, no windows, no doors, no other shelves, no candles, no lamps, no curtains, no arches, no stage, no people.
```

## S-CTR (카운터 방의 화풍. S-ST3에서 짙은 가운데를 밝은 양피지 벽으로 바꿨다)

```
Style (the attached image is our own drawing. It is the layout and the style reference: use its composition, its simple flat shapes and its colors. Draw a new, original illustration of this background that stays this simple):
- A finished cartoon background illustration for a game, in the drawing style of the attached image: large calm flat planes of color and simple shapes with clean edges. Keep it as simple as the attached image. Improve only the craft: clean construction and parts that join properly. Add only a little detail on the sword rack and the counter, such as the hilts and cross guards of the swords, the shelf brackets and the edge of the counter top. The background is as simple as the cartoon characters that will stand in front of it.
- Outlines: very dark warm brown, hex 3B2A1E, one even line weight, smooth clean edges. The top edge of the counter has one bold dark outline along its whole length.
- The light parchment wall is calm: one flat light tone with only a faint even paper grain. The posts are narrow bands of simple parallel diagonal hatching on the wall, not solid beams.
- Fills are flat, with at most one flat shadow tone per color and hard shadow edges. The front face of the counter is a dark, even wood brown.
- Do not add: an engraving or etching look, cross-hatching, dense linework, brick or stone texture, wood grain covering the wall, plaster cracks, gradients, haze, light rays, glow.
No text, no signature.
```

## C-CTR (카운터 방의 색)

```
Colors: The wall parchment E9D8B4 with a slightly darker parchment D2B98C, the hatching of the posts 6B5440, the counter front wood brown 7A5232, the counter top edge ochre brown A8895E, the shelves wood brown 7A5232, the sword blades pale steel CFC8BA, outlines 3B2A1E. Avoid bright saturated yellow, orange, red, blue, purple or green, and pure white.
```

## 의뢰인 다섯의 줄 (E·I·G·O·T. 넣는 그림은 `034-in-client-<이름>`)

`024-V1a-client-vittorio.txt`의 차례와 줄 그대로이고 아래만 바꾼다(결정 349): `Subject:`, 구도의 첫째·둘째 항목, S-FIG2의 둘째 항목 끝(표정 문장), 셋째 항목, 다섯째 항목, 색 블록. 둘째 구도 항목은 대명사와 손의 자리 때문에 바꾼다(가스파로는 손 하나를 든다). 첫 장이 기준 그림 둘과 다른 화풍으로 나오면 그 사람의 다음 장에 `basis/client-vittorio.png`를 둘째 그림으로 더하고 지시 블록을 "지시 블록 (두 장)"으로 한다.

구도의 첫째 항목(다섯 공통):

```
- The attached image is our own sketch of this character. It is the style reference: use its drawing style, its soft rounded shapes, its face type, its colors, its framing and its big head. Do not trace it: draw the character again as a new, better, finished illustration.
```

구도의 둘째 항목: `- Front view or a slight three-quarter view, head straight, both hands visible above waist level (he stands behind a shop counter that is not drawn).` — 이네스·오르솔라는 `she`, 가스파로는 `both hands visible above waist level`을 `one hand at waist level and the other raised beside the shoulder`로 바꾼다.

**포목상 에밀리오 (E)**

- Subject: `Emilio, a cloth merchant from a Renaissance-era Italian town, a sturdy middle-aged man with a short full beard. A vain duelist shamed his name in the middle of the market; he wants only a drop of blood and the face left untouched, because they will meet again on the next market day. He wears a plain shirt with rolled-up sleeves under a buttoned brown vest, and a tailor's measuring tape hangs around his neck. Under one arm he carries a rolled bolt of red cloth.`
- 표정 문장(언짢음): `His eyes are small solid dots under eyebrows that slant down toward the middle. His mouth is a short line curved downward. His character shows in the expression: displeased and stubborn.`
- 셋째 항목: `- Keep it nearly as simple as the reference image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and a hand with fingers that really holds the bolt of cloth. Add only a little detail inside the shapes: the tick marks on the measuring tape, three vest buttons, the rolled cuffs of the sleeves, the spiral end of the cloth bolt, one or two short fold lines on the shirt. Nothing else is added. No fabric patterns, no curls, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. His hair and beard are a very dark brown 4A3A2C.`
- 색: `- Main fills and their shadow tones: muted brown 8A7357 with shadow 6F5D46 for the vest, pale parchment E2D3B4 with shadow D2B98C for the shirt, faded brick red A5533F with shadow 84422F for the bolt of cloth, ochre C08A3E for the measuring tape, very dark brown 4A3A2C for the hair and beard, skin EBC49F.`

**바르톨로의 누이 이네스 (I)**

- Subject: `Ines, the younger sister of a vain duelist, a young woman from a Renaissance-era Italian town with dark hair parted in the middle and tied low at the nape. Her brother will stop his reckless duels once he wins one, so she asks the hired duelist to lose to him without it showing. She wears a plain dark brown dress and a grey-blue shawl over her shoulders. With both hands in front of her chest she holds a small handkerchief.`
- 표정 문장(근심): `Her eyes are small solid dots under eyebrows raised in the middle. Her mouth is a small straight line. Her character shows in the expression: worried and earnest.`
- 셋째 항목: `- Keep it nearly as simple as the reference image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and hands with fingers that really hold the handkerchief. Add only a little detail inside the shapes: the soft fold of the shawl over the shoulders, a simple low knot of hair, the corners of the handkerchief, one or two short fold lines on the dress. Nothing else is added. No fringe, no lace, no curls, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. Her hair is filled with the same very dark brown as the outlines.`
- 색: `- Main fills and their shadow tones: grey-blue 5C6F7E with shadow 4A5A67 for the shawl, dark brown 6B5440 with shadow 57442F for the dress, parchment E9D8B4 for the handkerchief, very dark brown 3B2A1E for the hair, skin EBC49F.`

**노름꾼 가스파로 (G)**

- Subject: `Gasparo, a gambler from a Renaissance-era Italian town, a thin, tall man with slicked dark hair, a thin mustache and a small pointed goatee. He has bet heavily on a vain duelist and wants the hired duelist to lose without it looking staged. He wears a shirt with an open collar, a dark grey-violet vest and a faded red neckerchief. One hand is raised beside his shoulder and shows two dice between his fingers.`
- 표정 문장(거만함, 얼굴 표의 줄): `His eyebrows are flat. His eyes are half closed, drawn as short lines curved downward. His mouth is a short slanted line. His character shows in the expression: smug and arrogant.`
- 셋째 항목: `- Keep it nearly as simple as the reference image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and a raised hand with fingers that really hold the two dice. Add only a little detail inside the shapes: the pips on the dice, two vest buttons, the knot of the neckerchief, the open shirt collar, one or two short fold lines on the shirt. Nothing else is added. No jewelry, no curls, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. His hair, mustache and goatee are filled with the same very dark brown as the outlines.`
- 색: `- Main fills and their shadow tones: dark grey-violet 5E5A6E with shadow 524E60 for the vest, pale parchment E2D3B4 for the shirt, faded brick red A5533F with shadow 84422F for the neckerchief, parchment E9D8B4 for the dice, very dark brown 3B2A1E for the hair, skin EBC49F.`

**무용 교사 오르솔라 (O)**

- Subject: `Orsola, a dance teacher from a Renaissance-era Italian town, an upright, tall woman with her hair pinned up in a high bun. A vain duelist stepped on her pupil's foot at her ball and laughed; she wants one cut on his leg and nothing else. She wears a fitted dusty plum bodice and a light shawl over her shoulders. One hand holds a closed folding fan across her chest.`
- 표정 문장(언짢음, 턱을 든다): `Her eyes are small solid dots under eyebrows that slant down toward the middle. Her mouth is a short line curved downward and her chin is lifted. Her character shows in the expression: displeased and proud.`
- 셋째 항목: `- Keep it nearly as simple as the reference image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and a hand with fingers that really holds the closed fan. Add only a little detail inside the shapes: the ribs of the closed fan, the neckline of the bodice, a seam down the front of the bodice, the soft edge of the shawl, a simple high bun. Nothing else is added. No jewelry, no lace, no curls, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded.`
- 색: `- Main fills and their shadow tones: dusty plum 8A5A6E with shadow 6F4859 for the bodice, light parchment D2B98C with shadow B89E74 for the shawl, wood brown 7A5232 for the fan, dark brown 6B5440 for the hair, skin EBC49F.`

**품팔이 토마소 (T)**

- Subject: `Tomaso, a day laborer from a Renaissance-era Italian town, a thin, small young man with short messy hair. A vain duelist cheated him of three months of wages and called him a thief; the little money he brings is all he has. He wears a loose, worn shirt with one square patch sewn on and a rope belt. With both hands in front of his chest he holds a flat cloth cap.`
- 표정 문장(근심): `His eyes are small solid dots under eyebrows raised in the middle. His mouth is a small straight line. His character shows in the expression: worried and humble.`
- 셋째 항목: `- Keep it nearly as simple as the reference image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and hands with fingers that really hold the cap. Add only a little detail inside the shapes: the stitches around the patch, the twist of the rope belt, the brim of the cap, a few spiky locks of hair, one or two short fold lines on the shirt. Nothing else is added. No holes, no dirt, no stains, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded.`
- 색: `- Main fills and their shadow tones: worn pale grey-brown B8A88A with shadow 9C8D71 for the shirt, muted brown 8A7357 for the patch, ochre brown A8895E for the rope belt, dark brown 6B5440 for the cap, wood brown 7A5232 for the hair, skin EBC49F.`

색 블록의 둘째 줄은 비토리오와 같다: `- Avoid bright saturated yellow, orange, red, blue, purple or green, and pure white. Large areas are greyish and low in saturation.`

# 계획 035의 줄 (상대 둘째 브루노. 결정 357~367)

영어, ASCII만, 큰따옴표 없이(결정 187). 판 Y0의 답 "나 · 브루노"(2026-11-24). 넣는 그림은 견본 `samples/035-second-opponent.html`에서 구운 `generated/in/035-in-front.png`(전신)·`035-in-parts.png`(파츠 배치)다.

## 브루노 전신 F1a (바이블 13.3 "새 사람의 전신(상대)")

차례: 지시 블록(한 장, `reference image`) → `Image:`(R1i 그대로) → 아래 `Subject:` → P-FIG(그대로) → S-FIG2(둘째 항목 끝·셋째·다섯째 항목만 아래로) → 아래 색 → R1i의 `Background:`.

- Subject: `Subject: Bruno, a gruff retired soldier and duelist from a Renaissance-era Italian town. A big, broad, square-built man with a bald head and a big bushy mustache. A plain shirt with an open collar under a leather vest, breeches, stockings, simple shoes, a low brimless soldier's cap with one small feather. He holds a rapier.`
- S-FIG2 둘째 항목 끝(표정 언짢음): `His eyes are small solid dark dots under thick eyebrows that slant down toward the middle. His mouth is a short line curved downward under the mustache. His character shows in the expression: gruff, displeased and stubborn.`
- 셋째 항목: `- Keep it as simple as the reference image: the same small number of shapes and the same few inner lines. Do not add details that the reference does not have. A plain open shirt collar. A plain leather vest with straight edges. Plain simple shoes without buckles. Plain cuffs. A simple fist with a few short finger lines. A plain low brimless cap with a band and one small feather. No extra seams, folds or wrinkles. Improve only the craft: clean construction, good proportions, parts that join properly and a hand that clearly holds the sword.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The mustache, the eyebrows, the belt and the shoes are filled with the same very dark brown as the outlines. His head is bald, with no hair on top.`
- 색: `- Main fills and their shadow tones: ochre brown A8895E with shadow 8C7050 for the leather vest, parchment E9D8B4 with shadow D2B98C for the shirt and the sleeve, muted olive green 6F7F4F with shadow 59663F for the breeches, parchment E9D8B4 for the stockings and the feather, skin EBC49F, dark brown 6B5440 for the cap, pale warm grey CFC8BA for the blade and guard.` 둘째 줄은 C-FIG2 그대로.
- 큰 면의 잰 기준(바이블 8절): 조끼 Y 0.55 · 그림자 0.45, 셔츠 0.85 · 0.73, 바지 0.47 · 0.38(칠 ≥ 0.42, 그림자 ≥ 0.30). 바르톨로 저고리 `#5C6F7E`와 색조 차 171°.

## 브루노 파츠 시트 P1a (바이블 13.3 "파츠 시트")

본보기 `prompts/024-P1a-bartolo-parts.txt`의 차례와 줄 그대로이고 아래 줄만 바꾼다. 넣는 그림 둘: `basis/bruno-front.png`(사람), `generated/in/035-in-parts.png`(배치). "팔은 짧다"를 세게 적는다(바이블 16절).

- Subject: `Subject: Bruno, a gruff retired soldier and duelist from a Renaissance-era Italian town, the same character as in the first referenced image. A big, broad, square-built man with a bald head and a big bushy mustache. A plain shirt with an open collar under a leather vest, breeches, stockings, simple shoes, a low brimless soldier's cap with one small feather. A rapier.`
- 파츠 1: `  1. the head three times, without the cap, each with a short neck stub and with the bald top of the head drawn complete. The three heads are the same size;`
- 파츠 2: `  2. the cap alone, without the feather;`
- 파츠 4: `  4. the torso alone, without arms, legs or head: the shirt with its open collar, the leather vest and the belt, with the shoulders and the base of the neck drawn complete. No arm is attached on either side;`
- 파츠 5: `  5. the sword arm alone, from the shoulder to the wrist, as one straight shirt sleeve with a rounded top and the cuff at the lower end. It hangs straight down and it is short, as in the layout sketch: no longer than the torso from the shoulder to the belt;`
- 첫 머리 문장(S-PARTS 둘째 항목의 첫 머리): `The first head is gruff and displeased, exactly the face of the first referenced image: eyes drawn as small solid dark dots under thick eyebrows that slant down toward the middle, and a short line curved downward under the big mustache.`
- 셋째 항목: `- Keep exactly the amount of detail of the first referenced image: the same open shirt collar, the straight edges of the leather vest, the belt and its buckle, the plain cuffs, the fingers on the fist and the band and the small feather of the cap. Nothing else is added. No puffy sleeves, no ballooning breeches, no curls, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The mustache, the eyebrows, the belt and the shoes are filled with the same very dark brown as the outlines. The head is bald, with no hair on top.`
- 색: 전신 F1a의 색 줄 그대로.

## 브루노 팔 시트 A1a (바이블 13.3 "팔 시트", 본보기 `030c-A2a`)

본보기 `prompts/030c-A2a-bartolo-arms.txt`의 줄 그대로이고 `Subject:`의 이름과 색 블록의 첫 줄만 바꾼다. 넣는 그림 둘: `basis/bruno-parts.png`(사람), `generated/in/030c-in-arms.png`(자세 안내도, 바르톨로와 같은 장). 소매 폭은 바르톨로의 1.12배(게임 단위 47.7 대 42.7)라 0.85~1.15 안이어서 안내도를 다시 굽지 않는다(결정 359).

- Subject: `Subject: Bruno, the same character as in the first referenced image. Only his sword arm, his sword hand and his rapier, in a few different poses.`
- 색: 전신 F1a의 색 줄 그대로.
- A1b(고치기, "팔 시트를 고칠 때"의 꼴. 넣는 그림은 직전 시트 A1a 하나): A1a는 세 팔의 소매를 조끼 색(갈색)으로 그려 파츠 시트의 셔츠 소매와 어긋났다(굳은 확인에 걸림). `Change:` 줄: `Change: every sleeve is the plain shirt sleeve of this character, filled with parchment E9D8B4 with shadow D2B98C instead of ochre brown; the fists, the cuffs, the rapiers, the guards and the shapes and places of all three parts stay exactly as they are.`
- A1c(고치기, 넣는 그림은 직전 시트 A1b 하나. 판 Y3의 답 "칼자루를 가로지르는 손가락으로"): `Change: on all three fists, the four fingers wrap around the grip: draw them as four short rounded finger bands lying side by side across the grip, stacked one above the other, with a thin line between the fingers, like the hand of someone firmly holding a stick; the thumb lies along the grip; the sleeves, the cuffs, the rapiers, the guards and the shapes and places of all three parts stay exactly as they are, and the shadow of each fist stays on its right side.`

# 계획 037의 줄 (상대 셋째 로렌초. 결정 437~448)

영어, ASCII만, 큰따옴표 없이(결정 187). 사용자의 답 "로렌초"와 판 Y0의 답 "가 — 035의 색 그대로"(2026-11-25). 넣는 그림은 견본 `samples/037-third-opponent.html`에서 구운 `generated/in/037-in-front.png`(전신)·`037-in-parts.png`(파츠 배치)다.

## 로렌초 전신 F1a (바이블 13.3 "새 사람의 전신(상대)")

차례는 브루노 F1a와 같다(계획 035의 줄). 아래 줄만 바꾼다.

- Subject: `Subject: Lorenzo, a vain young nobleman and duelist from a Renaissance-era Italian town. A slim, narrow-built dandy with short dark hair and a small pointed chin beard, without a mustache. A fitted doublet with a plain high collar and one plain diagonal sash across the chest, breeches, stockings, simple shoes, a wide flat-brimmed hat with a low crown and one small feather. He holds a rapier.`
- S-FIG2 둘째 항목 끝(표정 거만함 — 3절 표의 평평한 눈썹 · 아래로 휜 반달 선 · 비스듬한 선): `His eyes are closed, drawn as two short curved lines that bend downward, under flat, level eyebrows. His mouth is a short slanted line. His character shows in the expression: haughty, vain and scornful.`
- 셋째 항목: `- Keep it as simple as the reference image: the same small number of shapes and the same few inner lines. Do not add details that the reference does not have. A plain high collar. A plain fitted doublet with straight edges and one plain diagonal sash, placed as in the reference image. Plain simple shoes without buckles. Plain cuffs. A simple fist with a few short finger lines. A plain wide flat-brimmed hat with a low crown, a band and one small feather. No extra seams, folds or wrinkles. Improve only the craft: clean construction, good proportions, parts that join properly and a hand that clearly holds the sword.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hair, the pointed chin beard, the eyebrows, the belt and the shoes are filled with the same very dark brown as the outlines. He has no mustache.`
- 색: `- Main fills and their shadow tones: muted olive green 6F7F4F with shadow 59663F for the doublet and the sleeve, faded brick red A5533F with shadow 84422F for the sash, ochre brown A8895E with shadow 8C7050 for the breeches, parchment E9D8B4 with shadow D2B98C for the collar, the cuffs, the stockings and the feather, skin EBC49F, dark brown 5E4C39 with shadow 4A3F34 for the hat, pale warm grey CFC8BA for the blade and guard.` 둘째 줄은 C-FIG2 그대로.
- 색의 겹침(판 Y0에서 알리고 받은 답): 바지 `#A8895E`는 브루노의 조끼와, 저고리 `#6F7F4F`는 브루노의 바지와 같은 색이다. 갈림은 몸통 폭(바르톨로의 0.81, 브루노의 0.64)과 챙 넓은 모자, 붉은 띠가 맡는다. 게임에 넣은 뒤 판 Y4-3에서 다시 본다.

## 로렌초 파츠 시트 P1a (바이블 13.3 "파츠 시트")

본보기와 차례는 브루노 P1a와 같다. 넣는 그림 둘: `basis/lorenzo-front.png`(사람), `generated/in/037-in-parts.png`(배치). "팔은 짧다"를 세게 적는다(바이블 16절). 바꾸는 줄:

- Subject: 전신의 `Subject:`에서 첫 문장 뒤에 `, the same character as in the first referenced image`를 붙이고 끝의 `He holds a rapier.`를 `A rapier.`로.
- 파츠 1: 머리 셋은 모자 없이, 짧은 목과 함께, 머리털의 윗부분을 다 그린다(`with the top of the hair drawn complete`).
- 파츠 2: `  2. the hat alone, without the feather;`
- 파츠 4: 몸통은 높은 목깃·저고리·비스듬한 띠·허리띠, 양쪽에 팔 없음.
- 파츠 5: 칼 든 팔은 저고리의 소매 하나(`one straight doublet sleeve`), 곧게 내려오고 짧다(어깨에서 허리띠까지보다 길지 않다).
- 첫 머리 문장: 전신의 표정 문장을 "exactly the face of the first referenced image"와 함께.
- 색: 전신 F1a의 색 줄 그대로.

## 로렌초 팔 시트 A1a (바이블 13.3 "팔 시트", 본보기 `030c-A2a`)

본보기의 줄 그대로이고 `Subject:`의 이름과 색 블록의 첫 줄만 바꾼다. 넣는 그림 둘: `basis/lorenzo-parts.png`(사람), `generated/in/030c-in-arms.png`(자세 안내도). 035에서 몫을 쓰게 한 둘을 첫 프롬프트에 미리 넣는다(결정 440):

- 소매의 색: `Every sleeve is the doublet sleeve of this character, filled with muted olive green 6F7F4F with shadow 59663F, the same as the arm in the first referenced image.`
- 칼자루를 가로지르는 손가락: `On all three fists, the four fingers wrap around the grip: draw them as four short rounded finger bands lying side by side across the grip, stacked one above the other, with a thin line between the fingers; the thumb lies along the grip.`

# 계획 041의 줄 (상대 넷째 세라피나. 결정 618~621)

영어, ASCII만, 큰따옴표 없이(결정 187). 판 S0(그림 생성 없음, 견본 `samples/041-fourth-opponent.html`)에서 몸의 값을 굳혔다: 목의 자리 −212, 머리 그림(목~머리털 꼭대기) 139, 모자 없는 꼭대기 351, 모자 쓴 꼭대기 354, 발끝 216, 기둥의 폭 76 + 선(바르톨로 허리 줄의 0.64, 로렌초의 0.79). 넣는 그림은 그 견본에서 구운 `generated/in/041-in-front.png`(전신, 모자 없이)·`041-in-parts.png`(파츠 배치)와, 030c의 팔 안내도에서 소매 폭만 0.72배로 줄인 `generated/in/041-in-arms.png`다(037 결정 440의 길. 소매 폭이 바르톨로의 0.85보다 가늘다).

세 상대와 다른 것 셋:

- **다리의 줄 넷을 그녀의 것으로 바꾼다**(계획 041 메인의 결정 M-5): 본보기 블록의 다리 말(P-FIG 둘째·셋째 항목, P-PARTS의 4번·8번)이 한 기둥의 긴 옷과 부딪힌다. 아래 "다리의 줄"이라고 적은 넷이다. 세라피나의 프롬프트에는 `breeches` · `feet apart` · `both legs`가 없어야 한다.
- **전신은 모자를 쓰지 않는다**: 모자는 모자를 노리는 의뢰가 씌울 때만 있다. 전신의 `Subject:`와 색 줄에 모자가 없고 P-FIG 여섯째 항목(깃털)을 뺀다. 모자와 깃털은 파츠 시트에서만 그린다(낮고 납작한 둥근 모자 — 교전 꼭대기 ≥ 142가 되게 머리 꼭대기를 덮어 쓰고 머리털 위로 10 안쪽만 솟는다).
- **여자다**: 블록의 `He` · `His` · `man`은 그 줄을 옮길 때 `She` · `Her` · `woman`으로만 바꾼다(아래에 그 줄을 다 적었다). 화풍 블록의 "큰 머리" 문장은 고치지 않는다 — 키는 긴 목·긴 옷·목의 자리로 낸다.

## 세라피나 전신 F1a (바이블 13.3 "새 사람의 전신(상대)")

차례는 브루노 F1a와 같다(계획 035의 줄). P-FIG의 첫째·일곱째 항목과 S-FIG2의 첫째·넷째·여섯째·일곱째 항목, 색 블록의 둘째 줄, 지시 블록·`Image:`·`Background:`는 그대로이고 아래 줄만 바꾼다.

- Subject: `Subject: Serafina, the senior duelist and bookkeeper of a rival dueling agency in a Renaissance-era Italian town. A very tall and very thin woman of about fifty, narrow-shouldered, with a long neck. Dark hair parted in the middle and pulled back tight and smooth. Small round spectacles. A long, narrow, straight gown that falls to the ankles as one single column, with long narrow sleeves, a stiff high standing collar and plain cuffs, a thin cord belt, simple shoes. She holds a rapier.`
- P-FIG 둘째 항목(자세. 다리의 줄 1): `- Front view or a very slight turn. She stands at ease but ready for a duel: a relaxed, confident fencer's stance, upright and still, weight balanced. Calm and unhurried.`
- P-FIG 셋째 항목(팔다리. 다리의 줄 2): `- Her arms are simple and straight, like in the reference image, with no bend at the elbow: each arm is one simple straight rounded shape. Her legs are hidden: from the waist down the gown is one single straight column with rounded corners, and only the two shoe tips show under the hem.`
- P-FIG 넷째 항목(칼 팔. `His`를 `Her`로만): `- Her sword arm is on the viewer's left. The arm is short and straight, held out a little from the body at a slant, with the hand at waist height. The hand grips the rapier at the ready, with the blade pointing up and leaning outward, away from the body, so the blade crosses neither the body nor the head.`
- P-FIG 다섯째 항목(등 뒤의 손 대신 장부): `- Her other arm clamps one thick closed account book against her side, on the viewer's right. The book sticks out past the outline of the body.`
- P-FIG 여섯째 항목(깃털): 뺀다.
- S-FIG2 둘째 항목 끝(표정 깐깐함 — "얼굴과 비례" 표의 곧은 막대 둘, 한쪽만 조금 높음 · 코안경 안의 점 · 곧은 짧은 선): `Her eyebrows are two short straight bars, and the one on the viewer's right sits a little higher than the other. Her eyes are two small solid dots, each inside a small round spectacle lens drawn as a thin line circle. Her mouth is a short straight line. Her character shows in the expression: strict, exacting and unimpressed.`
- 셋째 항목: `- Keep it as simple as the reference image: the same small number of shapes and the same few inner lines. Do not add details that the reference does not have. A plain stiff standing collar that reaches the chin. A plain narrow gown with straight edges, no folds and no visible legs. A thin plain cord belt. Plain cuffs. Plain simple shoes, only the tips show under the hem. One thick closed book with a plain cover. Small round spectacles without a chain. A simple fist with a few short finger lines. No extra seams, folds or wrinkles. Improve only the craft: clean construction, good proportions, parts that join properly and a hand that clearly holds the sword.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hair, the eyebrows, the cord belt, the shoes and the cover of the book are filled with the same very dark brown as the outlines. She wears no hat.`
- 색: `- Main fills and their shadow tones: dusty greyish plum 8E6E80 with shadow 765A6A for the gown and the sleeves, parchment E9D8B4 with shadow D2B98C for the collar, the cuffs and the page edges of the book, skin EBC49F, pale warm grey CFC8BA for the blade and guard.` 둘째 줄은 C-FIG2 그대로.
- 큰 면의 기준(바이블 8절): 긴 옷 `#8E6E80` Y 0.46 · 그림자 `#765A6A` 0.38(칠 ≥ 0.42, 그림자 ≥ 0.30), S 23%. 색조 326° — 올린 전신에서 잰 세 상대의 큰 면 여섯과 색조 차 63°~122°(판 S0의 ①).

## 세라피나 파츠 시트 P1a (바이블 13.3 "파츠 시트")

본보기와 차례는 브루노 P1a와 같다. 넣는 그림 둘: 판 S1에서 올린 그녀의 전신(사람), `generated/in/041-in-parts.png`(배치). 팔의 길이 말은 본보기 그대로 둔다(시트의 팔은 틀보다 길게 나오는 버릇이 있다 — 긴 팔은 그 버릇에 맡기고 넘치면 값 파일의 배율로 줄인다). 바꾸는 줄:

- Subject: `Subject: Serafina, the senior duelist and bookkeeper of a rival dueling agency in a Renaissance-era Italian town, the same character as in the first referenced image. A very tall and very thin woman of about fifty, narrow-shouldered, with a long neck. Dark hair parted in the middle and pulled back tight and smooth. Small round spectacles. A long, narrow, straight gown that falls to the ankles as one single column, with long narrow sleeves, a stiff high standing collar and plain cuffs, a thin cord belt, simple shoes, a low flat round cap with one small feather lying sideways. A rapier.`
- P-PARTS 첫째 항목(`the same man`을 `the same woman`으로만): `- The first referenced image is our own drawing of this character and it is the character reference: draw exactly the same woman, with the same drawing style, the same shapes, the same face, the same clothes, the same colors and the same line weight.`
- **이음선의 자리**(F1a를 잰 뒤에 더했다, 2026-11-27): 전신 F1a는 허리끈을 스케치보다 약 14단위 높게 그렸다(전체 키는 같다). 허리끈은 몸통 파츠와 옷 기둥의 이음선이라, 시트가 전신을 따르면 옷 기둥이 길어져 발끝(식)이 221을 넘는다. 그래서 4번에 "허리끈이 이 조각의 맨 아래 가장자리다"를, 8번에 "이 조각은 몸통 조각의 어깨~허리끈보다 길지 않다"를 넣었다(배치도 `041-in-parts`의 비례: 몸통의 어깨~허리끈 210, 옷 기둥 213). 그래도 길게 나오면 값 파일의 다리 세로 배율로 맞춘다.
- 파츠 1: `  1. the head three times, without the cap, each with a short neck stub and with the top of the hair drawn complete. The three heads are the same size;`
- 파츠 2: `  2. the cap alone, without the feather;`
- 파츠 4(다리의 줄 3): `  4. the torso alone, without the sword arm, the lower gown or the head: the upper gown with its cord belt and standing collar, with the shoulders and the base of the neck drawn complete, and with her other arm clamping the closed account book against her side on the viewer's right. The book is part of this piece. The cord belt is the very bottom edge of this piece. No arm is attached on the viewer's left;`
- 파츠 5: `  5. the sword arm alone, from the shoulder to the wrist, as one straight narrow gown sleeve with a rounded top and the cuff at the lower end. It hangs straight down and it is short, as in the layout sketch: no longer than the torso from the shoulder to the belt;`
- 파츠 8(다리의 줄 4): `  8. the lower gown alone, from the waist down: one single straight column of cloth with rounded corners, with two shoe tips under the hem. No separate legs. This piece starts right under the cord belt and it is no taller than the torso piece is from the shoulders to the cord belt, as in the layout sketch.`
- 머리 셋 문장(S-PARTS 둘째 항목의 끝): `The first head is strict and exacting, exactly the face of the first referenced image: two short straight eyebrow bars, the one on the viewer's right a little higher, eyes drawn as two small solid dots inside small round spectacle lenses, and a short straight line for a mouth. The second head is flustered and caught off guard: eyebrows raised high, eyes drawn as small dark dots inside the round spectacle lenses, which are filled with a plain light parchment color, and a small oval mouth. The third head is dizzy and dazed: crooked eyebrows, eyes drawn as two small X marks, the spectacles knocked crooked, and a wavy line for a mouth. The three heads are clearly the same woman.`
- 셋째 항목: `- Keep exactly the amount of detail of the first referenced image: the same stiff standing collar, the straight edges of the gown, the thin cord belt, the plain cuffs, the closed book with its plain cover, the small round spectacles and the fingers on the fist. The cap is a low flat round cap, dark brown 5E4C39 with shadow 4A3F34, with one small parchment feather lying sideways. Nothing else is added. No puffy sleeves, no folds on the gown, no curls, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hair, the eyebrows, the cord belt, the shoes and the cover of the book are filled with the same very dark brown as the outlines.`
- 색: `- Main fills and their shadow tones: dusty greyish plum 8E6E80 with shadow 765A6A for the gown and the sleeves, parchment E9D8B4 with shadow D2B98C for the collar, the cuffs, the page edges of the book and the feather, skin EBC49F, dark brown 5E4C39 with shadow 4A3F34 for the cap, pale warm grey CFC8BA for the blade and guard.` 둘째 줄은 C-FIG2 그대로.

## 세라피나 팔 시트 A1a (바이블 13.3 "팔 시트", 본보기 `030c-A2a`)

본보기의 줄 그대로이고 `Subject:`의 이름과 색 블록의 첫 줄(파츠 시트 P1a의 색 줄)만 바꾼다. 넣는 그림 둘: 판 S2에서 올린 그녀의 파츠 시트(사람), `generated/in/041-in-arms.png`(자세 안내도 — 030c의 안내도에서 세 팔의 소매와 소매 끝만 축을 따라 0.72배로 좁혔다. 주먹·날밑·칼날은 그대로다). 037처럼 둘을 첫 프롬프트에 미리 넣는다(결정 440):

- Subject: `Subject: Serafina, the same character as in the first referenced image. Only her sword arm, her sword hand and her rapier, in a few different poses.`
- 소매의 색(줄 전체): `- Every sleeve is the narrow gown sleeve of this character, filled with dusty greyish plum 8E6E80 with shadow 765A6A, the same as the arm in the first referenced image. The cuff at the end of every sleeve is parchment colored, as in the first image.`
- 칼자루를 가로지르는 손가락(줄 전체. 037의 프롬프트가 쓴 꼴 그대로 — 끝의 주먹 크기 문장까지): `- On all three fists, the four fingers wrap around the grip: draw them as four short rounded finger bands lying side by side across the grip, stacked one above the other, with a thin line between the fingers; the thumb lies along the grip. Every fist is one compact closed fist of the same size as the fist in the first image, with the shadow on its right side.`
- 나머지 줄(`- Part 1:`~`- Part 3:`, 화풍 블록, 바탕)은 `prompts/037-A1a-lorenzo-arms.txt`와 글자까지 같다(본보기 `030c-A2a`의 줄). 넣는 그림의 차례: 파츠 시트가 첫째, 안내도가 둘째.
- 판정의 기준 둘은 그녀의 것이다(메인이 대신 고른 임시 기준, 계획 041 판 S3): 소매 폭(A-4)은 자기 파츠 시트의 팔 폭의 0.85~1.15, 주먹은 바르톨로 주먹 폭의 0.85~1.15(칼자루·날밑과 맞아야 한다).

# 계획 042의 줄 (상대 다섯째 아고스티노. 결정 648~651)

영어, ASCII만, 큰따옴표 없이(결정 187). 판 S0(그림 생성 없음, 견본 `samples/042-fifth-opponent.html`)에서 몸의 값을 굳혔다: 목의 자리 −204, 머리 그림(목~정수리) 104, 모자 없는 꼭대기 308, 머리 가운데의 자(꼭대기 − 머리 그림 ÷ 2) 256, 어깨 돔의 윗선 238(목보다 34 위 — 네 상대는 −7~+1), 돔의 폭 185 ÷ 허리 98 = 1.89(네 상대는 1.00~1.13), 모자 쓴 꼭대기 321, 발끝 190, 다리 사이(무릎 높이의 빈 폭 ÷ 바깥 폭) 0.57(바지의 셋은 0.35~0.39). 넣는 그림은 그 견본에서 구운 `generated/in/042-in-front.png`(전신, 모자 없이)·`042-in-parts.png`(파츠 배치 — 덩이 열하나: 지팡이가 다리 곁에 따로 선다)와, 030c의 팔 안내도에서 소매 폭만 0.847배로 줄인 `generated/in/042-in-arms.png`다(041의 길).

네 상대와 다른 것 넷:

- **다리가 휘었다**: 본보기 블록의 "다리는 곧다"는 말(P-FIG 셋째 항목 `the legs are straight` · `Each arm and each leg is one simple straight rounded shape`)이 O자로 휜 다리와 부딪힌다. P-FIG 둘째·셋째 항목과 P-PARTS의 8번을 그의 것으로 바꾼다. 팔다리를 굽히지 않는다는 규칙은 그대로다 — 다리는 굽은 것이 아니라 바깥으로 휜 둥근 꼴 하나다. 아고스티노의 프롬프트에는 `legs are straight` · `both legs straight` · `breeches`가 없어야 한다(`feet apart`는 그의 자세와 맞아 둔다).
- **지팡이를 짚는다**: 칼을 들지 않은 손이 등 뒤가 아니라 지팡이의 머리 위다(P-FIG 다섯째 항목). 게임에서는 지팡이가 다리 파츠에 붙고 주먹은 몸통 파츠의 것이다 — 파츠 시트의 4번(몸통: 곧게 내려온 팔과 주먹, 지팡이 없음)과 8번(다리: 곁에 따로 선 지팡이)을 그의 것으로 바꾼다. 파츠 시트의 덩이는 열하나다(파츠 수의 말 `Ten separate parts`는 그대로 둔다 — 지팡이는 8번 안의 것이다).
- **목이 없다**: 솟은 어깨의 돔에 머리가 파묻혀 있다. 머리 파츠에 목 밑동을 그리지 않는다(파츠 시트의 1번). 턱수염이 목의 자리 아래로 내려가는 밑동이다.
- **전신은 모자를 쓰지 않는다**(041과 같다): 전신의 `Subject:`와 색 줄에 모자가 없고 P-FIG 여섯째 항목(깃털)을 뺀다. 모자(정수리에 얹는 작은 둥근 모자)와 깃털은 파츠 시트에서만 그린다. 화풍 블록의 "큰 머리" 문장은 고치지 않는다.

**파츠 단계가 굳힌 값**(판 S2·S3, 2026-11-27. 올린 그림 `basis/agostino-front.png` · `basis/agostino-parts.png` · `basis/agostino-arms.png`, 값 파일 `tools/cutparts-agostino.psd1` · `tools/cutarms-agostino.psd1`, 그림 데이터 `data/opponents/agostino_art.tres`): 스케치의 값에서 달라진 것만 적는다. 목의 자리 **−200**(머리 그림이 109.9로 나와 줄이지 않고 목을 내렸다 — 모자 없는 꼭대기 309.9, 머리 가운데의 자 255.0), 모자의 원점 (0, −98.1)(모자 쓴 꼭대기 335.8), 어깨 (−92.2, −188), 팔 104.0(팔·주먹·칼의 배율 0.82), 발끝 189.9(다리 가로 0.90 · 세로 0.925), 돔의 폭 208.4 ÷ 허리 117.3 = 1.78, 다리 사이 0.556. 지팡이는 다리 파츠의 상자 안에 있고(텍스처가 골반 위로 68단위 솟는다) 그 윗끝(골반 위 66)이 몸통 파츠의 주먹(35.6~78.4) 뒤에 든다. 팔 시트의 `K` 0.413(소매 0.94 · 주먹 1.15 · 선 3.3단위 — 선은 3.6 아래이나 적고 받았다).

## 아고스티노 전신 F1a (바이블 13.3 "새 사람의 전신(상대)")

차례는 브루노 F1a와 같다(계획 035의 줄). P-FIG의 첫째·넷째·일곱째 항목과 S-FIG2의 첫째·넷째·여섯째·일곱째 항목, 색 블록의 둘째 줄, 지시 블록·`Image:`·`Background:`는 그대로이고 아래 줄만 바꾼다.

- Subject: `Subject: Agostino, an old fencing master in a Renaissance-era Italian town. A short, stooped old man of about seventy. His shoulders are hunched up high and round like one dome, and his big bald head sits low between them: no neck shows and the chin is below the line of the shoulders. White tufts of hair stick out sideways above the ears, heavy white eyebrows, and a long pointed white chin beard that hangs down to the top of the chest. He has no moustache. He wears an old pale padded fencing jacket with one dark round target patch sewn on the chest, wide and round at the shoulders and narrow at the waist, plain narrow hose on thin bowed legs, simple shoes. He holds a rapier.`
- P-FIG 둘째 항목(자세): `- Front view or a very slight turn. He stands ready for a duel but at ease, feet apart, weight on both feet. Sly and patient.`
- P-FIG 셋째 항목(팔다리 — 휜 다리): `- His arms are simple and straight, like in the reference image, with no bend at the elbow: each arm is one simple straight rounded shape. His legs are thin and bowed outward: each leg is one simple rounded shape that curves outward, and a clear open gap shows between the knees.`
- P-FIG 다섯째 항목(등 뒤의 손 대신 지팡이): `- His other arm hangs straight down on the viewer's right and its closed fist covers the top of a plain straight walking cane. The cane stands apart from the body, with open space between the cane and the leg, and reaches the ground beside his foot.`
- P-FIG 여섯째 항목(깃털): 뺀다.
- S-FIG2 둘째 항목 끝(표정 능청 — "얼굴과 비례" 표의 눈 위로 늘어진 흰 덩이 둘 · 위로 굽은 짧은 선 둘 · 한쪽 꼬리만 올라간 짧은 선): `His eyebrows are two heavy white tufts that hang over the eyes. His eyes are two short lines curved upward, like smiling eyes. His mouth is a short line with one corner turned up, a small sly smile. There is no moustache: the upper lip is bare, and a long pointed white beard grows from the chin only. His character shows in the expression: sly, patient and amused.`
- 셋째 항목: `- Keep it as simple as the reference image: the same small number of shapes and the same few inner lines. Do not add details that the reference does not have. A plain padded jacket with a few straight quilting lines. One dark round patch on the chest. Plain narrow hose without folds. Plain simple shoes. One plain straight cane without ornament. A simple fist with a few short finger lines. No extra seams, folds or wrinkles. Improve only the craft: clean construction, good proportions, parts that join properly and a hand that clearly holds the sword.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The chest patch, the shoes and the cane are filled with the same very dark brown as the outlines. The hair tufts, the eyebrows and the chin beard are not dark: they are filled with pale parchment and drawn with the dark outline. He wears no hat.`
- 색: `- Main fills and their shadow tones: pale worn linen grey B7AD9A with shadow 9C927F for the padded jacket and the sleeves, dull grey-brown 857868 with shadow 6F6457 for the hose, parchment E9D8B4 with shadow D2B98C for the hair tufts, the eyebrows and the chin beard, skin EBC49F, pale warm grey CFC8BA for the blade and guard.` 둘째 줄은 C-FIG2 그대로.
- 큰 면의 기준(바이블 8절): 검술복 `#B7AD9A` Y 0.68 · 그림자 `#9C927F` 0.58(칠 ≥ 0.42, 그림자 ≥ 0.30), S 16%. 다섯 가운데 하나뿐인 밝은 큰 면이다 — 올린 전신에서 잰 네 상대의 큰 면 일곱과 Y 차 0.13~0.21(판 S0의 ①. 색조는 브루노의 조끼·로렌초의 바지와 6° 차라 갈림은 밝기가 맡는다). 양말 `#857868` Y 0.48 · `#6F6457` 0.40.
- 흰 털과 검술복(판 S0의 눈 확인): 턱수염·머리 술·눈썹은 양피지 `#E9D8B4`(Y 0.85)에 짙은 선이다. 검술복과의 Y 차는 0.17이고 교전·멀리의 색 장에서 묻히지 않았다. 생성 그림에서 묻히면 계획 042의 차례로 고친다(턱수염의 그림자 몫과 가닥 선 → 검술복을 `#A89E8B` / `#8E8472`로 → 표적 헝겊을 올린다).

## 아고스티노 파츠 시트 P1a (바이블 13.3 "파츠 시트")

본보기와 차례는 브루노 P1a와 같다. 넣는 그림 둘: 판 S1에서 올린 그의 전신(사람), `generated/in/042-in-parts.png`(배치). 팔의 길이 말은 본보기 그대로 둔다. 바꾸는 줄(P-PARTS의 첫째 항목 `the same man`은 그대로다):

- Subject: `Subject: Agostino, an old fencing master in a Renaissance-era Italian town, the same character as in the first referenced image. A short, stooped old man of about seventy. His shoulders are hunched up high and round like one dome, and his big bald head sits low between them: no neck shows and the chin is below the line of the shoulders. White tufts of hair stick out sideways above the ears, heavy white eyebrows, and a long pointed white chin beard that hangs down to the top of the chest. He has no moustache. He wears an old pale padded fencing jacket with one dark round target patch sewn on the chest, wide and round at the shoulders and narrow at the waist, plain narrow hose on thin bowed legs, simple shoes, a small round skullcap with one small feather lying sideways. A plain straight walking cane. A rapier.`
- 파츠 1(목 밑동 없이, 턱수염까지): `  1. the head three times, without the cap, each with the bald top of the head drawn complete and with the long pointed chin beard hanging below the chin. No neck is drawn under the head. The three heads are the same size;`
- 파츠 2: `  2. the cap alone, without the feather;`
- **F1a를 잰 뒤에 고친 것 넷**(2026-11-27, 판 S1의 재기 `measure-F1a-extra.txt`. 4번·8번·다섯째 항목의 세 줄): ① 4번의 "주먹이 이 조각의 맨 아래 가장자리"는 바로 뒤의 "밑단이 이 조각의 맨 아래 가장자리"와 부딪혀 팔이 밑단까지 길어질 수 있었다 — 전신 F1a의 주먹은 허리 높이(골반 위 약 46~84, 밑단보다 약 80 위)라 "허리 높이의 빈 주먹, 밑단은 주먹보다 한참 아래"로 바꿨다. ② 8번의 "지팡이는 이 조각의 꼭대기만큼"은 엉덩이 윗변까지만 그려질 수 있었다 — 그러면 지팡이 윗끝(골반 위 9)이 주먹 아랫변(골반 위 46)에 닿지 않아 틈이 보인다. 배치도 `042-in-parts`의 비례(지팡이가 엉덩이 윗변 위로 63 = 다리 높이 198의 0.32)를 말로 적었다. ③ 주먹(몸통 파츠)과 지팡이(다리 파츠)는 다른 조각이라 가운데에서의 거리가 서로 맞아야 한다(F1a: 주먹 가운데 106 · 지팡이 가운데 107) — 8번에 "다리와의 거리는 첫 그림만큼"을 넣었다. 덩이 열하나를 위해 "다리·구두에 닿지 않는다"도 넣었다. 다리 조각의 길이는 041이 배운 대로 몸통 조각과의 비(배치도 198 ÷ 275 = 0.72)로 적었다. ④ F1a의 표적 헝겊이 선보다 밝게(`#563B29` Y 0.25) 나왔다 — 셰이더의 선 문턱 0.22 위라 상태 색이 조금 얹힌다. 다섯째 항목에 "헝겊은 선과 똑같이 짙다(3B2A1E)"를 더했다.
- 파츠 4(몸통 — 지팡이 없음): `  4. the torso alone, without the sword arm, the legs or the head: the padded jacket with its dark round chest patch, the shoulders drawn as one high round dome with a shallow dip in the middle where the head will sit, and with his other arm hanging straight down on the viewer's right and ending in a closed, empty fist at waist height, as in the first referenced image. The hem of the jacket is the bottom edge of this piece, well below the fist. No cane in this piece. The round chest patch sits low on the chest, below where the beard will hang. No arm is attached on the viewer's left;`
- 파츠 5: `  5. the sword arm alone, from the shoulder to the wrist, as one straight padded jacket sleeve with a rounded top and a plain hem at the lower end. It hangs straight down and it is short, as in the layout sketch: no longer than the torso from the shoulder to the waist;`
- 파츠 8(다리 — 곁에 따로 선 지팡이. 덩이 열하나의 까닭): `  8. the hips and both legs alone: narrow hose, thin legs bowed outward with a clear open gap between the knees, simple shoes, feet apart, and one plain straight walking cane standing upright on the ground on the viewer's right, beside the foot and apart from the leg, at the same distance from the leg as in the first referenced image. The cane does not touch the leg or the shoe. The cane is taller than the legs: its top end rises above the hips by about one third of the height of the legs, as in the layout sketch. The legs, from the top of the hips to the soles, are about three quarters as tall as the torso piece, as in the layout sketch.`
- 머리 셋 문장(S-PARTS 둘째 항목의 끝): `The first head is sly and amused, exactly the face of the first referenced image: two heavy white eyebrow tufts that hang over the eyes, eyes drawn as two short lines curved upward, and a short line with one corner turned up for a mouth. The second head is flustered and caught off guard: the white eyebrows raised high, eyes drawn as small dark dots inside round white eyes, and a small oval mouth. The third head is dizzy and dazed: crooked eyebrows, eyes drawn as two small X marks, and a wavy line for a mouth. The three heads are clearly the same man, each with the same bald head, the same white hair tufts and the same pointed chin beard, and none has a moustache.`
- 셋째 항목: `- Keep exactly the amount of detail of the first referenced image: the same few straight quilting lines on the padded jacket, the dark round chest patch, the plain hem of the sleeve, the plain hose, the plain cane and the fingers on the fist. The cap is a small round skullcap, dark brown 5E4C39 with shadow 4A3F34, with one small parchment feather lying sideways. Nothing else is added. No puffy sleeves, no folds, no curls, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The chest patch, the shoes and the cane are filled with the same very dark brown as the outlines. The chest patch is exactly as dark as the outlines, hex 3B2A1E, not a lighter brown. The hair tufts, the eyebrows and the chin beard are not dark: they are filled with pale parchment and drawn with the dark outline.`
- 색: `- Main fills and their shadow tones: pale worn linen grey B7AD9A with shadow 9C927F for the padded jacket and the sleeves, dull grey-brown 857868 with shadow 6F6457 for the hose, parchment E9D8B4 with shadow D2B98C for the hair tufts, the eyebrows, the chin beard and the feather, skin EBC49F, dark brown 5E4C39 with shadow 4A3F34 for the cap, pale warm grey CFC8BA for the blade and guard.` 둘째 줄은 C-FIG2 그대로.
- 판정에서 다른 것(계획 042 판 S2): HP1은 **덩이 열하나**(지팡이가 다리나 몸통에 붙어 열로 나오면 걸린 것이다). 값 파일의 다리 상자 하나가 다리와 지팡이를 한 장으로 담는다. 모자 없는 꼭대기(식) ≤ 311, 머리 가운데의 자 ≥ 252, 모자 쓴 꼭대기 ≤ 361, 발끝 185~200.

## 아고스티노 팔 시트 A1a (바이블 13.3 "팔 시트", 본보기 `030c-A2a`)

본보기의 줄 그대로이고 `Subject:`의 이름과 색 블록의 첫 줄(파츠 시트 P1a의 색 줄)만 바꾼다. 넣는 그림 둘: 판 S2에서 올린 그의 파츠 시트(사람), `generated/in/042-in-arms.png`(자세 안내도 — 030c의 안내도에서 세 팔의 소매와 소매 끝만 축을 따라 0.847배로 좁혔다. 스케치의 소매 폭 28 + 선 ÷ 바르톨로의 34 + 선. 주먹·날밑·칼날은 그대로다). 037·041처럼 둘을 첫 프롬프트에 미리 넣는다(결정 440):

- Subject: `Subject: Agostino, the same character as in the first referenced image. Only his sword arm, his sword hand and his rapier, in a few different poses.`
- 소매의 색(줄 전체): `- Every sleeve is the padded jacket sleeve of this character, filled with pale worn linen grey B7AD9A with shadow 9C927F, the same as the arm in the first referenced image. The sleeve ends in a plain hem of the same color, with no cuff of another color.`
- 칼자루를 가로지르는 손가락(줄 전체. 041과 같다): `- On all three fists, the four fingers wrap around the grip: draw them as four short rounded finger bands lying side by side across the grip, stacked one above the other, with a thin line between the fingers; the thumb lies along the grip. Every fist is one compact closed fist of the same size as the fist in the first image, with the shadow on its right side.`
- 나머지 줄(`- Part 1:`~`- Part 3:`, 화풍 블록, 바탕)은 `prompts/041-A1a-serafina-arms.txt`와 글자까지 같다(본보기 `030c-A2a`의 줄). 넣는 그림의 차례: 파츠 시트가 첫째, 안내도가 둘째.
- 판정의 기준(계획 042 판 S3, 041의 임시 기준 그대로): 소매 폭(A-4)은 자기 파츠 시트의 팔 폭의 0.85~1.15, 주먹은 바르톨로 주먹 폭의 0.85~1.15.

## 아고스티노 의뢰인 C1a (바이블 13.3 "의뢰인" — 계획 042의 2부-나에서 채운다)

차례와 줄은 034의 의뢰인 프롬프트(`prompts/034-E1a-client-emilio.txt`, 본보기 `024-V1a-client-vittorio.txt`) 그대로이고 아래만 바꾼다(결정 652). **넣는 그림이 둘**이다: 첫째는 허리 위 스케치 `generated/in/042-in-client.png`(견본의 `in-client` — 구도), 둘째는 올린 전신 `basis/agostino-front.png`(같은 사람 — 인물과 화풍). 그래서 지시 블록은 "지시 블록 (두 장)"이고, 본보기의 `the attached reference image`를 그림의 차례로 나눠 적는다. `Image:`·넷째(선)·여섯째(그림자)·일곱째(Do not add) 항목·색 블록의 둘째 줄·`Background:`는 034 그대로다. 칼은 들지 않는다.

- Subject: `Subject: Agostino, an old fencing master from a Renaissance-era Italian town, the same man as in the second referenced image, shown from the waist up as a customer at a counter. A short, stooped old man of about seventy: his shoulders are hunched up high and round like one dome and his big bald head sits low between them, with no neck showing. White tufts of hair stick out sideways above the ears, heavy white eyebrows, and a long pointed white chin beard. He has no moustache. He wears an old pale padded fencing jacket with one dark round target patch sewn on the chest. He holds no sword. Both hands rest one over the other on the top of his walking cane in front of him.`
- 구도 첫째(스케치 — 구도): `- The first referenced image is our own sketch of this pose. It is the framing reference: use its framing, its pose and its big head. Do not trace it: draw the character again as a new, better, finished illustration.`
- 구도 둘째(올린 전신 — 같은 사람): `- The second referenced image is our own finished drawing of this same man. It is the character and style reference: draw exactly the same man, with the same drawing style, the same shapes, the same face, the same clothes, the same colors and the same line weight.`
- 구도 셋째(034의 둘째 항목 자리): `- Front view or a slight three-quarter view, head straight, both hands visible above waist level, one over the other on the top of the cane (he stands behind a shop counter that is not drawn). The round chest patch shows above the hands.`
- 화풍의 머리 줄: `Style (draw a new, original illustration in the style of the second referenced image, as described here):`
- 첫째 항목: `- A finished cartoon character illustration for a game, drawn with care, in the drawing style of the second referenced image: soft, simple, rounded-geometric shapes. The shapes have straight sides with generously rounded corners and rounded ends, like rounded rectangles and capsules. No sharp corners, no facets, no angular polygon shapes, and no puffy, bulging, wavy or curly shapes. Simple and flat: a clean cartoon, not realistic and not painterly.`
- 둘째 항목(머리 크기는 스케치, 표정은 능청 — 전신 F1a의 표정 문장): `- Big head, as big as in the first referenced image. Simple, charming face: small solid dark eyes without highlights, short thick eyebrows, a small simple mouth, a simple nose. The expression is clear and full of character and comes only from the eyebrows, the eyes and the mouth. His eyebrows are two heavy white tufts that hang over the eyes. His eyes are two short lines curved upward, like smiling eyes. His mouth is a short line with one corner turned up, a small sly smile. There is no moustache: the upper lip is bare, and a long pointed white beard grows from the chin only. His character shows in the expression: sly, patient and amused.`
- 셋째 항목: `- Keep it as simple as the second referenced image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and hands with fingers that really rest on the cane. Add only a little detail inside the shapes: a few straight quilting lines on the jacket, the plain hem of the sleeves, a few short finger lines on the hands. Nothing else is added. No fabric patterns, no curls, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The chest patch and the cane are filled with the same very dark brown as the outlines. The hair tufts, the eyebrows and the chin beard are not dark: they are filled with pale parchment and drawn with the dark outline. He wears no hat.`
- 색: `- Main fills and their shadow tones: pale worn linen grey B7AD9A with shadow 9C927F for the padded jacket and the sleeves, parchment E9D8B4 with shadow D2B98C for the hair tufts, the eyebrows and the chin beard, skin EBC49F.` 둘째 줄은 비토리오와 같다.
- 판정(계획 042 판 S5): 034 작업 4의 굳은 확인(H3 · H4 · H5 · K1 · K2′(부드러움) · K3′ · K5 · K6 · G8, 머리 높이가 클라라·비토리오 평균의 ±15%) + **같은 사람**(검술복 큰 면의 잰 색이 올린 전신의 같은 면과 채널 차 12 안) + 손질본 450×675 · 모서리 알파 0.

# 계획 044b의 줄 (상대 여섯째 베아트리체. 결정 685~692)

영어, ASCII만, 큰따옴표 없이(결정 187). 판 S0(그림 생성 없음, 견본 `samples/044b-sixth-opponent.html`)에서 몸의 값을 굳혔다(선 포함, 골반에서): 목의 자리 −206, 머리 그림(목~틀어 올린 머리 꼭대기) 131.8, 모자 없는 꼭대기 337.8(세라피나 348.4보다 낮다), 정수리(틀어 올린 머리 아래의 머리 윤곽) 314.7, 틀어 올린 머리 23.0, 머리 가운데의 자 271.9, 눈의 줄 266(눈 점이 목 관절 위 60), 모자 쓴 꼭대기 347.8, 발끝(밑단 아랫선) 205.7, 허리 77.4 · 밑단 200.9(밑단 ÷ 허리 2.60, 다섯의 가장 넓은 다리 그림 폭 174.6 + 26), 치마의 채움 0.731, 옆선의 벗어남 0.3, 허리띠 아랫선 골반 아래 12.6 · 앞판 끝 32.6 · 치마 윗선 골반 위 18.7, 모자 상자 가운데 (42.8, 31.7) 53 × 35 · 치마 윤곽 밖으로 16.7, 핀 다섯(지름 11.8 · 머리 윤곽 밖으로 19.6 이상 · 왼쪽 둘 오른쪽 셋 · 가장 높은 핀 머리가 틀어 올린 머리의 꼭대기와 같은 높이). 넣는 그림은 그 견본에서 구운 `generated/in/044b-in-front.png`(전신, 모자 없이)·`044b-in-parts.png`(파츠 배치 — 덩이 열: 끈이 모자 상자를 주먹에 잇는다)·`044b-in-client.png`(허리 위, 두 손으로 모자 상자를 든다)와, 030c의 팔 안내도에서 소매 폭만 0.80배로 줄인 `generated/in/044b-in-arms.png`다(041·042의 길).

다섯 상대와 다른 것 넷:

- **다리가 없다 — 곧은 변의 종 치마**: 본보기 블록의 다리 말(P-FIG 둘째·셋째 항목, P-PARTS의 8번)이 발이 보이지 않는 치마와 부딪힌다. P-FIG 둘째·셋째 항목과 P-PARTS의 8번을 그녀의 것으로 바꾼다. 치마는 둥근 모서리의 사다리꼴이고 부풀지 않는다(바이블 4절 "꼴"). 그녀의 프롬프트에는 `feet apart` · `both legs straight` · `breeches`가 없고, `legs`는 파츠 8번의 `without legs or feet`에만 있다. 화풍 블록의 "큰 머리" 문장(`from the neck to the feet`)은 고치지 않는다.
- **모자 상자를 든다**(결정 690): 칼을 들지 않은 손이 등 뒤가 아니라 몸 옆으로 곧게 내려 짧은 짙은 끈을 쥐고, 끈 끝에 북 꼴의 모자 상자가 치마 옆구리에 걸친다(P-FIG 다섯째 항목). 게임에서는 팔·주먹·끈·상자가 모두 몸통 파츠다(파츠 4번 — 덩이 열).
- **틀어 올린 머리와 핀 다섯**: 머리 조각마다 같은 높은 덩이와 핀 다섯이 든다(S-PARTS 둘째 항목의 끝). 핀은 옆과 비스듬히 위로만 뻗어 꼭대기를 올리지 않는다(결정 688). 목 밑동은 머리가 아니라 몸통의 맨 목이 받친다.
- **전신은 모자를 쓰지 않는다**(041·042와 같다): 전신의 `Subject:`와 색 줄에 모자가 없고 P-FIG 여섯째 항목(깃털)을 뺀다. 모자(틀어 올린 머리의 앞쪽에 비스듬히 얹은 작은 벽돌색 모자)와 깃털은 파츠 시트에서만 그린다. 여자라 `He` · `His`는 `She` · `Her`로만 바꾼다.

**파츠 단계가 굳힌 값**(판 S2·S3, 2026-11-27. 올린 그림 `basis/beatrice-front.png` · `basis/beatrice-parts.png` · `basis/beatrice-arms.png`, 값 파일 `tools/cutparts-beatrice.psd1` · `tools/cutarms-beatrice.psd1`, 그림 데이터 `data/opponents/beatrice_art.tres`): 스케치의 값에서 달라진 것만 적는다. 목의 자리 −206 그대로(머리 셋의 배율 0.746 — 모자 없는 꼭대기 341.6~342.3, 머리 가운데의 자 273.8~274.1, 눈의 줄 260.5), 모자의 원점 (0, −110)(모자 · 깃털 0.624, 모자 쓴 꼭대기 353.5), 어깨 (−48, −192), 팔 100(팔 · 주먹 · 칼 0.657), 몸통 가로 0.85(몸판이 통통하게 나왔다 — 허리 73.2), 치마 가로 0.615 · 세로 0.643(밑단 205.4 · 발끝 206.6, 밑단 ÷ 허리 2.81, 채움 0.696), 허리띠 골반 아래 14.2 · 치마 윗선 골반 위 17.0. 모자 상자는 몸통 파츠에 그려진 대로 골반 아래 98.3 · 치마 밖 33.8(기준 20~45 · ≤ 20을 넘지 못했으나 적고 받았다 — 판 J-11). 팔 시트의 `K` 0.42(소매 1.08 · 주먹 1.09 · 선 3.8단위 — 주먹을 0.85배로 줄인 안내도 `generated/in/044b-in-arms-f85.png`를 넣었다).

## 베아트리체 전신 F1a (바이블 13.3 "새 사람의 전신(상대)")

차례는 브루노 F1a와 같다(계획 035의 줄). P-FIG의 첫째·일곱째 항목과 S-FIG2의 첫째·넷째·여섯째·일곱째 항목, 색 블록의 둘째 줄, 지시 블록·`Image:`·`Background:`는 그대로이고 아래 줄만 바꾼다.

- Subject: `Subject: Beatrice, a milliner who keeps a hat shop in a Renaissance-era Italian town. A woman of about forty with a narrow waist and a bare neck. Her dark hair is wound up high into one tall rounded bun on top of her head, and five long hatpins with round pale heads stick out of the bun in different directions: two to each side and one slanting up. She wears a fitted bodice and narrow sleeves in faded bottle green, with a pale parchment front panel that ends in a point below the waist, over a narrow dark belt. Her skirt is the same green and very wide: it falls from the waist to the ground in straight sides, like a cone with rounded corners, and the flat hem is much wider than her shoulders. Her feet do not show. She holds a rapier.`
- P-FIG 둘째 항목(자세): `- Front view or a very slight turn. She stands ready for a duel but at ease, her weight hidden under the skirt. Teasing and testing.`
- P-FIG 셋째 항목(팔과 치마): `- Her arms are simple and straight, like in the reference image, with no bend at the elbow: each arm is one simple straight rounded shape. The skirt is one simple shape with straight sides, not puffed and not curved, with a few straight fold lines from the waist to the hem.`
- P-FIG 넷째 항목(칼 팔. `His`를 `Her`로만): `- Her sword arm is on the viewer's left. The arm is short and straight, held out a little from the body at a slant, with the hand at waist height. The hand grips the rapier at the ready, with the blade pointing up and leaning outward, away from the body, so the blade crosses neither the body nor the head.`
- P-FIG 다섯째 항목(등 뒤의 손 대신 모자 상자): `- Her other arm hangs straight down on the viewer's right. Her fist holds a short dark cord, and a small round hatbox hangs from the cord against the side of the skirt, below the waist. The hatbox is a flat drum, wider than it is tall, with a flat lid and a dark band around the lid.`
- P-FIG 여섯째 항목(깃털): 뺀다.
- S-FIG2 둘째 항목 끝(표정 떠보기 — "얼굴과 비례" 표의 한쪽은 높이 든 호, 다른 쪽은 낮은 곧은 막대 · 한쪽으로 몰린 점 둘 · 양 끝이 같이 오른 다문 작은 호): `Her eyebrow on the viewer's right is a high arch and the other is a low straight bar. Her eyes are two dots both turned toward the viewer's left, a sidelong look. Her mouth is a small closed curve with both corners turned up. Her character shows in the expression: teasing and testing.`
- 셋째 항목: `- Keep it as simple as the reference image: the same small number of shapes and the same few inner lines. Do not add details that the reference does not have. A plain fitted bodice with a pale front panel and a few short lacing lines. A narrow plain belt. A plain wide skirt with a few straight fold lines. Five plain straight hatpins with round heads. One plain round hatbox with a lid band. A simple fist with a few short finger lines. No extra seams, folds or wrinkles. Improve only the craft: clean construction, good proportions, parts that join properly and a hand that clearly holds the sword.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hair, the belt, the cord, the lid band of the hatbox and the shafts of the pins are filled with the same very dark brown as the outlines. The round heads of the pins, the front panel and the hatbox are pale parchment. She wears no hat.`
- 색: `- Main fills and their shadow tones: faded bottle green 5E7F72 with shadow 4B665B for the bodice, the sleeves and the skirt, parchment E9D8B4 with shadow D2B98C for the front panel, the pin heads and the hatbox, skin EBC49F, pale warm grey CFC8BA for the blade and guard.` 둘째 줄은 C-FIG2 그대로.
- 큰 면의 기준(바이블 8절): 옷 `#5E7F72` Y 0.47 · 그림자 `#4B665B` 0.37(칠 ≥ 0.42, 그림자 ≥ 0.30), S 26%, 색조 156°. 판 S0의 ①: 올린 전신에서 잰 다섯 상대의 큰 면 아홉과 색조 차 48°~180°(가장 가까운 것이 바르톨로의 저고리 `#6E7A82` 204° — Y 차 0). 의뢰인 클라라의 올리브 `#6F7F4F`와 76° 차(적기만 — 판 S5에서 나란히).

## 베아트리체 파츠 시트 P1a (바이블 13.3 "파츠 시트")

본보기와 차례는 브루노 P1a와 같다. 넣는 그림 둘: 판 S1에서 올린 그녀의 전신(사람), `generated/in/044b-in-parts.png`(배치). 팔의 길이 말은 본보기 그대로 둔다. 바꾸는 줄(P-PARTS 첫째 항목의 `the same man`은 `the same woman`으로만):

- Subject: `Subject: Beatrice, a milliner who keeps a hat shop in a Renaissance-era Italian town, the same character as in the first referenced image. A woman of about forty with a narrow waist and a bare neck. Her dark hair is wound up high into one tall rounded bun on top of her head, and five long hatpins with round pale heads stick out of the bun in different directions. She wears a fitted bodice and narrow sleeves in faded bottle green, with a pale parchment front panel that ends in a point below the waist, over a narrow dark belt, and a very wide skirt of the same green with straight sides. A short dark cord and a small round hatbox. A small brick red hat with one large feather lying sideways. A rapier.`
- **F1a를 잰 뒤에 고친 것 넷**(2026-11-27, 판 S1의 재기 `measure-S1.txt` — 자는 틀어 올린 머리 꼭대기~밑단 543.5단위): ① 핀 하나가 거의 곧게 위로 솟아 머리가 틀어 올린 머리 꼭대기보다 19.9 높다(한계 +6 — 모자 없는 꼭대기가 345를 넘는다). 1번에 "핀은 옆으로 뻗거나 조금만 위로 기울고, 어느 핀도 틀어 올린 머리의 꼭대기보다 높지 않다"를 넣었다. ② 모자 상자가 허리띠 아래 73.5에 매달렸다(스케치 19.1. 주먹이 허리띠보다 15 아래로 길게 내려오고 끈이 짧다). 상자는 몸통 파츠라 값 파일로 옮길 수 없다 — 4번에 상자의 높이를 몸의 자리(허리띠 · 앞판 끝)로, 안쪽 끝을 허리띠의 끝으로 적었다(042가 배운 길: 높이는 몸의 자리로). ③ 몸판이 짧고(어깨~허리띠 143) 치마가 길다(244 — 스케치는 202 대 196). 8번에 "치마 조각은 몸통 조각의 어깨~허리띠만큼 높다"를 넣었다(041이 배운 길. 그래도 길면 값 파일의 다리 세로 배율). ④ 틀어 올린 머리는 둥근 공으로 그려졌다(정수리 위 33.0 — 18~32의 끝을 조금 넘는다). 그 꼴을 따르고 높이만 재기로 본다.
- 파츠 1(목 밑동 없이 — 맨 목은 몸통의 것): `  1. the head three times, without the hat, each with the round bun and all five hatpins drawn complete. The pins point out to the sides or slant only a little upward: no pin rises higher than the top of the bun. No neck is drawn under the head: the bare neck belongs to the torso. The three heads are the same size;`
- 파츠 2: `  2. the hat alone, without the feather;`
- 파츠 4(몸통 — 끈과 모자 상자가 이 조각 안): `  4. the torso alone, without the sword arm, the skirt or the head: the long fitted green bodice with the pale pointed front panel and the narrow dark belt, and the bare neck rising above it. The belt is the bottom edge of the bodice, and only the point of the front panel reaches a little below it. Her other arm hangs straight down on the viewer's right and ends in a closed fist above the belt, at the height of the lower lacing line. Below the fist the short dark cord and the small round hatbox hang inside this piece, as in the layout sketch: the top of the lid is a little lower than the belt, level with the point of the front panel, and the inner edge of the hatbox is a little inside the end of the belt, close to the body. The cord touches the fist and the lid and joins them. No arm is attached on the viewer's left;`
- 파츠 5: `  5. the sword arm alone, from the shoulder to the wrist, as one straight narrow bodice sleeve with a rounded top and a plain hem of the same color at the lower end. It hangs straight down and it is short, as in the layout sketch: no longer than the torso from the shoulder to the waist;`
- 파츠 8(다리 대신 치마): `  8. the skirt alone, without legs or feet: one very wide green skirt with straight sides, narrow at its top edge and widest at the flat hem, with a few straight fold lines. Its top edge is as narrow as the waist and goes a little higher than where the belt will sit, so that it hides behind the bodice. Nothing shows below the hem. This piece is about as tall as the torso piece is from the shoulders to the belt, as in the layout sketch.`
- 머리 셋 문장(S-PARTS 둘째 항목의 끝): `The first head is teasing and testing, exactly the face of the first referenced image: the eyebrow on the viewer's right a high arch and the other a low straight bar, eyes drawn as two dots both turned toward the viewer's left, and a small closed curve with both corners turned up for a mouth. The second head is flustered and caught off guard: eyebrows raised high, eyes drawn as small dark dots inside round white eyes, and a small oval mouth. The third head is dizzy and dazed: crooked eyebrows, eyes drawn as two small X marks, and a wavy line for a mouth. The three heads are clearly the same woman. The tall bun and the five hatpins belong to each head piece and are the same in all three heads. The pins do not touch other pieces.`
- 셋째 항목: `- Keep exactly the amount of detail of the first referenced image: the fitted bodice with its pale pointed front panel and a few short lacing lines, the narrow dark belt, the straight fold lines of the skirt, the five plain hatpins, the plain hatbox with its lid band and the fingers on the fist. The hat is a small brick red hat A5533F with shadow 84422F, set at a tilt on the front of the bun, with one large parchment feather lying sideways. Nothing else is added. No puffy sleeves, no puffed skirt, no curls, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hair, the belt, the cord, the lid band of the hatbox and the shafts of the pins are filled with the same very dark brown as the outlines. The round heads of the pins, the front panel and the hatbox are pale parchment.`
- 색: `- Main fills and their shadow tones: faded bottle green 5E7F72 with shadow 4B665B for the bodice, the sleeves and the skirt, parchment E9D8B4 with shadow D2B98C for the front panel, the pin heads, the hatbox and the feather, skin EBC49F, brick red A5533F with shadow 84422F for the hat, pale warm grey CFC8BA for the blade and guard.` 둘째 줄은 C-FIG2 그대로.
- 판정에서 다른 것(계획 044b 판 S2): HP1은 **덩이 열**(모자 상자가 끈으로 몸통 덩이에 붙는다 — 따로 떨어진 덩이면 걸린 것이다). 모자 없는 꼭대기(식) ≤ 345, 머리 가운데의 자 ≥ 252, 눈의 줄 ≥ 250, 모자 쓴 꼭대기 ≤ 355, 발끝 195~218, 밑단 ÷ 허리 ≥ 2.2, 치마의 채움 ≥ 0.65, 이음매의 겹침(몸판 ≥ 8 · 치마 ≥ 12)과 얹은 장 둘(0° · −4°)의 이음매의 자. `k`는 몸판의 띠로 잰다.

## 베아트리체 팔 시트 A1a (바이블 13.3 "팔 시트", 본보기 `030c-A2a`)

본보기의 줄 그대로이고 `Subject:`의 이름과 색 블록의 첫 줄(파츠 시트 P1a의 색 줄)만 바꾼다. 넣는 그림 둘: 판 S2에서 올린 그녀의 파츠 시트(사람), `generated/in/044b-in-arms.png`(자세 안내도 — 030c의 안내도에서 세 팔의 소매와 소매 끝만 축을 따라 0.80배로 좁혔다. 주먹·날밑·칼날은 그대로다). 037·041·042처럼 둘을 첫 프롬프트에 미리 넣는다(결정 440):

- Subject: `Subject: Beatrice, the same character as in the first referenced image. Only her sword arm, her sword hand and her rapier, in a few different poses.`
- 소매의 색(줄 전체): `- Every sleeve is the narrow bodice sleeve of this character, filled with faded bottle green 5E7F72 with shadow 4B665B, the same as the arm in the first referenced image. The sleeve ends in a plain hem of the same color, with no cuff of another color.`
- 칼자루를 가로지르는 손가락(줄 전체. 041·042와 같다): `- On all three fists, the four fingers wrap around the grip: draw them as four short rounded finger bands lying side by side across the grip, stacked one above the other, with a thin line between the fingers; the thumb lies along the grip. Every fist is one compact closed fist of the same size as the fist in the first image, with the shadow on its right side.`
- 나머지 줄(`- Part 1:`~`- Part 3:`, 화풍 블록, 바탕)은 `prompts/042-A1a-agostino-arms.txt`와 글자까지 같다(본보기 `030c-A2a`의 줄). 넣는 그림의 차례: 파츠 시트가 첫째, 안내도가 둘째.
- 판정의 기준(계획 044b 판 S3, 041·042의 임시 기준 그대로): 소매 폭(A-4)은 자기 파츠 시트의 팔 폭의 0.85~1.15, 주먹은 바르톨로 주먹 폭의 0.85~1.15, 선의 단위 3.6~7.8(셋이 함께 넘는 `K`가 없으면 042처럼 선을 적고 받는다).

## 베아트리체 의뢰인 C1a (바이블 13.3 "의뢰인" — 계획 044b의 나에서 채운다)

차례와 줄은 042의 의뢰인 줄(위 "아고스티노 의뢰인 C1a") 그대로이고 아래만 바꾼다. 넣는 그림이 둘이다: 첫째는 허리 위 스케치 `generated/in/044b-in-client.png`(구도), 둘째는 판 S1에서 올린 그녀의 전신(같은 사람). 칼은 들지 않는다. 의뢰에 거는 것은 047이다.

- Subject: `Subject: Beatrice, a milliner who keeps a hat shop in a Renaissance-era Italian town, the same woman as in the second referenced image, shown from the waist up as a customer at a counter. A woman of about forty with a bare neck. Her dark hair is wound up high into one tall rounded bun, and five long hatpins with round pale heads stick out of the bun in different directions. She wears a fitted bodice and narrow sleeves in faded bottle green with a pale parchment front panel. She holds no sword. Both hands hold the small round hatbox in front of her waist. The whole bun and all five pins stay inside the picture.`
- 구도 셋째(034의 둘째 항목 자리): `- Front view or a slight three-quarter view, head straight, both hands visible above waist level, holding the small round hatbox in front of her (she stands behind a shop counter that is not drawn). The hatbox is a flat drum, wider than it is tall, with a flat lid and a dark band around the lid.`
- 구도 첫째(스케치 — 구도): 042의 줄 그대로.
- 구도 둘째(올린 전신 — 같은 사람. 042의 줄에서 `man`을 `woman`으로만): `- The second referenced image is our own finished drawing of this same woman. It is the character and style reference: draw exactly the same woman, with the same drawing style, the same shapes, the same face, the same clothes, the same colors and the same line weight.`
- 둘째 항목(머리 크기는 스케치, 표정은 떠보기 — 전신 F1a의 표정 문장): `- Big head, as big as in the first referenced image. Simple, charming face: small solid dark eyes without highlights, short thick eyebrows, a small simple mouth, a simple nose. The expression is clear and full of character and comes only from the eyebrows, the eyes and the mouth. Her eyebrow on the viewer's right is a high arch and the other is a low straight bar. Her eyes are two dots both turned toward the viewer's left, a sidelong look. Her mouth is a small closed curve with both corners turned up. Her character shows in the expression: teasing and testing.`
- 넷째 항목(042의 "얼굴이 가려지지 않는다" 줄에 핀을 더한다): `- Nothing covers the face. The whole figure from the waist up is inside the image with a margin, including the whole bun and all five hatpins.`
- 셋째 항목: `- Keep it as simple as the second referenced image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and hands with fingers that really hold the hatbox. Add only a little detail inside the shapes: a few short lacing lines on the front panel, the lid band of the hatbox, a few short finger lines on the hands. Nothing else is added. No fabric patterns, no curls, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hair, the lid band of the hatbox and the shafts of the pins are filled with the same very dark brown as the outlines. The round heads of the pins, the front panel and the hatbox are pale parchment. She wears no hat.`
- 색: `- Main fills and their shadow tones: faded bottle green 5E7F72 with shadow 4B665B for the bodice and the sleeves, parchment E9D8B4 with shadow D2B98C for the front panel, the pin heads and the hatbox, skin EBC49F.` 둘째 줄은 비토리오와 같다.
- 판정(계획 044b 판 S5): 042와 같고, 머리 높이는 턱~정수리(틀어 올린 머리 빼고), 위 가장자리 4줄의 불투명 0(핀·틀어 올린 머리가 틀 안), 오르솔라·비토리오·클라라와 나란히.

# 계획 045b의 줄 (상대 일곱째 굴리엘모. 결정 716~726)

영어, ASCII만, 큰따옴표 없이(결정 187). 판 S0(그림 생성 없음, 견본 `samples/045b-seventh-opponent.html`)에서 몸의 값을 굳혔다(선 포함, 골반에서): 목의 자리 −200, 머리 그림(목~천 모자 윗면) 125.7, 모자 없는 꼭대기 325.7, 정수리(천 모자 아래의 머리 윤곽) 315.7, 천 모자의 솟음 10.0(107.8 × 24.8), 머리 가운데의 자 262.8, 눈의 줄 262.2, 모자의 원점 (0, −104), 모자 쓴 꼭대기 349.6, 발끝 203.9, 배 164.6(골반 위 53) · 어깨 122.9 — 배 ÷ 어깨 1.34, 넓은 줄의 자리 0.75, 어깨의 기울기 35.9°(브루노 12.8°), 옆선의 벗어남 1.6 / 4.5, 앞치마 끝 골반 아래 26.5(폭 102.6) · 다리 윗선 골반 위 13.9(폭 84.3), 다리 사이의 빈 곳 0, 발목 바깥 56.3(배 ÷ 발목 2.92), 발끝 띠 0.45 · 0.45, 밀대 가운데 골반 위 62.5 · 길이 135.2 · 굵기 16.1 · 끝 −6.1 ~ +129.1(선 포함), 바깥 끝이 몸 윤곽 밖으로 49.1 · 주먹 밖으로 11.3. 넣는 그림은 그 견본에서 구운 `generated/in/045b-in-front.png`(전신, 모자 없이)·`045b-in-parts.png`(파츠 배치 — 덩이 열: 주먹이 밀대를 쥐어 몸통 덩이에 붙는다)·`045b-in-client.png`(허리 위, 두 손으로 밀대를 가로로 든다)와, 030c의 팔 안내도에서 소매는 그대로(1.00배 — 통통한 팔) 두고 세 주먹만 0.85배로 줄인 `generated/in/045b-in-arms-f85.png`다(044b의 배운 것). 밀대의 칠은 팔레트의 `--parch-3` / `--vi-fur-sh`(`#A8895E` / `#8C7050`)다.

여섯 상대와 다른 것 넷:

- **달걀 몸과 붙은 다리**: 본보기 블록의 팔다리 말(P-FIG 둘째·셋째 항목)을 그의 것으로 바꾼다 — 처진 어깨에서 배로 곧게 넓어지고 앞치마 끝으로 곧게 좁아지는 몸(둥근 모서리, 부풀지 않는다 — 바이블 4절 "꼴"), 붙어 선 곧은 두 다리, 발꿈치를 든 발끝(`tapered toe tip`). 그의 프롬프트에서 바꾸는 줄에는 `feet apart` · `legs apart` · `curly` · `blush` · `rosy` · `flour` · `rolled` · `round belly`가 없다(배는 `widest part` · `straight sides`로만 말한다). 바꾸지 않는 화풍 블록의 `curly`(첫째 항목 "no ... curly shapes")와 `blush or rosy cheeks`(Do not add)는 그대로 둔다 — 둘 다 막는 말이다.
- **가로 밀대**: 칼을 들지 않은 손이 등 뒤가 아니라 배의 옆선을 따라 내려와 배 줄 높이에서 밀대를 가로로 쥔다(P-FIG 다섯째 항목). 밀대의 자리는 몸의 표지(배 줄 · 앞치마 끈 · 앞치마 가운데)로 적는다 — 044b가 배운 길(다른 조각에 걸친 소품의 높이는 전신에서 잡는다). 게임에서는 팔·주먹·밀대가 모두 몸통 파츠다(파츠 4번 — 덩이 열).
- **천 모자는 머리의 일부, 제빵사 모자는 그 위를 다 덮는다**(결정 723): 머리 조각마다 같은 낮고 납작한 흰 천 모자가 든다(S-PARTS 둘째 항목의 끝). 의뢰가 씌우는 모자는 주름 잡힌 조금 높은 제빵사 모자이고 천 모자보다 넓다.
- **바이블과 걸려 바꾼 셋**(결정 718 · 726): 곱슬머리 → 짧은 곧은 머리 덩이, 볼의 붉은 점 · 코끝의 밀가루 → 없음, 걷은 소매 → 손목까지 내린 소매.

## 굴리엘모 전신 F1a (바이블 13.3 "새 사람의 전신(상대)")

차례는 브루노 F1a와 같다(계획 035의 줄). P-FIG의 첫째·넷째·일곱째 항목과 S-FIG2의 첫째·넷째·여섯째·일곱째 항목, 색 블록의 둘째 줄, 지시 블록·`Image:`·`Background:`는 그대로이고 아래 줄만 바꾼다.

- Subject: `Subject: Guglielmo, a baker who keeps a bakery by the river gate in a Renaissance-era Italian town. A clean-shaven man of about fifty with a full face that is widest at the cheeks. His body is shaped like an egg: narrow sloping shoulders, then the body grows wider down to the belly, which is the widest part of him, then it narrows again to the bottom of his apron. Below it two short straight legs stand pressed together with no gap between them, and he stands up on the tapered tips of his toes with his heels lifted. His short straight dark hair shows only beside the ears, under a low flat white cloth cap: a band around the forehead with a flat top, much wider than it is tall, that does not rise above his head. He wears a pale grey-blue shirt with sleeves down to the wrists and pale grey-blue breeches, and a long white baker's apron with a bib that covers almost all of his front, tied with a narrow dark cord around the belly. He holds a rapier.`
- P-FIG 둘째 항목(자세): `- Front view or a very slight turn, so that the lifted heels can be seen. He stands ready for a duel, eager and in a hurry, up on his toes.`
- P-FIG 셋째 항목(팔다리와 달걀 몸, 발끝): `- His arms are simple and straight, like in the reference image, with no bend at the elbow: each arm is one simple straight rounded shape. His legs are straight with no bend at the knee. His body is one simple shape with straight sides and large rounded corners: it widens in a straight line from the shoulders to the belly and narrows in a straight line from the belly to the bottom of the apron, not puffed and not like a balloon. His dark shoes end in a tapered toe tip, and only the toe tips touch the ground.`
- P-FIG 다섯째 항목(등 뒤의 손 대신 가로 밀대 — 자리는 몸의 표지로): `- His other arm hangs straight down on the viewer's right along the side of his belly, and his fist is at the height of the belly. The fist holds a wooden rolling pin level, crossing in front of the apron: most of the pin lies across the front of the white apron, and only a short end with a small handle sticks out past the fist on the outside. The pin is thin and long, like one straight bar. The rolling pin is held level across the belly, just above the apron cord, at the widest part of his body, and its inner end reaches the middle of the apron.`
- P-FIG 여섯째 항목(깃털): 뺀다.
- S-FIG2 둘째 항목 끝(표정 들뜸 — "얼굴과 비례" 표의 둘 다 높이 든 호 · 점 · 크게 벌린 반달): `Both of his eyebrows are high arches. His eyes are two dots. His mouth is wide open in a half-moon smile, rounded at the bottom and filled with the same dark brown as the outlines. His character shows in the expression: excited and in a hurry.`
- 셋째 항목: `- Keep it as simple as the reference image: the same small number of shapes and the same few inner lines. Do not add details that the reference does not have. A plain shirt with a simple collar. A plain long apron with a bib and a few straight fold lines. A narrow plain cord. A plain flat cloth cap with one seam line. One plain wooden rolling pin with two small handles. A simple fist with a few short finger lines. No extra seams, folds or wrinkles. Improve only the craft: clean construction, good proportions, parts that join properly and a hand that clearly holds the sword.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hair, the apron cord and the shoes are filled with the same very dark brown as the outlines. The apron and the cloth cap are white cloth, not parchment. Apart from the flat cloth cap he wears no hat.`
- 색: `- Main fills and their shadow tones: pale grey-blue 9AA7AE with shadow 7F8B92 for the shirt, the sleeves and the breeches, white F0ECE2 with shadow D8D2C4 for the apron and the cloth cap, wood A8895E with shadow 8C7050 for the rolling pin, skin EBC49F, pale warm grey CFC8BA for the blade and guard.` 둘째 줄은 C-FIG2 그대로(`pure white`를 피하라는 말 — 앞치마 `#F0ECE2`는 순백이 아니다).
- 큰 면의 기준(바이블 8절): 앞치마 `#F0ECE2` Y 0.93 · 그림자 `#D8D2C4` 0.82, 윗옷·바지 `#9AA7AE` Y 0.65 · 그림자 `#7F8B92` 0.54(칠 ≥ 0.42, 그림자 ≥ 0.30), S 6% · 11%. 판 S0의 ①: 올린 전신에서 잰 여섯 상대의 큰 면 열과 앞치마는 Y 차 0.23(아고스티노의 검술복)~0.46, 윗옷은 색조 차 52°~171° 또는 Y 차 0.18(바르톨로의 저고리 — 색조 3°뿐이라 밝기가 가른다).

## 굴리엘모 파츠 시트 P1a (바이블 13.3 "파츠 시트")

본보기와 차례는 브루노 P1a와 같다(`prompts/044b-P1a-beatrice-parts.txt`의 틀). 넣는 그림 둘: 판 S1에서 올린 그의 전신(사람), `generated/in/045b-in-parts.png`(배치). 팔의 길이 말은 본보기 그대로 둔다. P-PARTS 첫째 항목의 `the same woman`은 `the same man`으로만 바꾼다. 바꾸는 줄:

- **F1a를 잰 뒤에 고친 것 넷**(2026-11-28, 판 S1의 재기 `measure-S1.txt` · `measure-S1-pin.txt` — 자는 천 모자 윗면~발끝 529.6단위, ppu 2.315): ① 몸통이 길고 다리가 짧다(목깃~앞치마 끝 273 대 앞치마 끝~발끝 111, 스케치 220 대 178) — 8번에 "다리 조각은 몸통 조각의 목깃~앞치마 끝만큼 높다"를 넣었다(044b가 배운 길. 그래도 짧으면 값 파일의 다리 세로 배율). ② 앞치마의 끈 아래가 길다(끈 위 161 대 끈 아래 112, 스케치 141 대 80) — 4번에 "끈 아래의 앞치마는 끈 위 몸의 절반쯤"을 넣었다(넓은 줄의 자리는 어느 쪽이든 0.60을 넘는다 — S1에서 0.65~0.75). ③ 밀대는 S1의 굳은 확인을 넘었다(끈 위 21 · 안 끝이 앞치마 가운데를 지나 −26 · 바깥 끝이 몸 윤곽 밖으로 37 · 주먹 밖으로 17) — 4번에 그 자리를 몸의 표지(끈 바로 위, 안 끝이 앞치마 가운데, 주먹 밖으로 짧은 끝)로 그대로 적어 전신을 따르게 했다. ④ 머리가 크다(천 모자 윗면~턱 134, 스케치 118)와 밀대가 굵다(21.6, 스케치 16.1)는 값 파일의 배율이 맞춘다. 목은 몸통 조각의 것이다(1번·4번 — 리그에서 머리가 몸통 위에 그려진다).
- Subject: `Subject: Guglielmo, a baker who keeps a bakery by the river gate in a Renaissance-era Italian town, the same character as in the first referenced image. A clean-shaven man of about fifty with a full face that is widest at the cheeks. His body is shaped like an egg: narrow sloping shoulders, then the body grows wider down to the belly, which is the widest part of him, then it narrows again to the bottom of his apron. Two short straight legs pressed together, standing on the tapered tips of his toes. His short straight dark hair shows only beside the ears, under a low flat white cloth cap. He wears a pale grey-blue shirt with sleeves down to the wrists, pale grey-blue breeches and a long white baker's apron with a bib, tied with a narrow dark cord around the belly. A wooden rolling pin. A taller pleated baker's cap with one large feather lying sideways. A rapier.`
- P-PARTS 첫째 항목: `- The first referenced image is our own drawing of this character and it is the character reference: draw exactly the same man, with the same drawing style, the same shapes, the same face, the same clothes, the same colors and the same line weight.`
- 파츠 1(목 밑동 없이 — 목은 몸통의 것): `  1. the head three times, without the baker's cap, each with the low flat white cloth cap drawn complete on top of the head. No neck is drawn under the head: the neck belongs to the torso. The three heads are the same size;`
- 파츠 2: `  2. the baker's cap alone, without the feather;`
- 파츠 4(몸통 — 목 · 팔 · 주먹 · 밀대가 이 조각 안): `  4. the torso alone, without the sword arm, the legs or the head: the short bare neck rising above the collar, the narrow sloping shoulders, the pale grey-blue shirt and the white apron with its bib, widest at the belly with the narrow dark cord around it, ending at the bottom of the apron a little below the hips. The part of the apron below the cord is about half as tall as the body above the cord, as in the layout sketch. His other arm hangs straight down on the viewer's right along the side of the belly, and the fist at belly height holds the level rolling pin inside this piece, as in the first referenced image: the pin lies just above the cord, crossing the front of the apron, its inner end reaches the middle of the apron, and only a short end with a small handle sticks out past the fist on the outside. The fist touches the pin. No arm is attached on the viewer's left;`
- 파츠 5: `  5. the sword arm alone, from the shoulder to the wrist, as one straight shirt sleeve with a rounded top and a plain hem of the same color at the wrist. It hangs straight down and it is short, as in the layout sketch: no longer than the torso from the shoulder to the waist;`
- 파츠 8(붙은 두 다리): `  8. the two legs alone, without the apron: two short straight pale grey-blue legs pressed together with no gap between them, in dark shoes with a tapered toe tip, standing on the tips of the toes with the heels lifted, so that only the narrow toe tips touch the ground. Their top edge goes a little higher than where the bottom of the apron will sit, so that it hides behind the apron. This piece is about as tall as the torso piece is from the collar to the bottom of the apron, as in the layout sketch.`
- 머리 셋 문장(S-PARTS 둘째 항목의 끝): `The first head is excited and in a hurry, exactly the face of the first referenced image: both eyebrows high arches, eyes drawn as two dots, and a mouth wide open in a half-moon smile filled with dark brown. The second head is flustered and caught off guard: eyebrows raised high, eyes drawn as small dark dots inside round white eyes, and a small oval mouth. The third head is dizzy and dazed: crooked eyebrows, eyes drawn as two small X marks, and a wavy line for a mouth. The three heads are clearly the same clean-shaven man. The low flat white cloth cap belongs to each head piece and is the same in all three heads.`
- 셋째 항목: `- Keep exactly the amount of detail of the first referenced image: the plain shirt, the white apron with its bib and a few straight fold lines, the narrow dark cord, the flat cloth cap with one seam line, the plain rolling pin with two small handles and the fingers on the fist. The baker's cap is a taller pleated baker's cap in parchment E9D8B4 with shadow D2B98C and a brick red band A5533F, wider than the flat cloth cap so that it covers it completely, with one large parchment feather lying sideways. Nothing else is added. No puffy sleeves, no folds, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hair, the apron cord and the shoes are filled with the same very dark brown as the outlines. The apron and the cloth cap are white cloth, not parchment.`
- 색: `- Main fills and their shadow tones: pale grey-blue 9AA7AE with shadow 7F8B92 for the shirt, the sleeves and the breeches, white F0ECE2 with shadow D8D2C4 for the apron and the cloth cap, wood A8895E with shadow 8C7050 for the rolling pin, parchment E9D8B4 with shadow D2B98C for the baker's cap and the feather, brick red A5533F for the cap band, skin EBC49F, pale warm grey CFC8BA for the blade and guard.` 둘째 줄은 C-FIG2 그대로.
- 판정에서 다른 것(계획 045b 판 S2): HP1은 **덩이 열**(밀대는 주먹으로 몸통 덩이에 붙는다). 모자 없는 꼭대기(식) 315~335, 머리 가운데의 자 ≥ 252, 눈의 줄 ≥ 250, 천 모자의 대리 자(높이 ≤ 30, 폭 ÷ 높이 ≥ 3.0), 모자 쓴 꼭대기 ≤ 355, 발끝 195~215, 달걀 · 다리 · 밀대 ⓐ~ⓗ · 이음매 · 모자의 덮음(재는 법 ①~④). `k`는 몸통의 어깨 줄 폭으로 잰다.

## 굴리엘모 팔 시트 A1a (바이블 13.3 "팔 시트", 본보기 `030c-A2a`)

본보기의 줄 그대로이고 `Subject:`의 이름과 소매의 색 줄, 색 블록의 첫 줄(파츠 시트 P1a의 색 줄)만 바꾼다. 넣는 그림 둘: 판 S2에서 올린 그의 파츠 시트(사람), `generated/in/045b-in-arms-f85.png`(자세 안내도 — 소매 1.00배, 주먹 0.85배). 둘을 첫 프롬프트에 미리 넣는다(결정 440):

- Subject: `Subject: Guglielmo, the same character as in the first referenced image. Only his sword arm, his sword hand and his rapier, in a few different poses.`
- 소매의 색(줄 전체 — 손목까지의 소매, 커프 · 맨살 팔뚝 없음 — 결정 726): `- Every sleeve is the plain shirt sleeve of this character, down to the wrist, filled with pale grey-blue 9AA7AE with shadow 7F8B92, the same as the arm in the first referenced image. The sleeve ends in a plain hem of the same color at the wrist, with no cuff of another color and no bare forearm.`
- 칼자루를 가로지르는 손가락(줄 전체): 044b의 줄 그대로.
- 나머지 줄(`- Part 1:`~`- Part 3:`, 화풍 블록, 바탕)은 `prompts/044b-A1a-beatrice-arms.txt`와 글자까지 같다. 넣는 그림의 차례: 파츠 시트가 첫째, 안내도가 둘째.
- 판정의 기준(계획 045b 판 S3): 044b와 같다.

## 굴리엘모 의뢰인 C1a (바이블 13.3 "의뢰인" — 계획 045b의 나에서 채운다)

차례와 줄은 044b의 의뢰인 줄 그대로이고 아래만 바꾼다. 넣는 그림이 둘이다: 첫째는 허리 위 스케치 `generated/in/045b-in-client.png`(구도), 둘째는 판 S1에서 올린 그의 전신(같은 사람). 칼은 들지 않는다. 의뢰에 거는 것은 047이다.

- Subject: `Subject: Guglielmo, a baker who keeps a bakery by the river gate in a Renaissance-era Italian town, the same man as in the second referenced image, shown from the waist up as a customer at a counter. A clean-shaven man of about fifty with a full face that is widest at the cheeks, short straight dark hair beside the ears and a low flat white cloth cap. He wears a pale grey-blue shirt with sleeves down to the wrists and a long white baker's apron with a bib. He holds no sword. Both hands hold the wooden rolling pin level in front of his belly. The whole cloth cap and both ends of the rolling pin stay inside the picture.`
- 구도 셋째(034의 둘째 항목 자리): `- Front view or a slight three-quarter view, head straight, both hands visible above waist level, holding the wooden rolling pin level in front of his belly (he stands behind a shop counter that is not drawn). The pin is thin and long, like one straight bar, with a small handle at each end.`
- 구도 둘째(올린 전신 — 같은 사람. 042의 줄 그대로): `- The second referenced image is our own finished drawing of this same man. It is the character and style reference: draw exactly the same man, with the same drawing style, the same shapes, the same face, the same clothes, the same colors and the same line weight.`
- 둘째 항목 끝(표정 들뜸): 전신의 표정 문장 그대로.
- 셋째 항목: `- Keep it as simple as the second referenced image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and hands with fingers that really hold the rolling pin. Add only a little detail inside the shapes: a few straight fold lines on the apron, the narrow dark cord, the two small handles of the rolling pin, a few short finger lines on the hands. Nothing else is added. No fabric patterns, no extra wrinkles.`
- 넷째 항목: `- Nothing covers the face. The whole figure from the waist up is inside the image with a margin, including the whole cloth cap and both ends of the rolling pin.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hair is filled with the same very dark brown as the outlines. The apron and the cloth cap are white cloth, not parchment. Apart from the flat cloth cap he wears no hat.`
- 색: `- Main fills and their shadow tones: pale grey-blue 9AA7AE with shadow 7F8B92 for the shirt and the sleeves, white F0ECE2 with shadow D8D2C4 for the apron and the cloth cap, wood A8895E with shadow 8C7050 for the rolling pin, skin EBC49F.` 둘째 줄은 비토리오와 같다.
- 판정(계획 045b 판 S5): 044b와 같고, 머리 높이는 턱~천 모자 윗면, 왼 · 오른 가장자리 4열의 불투명 0(밀대의 양 끝이 틀 안), 에밀리오 · 토마소 · 클라라와 나란히.

# 계획 053b의 줄 (상대 여덟째 코르넬리아. 결정 846~862)

영어, ASCII만, 큰따옴표 없이(결정 187). 판 S0(그림 생성 없음, 견본 `samples/053b-eighth-opponent.html`)에서 몸의 값을 굳혔다(선 포함, 골반에서): 목의 자리 −200, 머리 그림(목~원통 모자 윗면) 119.6, 모자 없는 꼭대기 319.6, 정수리(원통 모자 아래의 머리 윤곽) 307.8, 원통 모자의 솟음 11.7(94.8 × 26.1, 윗면의 평평함 0), 머리 가운데의 자 259.8, 눈의 줄 255.3, 모자의 원점 (0, −96), 모자 쓴 꼭대기(깃털 끝) 336.5, 발끝 191.7, 키 511.3(여덟 가운데 둘째로 작다 — 브루노보다 12.6 아래), 상자(왼쪽 반폭 × 2) 어깨 150.0 · 옷자락 160.4 — 어깨 ÷ 옷자락 0.935(브루노 1.121 — 비의 비 1.199), 옆선의 기울기 1.46°, 옆선의 곧음 1.0, 상자의 높이 ÷ 옷자락 폭 1.786(브루노 1.182), 옷자락 골반 아래 83.3, 어깨의 평평함 0°, 다리 윗선 골반 위 16.5, 송곳 40.1° · 굵기 10.0 · 끝이 상자 밖으로 39.1 · 주먹 밖으로 38.7, 둥근 철테 안경(테 3.9, 바깥 27.8~30.7 — 세라피나 코안경 바깥 20.9(두 렌즈 가운데 큰 쪽)의 1.33~1.47배, 안 20.0). 넣는 그림은 그 견본에서 구운 `generated/in/053b-in-front.png`(전신, 의뢰의 모자 없이 — 원통 모자는 머리의 것)·`053b-in-parts.png`(파츠 배치 — 덩이 열하나: 주먹이 송곳을 쥐어 몸통 덩이에 붙고, 두 다리는 보통의 틈으로 떨어져 한 상자에 든다)·`053b-in-client.png`(허리 위, 한 손에 비스듬히 든 송곳)와, 030c의 팔 안내도에서 세 주먹만 0.85배로 줄인 `generated/in/053b-in-arms-f85.png`(045b와 같은 장)다. 송곳의 나무 손잡이는 팔레트의 `--parch-3` / `--vi-fur-sh`(`#A8895E` / `#8C7050`), 꼬리표 종이는 `--gu-apron` / `-sh`(`#F0ECE2` / `#D8D2C4`), 꼬챙이는 `--c-steel`(`#CFC8BA`), 봉랍은 `--c-hat`(`#A5533F`)이다. 대안 색 B(무너짐의 보라와 덜 갈릴 때 — 결정 854)는 `#BEB8D1` / `#9D97B0`이고 판 S0에서 견줌을 모두 넘었다.

일곱 상대와 다른 것 넷:

- **긴 상자와 곧은 두 다리**: 본보기 블록의 팔다리 말(P-FIG 둘째·셋째 항목)을 그녀의 것으로 바꾼다 — 각진 짧은 어깨 망토가 평평한 윗면을 만들고 곧은 옆선이 거의 같은 폭으로 무릎 위 옷자락까지 내려가는 한 상자(둥근 모서리), 옷자락 아래의 곧은 두 다리와 짧은 짙은 장화. 그녀의 바꾸는 줄에는 `bent` · `bending` · `inverted triangle`이 없다(팔은 `no bend at the elbow`로만 말한다).
- **비스듬한 송곳(검사관의 도구)**: 칼을 들지 않은 손이 등 뒤가 아니라 제복의 오른쪽 옆선 안쪽 앞에 곧게 내려와 허리 높이에서 송곳의 나무 T자 손잡이를 쥐고(손잡이가 주먹 양옆으로 나온다), 쇠 꼬챙이가 주먹에서 바깥 위로 비스듬히 옷의 옆선을 지나 나간다. 손잡이 끝에 끈으로 검사 꼬리표가 매달린다(P-FIG 다섯째 항목). 색 줄에서 송곳을 칼날·날밑과 떼어 따로 말하고, 송곳을 둘째 무기로 부르는 말(`dagger` · `knife` · `stiletto` · `parrying`)을 쓰지 않는다. 게임에서는 팔·주먹·송곳·꼬리표가 모두 몸통 파츠다(파츠 4번).
- **원통 모자는 머리의 일부, 의뢰의 모자는 같은 꼴의 한 치수 큰 사본**(결정 852): 머리 조각마다 같은 낮은 원통 모자(망토와 같은 천, 그림자 색의 띠, 놋쇠 배지, 평평한 윗면)가 든다. 의뢰가 씌우는 모자는 그것을 다 덮는 같은 꼴의 조금 큰 원통 모자와 배지 곁에 뒤로 눕힌 양피지 깃털이다. `top hat` · `tall hat`을 쓰지 않는다.
- **둥근 철테 안경과 표정 "검사"**(결정 853): 세라피나의 코안경과 꼴로 가른다(귀로 가는 다리 선, 더 큰 둥근 렌즈, 렌즈 안은 살색 그대로 — `pince` · `monocle` · `glare` · `shine`을 바꾸는 줄에 쓰지 않는다. 바꾸지 않는 화풍 블록의 `highlights or shine`(Do not add)은 막는 말이라 그대로 둔다). 색 블록의 C-FIG2 줄(`Avoid … green`)도 막는 말이라 그대로 둔다 — 바꾸는 줄에는 `navy` · `teal` · `green`이 없다.

## 코르넬리아 전신 F1a (바이블 13.3 "새 사람의 전신(상대)")

차례는 굴리엘모 F1a와 같다(계획 045b의 줄). P-FIG의 첫째·넷째(`Her` — 계획 044b의 줄)·일곱째 항목과 S-FIG2의 첫째·넷째·여섯째·일곱째 항목, 색 블록의 C-FIG2 줄, 지시 블록·`Image:`·`Background:`는 그대로이고 아래 줄만 바꾼다.

- Subject: `Subject: Cornelia, a customs inspector at the harbour of a Renaissance-era Italian town. A woman of about forty with a square jaw and her dark hair pulled back tightly. Round iron-rimmed spectacles with thin arms to the ears sit on her nose; the lenses are plain, with her skin showing through them. Her body is one upright box: a short square shoulder cape makes her shoulders a flat top, its outer edges in one line with the straight sides of her long uniform coat, which fall at the same width all the way down to the hem just above her knees; the hem is only very slightly wider than the shoulders. Below the hem, two short straight legs in trousers of the same cloth and short dark boots. A low flat-topped cylinder cap of stiff cloth with a short brim and a small brass badge at the front sits low on her head and rises only a little above it. Two rows of small brass buttons down the front, a narrow dark belt with a small wax seal on a short chain. She holds a rapier.`
- P-FIG 둘째 항목(자세): `- Front view. She stands ready for a duel, upright and still, looking down at her opponent over her spectacles.`
- P-FIG 셋째 항목(팔다리와 긴 상자): `- Her arms are simple and straight, like in the reference image, with no bend at the elbow: each arm is one simple straight rounded shape. Her legs are straight with no bend at the knee. Her body is one simple box with straight sides and rounded corners, the same width from the shoulders to the hem.`
- P-FIG 다섯째 항목(등 뒤의 손 대신 송곳 — 자리는 몸의 표지로): `- Her other arm hangs straight down on the viewer's right, in front of the side of her coat and inside its outline, and her fist at her waist holds the wooden T handle of an inspector's awl, a tool for probing cargo: the wooden crossbar of the handle sticks out a little on both sides of her fist, and a small paper inspection tag hangs from one end of the handle on a short dark string. From the fist a thin iron spike points diagonally up and outward to the viewer's right at about fifty degrees, one straight thin spike shorter than half of her rapier blade, and its tip sticks out well past the side of her coat, far from her face. It is a working tool, not a weapon.`
- P-FIG 여섯째 항목(깃털): 뺀다.
- S-FIG2 둘째 항목 끝(표정 검사 — "얼굴과 비례" 표의 한쪽은 바깥 끝이 들린 높은 곧은 막대, 다른 쪽은 안경테 윗선에 눌러 붙인 낮은 곧은 막대 · 렌즈의 아래쪽에 붙은 점 · 두 눈 사이보다 넓은 다문 긴 곧은 선): `One eyebrow is a straight bar raised high with its outer end tilted up; the other is a straight bar pressed down low onto the top of the spectacle rim. Her eyes are two dots at the bottom of the round lenses, looking down. Her mouth is a closed long straight line, wider than the space between her eyes. Her character shows in the expression: inspecting, unimpressed.`
- 셋째 항목: `- Keep it as simple as the reference image: the same small number of shapes and the same few inner lines. Do not add details that the reference does not have. A plain uniform coat with a simple stand collar. A plain square shoulder cape with one straight bottom edge. Two rows of small round brass buttons. A narrow plain belt with one small round seal on a short chain. A plain flat-topped cap with one band and one small brass badge. Plain round spectacles. One plain awl: a plain wooden T handle, one thin straight iron spike, and one small plain paper tag with a single line on it. A simple fist with a few short finger lines. No extra seams, folds or wrinkles. Improve only the craft: clean construction, good proportions, parts that join properly and a hand that clearly holds the sword.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hair, the belt, the boots, the spectacle rims and the string of the tag are the same very dark brown as the outlines. Apart from the low flat-topped cylinder cap she wears no hat.`
- 색 첫째 줄: `- Main fills and their shadow tones: slate grey with a faint violet cast A59EBA with shadow 89829D for the cape, the coat, the sleeves, the trousers and the cap, brass B08D45 for the buttons and the badge, brick red A5533F for the small seal, skin EBC49F, pale warm grey CFC8BA for the rapier blade and guard.`
- 색 둘째 줄(송곳의 색 — 칼날·날밑과 뗀다): `- The awl has its own colors: wood A8895E with shadow 8C7050 for the T handle, iron CFC8BA for the thin spike only, paper F0ECE2 with shadow D8D2C4 for the tag.` 셋째 줄은 C-FIG2의 둘째 줄 그대로.
- 큰 면의 기준(바이블 8절): 제복 `#A59EBA` Y 0.63 · 그림자 `#89829D` 0.52(칠 ≥ 0.42, 그림자 ≥ 0.30), S 15% · 17%. 판 S0의 ①: 올린 전신에서 잰 일곱 상대의 큰 면 열과 녹청빛을 모두 넘는다(`%TEMP%\bravi-style\053b\measure-S0.txt`). 상태 색의 움직임(0.8 × RGB 거리): 녹청빛 0.466 · 빈틈 0.343 · 무너짐 0.236(색 B면 0.588 · 0.411 · 0.308).
- 판정에서 다른 것(계획 053b 판 S1): 상자(전신은 오른쪽 반폭, 송곳 줄을 건너뛴다) · 송곳 ⓐ · ⓓ · ⓕ · ⓗ · ⓘ · 무너짐 이동의 셈(잰 제복 색으로 ≥ 0.20 — 걸리면 색 B로 `Change:` 한 줄).

## 코르넬리아 파츠 시트 P1a (바이블 13.3 "파츠 시트")
 차례는 굴리엘모 P1a와 같다(`prompts/045b-P1a-guglielmo-parts.txt`의 틀). 넣는 그림 둘: 판 S1에서 올린 그녀의 전신 `basis/cornelia-front.png`(사람), `generated/in/053b-in-parts.png`(배치 — 덩이 열하나). 파츠 6 · 7, 화풍의 첫째 · 넷째 · 여섯째 · 일곱째 항목, C-FIG2의 둘째 줄, 지시 블록 · `Image:` · `Background:`는 본보기와 글자까지 같고 아래 줄만 바꾼다.

- **F1a를 잰 뒤에 고친 것**(2026-11-28, 판 S1의 재기 `%TEMP%\bravi-style\053b\measure-S1.txt` — 자는 원통 모자 윗면~장화 바닥 511.3단위, ppu 2.302): 전신은 스케치의 몸 비례를 거의 그대로 따랐다(상자 높이 288 · 옷자락 골반 아래 87.4 · 모자 윗면~턱 115.6, 스케치 286.5 · 83.3 · 113.6). 다르게 나온 셋: ① 옷자락이 망토와 거의 같은 폭이다(어깨 ÷ 옷자락 0.977 — 브루노 1.121과의 비의 비 1.147로 판 S2의 문턱 1.15에 모자란다) — 4번에 `The coat widens very slightly and evenly`를 넣었다 ② 꼬챙이가 가늘다(굵기 6.9, 판 S2의 문턱 10~16) — 4번에 `about as thick as one finger of the fist`를 넣었다 ③ 오른쪽 렌즈가 조금 작다(바깥 26.9 = 세라피나의 1.29배) — 1번에 `Both round lenses are the same size`를 넣었다(머리의 배율로도 맞출 수 있다). 송곳의 자리(ⓐ 50.0° · ⓓ 38.7 · ⓕ 115.0)와 꼬리표의 자리(손잡이의 안쪽 끝)는 넘었으므로 4번은 `as in the first referenced image`로 전신을 따르게 했다(045b의 밀대와 같은 길).
- Subject: `Subject: Cornelia, a customs inspector at the harbour of a Renaissance-era Italian town, the same character as in the first referenced image. A woman of about forty with a square jaw and her dark hair pulled back tightly, round iron-rimmed spectacles with thin arms to the ears and a low flat-topped cylinder cap with a small brass badge. Her body is one upright box: a short square shoulder cape and a long uniform coat with straight sides down to the hem just above her knees, in slate grey cloth, with two rows of small brass buttons and a narrow dark belt with a small wax seal. Two short straight legs in trousers of the same cloth and short dark boots. An inspector's awl with a wooden T handle, a thin iron spike and a small paper tag. A slightly larger copy of her cylinder cap with one parchment feather. A rapier.`
- P-PARTS 첫째 항목(같은 여자): `- The first referenced image is our own drawing of this character and it is the character reference: draw exactly the same woman, with the same drawing style, the same shapes, the same face, the same clothes, the same colors and the same line weight.`
- 파츠 1(목 밑동 없이 — 목과 선 목깃은 몸통의 것, 두 렌즈를 같은 크기로 — F1a의 오른쪽 렌즈가 조금 작았다): `  1. the head three times, without the commission cap, each with the low flat-topped cylinder cap and the round spectacles drawn complete. Both round lenses are the same size, as large as the bigger lens in the first referenced image. No neck is drawn under the head: the neck and the stand collar belong to the torso. The three heads are the same size;`
- 파츠 2(의뢰의 모자): `  2. the commission cap alone, without the feather: the same low flat-topped cylinder cap with its brass badge, drawn a little larger so that it covers the cap of each head completely;`
- 파츠 3(깃털): `  3. the feather alone, lying back at a low angle;`
- 파츠 4(몸통 — 팔 · 주먹 · 송곳 · 꼬리표가 이 조각 안. F1a를 잰 뒤에 고친 둘: 옷자락이 망토보다 조금 넓게, 꼬챙이를 손가락 하나 굵기로): `  4. the torso alone, without the sword arm, the legs or the head: the short neck and the stand collar, the square shoulder cape and the long uniform coat as one box down to the hem just above the knees, with the two rows of buttons and the belt with its seal. The coat widens very slightly and evenly from the cape down to the hem, so that the hem is a little wider than the cape, as in the layout sketch. Her other arm hangs straight down on the viewer's right inside the outline of the coat, and the fist at the waist holds the awl inside this piece, as in the first referenced image: the wooden T handle across the fist with the small paper tag hanging from its inner end on a short string, and the thin iron spike pointing up and outward past the side of the coat. The spike is a little thicker than in the first referenced image, about as thick as one finger of the fist, and still one thin straight spike. The fist touches the awl. No arm is attached on the viewer's left;`
- 파츠 5(칼 팔 — 제복 소매): `  5. the sword arm alone, from the shoulder to the wrist, as one straight coat sleeve with a rounded top and a plain hem of the same color at the wrist. It hangs straight down and it is short, as in the layout sketch: no longer than the torso from the shoulder to the waist;`
- 파츠 8(곧은 두 다리): `  8. the two legs alone, without the coat: two short straight legs in slate trousers and short dark boots. Their top edge goes well above where the hem of the coat will sit, so that it hides behind the coat. This piece is less than half as tall as the torso piece, as in the layout sketch.`
- S-FIG2 둘째 항목(머리 셋 문장 — 검사 · 당황 · 어지러움, 끝은 원통 모자와 안경이 머리 셋에 같다): `- Big head, about one quarter of the height from the neck to the feet. Simple, charming face: small solid dark eyes without highlights, short thick eyebrows, a small simple mouth, a simple nose. The expression is clear and full of character and comes only from the eyebrows, the eyes and the mouth. The first head is inspecting and unimpressed, exactly the face of the first referenced image: one eyebrow a straight bar raised high with its outer end tilted up, the other a straight bar pressed down low onto the top of the spectacle rim, eyes drawn as two dots at the bottom of the round lenses, and a closed long straight mouth. The second head is flustered and caught off guard: eyebrows raised high, eyes drawn as small dark dots inside round white eyes within the lenses, and a small oval mouth. The third head is dizzy and dazed: crooked eyebrows, eyes drawn as two small X marks within the lenses, and a wavy line for a mouth. The three heads are clearly the same woman. The low flat-topped cylinder cap and the spectacles belong to each head piece and are the same in all three heads.`
- 셋째 항목(디테일과 의뢰의 모자): `- Keep exactly the amount of detail of the first referenced image: the plain uniform coat with its stand collar, the square shoulder cape with one straight bottom edge, the two rows of small brass buttons, the narrow belt with its small seal, the plain cylinder cap with one band and a small brass badge, the plain round spectacles, the plain awl with its wooden T handle, thin iron spike and small paper tag, and the fingers on the fist. The commission cap is the same low flat-topped cylinder cap drawn a little larger, so that it covers the cap of each head completely, with its brass badge and one parchment feather tucked beside the badge, lying back at a low angle. Nothing else is added. No puffy sleeves, no folds, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hair, the belt, the boots, the spectacle rims and the string of the tag are the same very dark brown as the outlines.`
- 색 첫째 줄: `- Main fills and their shadow tones: slate grey with a faint violet cast A59EBA with shadow 89829D for the cape, the coat, the sleeves, the trousers and both caps, brass B08D45 for the buttons and the badges, brick red A5533F for the small seal, parchment E9D8B4 with shadow D2B98C for the feather, skin EBC49F, pale warm grey CFC8BA for the rapier blade and guard.`
- 색 둘째 줄(송곳 — 전신과 같다): `- The awl has its own colors: wood A8895E with shadow 8C7050 for the T handle, iron CFC8BA for the thin spike only, paper F0ECE2 with shadow D8D2C4 for the tag.`
- 판정에서 다른 것(계획 053b 판 S2): HP1은 덩이 열하나(송곳은 주먹으로 몸통 덩이에 붙고, 두 다리는 한 상자에 든다). 모자 없는 꼭대기 312~324, 원통 모자의 대리 자(높이 ≤ 32, 폭 ÷ 높이 ≥ 2.4, 평평함 ≤ 3), 모자 쓴 꼭대기 ≤ 355, 발끝 188~200, 키 ≤ 518, 상자(브루노와의 비의 비 ≥ 1.15) · 송곳 ⓐ~ⓘ(ⓒ ≥ 45, ⓗ 주먹 밖 꼬챙이 ÷ 칼날 ≤ 0.50 — 판 S0 뒤 메인이 고름) · 안경 · 이음매(옷자락 줄, 열의 자) · 모자의 덮음(재는 법 ①~④)과 잰 색의 분류(T2 — 단추의 그늘 색을 팔레트에 넣는다).

- **P1b (다시 그리기 1장 — 판 S2, 2026-11-28 메인이 대신 고름)**: P1a의 줄 그대로에 `Change:` 한 줄을 `Pose and layout:` 블록과 `Style (` 사이에 더한다(바이블 13.2 — 셋을 한 문장에, 모자를 앞에). 넣는 그림은 P1a와 같다(올린 전신 `basis/cornelia-front.png` + 배치 `generated/in/053b-in-parts.png`) — P1a 생성 시트는 넣지 않는다(모자의 깃털을 따라 그릴 위험). 걸린 것: 의뢰의 모자에 깃털이 그려졌다(깃털 자르기에서 깃털 조각만 숨어 남는다 — `opponent_view.gd`), 어깨 ÷ 옷자락 0.882, 꼬챙이 굵기 8.3. 줄: `Change: draw the wide commission cap with no feather at all (the feather is its own separate part), keep the coat hem only very slightly wider than the cape, and make the awl spike a little thicker, about one finger of the fist.`

## 코르넬리아 팔 시트 A1a (바이블 13.3 "팔 시트", 본보기 `030c-A2a`)

본보기의 줄 그대로이고 `Subject:`의 이름과 소매의 색 줄, 색 블록의 첫 줄만 바꾼다(굴리엘모 A1a의 꼴). 넣는 그림 둘: 판 S2에서 올린 그녀의 파츠 시트, `generated/in/053b-in-arms-f85.png`.

- Subject: `Subject: Cornelia, the same character as in the first referenced image. Only her sword arm, her sword hand and her rapier, in a few different poses.`
- 소매의 색(줄 전체): `- Every sleeve is the plain coat sleeve of this character, down to the wrist, filled with slate grey with a faint violet cast A59EBA with shadow 89829D, the same as the arm in the first referenced image. The sleeve ends in a plain hem of the same color at the wrist, with no cuff of another color and no bare forearm.`

- 색 첫째 줄: 파츠 시트 P1a의 색 첫째 줄 그대로. 나머지 줄(`- Part 1:`~`- Part 3:`, 손가락 줄, 화풍 블록, 바탕)은 `prompts/045b-A1a-guglielmo-arms.txt`와 글자까지 같다. 넣는 그림의 차례: 파츠 시트가 첫째, 안내도(`053b-in-arms-f85` — 소매 1.00배, 주먹 0.85배)가 둘째.
- 판정의 기준(계획 053b 판 S3): 045b와 같다 — A-1a · A-1b(덩이 셋) · A-2(K1 · K2′ · K3′ · 선의 단위 3.6~7.8) · A-3(소매 칠 · 그림자 Y, 파츠 시트의 팔과 채널 차 12 안, 다른 색 커프 · 맨살 팔뚝 없음) · A-4(소매는 자기 파츠 시트의 팔 폭의 0.85~1.15, 주먹은 바르톨로 주먹 폭의 0.85~1.15, 선 3.6~7.8이 함께 넘는 `K`) · 재조립의 다름 0 · A-5.

## 코르넬리아 의뢰인 C1a (바이블 13.3 "의뢰인" — 계획 053b의 나에서 채운다)
 줄은 045b의 의뢰인 줄(`prompts/045b-C1a-client-guglielmo.txt`) 그대로이고 아래만 바꾼다. 넣는 그림이 둘이다: 첫째는 허리 위 스케치 `generated/in/053b-in-client.png`(구도 — 송곳을 쥔 팔을 곧게 내려 주먹을 가슴 아래에 두었다), 둘째는 판 S1에서 올린 그녀의 전신 `basis/cornelia-front.png`(같은 사람). 칼은 들지 않는다. 의뢰에 거는 것은 057이다.

- Subject: `Subject: Cornelia, a customs inspector at the harbour of a Renaissance-era Italian town, the same woman as in the second referenced image, shown from the waist up as a customer at a counter. A woman of about forty with a square jaw, her dark hair pulled back tightly, round iron-rimmed spectacles with thin arms to the ears and a low flat-topped cylinder cap with a small brass badge. She wears a slate grey uniform coat with a short square shoulder cape, two rows of small brass buttons and a narrow dark belt with a small wax seal. She holds no sword. One hand holds the inspector's awl diagonally in front of her chest, the wooden T handle low with the small paper tag hanging from it and the thin iron spike up and outward; the other hand rests on her belt. The whole cap and both ends of the awl stay inside the picture.`
- 구도 셋째(송곳을 쥔 손 — 결투의 그림과 같은 도구의 표지, 결정 859): `- Front view or a slight three-quarter view, head straight, both hands visible above waist level (she stands behind a shop counter that is not drawn). One fist holds the wooden T handle of the awl at the height of her chest, the crossbar sticking out a little on both sides of the fist, with a small paper inspection tag hanging from one end on a short dark string; the thin iron spike points diagonally up and outward from the fist. It is a working tool, not a weapon. The other hand rests on her belt.`
- 구도 둘째(올린 전신 — 같은 사람): `- The second referenced image is our own finished drawing of this same woman. It is the character and style reference: draw exactly the same woman, with the same drawing style, the same shapes, the same face, the same clothes, the same colors and the same line weight.`
- 넷째 항목: `- Nothing covers the face. The whole figure from the waist up is inside the image with a margin, including the whole cylinder cap and both ends of the awl.`
- 둘째 항목(표정 검사): `- Big head, as big as in the first referenced image. Simple, charming face: small solid dark eyes without highlights, short thick eyebrows, a small simple mouth, a simple nose. The expression is clear and full of character and comes only from the eyebrows, the eyes and the mouth. One eyebrow is a straight bar raised high with its outer end tilted up; the other is a straight bar pressed down low onto the top of the spectacle rim. Her eyes are two dots at the bottom of the round lenses, looking down. Her mouth is a closed long straight line, wider than the space between her eyes. Her character shows in the expression: inspecting, unimpressed.`
- 셋째 항목: `- Keep it as simple as the second referenced image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and hands with fingers that really hold the awl. Add only a little detail inside the shapes: the two rows of small brass buttons, the narrow belt with its small seal, the band and the badge of the cap, the plain round spectacles, the wooden T handle, the thin iron spike and the small paper tag with a single line on it, a few short finger lines on the hands. Nothing else is added. No fabric patterns, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hair, the belt, the spectacle rims and the string of the tag are the same very dark brown as the outlines. Apart from the low flat-topped cylinder cap she wears no hat.`
- 색 첫째 줄: `- Main fills and their shadow tones: slate grey with a faint violet cast A59EBA with shadow 89829D for the cape, the coat, the sleeves and the cap, brass B08D45 for the buttons and the badge, brick red A5533F for the small seal, skin EBC49F.`
- 색 둘째 줄(송곳): `- The awl has its own colors: wood A8895E with shadow 8C7050 for the T handle, iron CFC8BA for the thin spike only, paper F0ECE2 with shadow D8D2C4 for the tag.`
- 판정(계획 053b 판 S5): 034 작업 4의 굳은 확인(H3 · H4 · H5 · K1 · K2′ · K3′ · K5 · K6 · G8, 머리 높이 — 턱~원통 모자 윗면 — 가 클라라 · 비토리오 평균의 ±15%), 같은 사람(제복의 잰 색이 올린 전신과 채널 차 12 안), 손질본 450×675 · 모서리 알파 0 · 위 가장자리 4줄의 불투명 0 · 송곳의 양 끝이 틀 안(왼 · 오른 가장자리 4열의 불투명 0), 아고스티노(지팡이) · 굴리엘모(밀대) · 비토리오와 나란히.

# 계획 054의 줄 (의뢰인 셋 — 양봉가 체칠리아 · 젊은 백작 레안드로 · 세탁부 넬라. 결정 863~873)

차례와 줄은 034의 의뢰인 프롬프트(`prompts/034-E1a-client-emilio.txt`) 그대로이고 아래만 바꾼다(결정 873). 넣는 그림은 그 사람의 허리 위 스케치 하나다(`generated/in/054-in-client-<이름>.png` — 견본 `samples/054-clients.html`의 `in-client-<이름>`을 구운 것, 1024×1536, 바탕 `#D8D8D8` 한 색. 결정 349의 한 장 길). 그래서 지시 블록은 034 그대로(한 장)이다. `Image:`, 구도의 첫째 항목, 화풍의 머리 줄과 첫째 · 넷째(선) · 여섯째(그림자) · 일곱째(Do not add) 항목, 색 블록의 둘째 줄, `Background:`는 E1a 그대로다. 화풍의 첫째 항목은 042 의뢰인 줄의 첫째 항목(곧은 변 · 둥근 모서리, 부풀거나 굽이치는 꼴 없음)과 그림 이름만 다르다(`the attached reference image`) — 망사 · 가발 · 앞치마가 부풀지 않게 이 항목을 그대로 둔다.

- `Subject:`에는 직업 · 몸 · 옷 · 소품만 쓰고 사연(소송 · 결투 · 부탁)을 쓰지 않는다(034의 배운 것 — 막힘). 영어 · ASCII · 큰따옴표 없음.
- 얼굴을 가리는 꼴은 걷거나 옮겨 말한다(결정 864, G8): 망사는 앞을 걷어 챙 위에 접어 얹고 양옆 · 뒤로만 어깨까지, 손수건은 코 옆에 대고 두 눈 · 입이 보인다. 벌 · 연기 · 물방울은 그리지 않는다.
- 구도의 셋째 항목(E1a의 `Nothing covers the face. …`)은 틀 안에 둘 것을 사람마다 덧붙인다(053b의 넷째 항목과 같은 길 — 판의 굳은 확인 ⓒ: 위 4줄 · 위쪽 450행의 좌우 4열 불투명 0).
- **없어야 할 말**(바꾸는 줄에서 셈 — 막는 구절 `No …` · `no …` · `with no …` 안의 말과 바꾸지 않는 블록은 세지 않는다): `curly` · `curled` · `ringlet` · `puffy` · `ruffle` · `frill` · `lace` · `blush` · `rosy` · `beauty mark` · `bees` · `insect` · `smoke rising` · `cloud` · `drop` · `drip` · `splash` · `foam` · `sweat` · `club` · `bat` · `beat `(빈칸까지) · `beating` · `weapon` · `sword` · `over her face` · `covering`, 넬라의 줄에서만 `angry` · `teeth` · `fist` · `hip` · `raised`.
- 색 블록의 둘째 줄은 비토리오와 같다: `- Avoid bright saturated yellow, orange, red, blue, purple or green, and pure white. Large areas are greyish and low in saturation.`
- 판정(판 D1~D3): 034 작업 4의 굳은 확인(H3 · H4 · H5 · K1 · K2′(부드러움) · K3′ · K5(스케치와의 비를 적는다) · K6 · G8) + 판 D0의 ⓐ~ⓕ를 생성 그림의 잰 색으로(계획 054 "그림" 절의 재는 법 — 450×675 손질본에서) + 손질본 450×675 · 모서리 알파 0 · 안쪽 구멍 0.

## 체칠리아 의뢰인 C1a (계획 054 결정 865 — 넣는 그림은 `generated/in/054-in-client-cecilia.png`)

- Subject: `Subject: Cecilia, a beekeeper from a Renaissance-era Italian town, a small old woman with narrow rounded shoulders and a slightly bent back, seen in a slight three-quarter view. She wears a wide flat straw beekeeper's hat whose brim is much wider than her shoulders. A plain grey veil hangs from the brim at the sides and at the back down to her shoulders; at the front the veil is lifted and folded up onto the brim, so her whole face is uncovered. Short pale hair shows at her temples under the brim. She wears a plain faded rose-clay dress with a simple shawl collar. With both hands in front of her chest she holds a small bee smoker upright: a tin can with a cone-shaped spout on top and a small pair of wooden bellows on its side.`
- 구도 둘째: `- Front view or a slight three-quarter view, head straight, both hands visible above waist level, holding the smoker in front of her chest (she stands behind a shop counter that is not drawn).`
- 구도 셋째: `- Nothing covers the face. The whole figure from the waist up is inside the image with a margin, including the whole hat and both ends of its wide brim.`
- 표정 문장(실눈 — 판 D0에서 메인이 "입 끝만" 시안을 고르면 이대로, "입 끝 + 턱"을 고르면 입 다음에 `Her chin juts forward a little.`을 더한다. 결정 865): `Her eyebrows are short flat bars. Her eyes are two short straight horizontal lines, squinting as if in bright sun. Her mouth is a small firmly closed line with its corners pressed slightly down. Her character shows in the expression: stubborn, patient and unafraid, wide awake.`
- 셋째 항목: `- Keep it nearly as simple as the reference image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and hands with fingers that really hold the smoker. Add only a little detail inside the shapes: one band around the crown of the hat, the folded edge of the lifted veil on the brim, the seam of the tin can, two short lines on the bellows, one or two short fold lines on the dress. Nothing else is added. No mesh pattern, no smoke, no flowers, no wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The crown band of the hat is the same very dark brown as the outlines. The veil is one flat plain grey.`
- 색 첫째 줄: `- Main fills and their shadow tones: faded rose-clay C48E80 with shadow A6766A for the dress, ochre brown straw A8895E with shadow 8C7050 for the hat, plain grey B8B2A6 with shadow 9E988C for the veil, dull pewter 7F7B74 with shadow 67635D for the tin can, wood brown 7A5232 for the bellows, pale parchment E2D3B4 for the hair, skin EBC49F.`
- 판정(판 D1): 위의 공통 판정 + 체칠리아의 표지(챙 ÷ 어깨 ≥ 1.40이고 열하나의 같은 비의 가장 큰 값 × 1.15 이상 · 챙 두께 ÷ 폭 ≤ 0.12 · 망사 화소가 얼굴 상자 안에 0 · 깡통 덩이의 높이 ÷ 폭 ≥ 1.15, 위 끝이 턱 아래, 얼굴 상자와 겹치지 않음), 에밀리오와의 대표 면을 잰 색 둘로 다시 셈. 판 D0에서 메인이 "입 끝만"을 골랐다(결정 865a) — 표정 문장은 위 그대로다.

## 레안드로 의뢰인 L1a (계획 054 결정 866 — 넣는 그림은 `generated/in/054-in-client-leandro.png`)

- Subject: `Subject: Leandro, a young count from a Renaissance-era Italian town, a thin young man with very narrow shoulders and a long thin neck, clean-shaven. On his head sits a huge powdered wig, wider than his head and rising high above it: one tall block with straight sides and a rounded flat top, with three plain horizontal rolls stacked on each side over the ears. He wears a fitted faded mauve coat with a high collar and a plain pale cravat. One hand is raised to his face and holds a long pale handkerchief lightly against the side of his nose, with the little finger lifted; the handkerchief hangs down in a long point to his chest. His eyes and his mouth stay uncovered. His other hand rests at his waist.`
- 구도 둘째: `- Front view or a slight three-quarter view, head straight, one hand raised to the side of his nose and the other hand at waist level (he stands behind a shop counter that is not drawn).`
- 구도 셋째: `- Nothing covers the face. The whole figure from the waist up is inside the image with a margin, including the whole wig.`
- 표정 문장(질색): `Both of his eyebrows are straight bars raised high. His eyes are two dots, each half covered by a straight heavy eyelid line. His mouth is a small pursed curve turned down. His character shows in the expression: fastidious and disgusted.`
- 셋째 항목: `- Keep it nearly as simple as the reference image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and a raised hand with fingers that really hold the handkerchief. Add only a little detail inside the shapes: the three rolls on each side of the wig, two or three coat buttons, the fold of the cravat, one fold line on the handkerchief. Nothing else is added. No ruffles, no jewelry, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The wig is pale powder grey, not white, drawn with the dark outline.`
- 색 첫째 줄: `- Main fills and their shadow tones: faded mauve 8E7493 with shadow 76607A for the coat, pale powder grey E2DCCF with shadow C8C0B0 for the wig, pale blue-grey B9C4CC with shadow 9EAAB3 for the handkerchief and the cravat, skin EBC49F.`
- 판정(판 D2): 위의 공통 판정 + 레안드로의 표지(가발의 솟음 ≥ 0.55 Fh · 가발 폭 ÷ 얼굴 폭 ≥ 1.45이고 덩이 자로 잰 열하나의 최대 × 1.15 = 1.631 이상(결정 871a) · 가발 채움 ÷ 볼록 껍질 ≥ 0.85 · 어깨 ÷ 얼굴 폭 ≤ 1.165 · 어깨 ÷ 가발 ≤ 1.25 · 손수건 높이 ≥ 0.8 Fh이고 얼굴 상자와 겹침 · 손수건 화소가 눈 · 입 상자 안에 0 · 입 덩이가 있다), 가발이 흰색이 아닌지(잰 Y ≤ 0.90 — R2).

## 넬라 의뢰인 N1a (계획 054 결정 867 · 867a · 867b — 넣는 그림은 `generated/in/054-in-client-nella.png`, 판 D0에서 고친 스케치)

계획의 프롬프트 뼈대(넬라)에서 고친 스케치를 따라 셋을 바꿨다: 머릿수건의 매듭 자리(정수리 → 목덜미 쪽 옆, 늘어진 두 끝), 입(작게 열린, 아래가 넓고 입꼬리가 내려간 꼴), 손바닥 손짓을 구도 둘째 항목에서 또렷이. 그녀의 바꾸는 줄에는 막는 구절 밖에서 `angry` · `teeth` · `fist` · `hip` · `raised`가 없다.

- Subject: `Subject: Nella, a washerwoman from a Renaissance-era Italian town, a strong young woman with broad shoulders and thick, strong forearms. Her sleeves are rolled up above the elbows, showing her bare forearms. Her hair is tied up under a plain cloth headscarf that fits close to her head; its front edge follows her forehead in a soft curve, and it is knotted at the back of her neck on one side, with two short ends hanging down. She wears a faded leaf green bodice over a pale shirt, and a plain linen apron wrapped around her waist; the lower part of the apron is soaked and is one flat darker tone. A flat wooden laundry beater lies on her shoulder on the side away from her face: one hand holds its short round handle at the shoulder, and the broad flat paddle, a washing tool for linen, hangs down behind her back, with part of it showing beside her shoulder. Her other hand is held out in front of her, palm up, as if saying look at this.`
- 구도 둘째: `- Front view or a slight three-quarter view, head straight, one hand on the handle of the beater at her shoulder and the other hand held out in front of her chest, open and palm up, the empty palm clearly visible, as if saying look at this (she stands behind a shop counter that is not drawn).`
- 구도 셋째: `- Nothing covers the face. The whole figure from the waist up is inside the image with a margin, including the whole headscarf with its knot and the visible part of the beater.`
- 표정 문장(억울함 — 표정 표의 고친 줄): `Her eyebrows are two straight bars with their inner ends lifted, one set a little lower than the other. Her eyes are two dots. Her mouth is open in mid-sentence, a small rounded shape that is wider at the bottom with its corners turned down, filled with the same dark brown as the outlines, with no teeth showing. Her character shows in the expression: indignant, quick and outspoken, a wronged customer who has come to complain.`
- 셋째 항목: `- Keep it nearly as simple as the reference image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly, a hand with fingers that really holds the beater handle and an open hand with its palm up. Add only a little detail inside the shapes: the rolled cuffs above the elbows, the knot and the two hanging ends of the headscarf, the tie of the apron at the waist, one or two straight grain lines on the beater, one or two short fold lines on the shirt. Nothing else is added. No water, no splashes, no stains, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The soaked lower part of the apron is one flat darker linen tone with a straight upper edge.`
- 색 첫째 줄: `- Main fills and their shadow tones: faded leaf green 749073 with shadow 5E7A5E for the bodice, faded madder red 9C7068 with shadow 80594F for the headscarf, pale parchment E2D3B4 for the shirt, linen C8BFAE with shadow ADA391 for the apron and darker linen 958B78 for its soaked lower part, wood A8895E with shadow 8C7050 for the beater, skin EBC49F with shadow C98E66 for the face and the forearms.`
- 판정(판 D3): 위의 공통 판정 + 넬라의 표지(머릿수건의 솟음 ≤ 0.35 Fh · 팔뚝 ≥ 0.30 Fw이고 에밀리오 × 1.2 = 58.9px 이상 · 방망이 길이 ≥ 1.0 Fh, 판 ÷ 길이 ≥ 0.22, 판 ÷ 손잡이 ≥ 2.0, 판 ≥ 0.35 Fw, 손잡이 끝이 어깨 줄 ± 0.5 Fh이고 판 끝이 그보다 아래, 세로에서 0~40°, 얼굴 상자와 ≥ 0.1 Fw · 입 안의 밝은 화소 ≤ 5%), 눈 확인 — 따지는 손님이지 위협하는 사람이 아니다(걸리면 결정 867의 `Change:` 한 줄).
- **N1b**(다시 그리기 — 결정 867c): N1a의 눈썹이 안쪽 끝이 내려간 V자로 나왔다(판 D3의 눈썹 자: 바깥 끝 y − 안쪽 끝 y가 −9.1 / −8.3px, −13.9° / −12.6° — 고친 스케치는 +15.4 / +11.6px). 억울함이 아니라 화남으로 읽혀 한 가지만 고친다. 프롬프트는 N1a 그대로에 아래 `Change:` 한 줄을 `Pose and layout:` 블록 뒤에 둔다(바이블 13.3 "시트·사람 고치기"의 차례). 넣는 그림은 N1a의 그림이 아니라 같은 스케치다(생성 그림을 넣으면 V자 눈썹을 따라 그린다). 바꾼 줄에는 `angry` · `frown` 같은 말을 쓰지 않는다.
- N1b의 `Change:`: `Change: her two eyebrows are straight bars whose inner ends, near the nose, sit higher than their outer ends, like someone pleading that she has been wronged; the eyebrows must not slant down toward the nose.`

# 계획 056의 줄 (의뢰인 세라피나 — 결투의 그녀가 우리 카운터에 선다. 결정 888)

줄은 053b의 의뢰인 줄(`prompts/053b-C1a-client-cornelia.txt` — 상대가 의뢰인으로 서는 꼴)을 그대로 따르고 아래만 바꾼다. 넣는 그림이 둘이다: 첫째는 허리 위 스케치 `generated/in/056-in-client.png`(견본 `samples/056-client-serafina.html`의 `in-client` — 구도: 두 손으로 가슴 앞에 장부를 세워 든다), 둘째는 결투의 그녀 `basis/serafina-front.png`(같은 사람 — 인물과 화풍). 칼은 들지 않는다. 결투의 옷 색을 바꾸지 않는다(같은 사람으로 읽혀야 한다 — 대표 면이 오르솔라와 가까운 것은 실루엣의 자로 가른다, 판 C0).

- `Subject:`에 사연(도전 · 결투)을 쓰지 않는다(034의 배운 것 — 막힘). 직업은 "경쟁 의뢰소의 장부 담당"으로만 쓴다.
- Subject: `Subject: Serafina, the senior bookkeeper of a rival agency in a Renaissance-era Italian town, the same woman as in the second referenced image, shown from the waist up as a customer at a counter. A very tall and very thin woman of about fifty, narrow-shouldered, with a long neck. Dark hair parted in the middle and pulled back tight and smooth over the ears. Small round pince-nez glasses without arms rest on her long nose. She wears a long, narrow, straight faded plum gown with long narrow sleeves, a stiff high standing parchment collar that reaches her chin and plain parchment cuffs. She holds no sword. With both hands in front of her chest she holds her thick account book upright, its dark cover facing forward and its parchment page edge showing on one side.`
- 구도 셋째(장부를 든 두 손): `- Front view or a slight three-quarter view, head straight, both hands visible above waist level (she stands behind a shop counter that is not drawn). Both hands hold the account book upright in front of her chest, one hand on each side of it, so the book stands straight up like a tall dark rectangle.`
- 구도 둘째(올린 전신 — 같은 사람): `- The second referenced image is our own finished drawing of this same woman. It is the character and style reference: draw exactly the same woman, with the same drawing style, the same shapes, the same face, the same clothes, the same colors and the same line weight.`
- 넷째 항목: `- Nothing covers the face. The whole figure from the waist up is inside the image with a margin, including the whole head of hair.`
- 둘째 항목(표정 깐깐함 — 결투의 그녀와 같은 줄, 판 C0의 시안 가): `- Big head, as big as in the first referenced image. Simple, charming face: small solid dark eyes without highlights, short thick eyebrows, a small simple mouth, a simple nose. The expression is clear and full of character and comes only from the eyebrows, the eyes and the mouth. Her eyebrows are two short straight bars, and the one on the viewer's right sits a little higher than the other. Her eyes are two small solid dots, each inside a small round spectacle lens drawn as a thin line circle. Her mouth is a short straight line. Her character shows in the expression: strict, exacting and unimpressed.`
  - 판 C0의 시안 나(셈 — 새 줄)를 고르면 표정 문장만 `Her eyebrows are two short straight bars, the one on the viewer's right raised higher. Her eyes are two small solid dots, each inside a small round spectacle lens drawn as a thin line circle. Her mouth is a short closed straight line with one corner turned up a little. Her character shows in the expression: cool, calculating and polite, a careful keeper of accounts.`로 바꾸고, 4부 "얼굴과 비례"의 표정 표와 바이블 4절 표에 "셈" 줄을 먼저 더한다.
- 셋째 항목: `- Keep it as simple as the second referenced image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and hands with fingers that really hold the account book. Add only a little detail inside the shapes: the centre parting of the hair, the small round lenses and the short bridge of the pince-nez, the seam of the standing collar, one straight line on the page edge of the book, a few short finger lines on the hands. Nothing else is added. No fabric patterns, no extra wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hair, the eyebrows and the cover of the account book are filled with the same very dark brown as the outlines. She wears no hat.`
- 색 첫째 줄: `- Main fills and their shadow tones: dusty greyish plum 8E6E80 with shadow 765A6A for the gown and the sleeves, parchment E9D8B4 with shadow D2B98C for the standing collar, the cuffs and the page edge of the book, skin EBC49F.` 둘째 줄은 비토리오와 같다.
- 판정(판 C1 — 053b의 S5 꼴): 034 작업 4의 굳은 확인(H3 · H4 · H5 · K1 · K2′(부드러움) · K3′ · K5 · K6 · G8) + 판 C0의 굳은 확인을 잰 색 · 잰 상자로(얼굴 높이가 클라라 · 비토리오 평균의 ±15%, 틀, 구멍, 얼굴 상자 안의 장부 · 양피지 0과 두 눈이 코안경 안에서 보임, 머리 위 덩이 — 솟음 ≤ 오르솔라의 0.75배 · 꼭대기 폭 비 ≤ 코르넬리아의 0.80배, 소품 덩이 — 짙은 덩이의 채움 ÷ 상자 ≥ 오르솔라 부채의 1.5배 · 긴 축이 세로에서 ≤ 24.9° · 높이 ÷ 폭 ≥ 1.2, 렌즈 바깥 ≤ 코르넬리아 안경의 0.85배), 같은 사람(긴 옷의 잰 색이 올린 전신의 같은 면 `#977582` / `#82616C`와 채널 차 12 안).

# 계획 057의 줄 (의뢰인 향신료 상인 실비오 — 새 사람. 결정 971)

줄은 054의 의뢰인 줄(`prompts/054-C1a-client-cecilia.txt` — 새 사람의 한 장 길)을 그대로 따르고 아래만 바꾼다. 넣는 그림은 그의 허리 위 스케치 하나다(`generated/in/057-in-client.png` — 견본 `samples/057-client-silvio.html`의 `in-client`를 `bake026.ps1`로 구운 것, 1024×1536, 바탕 `#D8D8D8` 한 색 · `borderSpreadR 0`). 지시 블록, `Image:`, 구도의 첫째 항목, 화풍의 머리 줄과 첫째 · 넷째(선) · 여섯째(그림자) 항목, 색 블록의 둘째 줄, `Background:`는 C1a 그대로다. 칼은 들지 않는다.

- `Subject:`에는 직업 · 몸 · 옷 · 소품만 쓰고 사연(세관 · 결투 · 송곳)을 쓰지 않는다(034의 배운 것 — 막힘). 옷은 이 도시(르네상스 이탈리아)의 상인 옷이다: 띠를 맨 긴 겉옷, 가죽 허리띠, 작은 아마 깃, 둘레 띠가 있는 둥근 천 모자(결정 971).
- Subject: `Subject: Silvio, a spice merchant of a Renaissance-era Italian town, a clean-shaven man of about fifty with a round soft body, round full cheeks and short dark brown hair, seen in a slight three-quarter view. He wears the plain clothes of a merchant of this town and time: a long faded teal coat with long sleeves, closed at the front and belted at the waist with a plain leather belt, a small pale linen collar at the neck, and a soft round cloth cap with a rolled band on his head. With both arms he hugs a fat round sack of coarse burlap against his belly; the sack is gathered and tied at the top with a cord. A single straight row of small round holes runs down the front of the sack, and from the lowest hole a thin trickle of tiny dark peppercorns spills out.`
- 구도 둘째(자루를 안은 두 팔 — 팔과 몸 사이를 닫지 않게 말한다, 결정 970의 주머니를 덜 만드는 말): `- Front view or a slight three-quarter view, head straight, both hands visible above waist level, both arms wrapped around the sack in front of his belly with one hand on each side of it (he stands behind a shop counter that is not drawn). His arms rest against his coat: there is no gap between the arms and the body.`
- 구도 셋째: `- Nothing covers the face. The whole figure from the waist up is inside the image with a margin, including the whole cap.`
- 둘째 항목 끝의 표정 문장(하소연 — 4부 "얼굴과 비례" 표의 새 줄): `His eyebrows are two straight bars raised high, their inner ends lifted only a little. His eyes are two small solid dots. His mouth is small and a little open, rounded, with its corners turned down, filled with the same dark brown as the outlines, with no teeth. His character shows in the expression: sorrowful and pleading, a respectable merchant who has suffered a loss, not comic.`
- 셋째 항목: `- Keep it nearly as simple as the reference image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and hands with fingers that really hold the sack. Add only a little detail inside the shapes: the rolled band of the cap, the cord around the neck of the sack, the single row of small round holes on the sack, the thin trickle of tiny peppercorns from the lowest hole, the buckle of the belt, a few short finger lines on the hands. Nothing else is added. No burlap weave texture, no stitches, no patches, no wrinkles.`
- 다섯째 항목(d2의 무채색 200~222를 옷 · 소품에 쓰지 않는다 — T176): `- Fills: flat solid colors, muted and faded. The holes and the peppercorns are the same very dark brown as the outlines. The sack is one flat burlap brown. No part of the figure is light grey.`
- 일곱째 항목(Do not add)의 끝에 이국풍 꾸밈을 막는 말을 더한다(결정 971 — 이 도시의 상인이다): `- Do not add: hatching, cross-hatching, engraving or etching lines, brush or ink texture, paper texture on the figure, gradients, soft or blurred shadow edges, highlights or shine, blush or rosy cheeks, sweat drops, tears, freckles, skin texture, fabric patterns, a turban, an exotic sash, a feather, jewels or any foreign costume.`
- 색 첫째 줄: `- Main fills and their shadow tones: faded teal 5F8A85 with shadow 4C716D for the coat and the sleeves, faded saffron B89560 with shadow 9A7A4A for the cloth cap, burlap brown B39B74 with shadow 977F5C for the sack, leather brown 6B4A32 for the belt, pale linen E2D3B4 for the collar, dark brown 5A4632 for the hair, skin EBC49F.` 대표 면(겉옷)은 바랜 청록 `#5F8A85`(색조 173° · S 31% · Y 0.50)이다 — 열다섯의 잰 대표 면과 가장 빠듯한 것이 베아트리체 24° · Y 0.03이라 034 결정 348을 넘는다. 바랜 사프란 겉옷 시안은 토마소 · 아고스티노(35~36°)와 색조 5° 안이라 쓰지 않고 모자에만 둔다.
- **없어야 할 말**(바꾸는 줄에서 — 막는 구절 `No …` · `no …` · Do not add 목록 안의 말은 세지 않는다): `turban` · `sash` · `fez` · `exotic` · `oriental` · `foreign` · `jewel` · `feather` · `customs` · `duel` · `sword` · `awl` · `puffy` · `blush` · `sweat` · `tears`.
- 판정(판 C1 — 056의 C1 꼴, 재는 자는 저장소의 `tools/clientmeasure.ps1`, 손질은 `tools/cutpocket.ps1`): 034 작업 4의 굳은 확인(H3 · H4 · H5 · K1 · K2′(부드러움) · K3′ · K5 · K6 · G8) + 판 C0의 굳은 확인을 잰 색 · 잰 상자로(얼굴 높이가 클라라 · 비토리오 평균의 ±15%, 틀, 구멍은 결정 970의 규칙, 얼굴 상자 안 자루 0, d2의 20화소 이상 덩이 0, 자루의 돌린 상자 — 긴 쪽 ÷ 짧은 쪽 ≤ 밀대 · 천 한 필 · 모자 상자 가운데 가장 작은 값의 0.7배, 채움 ≤ 모자 상자의 0.9배, 머리 위 덩이의 꼭대기 폭 비 ≤ 굴리엘모의 0.8배, 눈썹 안쪽 끝의 들림 ≤ 넬라의 0.5배 · 입 폭 ≤ 넬라의 0.7배, 대표 면의 색), 눈 확인(열다섯과 섞이지 않는다 · 서러운 장사꾼이지 우스개가 아니다 · 자루에서 새는 것이 읽힌다 · 이국의 꾸밈 · 희화로 읽히지 않는다).

# 계획 058c의 줄 (상대 아홉째 멧돼지와 의뢰인 마테오. 결정 1042 · 1043 · 1045 · 1046 · 1049)

영어, ASCII만, 큰따옴표 없이(결정 187). 게임 · 작가 이름 없음, 피 · 상처 없음(결정 1043). 판 S0(그림 생성 없음, 견본 `samples/058c-boar.html`)에서 몸의 값을 굳혔다(선 포함, 뿌리에서 — `%TEMP%\bravi-style\058c\measure-S0.txt`): 머리 상자 y −357.5~−184.4(160.0 × 173.1), 몸통 상자 y −351.9~+51.9(290.0 × 403.8), 다리 상자 y +15.0~+125.0(186.3 폭), 든 앞다리 51.3 × 170.6, 리본 조각 86.3 × 30.6(멀리 약 47px), 키 482.5, 목 (0, −330) · 어깨 (−68, −20), 귀 끝 (±76, −357), 엄니 끝 머리 조각의 (−70.0, 140.6). 넣는 그림은 그 견본에서 구운 `generated/in/058c-in-front.png`(전신, **리본을 쓴 쪽** — 판 S1이 리본을 잰다)와 `058c-in-parts.png`(파츠 배치 — 덩이 일곱)이고, 전신에는 화풍의 참고로 올린 우리 전신 한 장(`basis/bartolo-front.png`)을 둘째로 넣는다(결정 1043 — 넣는 그림은 우리 그림뿐이다).

사람 여덟과 다른 것 넷:

- **한 덩이의 몸**(결정 1042): 어깨가 머리 위로 솟은 한 덩이이고 얼굴이 그 위쪽 앞에 낮게 박혀 있다 — "어깨 위에 머리가 따로 선" 꼴이 아니다. 위 바깥으로 귀 둘, 아래 바깥으로 엄니 둘이 뿔처럼 나온다. 옆선은 둥글고 아래로 좁아지지 않는다. 갈기(어깨 혹)는 그림자 색의 톱니 윤곽이다.
- **조각 일곱**(결정 1042 — 손 · 칼 · 깃털 · 따로 그린 팔이 없다): `torso`(가슴 · 어깨 · 갈기의 통), `head` · `head_oops` · `head_dizzy`(넓은 이마 · 작은 눈 · 뾰족한 귀 둘 · 길고 납작한 코 · 아래 바깥의 엄니 둘. 목 관절은 머리 그림의 위쪽. 표정 셋: 대기 — 점 눈 · 안쪽이 내려간 짧은 눈썹 막대 / 당황 — 흰자 원 / 어지러움 — X), `hat`(리본), `arm`(보는 쪽 왼 앞다리 — 어깨~굽, 곧다), `legs`(보는 쪽 오른 앞다리의 정강이 · 굽과 왼쪽의 그림자 색 뒷다리). 굽 · 눈 · 코는 선 색.
- **색**(결정 1045 · 1046): 털 `#8C7A66`(Y 0.49 · S 27%) / 그림자 · 갈기 `#6E5F50`(Y 0.38), 주둥이 `#B79E8A`, 엄니 `#DCD4B8`, 리본 크림 `#E6DCC0` / 그림자 `#CFC4A6`(S 16%). 바이블 8절(칠 Y ≥ 0.42 · 그림자 ≥ 0.30 · S ≤ 50%)을 넘고, 상태 색의 움직임(0.8 × RGB 거리)은 먹빛 0.37(≥ 0.35) · 빈틈 0.48 · 무너짐 0.38(≥ 0.20)이다. **축제의 빨간 리본은 그리지 않는다** — 색 줄에 못 박는다. 고유 색(먹빛 `(0.26, 0.22, 0.15)`)은 그대로다.
- **표정 "우직"과 막는 말**: 무섭기보다 우직하다(축제의 돼지). `Do not add`에 사람 옷 · 모자 · 안장 · 덮개 · 고삐 · 마구 · 목줄 · 밧줄 · 창 · 무기 · 탄 사람 · 피 · 상처 · 흉터 · 거품 · 드러낸 이를 더한다. 바꾸는 줄에는 `charging` · `attack` · `angry`가 없다(막는 구절 `not angry`는 센다).

## 멧돼지 전신 F1a (바이블 13.3 "새 사람의 전신(상대)" — 사람이 아닌 첫 상대)

차례는 코르넬리아 F1a와 같다(`prompts/053b-F1a-cornelia-front.txt`의 틀: `Task:` → `Image:` → `Subject:` → `Pose and layout:` → `Style (` → `Colors:` → `Background:`). 화풍의 넷째(선) · 여섯째(그림자) 항목, 색 블록의 C-FIG2 둘째 줄, `Background:`는 글자까지 같다. 넣는 그림이 둘이라 지시 블록은 둘을 넣는 꼴(`prompts/053b-C1a-client-cornelia.txt`의 첫 줄)과 글자까지 같고, 화풍의 머리 줄 · 첫째 항목의 `the attached reference image`는 `the second referenced image`로 바꾼다. 아래 줄을 바꾼다 — 원문은 `prompts/058c-F1a-boar-front.txt`.

- `Image:`: `Image: one full-body animal character for a 2D duel game. Portrait, 1024x1536 pixels.`
- `Subject:`: 축제의 큰 멧돼지, 정면으로 마주 섬, 짐승이고 옷이 없다 · 한 덩이의 몸(가슴 · 어깨 · 갈기가 한 통, 둥근 옆선, 아래로 좁아지지 않는다) · 목 없이 몸의 위쪽 앞에 낮게 박힌 머리 · 넓은 이마 · 작은 눈 · 타원 코판과 콧구멍 둘 · 위 바깥의 뾰족한 귀 둘 · 아래 바깥으로 뻗은 좌우 같은 엄니 둘 · 머리 뒤 어깨의 갈기(톱니 아랫선의 짙은 띠) · 귀 사이 정수리의 크림 나비매듭(끝 두 가닥이 옆으로) · 짙은 굽의 곧은 앞다리 둘.
- 구도: 첫째 그림은 우리 스케치(꼴과 배치 — 실루엣 · 비례 · 색 · 머리 · 귀 · 엄니 · 갈기 · 리본 · 다리의 자리와 크기, 따라 그리지 않는다), 둘째 그림은 같은 게임의 다른 인물(화풍만 — 선의 굵기 · 평평한 칠 · 딱 끊기는 그림자. 그 사람 · 몸 · 옷 · 칼 · 모자는 가져오지 않는다). 정면 · 좌우 같음. 앞다리는 무릎을 굽히지 않은 곧은 둥근 꼴 하나씩, 다른 다리와 꼬리는 보이지 않는다. 엄니는 짧고 굵고 매끈하며 같은 길이 · 같은 꼴이고 주둥이를 가로지르지 않고 위로 향하지 않는다. 나비매듭은 머리 폭의 반쯤이고 귀 · 갈기에 가리지 않는다.
- 화풍 둘째 항목(얼굴과 표정 우직 — 4부 "얼굴과 비례" 표의 새 줄: 안쪽 끝이 내려간 짧은 곧은 눈썹 막대 둘 · 점 눈 둘 · 코판 바로 위의 끝이 조금 처진 짧은 다문 선): `Its character shows in the expression: stubborn and sturdy, a little grumpy, a festival animal, not fierce, not frightening and not angry.`
- 화풍 셋째 항목(디테일): 스케치만큼만 — 털의 통 하나, 톱니 갈기 띠 하나, 안이 짙은 귀 둘, 코판 하나와 콧구멍 둘, 매끈한 엄니 둘, 고리 둘 · 매듭 · 짧은 끝 둘의 나비매듭 하나, 굽이 달린 곧은 다리 둘, 가슴의 짧은 털 획 두셋. 털결 · 털 가닥 · 주름 없음.
- 화풍 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hooves, the eyes, the eyebrows and the nostrils are the same very dark brown as the outlines. The boar wears nothing but the ribbon.`
- 화풍 일곱째 항목(Do not add)의 끝: `…, fabric patterns, human clothes, a hat, a saddle, a blanket, reins, a harness, a collar, a rope, a spear, any weapon, a rider, blood, wounds, scars, foam, bared teeth or fangs.`
- 색 첫째 줄: `- Main fills and their shadow tones: warm grey-brown 8C7A66 with shadow 6E5F50 for the fur of the body, the head, the ears and the legs, the same darker tone 6E5F50 for the mane and the inside of the ears, dusty pink-brown B79E8A for the snout, pale bone DCD4B8 for the two tusks.`
- 색 둘째 줄(리본 — 빨갛지 않다): `- The ribbon has its own colors: cream E6DCC0 with shadow CFC4A6. The ribbon is cream. The ribbon is not red and not any bright color.` 셋째 줄은 C-FIG2의 둘째 줄 그대로.
- 판정(계획 058c 판 S1 — 재는 것은 `%TEMP%\bravi-style\058c\runS1.ps1`): 굳은 확인 K1 · K2′ · K3′ · K6(눈), B2(전신의 윤곽으로 — ⓑ 가장 넓은 폭 ÷ 키, ⓒ 귀 둘이 멀리에서 각 6px 이상. ⓐ는 합쳐진 그림에서 아래 어림만 재고 조각의 값은 판 S2), B6(리본 폭 ≥ 44단위 · 둘레의 털 · 갈기와 Y 차 ≥ 0.20 · S ≤ 25%), B7(털 Y ≥ 0.42 · 그림자 ≥ 0.30 · S ≤ 50%, 먹빛 ≥ 0.35 · 빈틈 · 무너짐 ≥ 0.20 — 걸리면 `Change:` 한 줄), 엄니 덩이 둘의 상자 높이 차 ≤ 10%와 아래 바깥. 눈 확인: 한 덩이의 몸 · 귀 · 엄니 · 갈기 · 리본이 다 있다, 사람 옷 · 안장 · 피가 없다, 앞다리가 곧다, 얼굴이 무섭기보다 우직하다. 사람의 자(키의 차례 · 눈의 줄 · H9 · 팔 길이 · 어깨 ÷ 옷자락 · 모자의 덮음)는 재지 않는다.

## 멧돼지 파츠 시트 P1a (바이블 13.3 "파츠 시트" — 판 S1 뒤에 채운다)

차례는 코르넬리아 P1b(받아들여진 쪽)와 같다(`prompts/053b-P1b-cornelia-parts.txt`의 틀: `Task:` → `Image:` → `Subject:` → `Pose and layout:` → `Style (` → `Colors:` → `Background:`). 지시 블록 · `Image:` · 화풍의 머리 줄과 첫째 · 넷째(선) · 여섯째(그림자) 항목 · `Background:`는 그 본보기와 글자까지 같고, 색의 둘째 · 셋째 줄은 멧돼지 F1a와 글자까지 같다. 넣는 그림 둘: 첫째는 판 S1에서 올린 전신 `basis/boar-front.png`(`1B46C33B…D3CBB8D9` — 그 멧돼지와 화풍. 사람 그림은 넣지 않는다 — 결정 1043), 둘째는 `generated/in/058c-in-parts.png`(배치 — 덩이 일곱, `62B70975…EDAA1689`). 배치 그림은 판 S0의 조각 일곱(`cut-sketch\`)을 화소 그대로 1536×1024 `#D8D8D8` 바탕에 **떼어 다시 놓은 것**이다(`%TEMP%\bravi-style\058c\mkLayout.ps1` — 견본의 `#in-parts`를 그대로 구우면 머리 셋의 상자 사이가 5px라 따라 그린 시트의 머리가 한 덩이로 붙을 수 있다. 가장 좁은 사이 65px). 조각은 위 "조각 일곱"의 뜻 그대로다. 원문은 `prompts/058c-P1a-boar-parts.txt`.

- **F1a를 본 뒤에 고친 것**(2026-11-29, 판 S1 — `%TEMP%\bravi-style\058c\measure-S1-F1a.txt`): 굳은 확인은 모두 넘었고 눈 확인 하나가 걸렸다 — **눈썹이 안쪽이 많이 내려간 가파른 V자라 "우직"보다 "성남"으로 읽힌다**(스케치의 눈썹은 15단위에 1.5 내려가는 거의 수평이다. 054 넬라의 첫 장과 같은 결). 전신은 자르지 않으니 그대로 올리고, 파츠 시트에서 넷으로 막는다: ① P-PARTS 첫째 항목에 "첫 머리의 눈썹만 다르다" ② 화풍 둘째 항목에 `lie almost level` · `far flatter than the steep eyebrows of the first referenced image` · `do not form a V` ③ 색은 F1a에서 잰 값(`#907C66` 등)이 아니라 명세의 hex를 다시 적고 `Use exactly these colors` ④ 053b P1a가 버려진 까닭(의뢰의 모자에 깃털을 덧그림 — 조각에 딴 조각의 것이 붙었다)을 막는 항목 하나(`Each part is exactly what its number says and nothing more. …`)와 1번의 `nothing sits on it`, `Do not add`의 끝.
- Subject: `Subject: a big wild boar, the festival boar of a Renaissance-era Italian town, the same animal as in the first referenced image. It is an animal, not a person, and it wears no clothes. Its body is one big upright mass of fur with rounded sides that do not narrow toward the bottom. A broad head with two small eyes, a long flat snout that ends in a wide oval nose disc with two nostrils, two pointed ears that stick up and outward, and two tusks, one at each side of the snout, that point down and outward. On the shoulders a mane of darker fur with a zigzag lower edge. Straight legs with dark hooves. A cream ribbon tied in a simple bow.`
- P-PARTS 첫째 항목(같은 멧돼지 — 눈썹만 다르다): `- The first referenced image is our own drawing of this boar and it is the character reference: draw exactly the same boar, with the same drawing style, the same shapes, the same colors and the same line weight. Only the eyebrows of the first head are different, as described below.`
- 둘째 항목(배치 — 사람의 시트와 달리 조각의 크기와 "무엇이 드는가"도 배치에서 읽는다. 전신에는 머리 뒤의 몸통 · 다리 조각의 꼴이 보이지 않는다): `- The second referenced image is our own layout sketch of the seven parts. Use it to see which parts there are, where each part goes on the sheet, how big each part is and what each part includes. Do not copy its rough drawing: every part is drawn in the finish of the first image.`
- 셋째 항목: `- Seven separate parts, all seen strictly from the front and upright:`
- 파츠 1(머리 셋 — 리본 없이, 귀와 엄니는 머리에 붙는다, 정수리는 민 털, 엄니 끝이 조각의 가장 아래(자 B9), 윤곽은 셋이 같다): `  1. the head three times, side by side, without the ribbon and without any part of the body: the broad head with the two ears, the eyes, the snout with its nose disc and the two tusks, drawn complete. The top of the head between the two ears is a plain smooth rounded crown of fur: nothing sits on it. No neck, no shoulders and no mane are drawn behind or under the head. The two tusks start at the sides of the snout and point down and outward, the same size, mirroring each other, and their tips are the lowest points of the head piece. The three heads are the same size and have exactly the same outline: only the eyebrows and the eyes differ;`
- 파츠 2(리본): `  2. the ribbon alone: one cream bow with two loops, a small knot and two short ends that stretch out to the left and to the right. It is about half as wide as one head. It lies flat and it is tied around nothing;`
- 파츠 3(몸통 — 머리 자리는 민 털, 갈기 띠와 볏, 보는 쪽 오른 앞다리의 윗부분은 안쪽 선): `  3. the body alone, without the head, without the ribbon and without the lower legs: the single wide rounded block of fur. The place where the head sits in the first referenced image is filled with plain fur, as in the layout sketch. Across the top of the block runs the mane, one band of darker fur with a zigzag lower edge, and a short crest of the same darker fur with a few pointed tufts stands up from the middle of the top edge. Two or three short fur strokes on the chest. On the lower right of the block, the top of the front leg on the viewer's right is drawn as one inner line in the shape of an arch, as in the layout sketch. No face, no ears, no tusks and no hooves are on this piece;`
- 파츠 4(드는 앞다리 — 곧은 캡슐): `  4. one front leg alone, the front leg on the viewer's left: one straight upright capsule of fur from the shoulder down to the hoof, with a rounded top and a short dark hoof at the bottom. No bend at the knee;`
- 파츠 5(다리 조각 — 왼쪽이 그림자 색 뒷다리, 위의 가로 띠는 몸통 뒤에 숨는다): `  5. the lower legs alone, as in the layout sketch: one flat horizontal bar in the darker fur tone at the top, with two short straight legs hanging down from it, one at each end. The leg on the viewer's left is a hind leg seen in the shade: the whole leg is filled with the darker shadow tone of the fur. The leg on the viewer's right is a front leg in the normal fur color. Each of the two legs ends in a short dark hoof. This piece is much lower than the body piece.`
- 닫는 항목 셋(닫힌 바깥 선 / 덧그리지 않는다 — 053b P1a의 배운 것 / 넉넉한 사이 — 자 A-1a): `- Each part is drawn complete, including the areas that would be hidden behind other parts, and each part has its own closed outer contour all the way round.` · `- Each part is exactly what its number says and nothing more. Do not draw the ribbon on any head. Do not draw a head or a face on the body. Do not repeat any part. Exactly seven parts are on the sheet.` · `- Wide clear empty space between all parts, as in the layout sketch: the ears and the tusks of one head stay well away from the next head. No part touches or overlaps another. No labels, no numbers, no guide lines, no connecting lines, no dots. Nothing is cropped.`
- 화풍 둘째 항목(머리 셋 — 우직 · 당황 · 어지러움. 입은 셋이 같고 눈썹과 눈만 다르다. 보통 머리의 눈썹을 눕힌다): `- A big simple head, as big as in the layout sketch. Simple, charming animal face: small solid dark eyes without highlights, short thick eyebrows, a small simple mouth. The expression is clear and full of character and comes only from the eyebrows and the eyes. The mouth is the same in all three heads: a short closed line with its corners turned slightly down, just above the nose disc. The first head is stubborn and sturdy, calm and a little grumpy, a festival animal, not fierce, not frightening and not angry: its eyebrows are two short straight bars that lie almost level, each tilted only very slightly, so that its inner end is just a little lower than its outer end. They are far flatter than the steep eyebrows of the first referenced image. They do not form a V and they do not press down onto the eyes. Its eyes are two small solid dots. The second head is startled and caught off guard: eyebrows raised high above the eyes with their inner ends a little higher, and eyes drawn as small dark dots inside round pale eyes in the pale bone color of the tusks. The third head is dizzy and dazed: no eyebrows, and eyes drawn as two small X marks. The three heads are clearly the same boar.`
- 셋째 항목(디테일): `- Keep exactly the amount of detail of the first referenced image: one plain block of fur for the body, one plain band of darker mane with a zigzag edge, two plain pointed ears with a darker inside, a plain snout with one oval nose disc and two nostrils, two plain smooth tusks, one plain bow with two loops, a small knot and two short ends, plain straight legs with plain hooves, and two or three short fur strokes on the chest. Nothing else is added. No bristle texture, no fur strands, no wrinkles.`
- 다섯째 항목: `- Fills: flat solid colors, muted and faded. The hooves, the eyes, the eyebrows and the nostrils are the same very dark brown as the outlines. The boar wears nothing, and the ribbon is its own separate part.`
- 일곱째 항목(Do not add)의 끝 — F1a의 목록에 더한 것: `…, bared teeth or fangs, a tail, extra parts, a whole assembled boar, connecting lines between the parts, numbers, letters, a floor or a shadow under the parts.` 온 줄: `- Do not add: hatching, cross-hatching, engraving or etching lines, brush or ink texture, paper texture on the figure, gradients, soft or blurred shadow edges, highlights or shine, blush or rosy cheeks, sweat drops, tears, freckles, skin texture, fabric patterns, human clothes, a hat, a saddle, a blanket, reins, a harness, a collar, a rope, a spear, any weapon, a rider, blood, wounds, scars, foam, bared teeth or fangs, a tail, extra parts, a whole assembled boar, connecting lines between the parts, numbers, letters, a floor or a shadow under the parts.`
- 색 첫째 줄(명세의 hex — F1a에서 잰 값이 아니다. 볏 · 다리 조각의 띠 · 뒷다리는 그림자 색): `- Main fills and their shadow tones: warm grey-brown 8C7A66 with shadow 6E5F50 for the fur of the body, the heads, the ears and the legs, the same darker tone 6E5F50 for the mane, the crest, the inside of the ears, the bar of the lower legs piece and the whole hind leg, dusty pink-brown B79E8A for the snout, pale bone DCD4B8 for the tusks. Use exactly these colors, also where the first referenced image differs a little.`
- 판정(계획 058c 판 S2 — 재는 것은 `%TEMP%\bravi-style\058c\runS2.ps1 -Src <생성 시트>`: 자르기 `cutgen.ps1` → 그림 데이터 사본 `mkArtP.ps1` → 재기 `measS2.ps1` → 판 `boardS2.ps1`. Godot 없이 돈다): 굳은 확인 A-1a(300화소 이상 덩이 일곱 — 조각은 꼴로 가린다: 가장 큰 덩이 몸통 · 가장 작은 덩이 리본 · 폭 ÷ 높이 < 0.5 앞다리 · > 1.25 다리 · 나머지 셋이 왼쪽부터 머리 · 당황 · 어지러움), B5(불투명 비 ≥ 0.45 · 다리 ≥ 0.30, 여백 ≤ 2px, 상자 중심 불투명), 머리 셋의 상자 크기 차 ≤ 4px(관절 · 배율은 첫 머리의 것 하나), B6(리본 폭 ≥ 44단위 · 둘레의 털 · 갈기와 Y 차 ≥ 0.20 · S ≤ 25%), B7, 빨간 화소 0, B9(`head.tip` = 왼 엄니의 세로줄에서 가장 아래 칠 화소 — 선 포함, 3px 안), 이음매 둘(몸통↔다리: 몸통 칠 아래 · 다리 칠 위의 빈 화소가 가로로 3화소 이상 이어진 것 0, 기울기 0 · 7 · 12 · −9 / 몸통↔앞다리: 어깨 관절 22단위 안의 앞다리 칠이 몸통 칠 밖으로 나온 화소 0, 팔 0 · 32 · 58). 화소는 늘리거나 줄이지 않고(결정 251) 조각마다 `units_per_px`로 스케치의 단위 높이(리본은 폭)에 맞춘다 — 조각마다 배율이 시트의 한 배율 K와 얼마나 다른지(선 굵기의 비) 적는다(`-Scale sheet`면 한 배율). 목 (0, −330) · 리본 자리 (0, −11) · 어깨 (−68, −20)은 판 S0의 값 그대로다. 눈 확인: 머리 셋의 표정이 표의 줄 그대로(**보통 머리의 눈썹이 거의 수평** — 가파른 V자가 아니다), 어느 머리에도 리본이 없다, 다리 조각의 왼쪽이 그림자 색 뒷다리다, 리본이 머리에 붙어 보인다, 앞다리를 든 장에서 다리가 셋으로 읽히지 않는다. 화면의 줄 맞춤(B1)과 예비의 읽힘(B3)은 조각을 애셋에 얹은 뒤 리그 도구가 잰다(판 S4) — 재기의 `screen` 줄은 대기의 어림이다.

## 마테오 의뢰인 C1a (바이블 13.3 "의뢰인" — 결정 1049, 판 S4 뒤에 채운다)

054 · 057의 한 장 길(`assets/art/clients/matteo.png` 450×675). 길드장의 아들 마테오: 스물 안팎의 마른 청년, 축 처진 어깨, 한쪽으로 넘긴 머리, 길드 문장이 달린 짧은 겉옷. 두 손으로 리본 타래를 가슴 앞에 쥔다 — 멧돼지의 리본과 같은 크림 `#E6DCC0` / `#CFC4A6`. 표정은 4절 표의 "난처"(없으면 새 줄 하나). `Subject:`에 사연(몰이 · 멧돼지 · 결투)을 쓰지 않는다(034의 배운 것). 판정은 054의 굳은 확인(`tools/clientmeasure.ps1`)과 닫힌 틈(`tools/cutpocket.ps1`), 열여섯 의뢰인과 나란히 — 특히 에밀리오 · 레안드로.

줄은 057의 의뢰인 줄(`prompts/057-C1a-client-silvio.txt` — 새 사람의 한 장 길)을 그대로 따르고 아래만 바꾼다. 넣는 그림은 그의 허리 위 스케치 하나다(`generated/in/058c-in-client.png` — 견본 `samples/058c-client-matteo.html`의 `in-client`를 `bake026.ps1`로 구운 것, 1024×1536, 바탕 `#D8D8D8` 한 색 · `borderSpreadR 0`, `093227C0…99707B2`. 057 C1a와 같은 종류 — 우리 스케치 하나뿐이고 다른 그림은 넣지 않는다). 지시 블록, `Image:`, 구도의 첫째 항목, 화풍의 머리 줄과 첫째 · 넷째(선) · 여섯째(그림자) 항목, 색 블록의 둘째 줄, `Background:`는 057 C1a와 글자까지 같다. 원문은 `prompts/058c-C1a-client-matteo.txt`.

- **표정의 새 줄 "난처"**(4부 "얼굴과 비례" 표에 없어 여기에 적는다 — 바이블 본문은 고치지 않았다):

  | 표정 | 눈썹 | 눈 | 입 |
  |---|---|---|---|
  | 난처 | 안쪽 끝이 들린 짧은 곧은 막대 둘(지붕 꼴 — 화남 · 언짢음의 V자와 반대) | 점 | 한쪽 끝만 조금 처진 다문 짧은 선 |

  난처는 의뢰인 마테오의 표정이다. 근심(작은 곧은 선)과는 입의 처진 한쪽 끝으로, 억울함 · 하소연(연 입)과는 다문 입으로 가른다. 눈썹은 안쪽 끝이 바깥 끝보다 **높아야** 한다 — 054 넬라의 첫 장과 058c F1a가 V자 눈썹으로 "화남"으로 읽혔으니 프롬프트에 `do not form a V`를 못 박고 판 S5의 굳은 확인(X1: 두 눈썹의 들림 ≥ +2px)으로 잰다. 땀방울은 없다.
- **옷과 색**(메인을 대신해 준비 에이전트가 고름 — 판 W2-I-8): 선 깃의 짧은 겉옷은 **바랜 쪽빛 `#7E86B4` / 그림자 `#666D95`**(색조 231° · S 30% · Y 0.53 / 0.43 — 바이블 8절의 Y ≥ 0.30 · S ≤ 50%). 열여섯의 잰 대표 면에서 비어 있는 색조의 틈(이네스 207°와 코르넬리아 258° 사이)의 가운데이고, 가장 빠듯한 이네스와 24° · Y 0.09라 034 결정 348의 두 길(색조 20° 또는 Y 0.08)을 다 넘는다(057의 배운 것 ② — 생성이 색조를 몇 도 옮겨도 Y가 받친다). 에밀리오(갈색 조끼 32°)와 161°, 레안드로(자줏빛 311°)와 80°. 초록 틈(125°)은 클라라 · 넬라 · 베아트리체가 이미 초록이라, 황토 틈(54°)은 토마소 · 아고스티노 · 클라라와 18°라 버렸다. 머리털 밝은 밤빛 `#8A6440`, 길드 문장은 놋쇠 `#B08D45`의 작은 방패와 가운데 짙은 점 하나(글자 · 문양 없음 — 사연이 길드를 밝히지 않는다), 리본 타래 크림 `#E6DCC0` / `#CFC4A6`. **아마 목깃은 두지 않는다** — `#E2D3B4`가 리본 크림과 채널 차 12라 재는 자의 부류가 섞이고, 밝은 것이 리본 하나여야 소품이 읽힌다.
- Subject: `Subject: Matteo, the son of a guild master in a Renaissance-era Italian town, a thin clean-shaven young man of about twenty with narrow sloping shoulders that hang low, a long neck and light chestnut hair combed over to one side across his forehead, seen in a slight three-quarter view. He wears the plain clothes of a young townsman of this town and time: a short faded dusty blue jacket with long sleeves and a low standing collar, closed down the front. On the chest of the jacket, on the viewer's right, sits the badge of his guild: one small plain brass shield with a single dark dot in its middle. With both hands he holds a skein of cream ribbon in front of his chest: a soft rounded bundle of wound ribbon, with one loose end of the ribbon hanging down from it and ending in a notched swallowtail cut.`
- 구도 둘째(두 손이 타래의 아래 두 모서리를 받쳐 쥔다 — 팔과 몸 사이를 닫지 않게 말한다, 결정 970): `- Front view or a slight three-quarter view, head straight, both hands visible above waist level, both hands in front of his chest holding the skein of ribbon from below, one hand at each lower corner of it (he stands behind a shop counter that is not drawn). His shoulders slope down and his arms rest against his jacket: there is no gap between the arms and the body.`
- 구도 셋째: `- Nothing covers the face. The whole figure from the waist up is inside the image with a margin, including the whole head of hair.`
- 둘째 항목 끝의 표정 문장(난처): `His eyebrows are two short straight bars that slant like a roof: the inner end of each eyebrow, next to the nose, is raised higher than its outer end. The eyebrows do not form a V, they do not slant down toward the nose and they do not press down onto the eyes. His eyes are two small solid dots. His mouth is a short closed line, with one end bent a little downward. His character shows in the expression: worried, embarrassed and at a loss, a shy young man who has been handed a task that is too big for him, not angry, not stern and not comic.`
- 셋째 항목: `- Keep it nearly as simple as the reference image: the same small number of shapes. Improve the craft: clean construction, good proportions, parts that join properly and hands with fingers that really hold the skein. Add only a little detail inside the shapes: the low standing collar and the front closing line of the jacket, the small shield badge with its single dot, two curved lines on the skein that show the wound ribbon, the notch at the loose end of the ribbon, the parting line in the hair, a few short finger lines on the hands. Nothing else is added. No fabric weave texture, no stitches, no patches, no wrinkles.`
- 다섯째 항목(리본은 빨갛지 않다 — 멧돼지 F1a의 색 줄과 같은 못 박기. d2의 무채색 200~222와 흰색을 쓰지 않는다 — T176): `- Fills: flat solid colors, muted and faded. The dot on the badge is the same very dark brown as the outlines. The ribbon is cream. The ribbon is not red, not pink and not any bright color. No part of the figure is light grey or white.`
- 일곱째 항목(Do not add) — 057의 목록 끝에 모자 · 수염 · 흰 목깃 · 무기 · 멧돼지 · 글자를 더한다: `- Do not add: hatching, cross-hatching, engraving or etching lines, brush or ink texture, paper texture on the figure, gradients, soft or blurred shadow edges, highlights or shine, blush or rosy cheeks, sweat drops, tears, freckles, skin texture, fabric patterns, a turban, an exotic sash, a feather, jewels or any foreign costume, a hat, a beard, a moustache, a white shirt collar, a sword, a spear, any weapon, a boar, any animal, letters, numbers or writing on the badge or anywhere else.`
- 색 첫째 줄: `- Main fills and their shadow tones: faded dusty blue 7E86B4 with shadow 666D95 for the jacket, its collar and the sleeves, cream E6DCC0 with shadow CFC4A6 for the ribbon, dull brass B08D45 for the shield badge, light chestnut brown 8A6440 for the hair, skin EBC49F.`
- **없어야 할 말**(바꾸는 줄에서 — 막는 구절 `No …` · `not …` · Do not add 목록 안의 말은 세지 않는다): `festival` · `drive` · `duel` · `hunt` · `sword` · `spear` · `boar` · `animal` · `red` · `bow`(나비매듭 — 타래다) · `sweat` · `blush` · `tears` · `frown` · `scowl`.
- 판정(계획 058c 판 S5 — 재는 것은 `%TEMP%\bravi-style\058c\runS5.ps1 -Src <생성 그림> -Tag C1a`, 재는 자는 저장소의 `tools/clientmeasure.ps1`, 손질은 `tools/cutpocket.ps1` · `tools/fitclient.ps1`): 굳은 확인 — 034 작업 4의 것(H3 · H5 · K1 · K3′ · H8, K2′ · K5는 적기만) + 맞춘 장 450×675 · 네 모서리 알파 0(F) + 얼굴 높이가 클라라 · 비토리오 평균의 ±15%(a), 틀(c), 구멍은 결정 970의 규칙(d), 얼굴 상자 안 리본 0(e), d2의 20화소 이상 덩이 0(D2 — 있으면 1024에서 `cutpocket.ps1`로 지우고 다시 줄인 뒤에 센다), **눈썹이 V자가 아니다**(X1 — 두 눈썹의 들림 = 바깥 끝 y − 안쪽 끝 y ≥ +2px. 에밀리오의 화남은 −21), 머리 위 덩이의 솟음 ≤ 레안드로 가발의 0.6배(M2), **리본이 크림이고 빨갛지 않다**(P — 리본 부류의 가운데 값 Y ≥ 0.70 · S ≤ 25% · R − G ≤ 30), 대표 면이 열여섯과 색조 20° 또는 Y 0.08(R7). 적기만: 입의 폭 · 높이 ÷ 폭(X2), 타래의 돌린 상자와 자리(P1), 놋쇠 화소 수(B), 어깨 ÷ 얼굴 폭과 처짐(SH — 가슴 띠 위쪽 줄의 폭 ÷ 아래쪽 줄의 폭), 지운 주머니 수. 잰 색은 손으로 고른 상자가 아니라 명세의 색을 칠 · 그림자로 가른 부류의 가운데 값으로 뽑는다. 눈 확인: 리본 타래 · 길드 문장 · 난처한 얼굴(화나 보이지 않는다), 에밀리오 · 레안드로와 섞이지 않는다, 글자 · 무기 · 짐승 · 모자가 없다.
- 판 C0(스케치, 생성 0장 — `%TEMP%\bravi-style\058c\mC0.ps1` → `measure-C0.txt` · `c0-checks.csv` · `board-C0.png`): 굳은 줄 모두 PASS — 얼굴 높이 0.947, 틀 · 구멍 · d2 0, 얼굴 상자 안 리본 0, 눈썹 들림 +10.4 / +9.3px, 솟음 0.339(≤ 0.486), 리본 `#E6DCC0` Y 0.863 · S 16.5%, 놋쇠 452px, 대표 면 이네스 24° · Y 0.091, 열쇠 굽기와 부류 어긋남 0. 적은 값: 어깨 1.094 Fw(에밀리오 1.409 · 레안드로 0.97) · 처짐 0.414, 입 0.32 Fw · 0.366.

# 계획 033b의 블록 (그린 질감: 종이·테두리·버튼. 결정 488~493)

영어, ASCII만, 큰따옴표 없이(결정 187). 있는 블록은 고치지 않고 아래만 더한다(결정 195: 명세가 먼저, 프롬프트가 옮겨 적는다). 지시 블록은 "길 가·무대"의 한 장 블록 그대로다(`{WORKDIR}\in-1.png` 하나). 넣는 그림은 셋 모두 우리 그림이다(결정 493): 종이는 `basis/counter-room.png`의 벽 한 조각(`generated/in/033b-in-paper.png`, 170×660), 테두리와 버튼은 메인이 System.Drawing으로 그린 안내도(`033b-in-frame.png`·`033b-in-button.png`, 1536×1024. 033의 꼴을 ×4로. 그리는 감싸개는 작업 폴더의 `guides.ps1`). 모든 구도 블록에 "글자·문양·도장·그림자·입체 테두리를 더하지 않는다, 바깥 가장자리는 곧다"를 넣었다. 화풍 `S-UI`와 색 `C-UI`는 셋이 같다(프롬프트의 차례: 지시 → `P-UI-*` → `S-UI` → `C-UI`).

안내도의 값(화소로 잰 것, 결정 493과 같다):

| 안내도 | 값 |
|---|---|
| 테두리 | 흰 바탕. 사각형은 사방 64 안쪽(1408×896), 바깥 선 12(`#3B2A1E`, 사각형 안쪽으로), 안쪽 선 4(`#6B5440`, 가장자리에서 20 안쪽), 안쪽 선의 네 모서리에 마름모 반지름 16(칠 `#D2B98C`, 테두리 4 `#3B2A1E`). 가운데는 흰색 |
| 버튼 | `#4F7A9A` 바탕. 띠 폭 1200 · 높이 224(가운데), 양 끝 제비꼬리 홈 48, 바깥 선 10(`#3B2A1E`, 꼭짓점을 따라 가운데로 그은 둥근 이음), 위아래 20 안쪽에 선 4(`#3B2A1E` 알파 0.7, 홈 + 24 안쪽에서 멈춘다), 칠 `#E9D8B4` |
| 종이 | 방 그림 벽의 들보 사이 한 조각(x 892, y 20, 170×660). 기둥·선반·카운터가 들지 않는다 |

## 지시 블록 (033b)

```
Task: call your image generation tool exactly once to create exactly one image. You may use the code tool only to make that one call. Pass the attached guide image to the image generation tool as a referenced image by its path: {WORKDIR}\in-1.png. Give the image generation tool the text from the line that starts with Image: to the end of this message, word for word, as its prompt. Do not run shell commands. Do not read, create, change or delete any file. Do not use a browser, web search, computer use, apps or any other tool. Do not retry. When the image is done, reply with one line: done.
```

## P-UI-PAPER (종이 PP1a의 `Image:`·`Subject:`·`Composition:`. 넣는 그림은 `033b-in-paper`)

```
Image: Landscape, 1920x1080 pixels. One blank sheet of aged parchment paper for a 2D game interface, seen straight from the front and filling the whole image.

Subject: a single plain sheet of old parchment paper with fine visible fibers, uneven pale water stains and small faded spots, spread evenly over the whole sheet. No object of any kind on it.

Composition:
- The attached image is our own drawing: a small piece of the same paper, only newer and cleaner. Use it for the color and the plain paper look only. Draw the same paper again, older and with more grain.
- The paper fills the whole image to all four edges. The image is cut straight through the sheet: no torn edge, no curled corner, no border, no frame, no fold line, no vignette. The edges are not darker than the middle: the paper looks the same everywhere, so any part of it can be cut out and used.
- The stains are soft, wide and pale. The spots are small and few. No stain or spot is darker than a slightly darker parchment: no dark patch anywhere, because dark text will sit on it.
- No letters, no text, no drawing, no pattern, no seal, no stamp, no shadow and no 3D or beveled border are added. The outer edge is straight: no torn edge. No hole, no tear, no stitching, no tape, no wood, no table.
```

## P-UI-FRAME (테두리 FR1a의 `Image:`·`Subject:`·`Composition:`. 넣는 그림은 `033b-in-frame`)

```
Image: Landscape, 1536x1024 pixels. A hand drawn ink border for a text panel in a 2D game interface, drawn on a plain flat white background.

Subject: only the ink lines of a rectangular panel border: one bold outer line, one thin inner line parallel to it and close inside it, and one small diamond on each of the four corners of the inner line. Nothing else. The middle of the rectangle is plain white and empty.

Composition:
- Follow the attached guide for the composition, the proportions and the places of the lines: the same rectangle, the same bold outer line, the same thin inner line close inside it, the same four small diamonds. The guide is made of flat shapes: draw its lines again by hand, with the feel of ink drawn with a pen.
- Ink only, on a plain flat white background: no paper, no parchment, no fill, no texture, no color wash anywhere, neither inside the rectangle nor outside it. The whole background and the whole inside of the border stay plain white.
- The border is one closed rectangle with straight, level sides and the same distance to the image edges as in the guide. The lines keep the weights of the guide: the outer line is not thinner and not thicker. No second frame, no extra ornament, no flourish, no leaf, no line outside the outer line.
- No letters, no text, no pattern, no seal, no stamp, no shadow and no 3D or beveled border are added. The outer edge is straight: no torn edge, no gap in the lines.
```

## P-UI-BUTTON (버튼 BT1a의 `Image:`·`Subject:`·`Composition:`. 넣는 그림은 `033b-in-button`)

```
Image: Landscape, 1536x1024 pixels. One hand drawn parchment button for a 2D game interface, on a plain flat blue background.

Subject: one wide horizontal band of parchment paper whose two short ends are cut into swallowtails: each end has a V shaped notch pointing inward to the middle of the band. A bold ink outline runs around the whole band, and one thin ink line runs along the inside of the top edge and one along the inside of the bottom edge. No text on it.

Composition:
- Follow the attached guide for the composition, the proportions and the places: the same band in the middle of the image, 1200 pixels wide and 224 pixels high in the 1536 by 1024 image, the same swallowtail notches at both ends, the same bold outline, the same two thin lines inside near the top and bottom edges, which stop short of the notches. The guide is made of flat shapes: draw it again by hand, with the feel of ink drawn with a pen.
- The band is filled with parchment: fine paper fibers, a few pale stains and faded spots, all calm and light. Keep the fill light with no dark patch, because dark text will sit on it.
- The background is one flat blue, exactly hex 4F7A9A, everywhere around the band, with no texture, no shadow, no gradient, no glow. Nothing else is in the image.
- The band is perfectly straight and level, with straight top and bottom edges. No letters, no text, no pattern, no seal, no stamp, no shadow and no 3D or beveled border are added. The outer edge is straight: no torn edge, no curl, no fold, no second band, no ribbon tail, no knot.
```

## S-UI (종이·테두리·버튼의 화풍)

```
Style (the attached image is our own drawing and the reference for the shapes and the colors. Draw a new, original illustration of this interface piece in the same simple look, only hand made, with the feel of ink on old parchment):
- A finished flat illustration for a game interface, hand made with ink on old parchment paper. The paper has fine fibers, uneven pale water stains and small faded spots. Ink lines are drawn by hand and wobble only slightly, as with a pen held by a steady hand. Keep it as simple as the attached image: the same few shapes and the same few lines. Add only the feel of hand made ink and old paper.
- Ink lines: very dark warm brown, hex 3B2A1E, and the thin lines 6B5440. Every bold outer line keeps one even line weight along its whole length and every thin line keeps one thin line weight. Lines are smooth with round ends.
- Fills are flat, faded and muted. The paper grain, the fibers and the pale stains belong only to the parchment itself. Where the piece is only ink lines on a plain white or plain blue background, that background stays one flat color, with no texture.
- Do not add: letters, text, symbols, patterns, seals, stamps, drop shadows, bevels, embossed or 3D borders, glow, gradients on the ink, torn or rough outer edges, hatching, cross-hatching, an engraving or etching look.
No text, no signature.
```

## C-UI (종이·테두리·버튼의 색)

```
Colors: Only these: the parchment E9D8B4, a slightly darker parchment D2B98C, the thin lines and the faint stains 6B5440, the outlines 3B2A1E, and the one flat background color that the Composition asks for. Avoid bright saturated yellow, orange, red or green, and pure black.
```
