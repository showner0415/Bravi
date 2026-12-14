# 계획 111b: 2막 의뢰인 그림 둘 — 모데스토 · 콘체타

- 버전: v1 (2026-12-15)
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리(2막 로드맵 `docs/plans/097-act2-roadmap.md`)의 곁 계획(378행 111b 줄 — 로드맵의 "알도 · 테레사"는 099의 2780으로 모데스토 · 콘체타가 된 이름, "곁 세션의 몫" 366~416행). 단계를 넘지 않는다. 그림 곁 세션이 맡고, 이 계획의 결정은 모두 **메인이 대신 고름 · 임시**다. 사용자에게 막는 물음은 없다(판 111b는 기본값으로 지나간다).
- 번호: 결정 **8118~8132**(109b가 8117까지 — 작업 0 ②가 8118 이후 Grep 0을 다시 본다). **새 테스트 ID 없음**(T803은 비어 있으나 쓰지 않는다 — 106b와 같은 꼴) — T77 · T167 ③ · T866의 표와 의뢰인 찍기 수만 고친다.
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `art-111b`(머리 `4863edc` — `art-109b` `a73c4a5`에 뼈대 `story-111` `96831b0`을 받은 트리). 모든 경로는 이 나무 기준. 차례표 이름 `arttools`. 작업 폴더 `%TEMP%\bravi-111b\`.
- 전제: **합친 트리(`4863edc`)의 첫 `check.ps1`이 OK**(메인이 이 계획 앞에 돌린다 — 바탕 재기를 겸함). OK가 아니면 이 계획을 시작하지 않는다.
- 시작 수: 의뢰인 그림 서른다섯(`assets/art/clients/*.png` — 106b의 둘 · 101b의 `adele_notary` 포함), `NO_PORTRAIT` 여섯, 깜빡임 장 스물둘(`BLINK_BOXES` 22줄), 의뢰인 찍기 29. `scripts/` 0줄.

## 근거

- **그림 꾸러미** `docs/style/act2-faces.md` 191~212행 `## modesto`, 214~235행 `## concetta`(쓴 사람: 099 결정 2786 · 2787, 쓰는 파일: 111 결정 2920). 모데스토 — 30대 · 마름 · 키 자리 없음(굽은 어깨 — 곁 계획이 정함) · 짧은 머리 · 잉크 묻은 앞치마와 걷은 소매 · 한 색 "바랜 붉은 잉크" · 소품 가죽 잉크 공과 낱장 · 견줄 상대 니노 · 산드로 · 피할 이웃 니노(118b 니노의 바뀜 그림과 겹치지 않게). 콘체타 — 40대 · 통통 · 키 작은 쪽 · 머릿수건 · 큰 앞치마 · 한 색 "레몬 노랑" · 소품 장바구니 · 견줄 상대 넬라 · 클라라 · 피할 이웃 클라라. 노트(겉의 바람 · 속의 필요 · 장점이 곧 약점)는 꾸러미의 줄을 읽기만 한다 — 모데스토는 "빠름"(먼저 찍는 손), 콘체타는 "손님 끄는 솜씨"(너스레).
- **선례**: 계획 `docs/plans/106b-prudenza-pasqua-portraits.md` v1과 보고서 — 꼴 · 판 · 자 · 몫 · 커밋 단위를 그대로 따른다. 106b 실행에서 배운 것(결정 8059a · 8062a · 8064a · 8065a · 8069a, BACKLOG 106b-1~8)을 미리 넣는다:
  - ① 계획이 준 프롬프트 구절이 계획 자신의 "없어야 할 말"에 걸렸다(`bottle green` · `cream`, 8064a) → 이 계획의 시안 구절은 쓰기 전에 그 목록으로 걸러 두었다(8124). 접두로 세므로 `scar`가 `scarf`를 잡는다 — 콘체타는 `headscarf` 한 낱말로만 쓴다.
  - ② 두 사람 모두 대표 면의 잰 색이 띠를 벗어나 **칠 옮김(0장)으로 닫았다** → 이번에도 기본 길로 둔다(8130 ②).
  - ③ `no-prop-face`가 머릿수건을 얼굴 상자 안 소품으로 셌다(106b-2) → 이번 사본 자는 얼굴 상자를 **눈썹 윗줄 아래**로 잰다(8125). `keys-waist`처럼 "손에 쥔 것 / 허리에 건 것"을 가르지 못한 줄(106b-3)은 이번 표지에 두지 않는다.
  - ④ 파스콰의 머릿수건이 모자로 읽혔다 — 머리털이 안 보이고 매듭이 둥글어서(106b-1) → 콘체타는 **관자놀이의 머리털과 앞 매듭의 솟은 끝 둘**을 표지로 둔다.
  - ⑤ 파스콰의 열쇠 아래 끝이 카운터 윗선(화면 y 540)에 묻혔다(106b-4, 판 S5) → 이번 소품(낱장 · 잉크 공 · 장바구니)은 450×675 손질본에서 **덩이 가운데 y ≤ 590, 덩이의 70% 이상이 y 630 위**(화면 y 540 = (540 − 120) ÷ (300 ÷ 450) = 손질본 y 630)를 굳은 확인으로 잰다.
  - ⑥ 표지의 부류는 "채널 차 ≤ 24"가 아니라 **가장 가까운 부류가 이긴다**(106b-6 — 이번도 이 꼴).
  - ⑦ Codex 설정 파일의 기본 모델이 바뀌어 있었다(106b-7) → 호출마다 `-m gpt-6.2-sol` · `model_reasoning_effort=high` · `read-only`를 명시하고 작업 0에서 설정 파일 해시를 적는다.
  - ⑧ `docs/style/tools/README.md`에 blink 절이 없다(106b-8) → 이번에도 고치지 않는다(덮개 설명은 MANIFEST의 blink 줄에).
  - ⑨ 볼 호(파스콰)가 약한 윙크로 읽혔다 → 콘체타의 눈가 주름은 **양쪽 대칭**을 눈 확인에 둔다.
- **곁 세션의 몫**(097 2768 · 226~236행): 새 의뢰인 여덟에 어림 8장 · 몫 16, 넷이 나눔(106b · 111b · 116b · 119b). 106b는 **2 / 상한 4**를 썼다(8059a — 남은 2는 판 106b ④가 부르면 덧계획 106b2의 몫이라 당겨 쓰지 않는다). 그래서 이 계획은 **기준 2 · 상한 4**, 이 계획 뒤 116b · 119b에 4 · 4가 남는다. 3절(399 · 400행): 넘겨받은 의뢰 파일은 그림 줄 셋뿐, 테스트는 그림 표만. 5절(410~416행): 뼈대가 `art-111b`를 합친다.
- **규칙 문서**: `docs/rules/art-and-folders.md` 32행(같은 사람의 새 그림은 파츠 합성이 먼저 — 두 사람 모두 그림이 처음이라 해당 없음), 바이블 4절 "의뢰인" 문단(185행 — 성격은 표정 · 옷 하나 · 소품 하나, 칼 · 피 · 상처 · 붕대 없음, 허리 위, G8 얼굴 가림 없음), 표정 표 117~159행(43줄 — 109b의 지켜봄 · 106b의 신중 · 푸근함 포함) + 명세의 난처 = **44줄**.
- **데이터에서 읽은 사실**(여섯 모두 `client_portrait` 없음 · 이름은 사람마다 하나라 `RENAMED` 줄이 필요 없다):

| 파일(`data/commissions/chains/`) | `client_name` | 1행 `load_steps` | 마지막 ext_resource(행 · id) | 상대 | `stage =` 행 |
|---|---|---|---|---|---|
| `leaflet_1.tres` | 인쇄공 모데스토 | 7 | 7행 `5_stage` | 13 마르치아 | 23 |
| `leaflet_3.tres` | 인쇄공 모데스토 | 7 | 7행 `5_stage` | 05 아고스티노 | 23 |
| `leaflet_4.tres` | 인쇄공 모데스토 | 7 | 7행 `5_stage` | 16 디아만테 | 24 |
| `marketday_1.tres` | 광장 노점상 콘체타 | 7 | 7행 `5_stage` | 01 바르톨로 | 23 |
| `marketday_3.tres` | 광장 노점상 콘체타 | 7 | 7행 `5_stage` | 04 세라피나 | 23 |
| `marketday_4.tres` | 광장 노점상 콘체타 | 9 | 8행 `6_stage` | 08 코르넬리아 | 27 |

  `leaflet_2`(산드로 `sandro.png`) · `marketday_2`(실비오 `silvio.png`)는 이미 그림이 있다 — 건드리지 않는다. 데이터 · 일정에서 이 둘이 처음 서는 날은 `marketday` 140일차 · `leaflet` 145일차(`tests/chain_tests.gd` 13행 `CHAIN_DAYS`).
- **테스트에서 읽은 사실**: `tests/counter_art_tests.gd` 9~60행 `PORTRAITS`(59행 `"leaflet_2.tres": "sandro.png", "marketday_2.tres": "silvio.png",`이 끝 줄 — 탭 둘로 들여 씀, 60행 `}`), 61 · 63행 주석, 65행 `RENAMED`(아델레 · 프루덴차), 66행 `NO_PORTRAIT`(여섯), 67행 주석 · 68행 `NEW_THREE`(끝 `"adele_notary.png"`), 159행 T77의 수 검사(`PORTRAITS + NO_PORTRAIT` = 의뢰 수 — 여섯을 옮기면 합은 그대로), 244~258행 T167 ①(이름 → 그림 한 값), 267~293행 T167 ③(위 두 모서리 알파 0 · 위 4줄 · 위쪽 450행 좌우 4열 불투명 0). `tests/stage6_tests.gd` 376~383행 T198 ⑨는 고침 0(`NO_PORTRAIT`가 비면 여섯이 그림으로 센다). `tests/client_shots.gd` 3행 머리 주석("스물아홉", "101b가 … 하나를 더했다") · 10~39행(39행 `counter-adele-notary`가 끝). `tests/run_client_shots.ps1` 6 · 7 · 8행 주석(29 · twenty-nine) · 27행 `$count = 29`. `tests/ambient_motion_tests.gd` 19행 `BLINK_DIR` · 21~44행 `BLINK_BOXES`(이름순 22줄 — 27행 `clara.png` · 35행 `matteo.png`), 582~610행: 폴더의 감은 눈 장마다 표 줄이 있어야 하고 모든 의뢰인이 장을 가짐은 단언하지 않는다(결정 7445). `tests/ui_shots.gd`에 `leaflet` · `marketday` 0(Grep) — UI 장은 이 의뢰를 세우지 않는다. golden에 그림 칸 0(Grep `portrait|\.png` 0). `tests/impact.psd1` 41행 `clients`(그림 → UI `counter-`) · 63행 `hand-act2-link-window`(이 의뢰 파일 → `week2_frame_tests` · `long_frame_tests` · `chain_tests`). 시험 의뢰(T510)와 다른 테스트에 이 두 이름 0(Grep).
- **잰 색 표**: `%TEMP%\bravi-106b\table32.txt`(서른둘 의뢰인 + 마르치아 넷 면 — 106b 작업 0 ⑤)와 106b가 넣은 두 그림의 잰 값(8062a — 프루덴차 `6B4552`, 파스콰 드레스 `3D5947` · 리넨 `B2C6AA`). **`adele_notary.png`(101b)는 아직 표에 없다** — 작업 0 ⑤가 잰다. 아래 여유는 이 표의 잰 hex에서 셈한 값이고 작업 0 ⑤가 도구로 다시 잰다(085b 2449a — 계획의 수를 믿지 않는다).

## 목표와 범위

**확인할 결과**:

1. 140일차부터 ㉢ · ㉣(140~171일차)에 색 도형으로 서던 여섯 의뢰가 제 사람의 그림으로 선다. `NO_PORTRAIT`가 빈다(그림 빠짐 0, 그림 서른일곱).
2. 모데스토가 막 찍은 낱장을 들여다보는 마르고 어깨 굽은 인쇄공으로 읽히고, 니노 · 산드로 · 페루초 · 마테오 · 타데오와 한눈에 갈린다.
3. 콘체타가 장바구니를 끼고 손님을 부르는 통통한 노점상 아주머니로 읽히고, 같은 꼴(머릿수건 + 앞치마)의 파스콰 · 넬라와, 피할 이웃 클라라와 한눈에 갈린다.
4. 두 사람의 감은 눈 장(0장 — 덮개)이 붙어 카운터 · 정산에서 깜빡인다(걸리면 그 사람만 뺀다 — 8128).
5. 판정 · 채점 · 일정 · 사연 글 · `scripts/` 0줄. check.ps1 OK, 마지막 트리의 `-Full` OK, 의뢰인 찍기 29 → 31.

**범위 밖**: 사연 · 한마디 · 의뢰의 다른 칸, `docs/story/`(노트 · 자리 표 — 읽기만), `docs/style/act2-faces.md`의 두 "쓰는 파일" 줄 · `CLAUDE.md` · 로드맵 097의 끝 표시(뼈대가 합칠 때 — "합치는 쪽에 알릴 것"), 니노의 바뀜 그림(118b의 몫).

## 의뢰 → 그림 표(결정 8118)

| 의뢰 파일 | 그림 파일 |
|---|---|
| `chains/leaflet_1.tres` · `leaflet_3.tres` · `leaflet_4.tres` | `modesto.png` |
| `chains/marketday_1.tres` · `marketday_3.tres` · `marketday_4.tres` | `concetta.png` |

## 인물의 꼴 — 스케치가 정하는 시안(결정 8120 · 8121)

사람마다 **한 장**이다(후보 a · b 없음 — 8119). 판 S0에서 메인이 서른다섯 의뢰인 · 짝 상대와 나란히 놓고 고친다.

| 사람 | 실루엣 · 몸 · 옷 | 소품 · 몸짓 | 표정(새 줄 시안 — 8123) | 가까운 짝과 가르는 것 |
|---|---|---|---|---|
| **모데스토**(인쇄공, 먼저 찍는 손) | 서른다섯 안팎의 **마른** 남자, **둥글게 굽은 어깨**와 조금 앞으로 나온 목 · 머리(오래 판 위에 몸을 숙인 사람). 갸름한 얼굴 · 수염 없음. **짧은 잿빛 밤색 머리**(귀 위로 짧게 친, 조금 흐트러짐 — 머리에 쓴 것 없음). 소매 긴 무늬 없는 **연한 청회색 리넨 셔츠**를 **팔꿈치 위까지 걷어** 두 팔뚝이 맨살. 그 위에 가슴받이가 달린 긴 **두꺼운 범포 앞치마**가 오래 써서 **바랜 꼭두서니 장밋빛**("바랜 붉은 잉크" — 대표 면), 허리에서 묶음. 앞치마의 가슴받이와 아랫단에 **작은 짙은 잿빛 잉크 자국** 두셋(각 점유 1% 아래 — 붉은 자국 없음), 손가락 끝도 짙은 잿빛으로 묻음 | 보는 쪽 왼손이 **낱장 한 장**(밝은 종이, 한 모서리가 조금 말림)을 가슴 높이에 들어 앞면을 제 쪽으로 돌렸다 — **보는 쪽에는 무늬 없는 뒷면만** 보인다(글자를 그리지 않는 길). 보는 쪽 오른손이 허리 높이에서 **잉크 공**을 가죽 면이 아래로 가게 쥔다(둥글고 바닥이 평평한 짙은 가죽 덩이 · 위에 짧게 깎은 나무 손잡이 — 큰 도장처럼 보이게, 방망이 · 망치 · 횃불로 읽히지 않게). 낱장은 턱 아래 · 얼굴 상자 밖, 잉크 공은 허리 · 카운터 윗선 위 | **살핌** — 눈에서 높이 든 수평의 곧은 막대 둘(안쪽 · 바깥 끝 높이 같음) / 눈 자리의 아래쪽에 붙은 둥근 점 둘(손의 낱장을 내려다봄) / 보는 쪽 오른쪽으로 몰린 다문 짧은 곧은 선 | **니노**(피할 이웃 — 이끼빛 저고리 · 반망토 · 장갑 · 깃펜) 대 맨 팔뚝 · 장밋빛 앞치마 · 잉크 공, 깃펜 · 잉크병 · 장갑 · 망토 없음. **산드로**(같은 판 `leaflet_2`의 도제 우두머리 — 녹색 작업 웃옷 · 넓은 가죽 띠 · 곱자 · 짧게 친 짙은 머리) 대 밝은 머리 · 앞치마 · 마름. **페루초**(마른 학생 · 내리깐 눈 — 눈이 같다) · **마테오**(마른 청년 · 처진 어깨) · **타데오**(걷은 소매 — 짙은 청회 겉옷 · 가방) · **공증인 견습 아델레**(서류 꾸러미 · 잉크병)와 옷 · 소품 · 대표 면으로. 같은 판의 상대 마르치아 · 아고스티노 · 디아만테와는 눈 확인 |
| **콘체타**(광장 노점상, 손님 끄는 솜씨) | 마흔다섯 안팎의 **통통하고 작은** 여자, 둥근 어깨 · 둥글고 볼이 도톰한 얼굴. **짙은 자두빛 머릿수건**이 정수리와 뒷머리를 덮고 **이마 위 앞쪽 높은 곳에서 묶여 짧은 끝 둘이 위로 솟는다**(앞으로 늘어진 끝 없음). 수건 가장자리 아래로 **관자놀이 · 이마에 짙은 밤색 머리털이 조금** 보이고(모자로 읽히지 않게 — 106b-1), 수건은 눈썹 위에서 끝나 귀와 얼굴 전체가 보인다. 소매 긴 무늬 없는 **짙은 자두빛 드레스**(수건과 한 칠, 손목에서 소매를 조금 밀어 올림), 그 위에 가슴부터 허리 아래까지 덮는 넓은 가슴받이 **큰 앞치마**가 **연한 레몬빛**(대표 면, 주머니 · 얼룩 · 무늬 없음) | 보는 쪽 오른팔 굽이에 **둥글고 얕은 엮은 장바구니**를 걸어 허리 높이에 끼고, 그 안에 **작은 레몬 몇 알과 짙은 잎 두세 장**(레몬은 앞치마보다 진한 노랑 — 신호 구역 밖, 붉은 과일 없음). 보는 쪽 왼손을 **어깨 옆으로 들어 손바닥을 위로 펴고** 손님을 부른다(얼굴 상자 밖 · 틀 안 — 주먹 · 막는 손으로 읽히지 않게) | **너스레** — 조금 든 굵고 짧은 둥근 호 둘(안쪽 · 바깥 끝 높이 같음) / 둥근 점 둘과 각 점 바깥 끝의 짧은 위로 굽은 웃음 주름 선 하나씩(양쪽 대칭) / 말을 거는 중에 연 넓은 반달(위가 곧고 아래가 둥글다, 두 눈 사이 폭, 안은 선 색, 이는 보이지 않는다) | **파스콰**(가장 가까운 꼴 — 쑥빛 수건 · 앞치마 한 칠 · 병녹 드레스 · 구리 촛대 · 정수리 둥근 매듭) 대 짙은 머리 · 밝은 앞치마의 거꾸로 된 짜임, 앞 매듭의 솟은 끝, 보이는 머리털, 장바구니와 든 손. **넬라**(세탁부 — 장밋빛 머릿수건 · 크림 앞치마 · 풀빛 몸판 · 방망이) 대 자두빛 · 레몬 · 바구니. **클라라**(피할 이웃 — 올리브 옷 · 녹슨 모자 · 크림 리본) 대 모자 없음 · 레몬. 같은 장터의 **실비오**(`marketday_2` 향신료 상인)와 소품으로. 조반나(넉넉한 몸 · 올리브) · 루치아(라일락) · 오타비아와 머리 · 대표 면으로. 같은 판의 상대 바르톨로 · 세라피나 · 코르넬리아와는 눈 확인 |

- 얼굴이 가려지지 않는다(G8): 수건 끝 · 매듭은 눈썹 위, 낱장 · 잉크 공 · 장바구니 · 든 손은 얼굴 상자 밖.
- 둘 다: 칼 · 칼집 · 피 · 상처 · 붕대 · 글자 · 십자 · 문장 · 배지 · 보석 · 장갑 · 모자를 그리지 않는다. **붉은 자국 · 붉은 과일을 두지 않는다**(피로 읽힘 — 모데스토의 "붉은 잉크"는 바랜 장밋빛 앞치마의 칠로만, 자국은 짙은 잿빛).
- 모데스토에게 깃펜 · 잉크병 · 책 · 두루마리 · 서류 꾸러미(니노 · 아델레의 표지) · 망토 · 장갑 · 수염 · 망치 · 인쇄기(배경)를 두지 않는다. 낱장 앞면 · 글자 · 숫자 · 그림을 보이지 않는다.
- 콘체타에게 쑥빛 · 초록 천(파스콰 · 넬라) · 크림 · 흰 앞치마(넬라 · 굴리엘모) · 모자 · 리본(클라라) · 동전 · 돈주머니 · 저울 · 자루(실비오 · 비토리오) · 칼 · 붉은 과일을 두지 않는다.
- 키 자리(꾸러미의 "작은 쪽" · 모데스토의 "굽은 어깨")는 상대의 키 순위라 허리 위 의뢰인 그림에는 재지 않는다(106b와 같음). 콘체타의 작은 키는 넓고 둥근 몸과 머리 위 여백으로, 모데스토의 굽음은 어깨 선과 앞으로 나온 목으로 보이고 S0이 INFO로 적는다.

## 설계 결정

모두 **메인이 대신 고름 · 임시**다. 실행 중에 정한 값(잰 색 · 표정 줄 · 문턱 · 쓴 장)은 그 결정의 덧줄(`8122a` 꼴)로 DECISIONS에 적는다.

8118. **범위 — 둘, 의뢰 여섯**: 위 표. 같은 사람의 의뢰는 같은 그림(T167 ①), 이름이 사람마다 하나라 `RENAMED`는 고치지 않는다. 되돌리기: 쉽다 — 한 사람을 빼면 그 그림 · `.import` · 원본 · 감은 눈 장 · 덮개 · MANIFEST 줄, 그 의뢰의 세 줄씩, `PORTRAITS` 줄을 `NO_PORTRAIT`로, `NEW_THREE` · `BLINK_BOXES` · 찍기 한 줄.

8119. **몫과 차례**: 그림 **2장**(사람마다 하나) + 다시 그리기 **2** = **상한 4**(097 2768의 몫 16 가운데 — 근거 "곁 세션의 몫").
- 후보 a · b를 두지 않는다 — 장 1이고 사용자 고름 판이 막지 않는다(8126). 꼴은 판 S0에서 메인이 닫는다.
- 다시 그리기 둘은 사람과 상관없이 쓴다(한 사람에 둘까지). 쓰는 때: 판 S1에서 굳은 확인에 걸렸고, 눈 에이전트가 "자의 한계"가 아니라고 하고, 칠 옮김(8130 ②)으로 풀리지 않을 때. 콘체타가 파스콰 · 넬라로 읽히거나(같은 꼴의 수건 · 앞치마), 모데스토의 자국 · 소품이 피 · 무기로 읽히면 자의 한계로 넘기지 않는다.
- 생성 차례는 게임에서 먼저 서는 사람부터: 콘체타(`marketday` 140일차) → 모데스토(`leaflet` 145일차).
- 돌리기 전에 메인이 사용자에게 알린다(묻지 않음): "이번 2장(사람마다 1), 상한 4(다시 그리기 2), 의뢰인 몫 16 가운데 106b가 4를 잡아 둠 · 이 계획 뒤 8이 남음, 모델 `gpt-6.2-sol` · 추론 `high`"와 판 S0의 스케치 줄 한 장(`start`로 띄우기만). 호출마다 이번 · 쓴 장 · 남은 몫을 `%TEMP%\bravi-111b\gen-log.md`에 먼저 적고 한 줄로 알린다. `docs/style/GENERATION.md`로는 생성이 다 끝난 뒤(C2)에 옮긴다.
- 막힌 호출은 장으로 세지 않는다. 같은 프롬프트로 한 번 더, 또 막히면 그 사람을 멈추고 8130 ④.

8120. **모데스토 — 새 얼굴(한 장 길)**: 위 "인물의 꼴" 표. 본보기 `prompts/083b-sandro.txt`의 차례 · 블록 그대로(남자 의뢰인 — 087b와 같은 본보기, 넣는 그림은 스케치 `docs/style/generated/in/111b-in-client-modesto.png` 하나), 바꾸는 줄은 087b와 같은 목록. `He` / `His`.
- 대표 면은 **앞치마**다 — "잉크 묻은 앞치마"와 "바랜 붉은 잉크"를 한 면에 묶는다. 앞치마가 가슴 · 배를 덮어 가장 넓고, 셔츠는 어깨 · 위팔 · 깃에서만 보인다.
- 낱장은 **뒷면만** 보인다 — 앞면을 보이면 생성이 글자를 그린다(바이블 4절 글자 금지). "인쇄공"은 잉크 공 · 앞치마 · 걷은 소매 · 낱장을 내려다보는 눈이 진다.
- 버린 길: 셔츠를 장밋빛 · 앞치마를 밝게(앞치마가 흰 · 크림으로 가면 굴리엘모 · 넬라 · 마르치아의 앞치마와 겹치고 "잉크 묻은" 대표 면이 사라짐), 짙은 잉크빛 앞치마(점유 10% 넘는 면은 Y ≥ 0.30), 붉은 잉크 자국(피로 읽힘), 종이 모자(모자 금지 · 꾸러미는 "짧은 머리"), 펼친 낱장 둘 · 앞면(글자), 인쇄기 · 활자판(배경 블록은 바꾸지 않는다), 잉크 공 둘(두 손이 다 막혀 낱장을 못 듦), 잉크 공을 위로 치켜듦(방망이 · 횃불로 읽힘).
- S0의 고침(0장, 고치면 덧줄 8120a): 낱장이 셔츠 소매 위에 겹쳐 밝은 것끼리 묻히면 낱장을 가슴받이 앞(장밋빛 위)으로 옮긴다. 잉크 공이 망치 · 방망이로 읽히면 가죽 덩이를 손잡이 길이보다 넓게 · 더 낮게 쥔다. 굽은 어깨가 안 읽히면 목을 더 앞으로, 어깨 선의 바깥 끝을 낮춘다.

8121. **콘체타 — 새 얼굴(한 장 길), 파스콰 · 넬라와 가른다**: 위 표. 본보기 `prompts/085b-giovanna.txt` 그대로(106b와 같은 본보기, 넣는 그림은 `111b-in-client-concetta.png` 하나), 바꾸는 줄은 8120과 같은 목록(구도 둘째는 바구니를 건 팔과 든 손, 셋째는 바구니 · 든 손이 틀 안 · 얼굴 상자 밖). `She` / `Her`.
- **짜임을 파스콰와 거꾸로 둔다**: 파스콰는 밝은 수건 + 밝은 앞치마 + 짙은 드레스, 콘체타는 **짙은 수건 + 밝은 앞치마 + 짙은 드레스(수건과 한 칠)** — 머리 꼭대기가 짙어 같은 판에 나란히 서도 실루엣의 위가 갈린다. 매듭은 정수리 둥근 덩이(파스콰 — 모자로 읽힘)가 아니라 **이마 위 앞쪽의 솟은 끝 둘**.
- 한 색 "레몬 노랑"은 앞치마(대표 면)가 지고, 바구니의 레몬이 같은 색 계열을 소품으로 되받는다(레몬은 앞치마보다 진한 노랑 — 섞이지 않게).
- 버린 길: 레몬빛 머릿수건(작은 면이라 대표 면이 못 되고 파스콰의 짜임과 같아짐 — 판 ②의 대안으로만), 정수리 매듭 · 턱 아래 매듭(모자로 읽힘 · 얼굴 상자에 닿음), 손을 입가에 모아 외침(얼굴 가림), 바구니를 머리에 이기(위 4줄 · 머리 위 덩이), 크림 · 흰 앞치마(넬라 · 굴리엘모), 쑥빛 · 초록(파스콰 · 넬라), 붉은 과일(피 · 신호), 저울 · 자루(실비오).
- S0의 고침(0장): 든 손이 "멈춰" · 맹세로 읽히면 어깨 높이로 낮추고 손바닥을 더 위로. 바구니가 빨래 바구니(넬라)로 읽히면 더 얕고 작게, 레몬이 테 위로 보이게. 솟은 끝 둘이 토끼 귀 · 리본 장식으로 읽히면 짧게.

8122. **색**(규칙: 034 348 · 080b 2307 · 083b 2381 · 085b 2449 · 087b 2523 · 106b 8062 — 서른다섯 의뢰인의 대표 면과 점유 10% 이상의 큰 면, 그리고 서로와 색조 차 ≥ 20° 또는 Y 차 ≥ 0.08, S ≤ 40%, Y ≥ 0.30, 신호 구역(S ≥ 55% · V ≥ 85%) 밖. 목표는 색조 30° 또는 Y 0.10. 새 사람 쪽도 점유 10% 이상의 면만 규칙에 건다. 같은 판의 상대는 규칙이 아니라 눈 확인):
- **모데스토 대표 면(앞치마)** 시안 바랜 꼭두서니 장밋빛 `#AC767E`(351° · S 31 · Y 0.510), 그림자 `#93646B`(Y 0.43). 잰 hex에서 셈한 여유: 오르솔라 `#8D5E63`(353.6° · Y 0.409) 2.5° · **Y 0.101**, 넬라 둘째 면 `#A57365`(13° · 0.489) **21.9°** · Y 0.021, 세라피나 `#916D80`(328.3° · 0.463) **22.8°** · Y 0.047, 체칠리아 `#C68B7C`(12.2° · 0.590) **21.1°** · Y 0.080, 비토리오 `#824E4B` 12.2° · Y 0.162, 프루덴차 `#6B4552` 11.6° · Y 0.204, 레안드로 40.5°, 안셀모 33.7°.
  - **창이 좁다**(106b의 프루덴차와 같은 꼴): 색조 348.3°(세라피나) ~ 353.0°(넬라 둘째 면), Y 0.489(오르솔라) ~ 0.51(색조가 352.2° 넘으면 체칠리아 쪽). 생성이 색조를 옮기면 **칠 옮김(8130 ② — 0장)이 기본 길**이다. 대안 창(판 ① — 더 바랜 분홍): 색조 345~352° · Y 0.60~0.66(시안 `#C4939C` 349° · S 25 · Y 0.620 — 체칠리아 23°, 넬라 둘째 면 · 오르솔라 · 세라피나 · 레안드로는 Y 0.11 넘게).
- **모데스토 둘째 큰 면(셔츠)** 시안 연한 청회색 리넨 `#B4C2CF`(209° · S 13 · Y 0.753), 그림자 `#9AA8B5`(Y 0.65). 여유: 굴리엘모 `#9CA7AD`(201.2° · 0.647) 7.7° · **Y 0.106**, 마테오 `#7F85B2`(233°) 24°, 코르넬리아 `#A69DBB`(258°) 49°, 파스콰 리넨(103°) 106°, 크림 줄(34~41°)은 170° 넘게. **S가 낮아 생성이 크림 쪽으로 끌면** 아고스티노 `#BAAD99`(Y 0.684)와 Y 0.07로 걸린다 — 그때는 칠 옮김.
- **모데스토 소품(규칙 밖, 점유 10% 아래)**: 잉크 공 가죽 `--sa-belt-sh` `#4A3826` · 손잡이 밝은 나무 `#B08B5E`(101b 잉크병 마개 값), 잉크 자국 · 손가락 `--mo-ink` 시안 `#3C3B40`(붉은 기 없는 짙은 잿빛), 낱장 `--parch-1`, 머리털 `--mo-hair` 시안 `#6A5B4D`(산드로 `--sa-hair`보다 밝은 잿빛 밤색).
- **콘체타 대표 면(앞치마)** 시안 연한 레몬빛 `#CFD088`(60.8° · S 35 · V 82 · Y 0.795), 그림자 `#B5B677`(Y 0.70). 여유: 굴리엘모 `#EFE9DD`(40° · 0.916) 20.8° · Y 0.121, 체칠리아 큰 면 `#B1AA9D`(39° · 0.669) 21.8° · Y 0.126, 아고스티노 `#BAAD99` 24.4° · Y 0.111, 레안드로 둘째 면 `#DFD7CC`(34.7° · 0.847) **26.1°** · Y 0.052, 페루초 `#C7A67C` 27.2° · Y 0.128, 클라라 `#778152`(72.8° · 0.484) 12° · Y 0.311, 파스콰 리넨 `#B2C6AA`(103°) 42°, 넬라(101°) 40°.
  - 창: 색조 54.7°(레안드로) ~ 83°(파스콰 리넨), 60° 아래로 오면 Y 0.767~0.836(굴리엘모 · 체칠리아 · 아고스티노). S ≤ 40% · 신호 구역 밖. 생성이 주황 쪽(54° 아래)이나 진한 노랑(S > 40% 또는 S ≥ 55% · V ≥ 85%)으로 끌면 칠 옮김.
- **콘체타 둘째 큰 면(드레스 + 머릿수건 — 한 칠)** 시안 짙은 자두빛 `#6D5472`(290° · S 26 · Y 0.359), 그림자 `#5B4560`(Y 0.30). 여유: 안셀모 `#725369`(317.4° · 0.358) **27.4°**, 가스파로 `#655E70`(263.3° · 0.380) **26.7°**, 루치아 `#937B9F`(280° · 0.512) 10° · **Y 0.153**, 레안드로 `#997793`(310.6°) 20.6° · Y 0.144, 코르넬리아 32°, 세라피나 38°, 모데스토 앞치마 61°. 창: 색조 283.3~297.4°, Y 0.30~0.43(루치아 쪽). 106b가 "남은 어두운 빈 곳"으로 넘긴 자두빛(292~297° · Y 0.30~0.42)을 이 계획이 쓴다.
- **콘체타 소품(규칙 밖)**: 레몬 `--cc-lemon` 시안 `#D2C460` / `#B3A64E`(S 54 · V 82 — 신호 구역 밖), 잎 `--st-leaf`, 바구니 엮음 `--st-emblem` `#7A6449` / `--st-wall` `#5E4C39`, 머리털 `--sa-hair`.
- 새 색은 명세 팔레트에 먼저(`--mo-apron` · `--mo-shirt` · `--cc-apron` · `--cc-dress` · `--cc-lemon` — 각 `-sh`, `--mo-ink` · `--mo-hair`는 하나. 접두 `--mo-` · `--cc-`는 Grep 0), 바이블 8절에 옮긴다(결정 195).
- 작업 0 ⑤가 시안 넷(+ 소품 둘)을 서른다섯(+ 마르치아 · 디아만테 · 세라피나 · 코르넬리아 전신 INFO)에 도구로 다시 잰다. 걸리면 판 S0 전에 옮기고 까닭을 8122a에 적는다.

8123. **표정 새 줄 둘**(시안은 위 표 — 살핌 · 너스레):
- 표의 44줄(바이블 4절 43 + 명세의 난처 — 작업 0 ⑥이 센다)과 새 둘끼리 **눈썹 · 눈 · 입 가운데 둘 이상이 다르다**(067 1710). 새 둘끼리는 셋 다 다르다(살핌 `bar-high|dot-low|line-side` · 너스레 `thickarc|dot-crease-out|halfmoon-open`).
- 가까운 줄 — **살핌**: 경계(눈썹이 같다 — 큰 점 대 아래쪽 점 · 넓은 곧은 선 대 한쪽으로 몰린 짧은 선), 질색(눈썹 같다 — 위 절반 덮인 점 · 오므린 호), 지켜봄(눈썹 비슷 — 작은 점 대 아래쪽 점 · 수염 속 선 대 몰린 선), 조심 · 멋쩍음(눈이 같다 — 눈썹 안쪽 들림 · 세로 네모 / 콧수염), 하소연 · 당황(눈 · 입). 눈이 페루초(조심)와 같은 것은 둘 다 "내려다보는 손"이라 받아들이고 옷 · 소품 · 대표 면으로 가른다. **너스레**: 들뜸(입이 같다 — 눈썹 높이 든 호 대 조금 든 굵은 짧은 호 · 눈 점 대 점 + 웃음 주름), 순박(눈썹 같다 — 감은 눈 · 다문 선), 푸근함(파스콰 — 눈썹 비슷, 눈 볼 호 대 바깥 주름 · 입 다문 호 대 연 반달 — 같은 꼴의 이웃이라 셋 다 다르게 둔다), 뚝심(눈 비슷 — 이어진 굵은 막대 · 다문 선), 억울함(열린 입 — 눈썹 · 눈), 설렘(눈 · 입). 줄마다 다른 둘이 갈리는지 S0에서 표로 본다.
- **눈썹 들림은 굳은 확인이다**(085b 2450a · 087b 2524 · 106b 8063): 두 사람 모두 눈썹 안쪽 끝이 바깥 끝보다 높은 양 ≤ 0.03 Fh(스케치 ≤ 0.025 Fh). 살핌이 놀람 · 근심으로 읽히면 눈썹을 조금 내리고(높이 든 채 수평), 너스레가 웃음 터짐 · 고함으로 읽히면 입을 덜 연다 — 스케치에서는 0장, 생성 뒤면 `Change:` 한 줄.
- 눈썹이 V자가 아니다. 화남은 쓰지 않는다. **두 사람 모두 뜬 눈(점)** 이어야 한다 — 감은 눈이면 깜빡임을 붙일 수 없다(7442). 이름 "살핌" · "너스레"가 표에 없는지 Grep 0. 명세 표정 표에 먼저, 바이블 4절 표와 설명 한 줄에 옮긴다(C1).

8124. **프롬프트**:
- 파일 둘: `docs/style/prompts/111b-modesto.txt`(본보기 `083b-sandro.txt`) · `111b-concetta.txt`(본보기 `085b-giovanna.txt`) — 둘 다 한 장 길, 바꾸는 줄은 5 · 9 · 10 · 14 · 15 · 17 · 19 · 22(087b · 106b와 같은 목록 — `Subject:` · 구도 둘째 · 셋째 · 둘째 항목 끝의 표정 문장 · 셋째 항목 · 다섯째 항목(칠) · 일곱째 Do not add · 색 첫째 줄). 다시 그리기는 `-2` · `-3`(직전 그림을 넣는 `Change:` 한 줄 — 083b 2383a의 `-First`). 모두 영어 · ASCII · 큰따옴표 없음, F11의 세 구절, 게임 · 작가 · 다른 작품 이름 없음. `Subject:`에 사연(결투 · 칙령 · 낱장의 뜻 · 도제 · 다툼 · 장날의 까닭 · 판)을 쓰지 않는다(034 막힘).
- 굵은 구절(시안 — 작업 2가 다듬되 **아래 "없어야 할 말"로 이미 걸렀다** — 다듬은 뒤 다시 Grep):
  - 모데스토 `Subject:` `a thin, round-shouldered print-shop journeyman of about thirty-five`. 머리 `his short, slightly untidy ash-brown hair is cut close above his ears, and he is clean-shaven; nothing covers his head`. 몸 `his shoulders are rounded and a little hunched forward from long hours bent over his work, and his head leans slightly forward`. 옷 `a plain long-sleeved shirt of pale washed blue-grey linen with the sleeves rolled up above the elbows, so both forearms are bare; over it a long bib apron of heavy canvas worn to a faded dusty madder rose, tied at the waist, with two or three small dark grey ink smudges on the bib and near the hem; the tips of his fingers are smudged dark grey with ink`. 소품 `in his hand on the viewer's left he holds up one loose sheet of paper at the height of his chest, in front of his apron bib, its front turned toward himself so the viewer sees only its plain pale back, one corner slightly lifted; in his other hand, low at his waist on the viewer's right, he holds an ink ball pad-side down: a round, flat-bottomed pad of dark leather stuffed with wool, wider than its short turned wooden handle`.
  - 콘체타 `Subject:` `a lively, plump, short market woman of about forty-five who sells from a stall in a town square`. 수건 `a headscarf of plain dark plum cloth covers the top and back of her head and is tied in a knot at the front, high above her forehead, with two short ends standing up from the knot; a little dark brown hair shows at her temples below the edge of the headscarf, which ends above her eyebrows so her ears and whole face are clear`. 옷 `a plain long-sleeved dress of the same dark plum, its sleeves pushed up a little at the wrists, under a big wide bib apron of soft pale lemon cloth that covers her from the chest to below the waist, pinned flat, with no pocket, no stain and no pattern`. 소품 `a round, shallow woven basket hangs in the crook of her arm on the viewer's right at the height of her waist, holding a few small lemons of a deeper yellow than her apron and two or three dark leaves; her other hand, on the viewer's left, is raised open beside her shoulder with the palm turned up, beckoning, well away from her face; the basket and her raised hand stay inside the picture with a margin`.
- 표정 문장(둘째 항목 끝): 살핌 `His eyebrows are two straight level bars raised high above his eyes, both ends at the same height. His eyes are round dots set low in the eye area, looking down at the sheet in his hand. His mouth is a short closed straight line pulled toward the viewer's right side of his face. His character shows in the expression: absorbed in checking his work, careful and quick, not worried, not surprised and not smiling.` 너스레 `Her eyebrows are two short, thick, round arcs raised a little, both ends at the same height. Her eyes are round dots, each with one short upward-curving crease line at its outer corner, the same on both sides. Her mouth is open as she calls out, a wide half-moon with a straight top edge and a round bottom, as wide as the space between her eyes, dark inside, with no teeth showing. Her character shows in the expression: cheerful and coaxing, calling passers-by to her stall, not shouting and not laughing out loud.`
- **없어야 할 말**(바꾸는 줄에서 Grep — 막는 구절 `No …` · `nothing …` · `no <말>` · `not <말>` · `holds no sword` · Do not add 목록 안 · 칠 줄의 hex는 세지 않는다, **낱말 앞머리로** — `scar`가 `scarf`를 잡고, 083b 목록의 `curled` 때문에 낱장의 모서리는 `lifted`로 썼다):
  - 둘 다: 106b가 더한 공통 `seal` · `wax` · `flame` · `fire` · `lantern` · `lamp` · `glow` · `blood` · `red` · `crimson` · `scarlet` · `knife` · `blade` · `glove` · `judge` · `duel`.
  - 모데스토: 083b의 목록(명세 2063행 — 080b 의뢰인 목록 + `guild` … `chisel`, `hammer` · `mallet` 포함)에 둘의 공통, 그리고 `quill` · `pen` · `inkwell` · `pot` · `bottle` · `book` · `scroll` · `bundle` · `cloak` · `cape` · `mantle` · `hat` · `cap` · `beard` · `moustache` · `mustache` · `club` · `mace` · `torch` · `bat` · `stamp` · `text` · `letter` · `word` · `writ` · `headline` · `number` · `leaflet` · `pamphlet` · `poster` · `news` · `edict` · `decree` · `press` · `stain` · `pink` · `green` · `moss` · `olive` · `cream` · `white`. (`ink` · `paper` · `apron` · `leather` · `rose` · `grey`는 그의 꼴이라 쓴다.)
  - 콘체타: 085b의 목록(명세 2087행 — 083b 목록 + `nun` … `necklace`)에 둘의 공통, 그리고 `sage` · `linen` · `candle` · `key` · `copper` · `green` · `olive` · `moss` · `hat` · `cap` · `bonnet` · `ribbon` · `bow` · `feather` · `wash` · `laundry` · `beater` · `paddle` · `tub` · `spice` · `sack` · `scale` · `coin` · `purse` · `money` · `apple` · `cherr` · `tomato` · `pomegranate` · `meat` · `fish` · `bread` · `orange` · `rust` · `white` · `cream` · `gold` · `mustard` · `bright` · `vivid` · `shout` · `laugh` · `yell` · `bunny` · `rabbit`. (`plum` · `lemon` · `yellow` · `brown` · `basket` · `headscarf`는 그녀의 꼴이라 쓴다 — `plum`은 조반나 목록에만 있다.)
- 일곱째 Do not add(시안): 모데스토 `a beard` · `a sword` · `a scabbard` · `any weapon` · `a badge` · `an emblem` · `armor` · `gloves` · `jewelry` · `lettering` · `a wax seal` · `a flame` · `blood` · `a hat` · `a cap` · `a quill` · `an inkwell` · `a book` · `a cloak` · `a cape` · `a hammer` · `a printing press` · `red stains` · `writing on the paper`. 콘체타 `a sword` · `a scabbard` · `a badge` · `an emblem` · `armor` · `gloves` · `jewelry` · `lettering` · `a wax seal` · `a flame` · `a lantern` · `blood` · `a hat` · `a veil` · `a wimple` · `a shawl` · `a pocket` · `stains` · `a knife` · `coins` · `a purse` · `red fruit` · `a scale` · `sacks` · `a ribbon`.
- 명세에 "계획 111b의 줄" 절(공통 · 사람마다 바꾸는 줄 · 새 색 · 표정 둘 · 판정 줄)을 더하고, 바이블 13.3 표의 "의뢰인" 줄은 그대로 쓴다(새 블록 없음).

8125. **판(굳은 확인과 눈 확인)**: 아래 "판" 절. 서른다섯에 견주는 문턱은 작업 0 ⑤가 잰 뒤 스케치 단계(0장)에서 맞추고, 맞출 수 없으면 그 줄을 어떻게 바꿀지 적고 멈춘다.
- 재기는 `docs/style/tools/clientmeasure.ps1`(표에 없는 사람은 `-Pal`), 손질은 `cutpocket.ps1`(닫힌 틈 — 모데스토의 낱장 든 팔과 몸 사이, 콘체타의 바구니 건 팔과 몸 사이 · 든 손의 팔 안쪽) · `fitclient.ps1`(450×675). 모든 의뢰인 자는 450×675 손질본에서 잰다.
- 그림 준비(지우기 · 손질 · 재기 · 칠 옮김 · 판 합성)는 `sonnet` 하위 에이전트가 하고 **판 하나마다 새로** 부른다. 재기 출력은 `%TEMP%\bravi-111b\measure-<판>.txt`로 돌려 판정 줄만 받는다.
- `%TEMP%\bravi-106b\`의 작업 도구(`gen.ps1` · `run-codex-106b.ps1` · `color32.ps1` · `s0measure.ps1` · `boards-s0.ps1` · `s1a\s1a-measure.ps1` · `s1b\s1b-measure.ps1` · `s1a\recolor-106b.ps1` · `an.ps1` · `an.cs` · `table32.txt`)를 `%TEMP%\bravi-111b\`로 복사해 이름 · 경로 · 사람 · 표지만 바꿔 쓴다. 복사할 때 **106b-2를 고친다** — `no-prop-face`의 얼굴 상자를 살 덩이 외접이 아니라 **눈썹 윗줄 아래**로(머릿수건 · 앞머리는 그 상자 밖). 087b-1의 두 함정(눈썹 들림 부호 · 대소문자만 다른 변수)은 106b의 사본에서 이미 고쳤는지 다시 본다. 저장소 도구는 고치지 않는다. `%TEMP%\bravi-106b\`가 지워졌으면 087b의 같은 이름 도구에서, 그것도 없으면 새로 쓴다(작업 0 ④에 적는다).
- **카운터 윗선 자**(106b-4 — 새 굳은 확인): 450×675 손질본에서 낱장 · 잉크 공 · 장바구니(레몬 포함) 덩이마다 가운데 y ≤ 590 · 덩이 화소의 70% 이상이 y < 630.
- **메인은 장을 Read하지 않는다.** 사용자에게 보일 장은 `start`로 띄운다.

8126. **고름 — 판 111b는 막지 않는다**: 사람마다 한 장이라 메인이 판 S1의 판정으로 넣는다. 판 111b(HTML 한 장 — 아래 "판" 절)는 띄우고 기다리지 않으며, 물음은 답이 없으면 기본값으로 지나간다:
- ① 모데스토의 한 색 "바랜 붉은 잉크"를 앞치마의 바랜 장밋빛(Y 0.51)으로 둔 것 — 기본 "이대로". 대안 "더 바랜 분홍"(8122의 대안 창 — 0장 칠 옮김).
- ② 콘체타의 레몬을 앞치마에, 수건 · 드레스를 자두빛으로 둔 것 — 기본 "이대로". 대안 "수건도 레몬"(0장 칠 옮김 — 수건 면만. 파스콰의 짜임에 가까워진다는 주석을 붙여 묻는다).
- ③ 얼굴 · 소품(낱장의 뒷면만 · 잉크 공 · 든 손 · 장바구니) — 기본 "이대로". 반대하면 남은 몫 안에서 그 사람만 다시(같은 계획의 덧커밋), 몫이 없으면 BACKLOG `111b-n`.
- ④ 콘체타가 파스콰 · 넬라와 "머릿수건 + 앞치마의 아주머니"로 섞이는가 — 기본 "이대로". 대안은 ③과 같다.
- 답에 따라 달라지는 것: ① · ②는 그림 파일 하나와 감은 눈 장(같은 덮개로 다시 돌림) · MANIFEST sha256의 덧커밋, ③ · ④는 생성 1장과 같은 덧커밋.
- 버린 길: 후보 둘과 막는 판 — 상한 4로는 다시 그리기가 0이 된다(085b 2453 · 087b 2527 · 106b 8066).

8127. **데이터 · 테스트**(아래 "테스트" 절):
- 의뢰 여섯마다 세 줄 — 1행 `load_steps`를 하나 올림(**다섯 파일 7 → 8, `marketday_4`만 9 → 10**, 숫자와 `format` 사이 띄어쓰기 하나 — 085b 2457a), 마지막 ext_resource 줄(근거 표) 바로 다음에 `[ext_resource type="Texture2D" path="res://assets/art/clients/<modesto|concetta>.png" id="<N>_portrait"]` — `leaflet_1` · `leaflet_3` · `leaflet_4` · `marketday_1` · `marketday_3`은 `6_portrait`(8행), `marketday_4`는 `7_portrait`(9행 — `6_stage`와 겹치지 않게), `[resource]`의 `stage = ExtResource(...)` 줄 바로 다음에 `client_portrait = ExtResource("<N>_portrait")`. 다른 칸 0줄.
- 새 테스트 ID 없음. T77 · T167 ③의 표와 주석, T866 `BLINK_BOXES` 줄(8128), 의뢰인 찍기 29 → 31. `RENAMED` · `chapter_tests.gd` · `stage6_tests.gd` 0줄(이 둘은 장의 열쇠 · 곁 의뢰가 아니라 연계 의뢰라 그림을 단언하는 테스트가 없다 — Grep).
- **판정 · 뇌 · 채점 · 일정 · 상대 파일(`data/opponents/`) · 날 파일 · 이야기(`data/tales/`) · 장(`data/story/`) · `scripts/` · `tests/duel_stats.gd` · `tests/story_tables.gd` · 골든 · 노트 0줄.**

8128. **깜빡임 — 넣는다**(G10의 길, 생성 0장):
- 까닭: 106b 8068과 같다 — ① 두 사람 모두 뜬 점 눈으로 그린다(8123) ② 서른다섯 가운데 뜬 눈의 스물둘이 깜빡이는데 2막의 여섯 판에 서는 둘만 안 깜빡이면 티가 난다 ③ 생성이 없고 도구(`facetouch.ps1` · 덮개 `.psd1`)와 판정 꼴(`docs/plans/G10-blink-all.md` 70~81행 W1 · W2)이 그대로 있다 ④ T866은 장이 있는 사람만 보므로(7445) 한 사람이 두 번 걸려 빠져도 아무것도 안 깨진다 — 막지 않음.
- 꼴: 7442 · 7443 그대로, 시작 값은 106b 8068a(굵기 6, `LineColor`는 눈 점의 어두운 쪽 색 — 식 9~13px · 눈썹 색이 아님). **모데스토는 눈 자리의 아래쪽에 붙은 점**이라 감은 선도 그 높이에 둔다(같은 내리깐 눈인 페루초의 덮개 `docs/style/tools/blink-ferruccio.psd1`의 꼴), 눈썹 · 몰린 입은 `-Protect`. **콘체타는 눈가 웃음 주름 선을 지우지 않는다**(`EraseRects`가 점만 덮고 주름은 `-Protect`), 감은 선은 양쪽 대칭.
- 차례: 그림을 게임에 넣은 뒤(작업 6) W1(덮개 만들기 · `-Verify`) → W2(눈 판정 — 다른 새 sonnet, 다섯 물음 ⓐ~ⓔ) → 고침 한 번(W3) → 두 번 걸리면 그 사람은 **깜빡임 없음**(장 · 덮개 · 표 줄을 안 넣고 BACKLOG 111b-n — G10 7448의 길). 생성으로 고치지 않는다.
- 파일: `docs/style/tools/blink-<modesto|concetta>.psd1`, `assets/art/clients/blink/<이름>.png`(저장소 경로의 덮개로 다시 돌린 `final.png`가 W1의 것과 sha256 같음), `tests/ambient_motion_tests.gd` `BLINK_BOXES`에 이름순으로(`"concetta.png"`는 27행 `"clara.png"` 뒤, `"modesto.png"`는 35행 `"matteo.png"` 뒤) `Rect2i(x0, y0, x1 − x0 + 1, y1 − y0 + 1)`(W1 allow 합), MANIFEST의 blink 줄 모음(`blink/pasqua.png` 줄 아래).

8129. **확인 — Q01의 꼴**(아래 "확인" 절):
- 자동 확인은 메인이 `tests/check.ps1`을 **전경으로** 돌려 요약만 읽는다. `PARTIAL`이면 같은 명령을 다시. verifier는 부르지 않는다(긴 견줌이 없다).
- 의뢰인 찍기는 check.ps1이 고르지 않는다(`impact.psd1`) — 판 S5의 playtester가 `run_client_shots.ps1 -Shots`로 창을 한 번 띄워 `RESULT:` 줄과 두 장을 본다. 차례는 메인이 `wait_turn.ps1`을 백그라운드로 걸어 받고 끝나면(실패해도) `-Release`. `sleep` 폴링 없음.
- 새 PNG의 `.import`(그림 둘 · 감은 눈 둘)는 첫 check.ps1의 가져오기가 만든다. **커밋할 트리(`.import` 포함)에서 `-Full`을 한 번 더** 돌린다(087b 2529 · 106b).
- UI 장은 이 의뢰를 세우지 않으니(`tests/ui_shots.gd`에 `leaflet` · `marketday` 0) 고른 장 · Full의 UI 모두 SAME이어야 한다. DIFF면 087b 2529의 길(새 `sonnet`이 바탕 장과 기계로 견줘 2387a의 세 상자 안이면 누출로 받아들이고 8129a에 적는다, 밖이면 멈춘다).

8130. **걸리면**:
- ① 굳은 확인에 걸린 줄을 눈 에이전트가 "자의 한계"라 하면 메인이 넘기고 판 111b와 덧줄에 적는다. **넘기지 않는 줄**: 두 사람의 "붉은 덩이 0" · 눈썹 들림, 모데스토의 "낱장 안 글자 화소 0", 콘체타의 "파스콰와 갈림"(쑥빛 리넨 · 병녹 · 구리 부류 0) · "넬라와 갈림"(넬라 수건 · 앞치마 부류 0) · "머리털이 보임", 카운터 윗선 자.
- ② 대표 면 · 큰 면의 **잰 색만** 걸리면(꼴은 통과) 다시 그리지 않고 칠을 옮긴다(바이블 13.8 — `recolor-106b.ps1`의 사본 `recolor-111b.ps1`에 색 값만 바꿔 쓴다, 0장). 테두리 · 살 · 머리털 · 소품은 건드리지 않는다. 옮긴 뒤 같은 판을 다시 잰다. 모데스토의 앞치마는 이 길이 기본이다(8122).
- ③ 아니면 다시 그리기(8119 — 직전 그림과 `Change:` 한 줄 — `-2` · `-3`의 `Change:` 줄도 8124의 없어야 할 말을 Grep한다). 모데스토: 낱장 앞면 · 글자가 보임 → `The sheet shows only its plain pale back to the viewer.`, 잉크 공이 방망이 · 망치 → `The ink ball is a wide, flat-bottomed leather pad with a very short handle, held low and pad-side down.`, 자국이 붉음 → `The small smudges are dark grey ink only.`, 어깨가 곧음 → `His shoulders are clearly rounded and his head leans forward.`, 놀람 · 근심 → `His raised eyebrows are level; he looks absorbed, not surprised or worried.`. 콘체타: 수건이 모자로 읽힘 → `The headscarf is soft cloth knotted at the front with two short ends standing up, and dark hair shows at her temples.`, 앞치마가 크림 · 흰색 · 진한 노랑 → `Her apron is a soft pale lemon.`, 든 손이 막는 손 · 주먹 → `Her raised hand is open with the palm turned up, inviting.`, 바구니가 카운터 아래로 → `The basket hangs higher, at her waist, with the lemons clearly visible.`, 웃음 터짐 · 고함 → `Her mouth is open only a little, as in friendly talk.`. 화풍이 어긋나면 `basis/client-benedetto.png`(106b와 같음)를 둘째 그림으로 더한다 — 가를 이웃(파스콰 · 넬라 · 니노 · 산드로 · 타데오)의 그림은 넣지 않는다(닮게 끌린다).
- ④ 몫 안에서 넘지 못한 사람은 그림을 두지 않는다 — 그 의뢰는 `NO_PORTRAIT`에 남고(색 도형), 찍기 줄도 그대로, BACKLOG 111b-n. 다른 사람은 그대로 넣는다. 다른 곁 계획의 몫(106b의 남은 2 포함)을 당겨 쓰지 않는다.

8131. **커밋의 차례**: C0(계획) → C1(견본 · 명세 · 바이블 · 프롬프트, 생성 0 · Godot 0) → [생성 — 호출 전후 `git status` 깨끗] → C1b(다시 그리기 프롬프트 — 쓸 때만, **그 다시 그리기 호출 전에** 덧커밋) → C2(그림 · 감은 눈 장 · 덮개 · 데이터 · 테스트 · 기록 — V3 `-Full` OK 트리) → C3(문서 · HANDOFF "합칠 수 있음"). 생성이 도는 동안 저장소를 고치지 않는다 — 넣기 · 깜빡임 · 데이터 · 테스트(작업 6~8)는 모든 생성 · 다시 그리기 · 칠 옮김이 끝난 뒤다.

8132. **애셋 기록**: `assets/MANIFEST.md` 의뢰인 절에 두 줄(`art/clients/pasqua.png` 줄 뒤 — 101b의 `adele_notary` 줄이 의뢰인 절 끝에 있으면 그 뒤. 파일 · 쓰는 의뢰 · 450×675 · `generated` · 원본 `docs/style/basis/client-<이름>.png` · 프롬프트 · thread · 손질(칠 옮김을 했으면 그 색) · sha256 · 굳은 확인의 PASS/넘긴 줄 · 밉맵 끔)과 blink 줄(붙였으면 — 상태 `edited`, 출처 = 원 그림 + `facetouch.ps1` + 덮개, sha256, "눈 상자 밖 바뀐 화소 0 · 알파 같음 · 깜빡임 장(111b)"). 원본 둘을 `docs/style/basis/`에 올리고 `basis/README.md`에 한 줄씩("메인이 대신 고름 — 111b"). `docs/style/GENERATION.md`에 "계획 111b" 절(몫 · 호출 · 재기 · 칠 옮김 · 배운 것 — `gen-log.md`에서 옮김). `docs/style/tools/README.md`는 고치지 않는다(106b-8). 바이블 4절 "의뢰인" 문단 끝에 둘의 한 줄, 표정 설명 한 줄, 쓸 만한 배운 것이 있으면 13.8에 한 줄.

## 판

작업 폴더 `%TEMP%\bravi-111b\`. 판의 장은 sonnet 에이전트가 만들고, 메인은 판정 줄만 받는다.

| 판 | 무엇을 나란히 | 굳은 확인(수) | 눈 확인(새 sonnet 에이전트 — S5만 playtester) |
|---|---|---|---|
| **S0** 스케치(0장) | ① 스케치 둘을 카운터 방 합성(의뢰인 자리 (80, 120) 300×450)에 서른다섯 의뢰인과 한 줄로. ② 한 색 실루엣 줄. ③ 짝 줄 — 콘체타 스케치 · 파스콰 · 넬라 · 클라라 · 실비오 · 조반나 · 루치아 · `basis/serafina-front.png` · `cornelia-front.png` · `bartolo-front.png` / 모데스토 스케치 · 니노 · 산드로 · 페루초 · 마테오 · 타데오 · `adele_notary` · `basis/marzia-front.png` · `agostino-front.png` · `diamante-front.png`. ④ 표정 둘과 표 44줄 | 054의 ⓐ 얼굴 높이(클라라 · 비토리오 평균 ±15%) · ⓒ 틀(위 4줄 · 위쪽 450행 좌우 4열 불투명 0 — 콘체타의 매듭 끝 · 든 손 · 바구니 포함) · ⓓ 구멍 0 · ⓔ 얼굴 상자(눈썹 윗줄 아래 — 8125) 안 소품 0 · 대표 면과 점유 10% 넘는 면(8122) · 표정의 둘 이상 다름(8123) · 눈썹 들림 ≤ 0.025 Fh · 카운터 윗선 자(8125) · 사람마다의 표지(아래) | 둘이 서른다섯과 섞이지 않는다. 모데스토가 마르고 어깨 굽은 인쇄공으로 읽히고 니노 · 산드로 · 페루초 · 타데오와 한눈에 다른 사람이며, 낱장이 종이 한 장으로 · 잉크 공이 방망이 · 망치 · 횃불이 아니라 가죽 덩이로 읽히고, 잉크 자국이 피 · 멍으로 읽히지 않는다. 콘체타가 장바구니를 낀 통통한 노점상으로 읽히고 파스콰 · 넬라와 같은 판에서 한눈에 다른 사람이며, 머릿수건이 모자 · 리본 장식이 아니라 묶은 천으로 읽히고, 든 손이 손님을 부르는 손으로 읽힌다 |
| **S1a** 콘체타 · **S1b** 모데스토(생성 뒤, 사람마다 — 8119의 차례) | 생성 원본 · 지운 장 · 450 손질본 · 카운터 합성, 그 사람의 짝 줄(S0 ③) | 034 작업 4(H3 · H4 · H5 · K1 · K2′ · K3′ · K5 · K6 · G8) + S0의 줄을 잰 색으로 + d2 20화소 이상 덩이 0(필요하면 `cutpocket.ps1`) + 눈썹 들림 ≤ 0.03 Fh + 카운터 윗선 자 + 사람마다의 표지 | 콘체타: 푸근함(파스콰)이 아니라 너스레 — 손님을 부르는 장사꾼, 웃음 터짐 · 고함 · 윙크로 읽히지 않는다(눈가 주름 대칭). 모데스토: 낱장을 살피는 일꾼, 놀람 · 근심으로 읽히지 않는다. 둘 다 칼 · 피 · 글자 · 십자 · 모자 없음, 눈이 뜬 점 |
| **W1 · W2** 감은 눈(8128 — 0장) | G10 계획 70~81행 그대로: 덮개 · `-Verify` 세 값 · `look\<이름>-face.png` · `-game.png` | `-Verify` `outside_changed=0 · foreign_color=0 · allow_hits=other:0,protect:0` | ⓐ~ⓔ 다섯 물음(G10 W2) — 모데스토는 내리깐 눈의 감은 선이 졸음이 아니라 깜빡임으로, 콘체타는 웃음 주름이 남은 채 감은 눈으로 읽히는가를 ⓓ에 더한다. 판정 줄 붙임 / 고침 / 뺌 |
| **판 111b** 띄움(막지 않음 — 8126) | `%TEMP%\bravi-111b\board-111b.html` 한 장: 사람마다 카운터 합성(게임 크기), 콘체타 곁에 파스콰 · 넬라 · 클라라 · 실비오, 모데스토 곁에 니노 · 산드로 · 페루초 · 타데오, 사연 첫 문장, 굳은 확인 요약(PASS 수 · 넘긴 줄 · 칠 옮김), 눈 확인 한 줄, 잰 색 겹침(모데스토 앞치마 ↔ 오르솔라 · 넬라 둘째 면 · 세라피나 · 체칠리아, 셔츠 ↔ 굴리엘모, 콘체타 앞치마 ↔ 굴리엘모 · 체칠리아 · 레안드로, 드레스 ↔ 안셀모 · 가스파로 · 루치아), 감은 눈 나란히, 8126의 물음 넷과 기본값. 맨 아래 서른일곱 한 줄 | — | 메인이 `start`로 띄우고 기다리지 않고 작업 6으로 간다. 답이 오면 8126의 길 |
| **S5** 게임(작업 9 — playtester) | 의뢰인 찍기 서른하나(창 — `-Shots`) | `RESULT: OK (CLIENT SHOTS OK 31, 1280x720, …)`, `portrait,` 31줄이 모두 (80, 120) 300×450 ± 2 | `counter-concetta` · `counter-modesto` 두 장: 이름 글 · 말풍선과 다투지 않는다, 수건 매듭 끝 · 머리 윗끝이 위 벽 줄에, 장바구니 · 레몬 · 잉크 공 · 낱장이 카운터 앞 띠(y 540)에 묻히지 않는다(106b-4), 콘체타의 든 손이 이름 글과 겹치지 않는다. `RESULT:`가 실패면 C2 전에 고친다. 눈에 걸린 것은 그림을 바꾸지 않고 HANDOFF_BOARDS의 판 111b 줄로 |

**사람마다의 표지**(S0 · S1의 굳은 확인. 서른다섯 · 짝 상대에 견주는 문턱은 작업 0 ⑤의 표로 고친다. 부류는 **가장 가까운 부류가 이기는** 꼴이고(106b-6), 살빛 · 나무와 겹치는 부류는 그 확인에서 빼고 덧줄에 적는다 — 085b 2452a의 꼴):
- **콘체타**: 대표 면(앞치마)의 잰 색조 54.7~83°(60° 아래면 Y 0.767~0.836) · S ≤ 40%, 드레스 + 수건의 잰 색조 283.3~297.4° · Y 0.30~0.43(8122 — 밖이면 칠 옮김). **파스콰와 갈림**: 쑥빛 리넨 부류(`#B2C6AA`) · 병녹 부류(`#3D5947`) · 구리 부류(`--pq-copper`) 덩이 0. **넬라와 갈림**: 넬라 수건 부류(`--ne-scarf` `#9C7068`) · 앞치마 부류(`--ne-apron` `#C8BFAE`) · 몸판 부류(`--ne-bodice` `#749073`) 덩이 0. **클라라와 갈림**: 모자 부류(`--cl-hat` `#A5533F`) 덩이 0. 머릿수건이 눈썹 위에서 끝남(눈썹과 사이 ≥ 0.03 Fh), **수건 아래 머리털 부류(`--sa-hair`) 덩이 ≥ 1**(관자놀이 · 이마 — 모자 읽기를 막음), 수건 덩이와 드레스 덩이가 같은 부류, 수건 윗선 위로 솟은 매듭 덩이 INFO. 장바구니(바구니 부류) 덩이와 레몬(`--cc-lemon` 부류) 덩이가 둘 다 있고 허리 높이(턱 + 1.0 Fh 아래) · 얼굴 상자 밖 · 틀 안, 레몬 덩이가 앞치마 부류와 따로 잡힘(가장 가까운 부류). 든 손(살 덩이)이 어깨 높이(턱 − 0.3 Fh ~ 턱 + 0.8 Fh) · 얼굴 상자 밖 · 틀 안. 붉은 덩이 0(색조 345~15° · S ≥ 55%), 신호 구역 노랑 덩이 0. 얼굴 높이 ÷ 폭 INFO(둥근 칸 0.86~1.05).
- **모데스토**: 대표 면(앞치마)의 잰 색조 348.3~353.0° · Y 0.489~0.51, 셔츠의 잰 Y ≥ 0.727 · 색조 181~250°(8122 — 밖이면 칠 옮김). **니노와 갈림**: 이끼 저고리 부류(`--ni-coat` `#466449`) · 반망토 부류(`--ni-cape` `#6B5A48`) 덩이 0. **산드로와 갈림**: 작업 웃옷 부류(`--sa-jacket` `#779E7D`) 덩이 0. 머리 위에 머리털 부류 밖 덩이 0(쓰개 없음), 수염 부류 0, 걷은 소매(팔꿈치 아래 맨 팔뚝 살 덩이 둘). 낱장(`--parch-1` 부류) 덩이가 가슴 높이(윗끝이 턱 + 0.2 Fh 아래 · 얼굴 상자와 겹침 0) · 앞치마 덩이 앞에 있고 **낱장 안 글자 화소 0**(낱장 덩이 안의 선 색 부류 화소가 테두리 선 밖에서 0 — 자의 한계로 넘기지 않는다). 잉크 공(짙은 가죽 부류) 덩이가 허리 높이(턱 + 1.2 Fh 아래) · 얼굴 상자 밖, 폭 ≥ 높이의 0.8(도장 꼴 — 방망이 막음, INFO가 아니라 굳은 확인). **붉은 덩이 0**(색조 345~15° · S ≥ 55% — 잉크 자국 · 피, 자의 한계로 넘기지 않는다). 어깨 선 기울기 · 목의 앞 나옴 INFO.
- 웃음 주름 선 · 몰린 입은 눈 확인(작은 선이라 재지 않는다).

## 테스트(결정 8127 — 새 ID 없음)

| ID · 파일 | 고침 |
|---|---|
| T77 · `tests/counter_art_tests.gd` `PORTRAITS`(9~60행) | 59행 뒤에 한 줄(탭 하나로 들여 씀): `"leaflet_1.tres": "modesto.png", "leaflet_3.tres": "modesto.png", "leaflet_4.tres": "modesto.png", "marketday_1.tres": "concetta.png", "marketday_3.tres": "concetta.png", "marketday_4.tres": "concetta.png",` |
| T77 · 같은 파일 61 · 63 · 66행 | 61행 끝 "(106b가 다시 비웠다)" → "(111b가 다시 비웠다)". 63행 → `## 111이 모데스토 · 콘체타의 여섯(leaflet_1 · 3 · 4, marketday_1 · 3 · 4)을 더했고 111b가 그림을 넣어 PORTRAITS로 옮겼다(결정 2920 · 8118).` 66행 → `const NO_PORTRAIT: Array[String] = []`(타입 그대로) |
| T167 ③ · 같은 파일 67 · 68행 | 68행 `NEW_THREE` 끝(`"adele_notary.png"` 뒤)에 `, "modesto.png", "concetta.png"`. 67행 끝 "… 잉크병만 얹음)." → "… 잉크병만 얹음), 111b의 둘." |
| T167 ① · 같은 파일 65행 `RENAMED` | 고침 0(이름이 사람마다 하나) |
| T866 · `tests/ambient_motion_tests.gd` 21~44행 `BLINK_BOXES` | 붙인 사람만 이름순 한 줄씩(8128): `"concetta.png": Rect2i(…)`는 27행 `"clara.png"` 뒤, `"modesto.png": Rect2i(…)`는 `"matteo.png"` 뒤. 붙이지 않으면 고침 0 |
| T176 · T198 ⑨ | 고침 0 — 폴더의 PNG를 다 보고(d2), `NO_PORTRAIT`가 비면 여섯이 그림으로 센다 |
| 찍기 · `tests/client_shots.gd` 39행 뒤 | 두 줄 — `["counter-concetta", "res://data/commissions/chains/marketday_1.tres"],` · `["counter-modesto", "res://data/commissions/chains/leaflet_1.tres"],`. 3행 머리 주석 "의뢰인 스물아홉" → "의뢰인 서른하나", "101b가 아델레의 바뀜 그림 하나를 더했다" → "101b가 아델레의 바뀜 그림 하나를, 111b가 둘을 더했다" |
| 찍기 · `tests/run_client_shots.ps1` 6 · 7 · 8 · 27행 | `$count = 31`. 6행 "(29 shots -plan … plan 101b one)" → "(31 shots -plan … plan 101b one, plan 111b two)", 7행 "CLIENT SHOTS OK 29" → "31" · "twenty-nine" → "thirty-one", 8행 "twenty-nine" → "thirty-one"(ASCII · BOM 없음) |

## 작업 목록

차례대로 한다. 완료 확인은 메인의 diff · 파일 읽기, 재기 도구의 판정 줄, check.ps1의 요약이다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기**(고치지 않는다). ① 가지 `art-111b`, `git status` 깨끗, 머리 `4863edc`(또는 그 뒤의 C0), 전제의 check OK 요약 줄. `git log --oneline --first-parent -15`로 이 가지가 담은 곁 계획(`art-109b` 쪽)과 뼈대 111을 적는다. 여섯 의뢰의 `client_name` · ext_resource id · `load_steps` · `stage =` 줄을 Grep(근거 표와 같은가 — 특히 `marketday_4`의 9 · `6_stage`). ② 이 나무와 공용 `stage6-content`(`git grep` — 읽기만)에서 8118~8132 · `modesto.png` · `concetta.png` · `--mo-` · `--cc-` · `111b-` · `살핌` · `너스레`가 없는가. ③ `~/.codex/config.toml`의 해시(106b-7 — 기본 모델이 무엇이든 호출마다 명시), 의뢰인 서른다섯 · `basis/` 짝 그림(마르치아 · 아고스티노 · 디아만테 · 세라피나 · 코르넬리아 · 바르톨로 전신)의 SHA-256. ④ `%TEMP%\bravi-106b\`의 도구(8125의 목록)를 `%TEMP%\bravi-111b\`로 옮겨 이름 · 경로 · `-Name concetta\|modesto`만 바꾸고, `no-prop-face`의 얼굴 상자를 눈썹 윗줄 아래로 고친다(106b-2). 감싸개는 넣는 그림의 해시 · `git-before.txt` · `git-after.txt` · `-TimeoutSec 170`, 한 장 꼴 — 안에서 `docs/style/tools/run-codex.ps1`을 `&`로 부른다. ⑤ **서른다섯의 표**(sonnet 에이전트 — `table32.txt`의 줄은 ③의 해시가 106b의 `%TEMP%\bravi-106b\hashes-now.txt`와 같으면 그대로 쓰고, `prudenza` · `pasqua` · `adele_notary`와 짝 전신 여섯(INFO)만 새로 잰다): 8122의 시안 넷의 규칙 판정(`color32.ps1`의 사본), 가장 얇은 여유, 표지의 문턱을 수로. ⑥ 바이블 4절 표(117~159행) · 명세에만 있는 표정 줄을 센다(어림 44). ⑦ `check.ps1 -DryRun`("확인" 절) | `%TEMP%\bravi-111b\task0.md` | 일곱 답이 기록에 있다. ⑤의 표가 판 S0의 바탕이다. 시안이 붙으면 옮긴 값과 까닭(8122a). 넘을 수 없는 문턱이 있으면 그 줄을 어떻게 바꿀지 적고 멈춘다 |
| 1 | **견본 스케치와 판 S0**(0장). `docs/style/samples/111b-clients.html` — 스케치 둘(콘체타는 `106b-clients.html`의 파스콰 손, 모데스토는 `087b-clients.html`의 타데오 손 — 걷은 소매, 220×390 틀). `docs/style/tools/bake026.ps1`로 `docs/style/generated/in/111b-in-client-<concetta\|modesto>.png`(1024×1536, 바탕 `#D8D8D8`, 로컬). 판 S0(sonnet 준비 · sonnet 눈). 시안의 색 · 표정 줄 · 표지 문턱 · 소품 자리(8120 · 8121의 고침)를 고친다 | 견본 하나, 로컬 `in/111b-*` 둘, `board-S0*.png` · `measure-S0.txt` | 판 S0의 굳은 확인과 눈 확인을 스케치 둘이 넘는다(몫을 쓰기 전에 여기서 닫는다) |
| 2 | **명세 · 바이블 · 프롬프트**. 명세 팔레트 표(226행 `--pq-copper` 뒤)에 `--mo-apron` · `--mo-shirt` · `--mo-ink` · `--mo-hair` · `--cc-apron` · `--cc-dress` · `--cc-lemon`(8122), 명세 끝(109b의 줄 뒤)에 "계획 111b의 줄" 절(공통 · 사람마다 바꾸는 줄 · 새 색 · 표정 둘 · 판정 줄 — 판정 줄의 수치는 이 계획의 값 그대로), 바이블 4절 표(159행 뒤) 두 줄 · 설명(175행 뒤) 한 줄 · "의뢰인" 문단(185행) 끝의 둘, 8절 팔레트(387행 `--pq-copper` 뒤) 새 색. 프롬프트 둘(8124) | `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md`, `docs/style/prompts/111b-modesto.txt` · `111b-concetta.txt` | ASCII · 큰따옴표 0 · 금지 이름 0 · 8124의 없어야 할 말 0(Grep — 낱말 앞머리). 바꾸지 않은 블록이 본보기(`083b-sandro.txt` / `085b-giovanna.txt`)와 글자까지 같다(diff — 바뀐 줄은 5 · 9 · 10 · 14 · 15 · 17 · 19 · 22). F11 세 구절. `docs/style/tools/check027.ps1`의 못 찾은 수 0. 마른 실행(`-DryRun`)의 명령에 `gpt-6.2-sol` · `high` · `read-only`, `--image` 하나. 판정 줄의 수치가 이 계획과 같다(087b 보고서 3번의 어긋남) |
| 3 | **C1 커밋** — 1 · 2의 파일(생성 0 · Godot 0) | — | `git status` 깨끗 — 생성 전 조건 |
| 4 | **알림 → 생성 2장**(8119의 차례 — 콘체타 → 모데스토). 첫 호출 전에 사용자에게 장 수를 알리고 판 S0의 스케치 줄 한 장을 `start`로 띄운다(알림이지 물음이 아니다 — 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다). 호출마다 `gen-log.md`에 먼저 적는다. 한 장이 나오면 지우기 → `cutpocket.ps1`(필요하면) → `fitclient.ps1` 450×675 → 칠 옮김(필요하면 — 8130 ②) → 판 S1(그 사람, 새 sonnet). 걸리면 8130(칠 옮김 → 다시 그리기, 상한 4 안). **다시 그리기 프롬프트(`-2` · `-3`)는 그 호출 전에 C1b로 덧커밋**. 그 밖에는 저장소를 고치지 않는다 | 로컬 `docs/style/generated/111b-<이름>.png`, 작업 폴더의 손질본 · `measure-S1<a\|b>.txt` · `board-S1<a\|b>.png` · `gen-log.md` | 판 S1a · S1b의 판정 줄. 호출 전후 `git status` 깨끗. 쓴 장 ≤ 4 |
| 5 | **판 111b 띄움**(8126). sonnet 에이전트가 `board-111b.html`을 만들고(감은 눈 칸은 작업 7 뒤에 채워 다시 띄움) 메인이 `start`로 띄운다. 기다리지 않는다 | `%TEMP%\bravi-111b\board-111b.html` | 띄웠다는 기록이 `gen-log.md`에 있다 |
| 6 | **그림을 게임에**. 손질본 → `assets/art/clients/<modesto\|concetta>.png`(판에서 본 장과 같은 해시), 원본 → `docs/style/basis/client-<이름>.png`, `basis/README.md` 두 줄, `assets/MANIFEST.md` 두 줄, `gen-log.md`를 `docs/style/GENERATION.md` "계획 111b"로(8132) | 위 파일 | 해시 대조. 기존 의뢰인 서른다섯 · 짝 전신의 해시가 작업 0 ③과 같다 |
| 7 | **감은 눈 장**(8128 — W1 → W2 → 필요하면 W3, 0장). 붙인 사람만 덮개 · 장 · MANIFEST blink 줄. 저장소 경로로 다시 돌린 `final.png`의 sha256이 W2가 본 장과 같다 | `docs/style/tools/blink-<이름>.psd1`, `assets/art/clients/blink/<이름>.png`, MANIFEST | `-Verify` 세 값 0, W2 판정 줄 "붙임"(아니면 깜빡임 없음과 까닭을 `gen-log.md`에) |
| 8 | **데이터 · 테스트**(구현자 — Sonnet, Edit로만, 다시 읽지 않기, 세션 폴더 밖이라 고칠 범위를 한 번 Read, 새 이름 Grep). 의뢰 여섯(8127의 세 줄 — 지시문에 파일마다의 `load_steps` 새 값(다섯은 8, `marketday_4`는 10) · 새 줄의 자리(8행 / `marketday_4`는 9행) · id(`6_portrait` / `marketday_4`만 `7_portrait`) · 그림 파일을 근거 표로 못박고, "숫자와 `format` 사이 띄어쓰기 하나", "`client_portrait`는 `stage =` 줄 바로 다음"), "테스트" 절의 표 | `data/commissions/chains/leaflet_1.tres` · `leaflet_3.tres` · `leaflet_4.tres` · `marketday_1.tres` · `marketday_3.tres` · `marketday_4.tres`, `tests/counter_art_tests.gd` · `ambient_motion_tests.gd`(붙였을 때) · `client_shots.gd` · `run_client_shots.ps1` | 의뢰마다 diff 세 줄, 1행을 메인이 `load_steps=(8\|10) format=3`으로 Grep(여섯 — 10은 `marketday_4` 하나). 테스트 diff가 표 · 주석 · 찍기 줄뿐. `run_client_shots.ps1`은 ASCII · BOM 없음. `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `tests/golden/` · `tests/chapter_tests.gd` · `tests/story_tables.gd` diff 0 |
| 9 | **V1 → `.import` 봄 → V2(판 S5) → V3 `-Full` → C2 커밋**("확인" 절). C2 = 그림 둘 · 감은 눈 장(붙인 만큼) · `.import` · 원본 둘 · 덮개 · `basis/README.md` · MANIFEST · GENERATION.md · 의뢰 여섯 · 테스트(다시 그리기 프롬프트는 C1b에 이미). V3 뒤에 트리를 고치면 V3를 다시 | — | "확인" 절의 기대 요약. C2의 트리가 V3가 OK를 낸 트리와 같다 |
| 10 | **문서 → C3 커밋 → 멈춤**. 아래 "커밋" 절의 C3. 곁 세션의 HANDOFF에 "합칠 수 있음 · 끝 커밋"을 적고, 다음 곁 계획은 사용자가 고른다(곁 109b2(뼈대 115 뒤) · G06b · 104b2 · 106b2 · 101b2(판 답 뒤) — 메모리의 곁 갈래 줄) | 문서 | `check027.ps1`의 못 찾은 수 0. 10장 형식의 보고. `git status` 깨끗 |

## 확인(결정 8129 — 메인의 check.ps1 · S5만 playtester)

명령은 모두 `C:\godot\bravi-arttools`에서, check.ps1은 전경(PowerShell timeout 600000)이고 요약만 읽는다. 매 명령 앞에 `$env:BRAVI_CHECK_FG_SEC='480'`.

- **작업 0 ⑦**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -DryRun` → Godot 0. `check:` 줄의 바탕(믿는 트리 — 전제의 합친 트리 check가 OK면 그 트리)과 바뀐 경로를 적는다.
- **V1**(작업 8 뒤): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Budget 450` → 기대 요약: `import: OK`, 빠른 층의 고른 테스트 ALL PASS(`impact.psd1`이 고른 `counter_art_tests`(T77 · T167 · T176) · `stage6_tests`(T198 ⑨) · `ambient_motion_tests`(T866 · T875) · `hand-act2-link-window`의 `week2_frame_tests` · `long_frame_tests` · `chain_tests` · 의뢰 폴더를 읽는 테스트 — 수는 그 실행의 고름 줄 그대로), `storygold` · `storygold100` SAME, UI(`counter-*` · `select-*`) SAME, 마지막 줄 `CHECK: OK`. `PARTIAL`이면 같은 명령을 다시. 끝나면 메인이 `git status`로 새 `.import`(그림 둘 · 감은 눈 장)를 보고 `uid=` · `mipmaps/generate=false`를 Grep(`assets/art/clients/pasqua.png.import`와 같은 꼴).
- **V2 = 판 S5**(playtester): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받은 뒤 이름을 넘긴다. playtester는 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_client_shots.ps1 -Shots %TEMP%\bravi-111b\shots`를 한 번(창) 돌려 `RESULT: OK (CLIENT SHOTS OK 31, 1280x720, …)`와 `portrait,` 31줄이 (80, 120) 300×450 ± 2인지 보고, `counter-concetta.png` · `counter-modesto.png`를 "판" 절 S5의 눈 확인으로 본다. 끝나면(실패해도) 메인이 `-Release`.
- **V3**(C2 직전, `.import`가 든 마지막 트리): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Full -Budget 450`을 OK까지(PARTIAL이면 다시) → 기대 요약: 테스트 ALL PASS(수는 전제의 합친 트리 check · 109b 끝 `-Full`에 뼈대 111이 더한 것과 같음 — 새 ID 0) · 스모크 · 카운터 · 걸음 골든(`storygold` · `storygold100` — 그 실행이 고른 것) SAME · 상대 · 패턴 · UI SAME · `CHECK: OK`. 이 트리로 C2를 만든다. C3는 문서만(Ignore)이라 더 돌리지 않는다.
- 돌리지 않는 것: verifier · 봇 단계(`-Bots` — 새 상대 · 새 규칙이 아니다) · `-Long`(걷기 · 기록에 닿지 않는다 — 그림 칸은 골든에 없다) · 녹화(`run_motion_reel.ps1` — 깜빡임은 T866 · T875가 덮고, 녹화 장면의 손님은 바뀌지 않는다).
- 다르면: 테스트 FAIL은 `fail:` 줄과 `logs:`의 걸음 로그로 원인을 좁혀 고치고(그림 · 데이터 · 테스트 표 안), 골든이 다르면 멈춘다(그림은 걷기 · 기록에 닿지 않아야 한다). UI DIFF는 8129의 길.

## 커밋

- C0 — 계획(메인).
- C1 — 견본 스케치 · 명세 · 바이블 · 프롬프트 둘(생성 0 · Godot 0).
- C1b — 다시 그리기 프롬프트(쓸 때만, 그 호출 전에).
- C2 — 그림 · 감은 눈 장 · `.import` · 원본 · 덮개 · 기록 · 의뢰 여섯 · 테스트. V3(`-Full`) OK 트리.
- C3 — 문서:
  - `docs/DECISIONS.md` 끝에 "계획 111b" 절 8118~8132(+ 덧줄 · 실행 줄 — 쓴 몫, 잰 색, 칠 옮김, 눈썹 들림, 깜빡임 붙임/뺌, V1 · V3 요약, 합치는 쪽에 알릴 것 — 8132a).
  - 보고서 `docs/reports/111b-modesto-concetta-portraits.md`(4번에 "메인이 대신 고른 것"과 판 111b의 물음 넷).
  - `docs/rules/commissions.md` 16행 — 표 칸 끝(마지막 ` |` 앞)에 " 111이 `leaflet_1 · 3 · 4` · `marketday_1 · 3 · 4`를 `NO_PORTRAIT`에 넣었다가 계획 111b가 모데스토 · 콘체타를 더해 그림 서른일곱 — `NO_PORTRAIT`를 111b가 다시 비웠다." 한 문장(덧붙임만).
  - `docs/HANDOFF_BOARDS.md` — 판 111b의 줄(물음 넷 · 기본값 · 띄운 HTML 경로).
  - `docs/BACKLOG.md` — 새 줄이 있으면 `111b-n`(넘긴 자의 한계 · 깜빡임을 뺀 사람 · 넘지 못한 사람), 그리고 **합칠 때 달 것** 한 줄(아래 절).
  - `docs/PROGRESS.md` 끝, 이 곁 세션 폴더의 `docs/HANDOFF.md`(1번의 그림 곁 줄 — "111b 끝 · 가지 `art-111b` 끝 커밋 · 합칠 수 있음 · 판 111b 열림").
  - `CLAUDE.md` · 로드맵 097 · `docs/style/act2-faces.md`는 고치지 않는다(뼈대가 합칠 때 — 아래 절).

넘지 못한 사람이 있으면(8130 ④) 그 사람의 줄만 C2에서 빠지고 `NO_PORTRAIT`에 그 의뢰가 남는다(C3의 수도 그만큼).

## 합치는 쪽에 알릴 것(뼈대 — C3의 HANDOFF 문단과 BACKLOG `111b-n`에 옮긴다)

- **이 가지가 담는 것**: `art-111b`는 `art-109b`(`a73c4a5`)가 담은 곁 계획 전부(작업 0 ①이 `git log --first-parent`로 적은 목록 — `tools-art` · 100b · 104b · 106b · 101b · 109b 쪽)와 뼈대 `story-111`(`96831b0`)까지를 통째로 담고, 그 위에 이 계획의 C0~C3을 더한다. 뼈대가 이미 앞의 곁 가지를 합쳤다면 그만큼은 같은 커밋이라 겹치지 않는다.
- **겹칠 수 있는 파일**(이 계획은 `story-111` 위에서 고쳤다). 메인이 작업 0 또는 C3 전에 볼 명령(읽기만, 결과는 HANDOFF 문단에 한 줄로) — 먼저 `git -C C:\godot\bravi-096e2 branch --list "story-11*"`로 뼈대의 지금 가지(메모리 기준 `story-112` 이후)를 보고:
  `git -C C:\godot\bravi-arttools diff --stat story-111 <뼈대의 지금 가지> -- data/commissions/chains/leaflet_1.tres data/commissions/chains/leaflet_3.tres data/commissions/chains/leaflet_4.tres data/commissions/chains/marketday_1.tres data/commissions/chains/marketday_3.tres data/commissions/chains/marketday_4.tres tests/counter_art_tests.gd tests/ambient_motion_tests.gd tests/client_shots.gd tests/run_client_shots.ps1 assets/MANIFEST.md docs/style/STYLE_SPEC.md docs/STYLE_BIBLE.md docs/style/GENERATION.md docs/rules/commissions.md`
  - 데이터: 여섯 의뢰의 그림 줄 셋. 뼈대가 이 파일에 ext_resource를 더했으면 합칠 때 `load_steps`를 ext_resource + sub_resource + 1로 다시 세고 id가 겹치지 않게 한다. 글 줄은 3방향(097 414행 — 뼈대는 그림 줄 셋을 고치지 않는다).
  - `tests/counter_art_tests.gd`: `PORTRAITS`(덧붙임 — 두 쪽 다 남김), `NO_PORTRAIT`(**합친 나무에서 다시 셈** — 111b가 뺀 여섯 말고 뼈대가 112 뒤에서 더한 것은 남긴다), 61 · 63 · 67행 주석은 낱말 단위 3방향, `NEW_THREE`(덧붙임). 줄 번호가 아니라 상수 이름으로 맞춘다.
  - `tests/ambient_motion_tests.gd` `BLINK_BOXES`(덧붙임), `tests/client_shots.gd` · `run_client_shots.ps1`(찍기 수 — 합친 나무에서 다시 셈).
  - 그림 · 기록: `assets/art/clients/modesto.png` · `concetta.png` · `blink/`(+ `.import`), `assets/MANIFEST.md`, `docs/style/`(명세 · GENERATION · prompts · samples · basis · tools의 덮개), `docs/STYLE_BIBLE.md` 4 · 8절 — 덧붙임끼리는 두 쪽을 다 남긴다.
- **합칠 때 달 것**(이 계획은 0줄로 둔다): `CLAUDE.md` 9장의 111b 끝 표시, 로드맵 097의 301행(111 줄 "곁 **111b**") · 378행(곁 계획 표)의 111b 끝 표시, `docs/style/act2-faces.md` 212행 · 235행 "쓰는 파일" 줄 끝에 "— **111b 끝**(결정 8118, 그림 `modesto.png` / `concetta.png`)" 한 구절씩(덧붙임만 — 106b가 단 꼴).
- 0줄: `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `tests/duel_stats.gd` · `tests/impact.psd1` · `tests/chapter_tests.gd` · `tests/story_tables.gd` · 골든 · UI 장.

## 위험

- **R1 모데스토의 앞치마가 규칙 창을 벗어난다**(색조 ±2~3° · Y 0.02의 좁은 창): → 칠 옮김(0장)이 기본 길, 판 S1의 표지가 창을 수로 잰다. 창 밖으로 옮겨야만 읽히면 판 111b 물음 ①의 대안 창으로.
- **R2 콘체타가 파스콰 · 넬라로 읽힌다**(같은 꼴 — 머릿수건 + 앞치마 + 둥근 여자): → 짙은 수건 · 밝은 앞치마의 거꾸로 된 짜임, 앞 매듭의 솟은 끝, 보이는 머리털, 장바구니와 든 손, 없어야 할 말(`sage` · `linen` · `laundry` · `cream` · `white`), 표지의 파스콰 · 넬라 부류 0, S0 · S1 짝 줄 첫째에 파스콰. 걸리면 자의 한계로 넘기지 않고 다시 그리기.
- **R3 "붉은 잉크"가 피로 읽힌다**: → 붉은 기는 S 31%의 바랜 앞치마 칠뿐, 자국은 짙은 잿빛(`--mo-ink`), 없어야 할 말 `red` · `crimson` · `scarlet` · `stain`, Do not add `red stains`, 붉은 덩이 0(넘기지 않음).
- **R4 낱장에 글자가 생긴다**: → 뒷면만 보이게, 낱장 안 글자 화소 0(넘기지 않음), `Change:` 한 줄.
- **R5 잉크 공이 무기(방망이 · 망치 · 횃불)로 읽힌다**: → 가죽 덩이가 손잡이보다 넓고 · 아래를 향하고 · 허리 높이, 폭 ≥ 0.8 높이(굳은 확인), 없어야 할 말 `club` · `mace` · `torch` · `bat` · `hammer` · `mallet`.
- **R6 콘체타의 머릿수건이 모자로 읽힌다**(106b-1): → 관자놀이 머리털 덩이 ≥ 1 · 앞 매듭의 솟은 끝 둘, 눈 확인 "묶은 천".
- **R7 소품이 카운터 앞 띠에 묻힌다**(106b-4): → 카운터 윗선 자(가운데 y ≤ 590 · 70% 이상 y < 630), S5 눈 확인.
- **R8 레몬이 신호 구역에 들거나 앞치마와 섞인다**: → 레몬 S 54 · V 82(신호 구역 밖), 앞치마보다 진한 노랑, 레몬이 앞치마와 다른 부류로 잡히는 표지, 신호 구역 덩이 0.
- **R9 표정이 놀람 · 근심(살핌) · 고함 · 웃음 터짐 · 윙크(너스레)로 읽힌다**: → 눈썹 들림 ≤ 0.03 Fh 굳은 확인, 살핌의 눈썹은 수평, 너스레의 주름은 대칭 · 입은 덜 열기. 걸리면 `Change:` 한 줄.
- **R10 콘체타의 든 손이 틀 밖 · 얼굴 가까이로 간다**: → 틀(좌우 4열) · 얼굴 상자(눈썹 윗줄 아래) 굳은 확인, 프롬프트 `well away from her face` · `inside the picture with a margin`.
- **R11 셔츠 · 앞치마의 낮은 S(13 · 35)가 생성에서 크림 쪽으로 기운다**: → 프롬프트에 칠 hex, 걸리면 칠 옮김.
- **R12 몫 4가 모자란다**: → 칠 옮김 · 자의 한계로 아끼고(8130 ①의 넘기지 않는 줄만 빼고), 넘지 못한 사람은 `NO_PORTRAIT`에 남긴다(8130 ④).
- **R13 구현자가 `load_steps`를 잘못 센다**(다섯은 7 → 8, `marketday_4`만 9 → 10): → 지시문에 파일마다 새 값을 못박고 메인이 V1 전에 Grep.
- **R14 뼈대와 겹친다**: 위 "합치는 쪽에 알릴 것".

## 되돌리기

- 쉽다. 한 사람을 빼면 8118의 되돌리기. 둘을 다 빼면 C2를 되돌리고 `NO_PORTRAIT`에 여섯이 돌아온다.
- 색만 바꾸는 것(판 111b ① · ②)은 칠 옮김 0장 — 그림 파일 · 감은 눈 장(같은 덮개로 다시 돌림) · MANIFEST sha256을 바꾸는 덧커밋.

## 넘기는 것

- **뼈대**: 다음 계획의 작업 0에서 `art-111b`를 합친다(097 413행). 위 "합치는 쪽에 알릴 것".
- **118b(니노의 바뀜 그림)**: 꾸러미가 "한 색의 피할 이웃은 니노"라 적었으니, 118b는 모데스토의 바랜 장밋빛 앞치마(`--mo-apron`) · 연한 청회 셔츠 · 걷은 소매 · 잉크 공과 겹치지 않게 한다 — 이 계획의 색 넷을 그 계획의 색 표에 넣는다.
- **116b · 119b(다음 의뢰인 그림)**: 이 계획의 색 표(작업 0 ⑤ + 새 넷)를 바탕으로 쓴다. 106b가 남긴 어두운 빈 곳 자두빛(283~297°)을 콘체타가 썼고, 레몬(55~83° · Y 0.77 위)과 바랜 장밋빛(348~353° · Y 0.49~0.51)도 찼다 — C3가 남은 빈 곳을 보고서 5번에 한 줄로 적는다.
- **글(뼈대의 뒤 판 · 2막 장)**: 모데스토 · 콘체타를 글로 그릴 때 그림의 꼴을 따른다 — 모데스토는 짧은 잿빛 밤색 머리, 굽은 어깨, 걷은 청회 셔츠 소매, 바랜 장밋빛 범포 앞치마의 잉크 자국, 잉크 공과 낱장. 콘체타는 앞에서 묶은 짙은 자두빛 머릿수건, 자두빛 드레스, 연한 레몬빛 큰 앞치마, 레몬 담은 장바구니, 손님을 부르는 손.

## 사용자 결정 필요

- **꼭 정할 것 없음**(결정 8118~8132는 메인이 대신 고름 · 임시).
- **알림(묻지 않음)**: 생성 2장(사람마다 1), 상한 4(다시 그리기 2 — 의뢰인 몫 16 가운데, 106b의 4를 뺀 12에서 이 계획이 4, 뒤에 8), `gpt-6.2-sol` · `high`. 첫 호출 전에 판 S0의 스케치 줄 한 장을 띄운다 — 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다.
- **판 111b(막지 않음 — 답이 없으면 기본값)**: ① 모데스토의 "바랜 붉은 잉크"를 앞치마의 바랜 장밋빛으로 — 기본 이대로(대안 더 바랜 분홍, 0장) ② 콘체타의 레몬을 앞치마에 · 수건과 드레스를 자두빛으로 — 기본 이대로(대안 수건도 레몬, 0장) ③ 얼굴 · 소품 — 기본 이대로(반대하면 남은 몫으로 그 사람만 다시) ④ 콘체타가 파스콰 · 넬라와 섞이는가 — 기본 이대로(대안은 ③과 같음). 답에 따라 달라지는 것: ① · ②는 그림 파일 하나와 감은 눈 장 · MANIFEST sha256의 덧커밋, ③ · ④는 생성 1장과 같은 덧커밋.
- 단계: 9장의 단계를 넘지 않는다(진행 중 ① 2막 로드맵의 곁 계획).
