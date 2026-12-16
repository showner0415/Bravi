# 계획 116b: 2막 의뢰인 그림 둘 — 노프리 · 카탈도

- 버전: v1.1 (2026-12-16 — tech 1회차 T1을 메인이 반영: 파스콰 그림 줄은 C0m이 아니라 C0 `b938eb2`가 넣음 · 머리 · 전제 · 8258 · 8272 · 작업 0 ① · 커밋 절 · 합치는 쪽에 알릴 것, 계획 커밋 이름 C0p, 깜빡임 수 24 → 26)
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리(2막 로드맵 `docs/plans/097-act2-roadmap.md`)의 곁 계획(385행 116b 줄 — 로드맵의 "피에트로 · 살바토레"는 099 결정 2780으로 노프리 · 카탈도가 된 이름, "곁 세션의 몫" 371~416행). 단계를 넘지 않는다. 결정은 **메인이 대신 고름 · 임시**이고, 사용자에게 막는 물음은 하나뿐이다(판 116b-S0 ① — 노프리의 한 색. 작업 0 ⑤가 규칙을 넘는 붉은 갈색 창을 찾으면 그것도 막지 않는다).
- 번호: 결정 **8258~8273**(계획) · 실행 덧줄은 **8274부터**(114b가 8257까지 — 작업 0 ②가 Grep 0을 다시 본다. 097의 곁 구간 8000~8199는 114b가 이미 넘었다 — 공용 · 뼈대 · 규칙 갈래 5000~ · G 7370~와 겹침 0만 본다). **새 테스트 ID 없음**(106b · 111b와 같은 꼴) — T77 · T167 ③ · T866의 표와 의뢰인 찍기 수만 고친다.
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `art-116b`(머리 C0 `b938eb2` — `art-114b` `a0f1757`에 뼈대 `story-116` `ff4034f`를 받은 합침 C0m `3569c90` + 파스콰 그림 줄 C0). 모든 경로는 이 나무 기준. 차례표 이름 `arttools`. 작업 폴더 `%TEMP%\bravi-116b\`.
- 전제: **C0 `b938eb2` 트리의 `check.ps1`이 OK**(메인이 돌렸다 — k1-015aede, tests ALL PASS · UI 199, 바탕 재기를 겸함). OK가 아니면 시작하지 않는다.
- 시작 수: 의뢰인 그림 서른일곱(`assets/art/clients/*.png`), `NO_PORTRAIT` 일곱(`rite_lamberto` + 이 계획의 여섯), 깜빡임 장 스물넷(`BLINK_BOXES` 24줄), 의뢰인 찍기 31. `scripts/` 0줄. 끝 수: 그림 서른아홉, `NO_PORTRAIT` 하나(`rite_lamberto` — 109b2의 몫), 깜빡임 스물여섯, 찍기 33.

## 근거

- **그림 꾸러미** `docs/style/act2-faces.md` 238~259행 `## nofri`, 261~282행 `## cataldo`(쓰는 파일: 116 결정 3044). 노프리 — 50대 · 볕에 그은 마른 몸 · 키 자리 "큰 손"(곁 계획이 정함) · 머리 곁 계획이 정함 · 소매 없는 조끼와 걷은 바지 · 한 색 "흙 붉은 갈색" · 소품 삽과 물길 막는 판자 · 견줄 상대와 피할 이웃 토마소. 장점이 곧 약점은 "참음". 카탈도 — 40대 · 넓은 어깨와 굵은 팔 · 키 · 머리 곁 계획이 정함 · 맨팔에 짧은 웃옷 · 한 색 "짙은 물빛" · 소품 삿대와 삯 주머니 · 견줄 상대 빈첸차(한 판에 섬 — 실루엣 꼭 갈림) · 피할 이웃 바르톨로 · 타데오. 장점이 곧 약점은 "공평". 노트는 읽기만 한다.
- **사연에서 읽은 것**(글은 안 고친다 — 그림이 어긋나지 않게만): 노프리 `vineyard_1`은 "물꼬 앞에서 한마디 못 했더니", `vineyard_4`는 "이번엔 말이 먼저 나갈 겁니다". 카탈도 `ferry_1 · 2`는 거절 한마디가 "삯 통에 …", `ferry_4`는 "삯 통은 엎었지만 내 주머니는 있소" — **삯 통은 나루에 두고 허리에 제 주머니**를 단 꼴이 사연과 맞는다.
- **선례**: 계획 `docs/plans/111b-modesto-concetta-portraits.md` v1(꼴 · 판 · 자 · 몫 · 커밋 단위 — 이 계획이 "111b의 그 절"이라 적은 곳은 그 절을 그대로 따른다)과 보고서, 106b. 그 뒤에 배운 것을 미리 넣는다:
  - ① **눈은 코 중간보다 낮지 않게**(판 111b 답 8147 — 사용자 "눈의 위치를 조금만 올려줘 코 중간 정도는 되야해"; 111b2가 0장으로 12px 올렸으나 S5′가 "아직 코의 3/4 · 멍함"으로 읽음 — 8172j). 이번에는 스케치부터 눈 점 가운데 y ≤ 코 덩이 세로 가운데 y(N_mid)를 굳은 확인으로 둔다(8264). 내리깐 눈(`dot-low`)은 쓰지 않는다.
  - ② **소품은 실제로 쓰이는 꼴로**(판 106b 답 8145 — "저렇게 걸린 열쇠는 문을 열 수 없어"). 삽은 날이 넓적한 쪽이 땅을 향하는 연장으로, 삿대는 끝이 뭉툭한 긴 장대로, 주머니는 허리띠에 매달린 꼴로 — 눈 확인의 물음에 둔다.
  - ③ 앞치마는 직업 표지가 세다(바이블 13.8 · 114b 8253) → 두 사람 모두 앞치마 없음.
  - ④ 굽은 몸은 생성이 곧게 편다(13.8 · 109b · 111b2 8172f) → 이번 두 사람은 굽은 몸을 표지로 두지 않는다(노프리의 마름은 좁은 어깨 · 가는 팔 · 꺼진 볼로).
  - ⑤ 111b의 자 사본이 사람의 꼴에 안 맞아 새로 썼다(BACKLOG 111b-9) · 복사한 스크립트의 박힌 경로를 먼저 Grep(111b2-5) · `gen.ps1`의 호출 폴더 이름에 계획 이름(111b2-4) · 문서는 Edit로만(106b2-3 — PowerShell로 덧붙이면 백틱이 깨진다) · 감은 눈 선은 굵기 5~8px, 색은 눈 점의 가장 어두운 쪽(G10-6 · 111b-7) · Codex는 호출마다 `-m gpt-6.2-sol -c model_reasoning_effort=high -s read-only`(설정 파일 기본은 `gpt-6.2-astra` · `medium`이었다 — 111b 보고서 3번) · `check.ps1`은 `-Budget 300` 전경(111b 보고서 3번 — 450이면 백그라운드로 넘어가 메모리 부족에 꺼졌다).
- **곁 세션의 몫**(097 2768 · 228~236행): 새 의뢰인 여덟에 몫 16. 106b 3(106b2 포함) · 111b 5(111b2의 사용자 늘림 1 포함 — 8172f)로 8을 써 **116b · 119b에 8이 남는다** → 이 계획은 **기준 2 · 상한 4**, 뒤 119b에 4.
- **같은 판의 상대**(눈 확인 · 짝 줄): `vineyard_1 · 4` × 16 디아만테(`basis/diamante-front.png`), `vineyard_3` × 17 람베르토(`lamberto-front.png`), `ferry_1 · 4` × 18 빈첸차(`vincenza-front.png`), `ferry_2` × 11 로산나(`rosanna-front.png`). 같은 연계의 다른 의뢰인: `vineyard_2` 라파엘레 · `ferry_3` 베네데토(지팡이 — 087b). 114b 결정 8225 · BACKLOG 114b-10: "카탈도와 갈릴 것(짙은 물빛 대 빈첸차의 쪽잿빛 `--vc-slate` `#535A64` — 116b가 Y나 채도로)".
- **데이터에서 읽은 사실**(여섯 모두 `client_portrait` 없음 · 이름은 사람마다 하나라 `RENAMED` 줄이 필요 없다):

| 파일(`data/commissions/chains/`) | `client_name` | 1행 `load_steps` | 마지막 ext_resource(행 · id) | sub_resource | `stage =` 행 | 첫날(`CHAIN_DAYS`) |
|---|---|---|---|---|---|---|
| `vineyard_1.tres` | 포도밭 소작인 노프리 | 7 | 7행 `5_stage` | 1 | 23 | 152 |
| `vineyard_3.tres` | 포도밭 소작인 노프리 | 9 | **8행 `6_timed`**(스크립트 — `stage` 뒤에 있다) | 2 | 27 | 175 |
| `vineyard_4.tres` | 포도밭 소작인 노프리 | 7 | 7행 `5_stage` | 1 | 20 | 183 |
| `ferry_1.tres` | 뱃사공 카탈도 | 7 | 7행 `5_stage` | 1 | 20 | 155 |
| `ferry_2.tres` | 뱃사공 카탈도 | 7 | 7행 `5_stage` | 1 | 23 | 162 |
| `ferry_4.tres` | 뱃사공 카탈도 | 9 | 8행 `6_stage` | 2 | 30 | 187 |

  `vineyard_2`(라파엘레 `raffaele.png`) · `ferry_3`(베네데토 `benedetto.png`)는 이미 그림이 있다 — 건드리지 않는다.
- **테스트에서 읽은 사실**: `tests/counter_art_tests.gd` 9~65행 `PORTRAITS`(64행 `"ottavia_bread.tres": … "matteo_yard.tres": "matteo.png",`이 끝 줄 — 탭 하나, 65행 `}`. 56행에 `"pasqua_shelf.tres": "pasqua.png"`가 **이미 있다**), 66 · 69행 주석, 71행 `RENAMED`, 72행 `NO_PORTRAIT`(일곱), 73행 주석 · 74행 `NEW_THREE`(끝 `"modesto.png", "concetta.png"`), 165행 T77의 수 검사(`PORTRAITS + NO_PORTRAIT` = 의뢰 수 — 여섯을 옮기면 합은 그대로). `tests/stage6_tests.gd` 386~391행 T198 ⑨는 고침 0. `tests/client_shots.gd` 3행 머리 주석("서른하나", "… 111b가 둘을 더했다") · 10~41행(41행 `counter-modesto`가 끝). `tests/run_client_shots.ps1` 6 · 7 · 8행 주석(31 · thirty-one) · 27행 `$count = 31`. `tests/ambient_motion_tests.gd` 21~46행 `BLINK_BOXES`(이름순 25줄 — 26행 `bruno.png` · 38행 `nella.png`). `tests/ui_shots.gd` · `tests/golden/`에 그림 칸 0(Grep `portrait|\.png` 0, `vineyard|ferry`는 `story_walk_500.txt`의 날 줄뿐). `chapter_tests.gd` · `sequel_tests.gd` · `modifier_tests.gd` · `character_tests.gd`의 그림 단언에 이 여섯 0(데이터에 노프리 · 카탈도 이름은 이 여섯뿐 — Grep).
- **잰 색 표**: `%TEMP%\bravi-111b2\table35.txt`(서른다섯 — 대표 면 + 점유 10% 이상의 둘째 면, `adele_notary` 포함)에 `modesto.png`(111b2 칠 옮김 뒤) · `concetta.png`가 없다 — 작업 0 ⑤가 둘을 재어 **서른일곱**으로 만든다. 아래 시안의 여유는 그 표의 잰 hex에서 셈했고 작업 0 ⑤가 도구로 다시 잰다(계획의 수를 믿지 않는다 — 085b 2449a). 창 찾기 도구는 `%TEMP%\bravi-111b\`의 `window-scan`(출력 `window-scan-out.txt`)을 옮겨 쓴다.

## 목표와 범위

**확인할 결과**:

1. 152~187일차 ㉤ · ㉥에 색 도형으로 서던 여섯 의뢰가 제 사람의 그림으로 선다. `NO_PORTRAIT`에는 `rite_lamberto` 하나만 남는다(그림 서른아홉).
2. 노프리가 삽과 판자를 든, 마르고 손이 큰 늙은 소작인으로 읽히고 토마소 · 에밀리오 · 베네데토 · 라파엘레와 한눈에 갈린다. 표정이 "말을 삼키는 사람"으로 읽힌다.
3. 카탈도가 삿대를 쥔, 어깨 넓은 뱃사공으로 읽히고 바르톨로 · 타데오 · 베네데토와, 같은 판의 빈첸차와 한눈에 갈린다. 표정이 "같은 삯을 따지는 사람"으로 읽힌다.
4. 두 사람의 감은 눈 장(0장 — 덮개)이 붙어 카운터 · 정산에서 깜빡인다(걸리면 그 사람만 뺀다 — 8269). 숨은 틀(G08)이 모든 의뢰인에 이미 붙는다(고침 0).
5. 판정 · 채점 · 일정 · 사연 글 · `scripts/` 0줄. check.ps1 OK, 마지막 트리의 `-Full` OK, 의뢰인 찍기 31 → 33.

**범위 밖**: 사연 · 한마디 · 의뢰의 다른 칸, `docs/story/`(읽기만), `rite_lamberto`의 그림(109b2), 빈첸차의 의뢰인 그림(BACKLOG 114b-10 — 그녀가 의뢰인으로 서는 판이 0이라 `NO_PORTRAIT`에 없다. 114b2가 그 판이 생길 때), `pasqua_shelf.tres`(아래 8258), `CLAUDE.md` · 로드맵 097의 끝 표시(뼈대가 합칠 때), 같은 줄의 `load_steps=8format=3` 띄어쓰기 빠짐(`pasqua_shelf` 포함 스무 파일에 있고 Godot이 읽는다 — 고치지 않는다. 이 계획의 여섯은 지금처럼 띄어 쓴다).

## 의뢰 → 그림 표(결정 8258)

| 의뢰 파일 | 그림 파일 |
|---|---|
| `chains/vineyard_1.tres` · `vineyard_3.tres` · `vineyard_4.tres` | `nofri.png` |
| `chains/ferry_1.tres` · `ferry_2.tres` · `ferry_4.tres` | `cataldo.png` |

## 인물의 꼴 — 스케치가 정하는 시안(결정 8260 · 8261)

사람마다 **한 장**(후보 a · b 없음 — 8259). 노프리만 판 116b-S0에서 조끼 색 둘을 스케치로 나란히 둔다(0장).

| 사람 | 실루엣 · 몸 · 옷 | 소품 · 몸짓 | 표정(새 줄 시안 — 8263) | 가까운 짝과 가르는 것 |
|---|---|---|---|---|
| **노프리**(소작인, 참음) | 쉰다섯 안팎의 **마른** 남자 — 좁은 어깨, 가는 목, 꺼진 볼과 광대 아래 그림자 면(나이는 면으로 — 주름 선은 이마 하나 · 눈가 하나까지, 13.8 104b). 수염 없음. **짧게 친 희끗한 잿밤빛 머리**, 이마가 조금 벗겨짐(머리에 쓴 것 없음 — 람베르토의 흰 테 · 안셀모의 잿빛 머리 · 네모 수염과 다름). 맨살 위에 **소매 없는 거친 모직 조끼**(빗장뼈까지 여민 둥근 목 · 앞섶에 짧은 끈, 대표 면 — "흙 붉은 갈색"은 판 116b-S0 ①), 어깨부터 **두 팔이 맨살** — 가는 팔에 **크고 마디 굵은 손**(꾸러미의 "큰 손"). 살빛은 `--c-skin` 그대로(볕에 그은 것은 마른 몸 · 꺼진 볼로 — 살빛을 바꾸면 재기 도구의 살 덩이가 흔들린다) | 보는 쪽 오른쪽 어깨에 **긴 자루 삽**을 메었다 — 넓적하고 끝이 둥근 쇠 삽날이 어깨 뒤에서 어깨 위로 드러나고(마른 흙이 묻은 무딘 날, 날 끝은 아래 · 뒤를 향함), 그쪽 큰 손이 가슴 앞에서 나무 자루를 쥔다. 보는 쪽 왼손은 **물꼬 막는 짧고 두꺼운 판자**를 배 높이에서 옆구리에 세워 든다(아래 가장자리가 마른 진흙으로 짙음). 삽날 · 판자는 얼굴 상자 밖 · 틀 안 | **머뭇거림** — 눈 바로 위에 낮게 놓인 가는 수평 곧은 막대 둘(안쪽 · 바깥 끝 높이 같음) / 보는 쪽 왼쪽으로 조금 비낀 둥근 점 둘(눈을 마주치지 못함 — 높이는 코 중간보다 위, 8264) / 입술을 안으로 문 다문 짧은 곧은 선과 그 바로 아래 아주 짧은 가로 선 하나 | **토마소**(피할 이웃 — 누른 갈색 조끼 `7F5835` · 밝은 셔츠 `BAA382`) 대 셔츠 없는 맨 팔 · 마른 몸 · 삽 · 판자 · 희끗한 머리. **에밀리오**(조끼 `886F53`) 대 마름 · 소품. **베네데토**(시골 길손 · 회녹 · 지팡이 · 모자) 대 모자 없음 · 메는 삽. **라파엘레**(같은 연계 `vineyard_2` — 염색 장인) · **브루노** · **안셀모**와 머리 · 옷으로. 같은 판의 상대 디아만테(누런 조끼 `--di-vest` — 판 ① (나)를 고르면 가깝다) · 람베르토는 눈 확인 |
| **카탈도**(뱃사공, 공평) | 마흔다섯 안팎의 **어깨 넓고 팔 굵은** 남자, 두꺼운 목 · 네모진 턱. **짙은 짧은 곱슬머리와 턱을 따라 짧게 다듬은 짙은 수염**(머리에 쓴 것 없음). 무릎 위까지 오는 무늬 없는 **짧은 모직 웃옷**(둥근 목 · 짧은 소매를 어깨 위로 걷어 **두 팔이 거의 다 맨살**, 대표 면 — "짙은 물빛"은 8262의 청록), 허리에 무늬 없는 짙은 가죽 띠 | 보는 쪽 오른손이 가슴 높이에서 **긴 삿대**를 쥔다 — 굵고 매끈한 나무 장대가 머리에서 멀어지는 쪽으로 **뚜렷이 비스듬히**(세로에서 15~30°) 서고, 뭉툭한 윗끝은 어깨 위 · 틀 안에서 끝나며, 아래는 곧게 그림 아래로 나간다(꼭지 · 갈고리 · 쇠끝 없음). 보는 쪽 왼손은 허리띠에 매달린 **작고 납작한 닫힌 가죽 삯 주머니** 위에 얹었다(동전 보이지 않음) | **따짐** — 굵은 수평 곧은 막대 둘, 보는 쪽 왼쪽 것이 조금 더 높이(막대마다 안쪽 · 바깥 끝 높이 같음) / 정면을 보는 둥근 점 둘 / 다문 짧은 곧은 선과 보는 쪽 오른쪽 끝의 짧은 세로 보조개 선 하나 | **베네데토**(같은 연계 `ferry_3` — 보는 쪽 **왼손**에 꼭지 달린 곧은 지팡이, 기울기 ≤ 10°) 대 오른손 · 비스듬한 굵은 장대 · 꼭지 없음 · 모자 없음 · 수염. **바르톨로**(쪽빛 저고리 `687680`) · **타데오**(짙은 청회 겉옷 `4A5B62` · 걷은 소매 · 가방) 대 청록 · 맨 팔 · 수염 · 삿대. **아델레**(청록 망토 `455A58`) · **실비오**(청록 `6A8A84`)와 Y 차와 꼴로. **빈첸차**(같은 판 `ferry_1 · 4` — 큰 몸의 여자 · 쪽잿빛 머릿수건 · 황토 앞치마 · 손목 밧줄 띠) 대 남자 · 수염 · 맨 머리 · 앞치마 · 밧줄 없음 · 청록. 로산나는 눈 확인 |

- 얼굴이 가려지지 않는다(G8): 삽날 · 삿대 윗끝 · 든 손은 얼굴 상자(눈썹 윗줄 아래 — 111b 8125) 밖.
- 둘 다: 칼 · 칼집 · 피 · 상처 · 붕대 · 글자 · 십자 · 문장 · 배지 · 보석 · 장갑 · 모자 · 앞치마 · 밧줄(빈첸차의 표지)을 그리지 않는다. 붉은 덩이 0(색조 345~15° · S ≥ 55%).
- 노프리에게 셔츠 · 쓰개 · 수염 · 포도 · 포도주 · 쇠스랑 · 낫 · 도끼 · 지팡이를 두지 않는다. 카탈도에게 노 · 닻 · 그물 · 갈고리 · 창 · 작살 · 지팡이 · 귀고리 · 동전 · 상자(삯 통)를 두지 않는다.
- 키 자리(꾸러미의 "큰 손")는 상대의 키 순위가 아니라 그림의 표지다 — 노프리의 손 덩이 폭을 INFO로 잰다(8266). 카탈도의 넓은 어깨는 어깨 폭 ÷ 얼굴 폭 INFO.

## 설계 결정

모두 **메인이 대신 고름 · 임시**다(8262 ①만 사용자). 실행 중에 정한 값은 그 결정의 덧줄(`8262a` 꼴)이나 8274부터의 실행 줄로 DECISIONS에 적는다.

8258. **범위 — 둘, 의뢰 여섯**: 위 표. 같은 사람의 의뢰는 같은 그림(T167 ①), `RENAMED`는 고치지 않는다. **`pasqua_shelf.tres`는 0줄** — 합침 뒤의 커밋 C0 `b938eb2`가 이미 그림 줄(8 · 22행)과 `PORTRAITS` 56행을 넣었다(BACKLOG 116c-2의 몫이 끝남 — 닫는 것은 뼈대가 합칠 때, "합치는 쪽에 알릴 것"). 작업 0 ①이 `git diff 3569c90 b938eb2 -- data/commissions/variants/pasqua_shelf.tres tests/counter_art_tests.gd`로 그 줄들이 C0에서 든 것만 확인한다. 되돌리기: 쉽다 — 한 사람을 빼면 그 그림 · `.import` · 원본 · 감은 눈 장 · 덮개 · MANIFEST 줄, 그 의뢰의 세 줄씩, `PORTRAITS` 줄을 `NO_PORTRAIT`로, `NEW_THREE` · `BLINK_BOXES` · 찍기 한 줄.

8259. **몫과 차례**: 그림 **2장**(사람마다 하나) + 다시 그리기 **2** = **상한 4**(근거 "곁 세션의 몫").
- 후보 a · b를 두지 않는다. 다시 그리기 둘은 사람과 상관없이 쓴다(한 사람에 둘까지). 쓰는 때: 판 S1에서 굳은 확인에 걸렸고, 눈 에이전트가 "자의 한계"가 아니라 하고, 칠 옮김(8271 ②)으로 풀리지 않을 때. 상한을 넘기려면 사용자에게 묻는다(111b2 8172f의 길 — 메인이 늘리지 않는다).
- 생성 차례는 게임에서 먼저 서는 사람부터: 노프리(`vineyard` 152일차) → 카탈도(`ferry` 155일차).
- 돌리기 전에 메인이 사용자에게 알린다(판 116b-S0의 답과 함께): "이번 2장(사람마다 1), 상한 4(다시 그리기 2), 의뢰인 몫 16 가운데 8을 썼고 이 계획 뒤 119b에 4, 모델 `gpt-6.2-sol` · 추론 `high`". 호출마다 이번 · 쓴 장 · 남은 몫을 `%TEMP%\bravi-116b\gen-log.md`에 먼저 적고 한 줄로 알린다. 막힌 호출은 장으로 세지 않는다(같은 프롬프트로 한 번 더, 또 막히면 그 사람을 멈추고 8271 ④).

8260. **노프리 — 새 얼굴(한 장 길)**: 위 "인물의 꼴" 표. 본보기 `prompts/111b-modesto.txt`(남자 의뢰인의 가장 새 한 장 길 — 083b 산드로 블록을 이은 것), 넣는 그림은 스케치 `docs/style/generated/in/116b-in-client-nofri.png` 하나. 바꾸는 줄은 111b와 같은 목록(8265).
- 대표 면은 **조끼**다. 셔츠를 두지 않아 큰 면이 조끼 하나다(규칙에 걸리는 면을 줄임).
- 삽은 **어깨에 멘 꼴**이다 — 삽날(가장 잘 읽히는 곳)이 어깨 위로 보이고 자루가 가슴 앞을 비스듬히 지난다. 버린 길: 세운 삽에 손을 얹음(날이 카운터 아래로 묻혀 막대만 보이고 카탈도의 삿대 · 베네데토의 지팡이와 겹침), 두 손으로 판자를 가슴 앞에 듦(삽이 들어갈 손이 없음), 셔츠 위 조끼(둘째 큰 면 — 크림 집안이 찼다).
- S0의 고침(0장, 고치면 덧줄 8260a): 삽날이 도끼 · 창으로 읽히면 날을 더 넓고 둥글게, 어깨 뒤로 더 내린다. 삽날이 위 4줄 · 좌우 4열에 닿으면 자루를 더 눕힌다. 판자가 책 · 방패로 읽히면 더 길고 좁게 · 진흙 가장자리를 짙게. 큰 손이 안 읽히면 손을 얼굴 폭의 절반 넘게.

8261. **카탈도 — 새 얼굴(한 장 길)**: 위 표. 본보기 `prompts/111b-modesto.txt`, 넣는 그림은 `116b-in-client-cataldo.png` 하나. `He` / `His`.
- 대표 면은 **웃옷**이다(맨 팔이라 큰 면이 하나).
- 삿대를 **보는 쪽 오른손 · 비스듬히** 둔 것은 같은 연계의 베네데토(보는 쪽 왼손 · 곧게 선 지팡이)와 가르려는 것이다. 주머니는 **허리띠에 매단 채 손을 얹은** 꼴 — 손에 들어 올린 돈주머니(비토리오 · 바르톨로)와 가른다.
- 버린 길: 노(배를 젓는 넓은 날 — 무기 · 삽으로 읽힘, 사연에도 없음), 어깨에 멘 삿대(노프리의 삽과 같은 몸짓), 세운 삿대(베네데토), 두 손으로 쥔 삿대(주머니를 둘 손이 없음), 매듭 지은 목수건(작은 면이 붉게 끌림), 짙은 남빛 웃옷(판 ② 대안으로만 — 8262).
- S0의 고침(0장): 삿대가 창 · 지팡이로 읽히면 더 굵게 · 더 기울게(세로에서 25~30°), 윗끝을 뭉툭한 둥근 끝으로. 윗끝이 틀에 닿으면 짧게(윗끝을 머리 꼭대기 높이로). 주머니가 칼집 · 술병으로 읽히면 더 납작하고 넓게.

8262. **색**(규칙: 034 348 이후의 같은 규칙 — 서른일곱 의뢰인의 대표 면과 점유 10% 이상의 큰 면, 서로와 색조 차 ≥ 20° 또는 Y 차 ≥ 0.08, S ≤ 40%, Y ≥ 0.30, 신호 구역(S ≥ 55% · V ≥ 85%) 밖. 목표는 색조 30° 또는 Y 0.10. 새 사람 쪽도 점유 10% 이상의 면만. 같은 판의 상대는 규칙이 아니라 눈 확인):
- **카탈도 대표 면(웃옷)** 시안 **짙은 물빛 청록** `#50736F`(173° · S 30 · Y 0.421), 그림자 `#43605D`(Y 0.35). table35에서 셈한 여유: 아델레 `455A58`(174.3° · 0.335) Y **0.086**, 실비오 `6A8A84`(168.8° · 0.513) Y **0.092**, 베아트리체 `618070`(149° · 0.472) 24°, 타데오 `4A5B62`(197.5°) 24.5°, 바르톨로 `687680`(205°) 32°, 산드로 30.5°, 파스콰 둘째 면 `3D5846`(140°) 33°, 빈첸차 `--vc-slate`(215° — 상대 · 눈 확인) 42°.
  - **창이 좁다**(111b의 모데스토 앞치마와 같은 꼴): 색조 169~177.5°(베아트리체 · 타데오), Y 0.415~0.433(아델레 · 실비오). 생성이 옮기면 **칠 옮김(8271 ② — 0장)이 기본 길**. 청록을 고른 까닭: 꾸러미가 적은 피할 이웃 바르톨로 · 타데오와 같은 판의 빈첸차(쪽잿빛)를 **색조로** 가른다(8225가 "Y나 채도"라 한 것보다 멀다). 대안(판 116b-S0 ②): **짙은 남빛** `#62628F`(240° · S 31 · Y 0.397 — 오타비아 `484E63`(226.7° · 0.307) Y 0.09, 마테오 `7F85B2`(232.9° · 0.529) Y 0.13, 가스파로 23°, 코르넬리아 18° · Y 0.24, 라파엘레 둘째 면 `6E7A8F`(218°) 22°. 창 색조 239~243° · Y 0.387~0.449) — 보라 쪽으로 읽힐 수 있어 기본이 아니다.
- **노프리 대표 면(조끼)** — **규칙을 넘는 "흙 붉은 갈색"이 table35로는 없다**: 색조 0~40° · S ≤ 40%의 띠에 서른일곱의 갈색 면이 Y 0.30~0.69를 0.02~0.06 간격으로 채웠다(토마소 `7F5835` 0.368 · 에밀리오 `886F53` 0.448 · 라파엘레 `785540` 0.357 · 비토리오 `824E4B` 0.348 · 넬라 둘째 면 `A57365` 0.489 · 오르솔라 `8D5E63` 0.409 · 아델레 둘째 면 `7E6853` 0.420 · 마테오 둘째 면 `8F623F` 0.412 · 베네데토 둘째 면 `99693F` 0.440 · 페루초 `897264` 0.462 · 체칠리아 `C68B7C` 0.590 …). 붉은 쪽(345~0°)은 모데스토의 장밋빛(350° · 0.57)과 오르솔라 · 프루덴차가 막고, 남는 칸(350° · Y 0.49)은 장밋빛 분홍이라 "흙"이 아니다. 작업 0 ⑤가 `window-scan`으로 색조 0~60° × Y 0.30~0.80을 서른일곱에 다시 훑는다:
  - 붉은 갈색 칸(색조 0~30° · Y 0.30~0.55 · S 30~40%)이 **있으면** 그 칸의 가운데를 시안으로 굳히고(8262a) 판 116b-S0 ①은 막지 않는다(기본 = 그 값).
  - **없으면**(어림) 판 116b-S0 ①을 **막는 물음**으로 둔다 — 스케치 둘을 나란히: **(가) 흙 붉은 갈색 그대로 · 규칙 예외**(시안 `#8C6257` — 12.5° · S 38 · Y 0.416, 그림자 `#77534A`. 토마소 · 에밀리오의 누른 갈색(28~32°)에서 16~19° 붉은 쪽으로 떨어뜨림. 규칙에는 열 남짓의 갈색 면과 걸리고 — 표는 작업 0 ⑤ — 가름은 실루엣 · 맨 팔 · 소품 · 머리가 진다) **(나) 규칙을 넘는 바랜 황토**(`#9A9770` — 55.7° · S 27 · Y 0.584, 그림자 `#828060`. table35로 클라라 Y 0.10 · 체칠리아 둘째 면 0.085 · 아고스티노 0.10 · 토마소 20.3°. 다만 붉지 않고 같은 판 디아만테의 누런 조끼 `--di-vest` `#968650`(46° · 0.52)과 가깝다). 메인의 권함은 (가)(꾸러미의 색을 지키고 피할 이웃 토마소와 색조로 가장 멀다) — **사용자가 고르기 전에는 C1 · 생성을 하지 않는다**. 규칙을 고치는 길(예: "같은 판 · 피할 이웃 · 짝 줄"만 규칙으로)은 이 계획 밖이라 판에서 주석으로만 알린다(BACKLOG `116b-n` — 119b · 3막 앞).
- **소품 · 작은 면(규칙 밖, 점유 10% 아래)**: 노프리 머리털 `--nf-hair` 시안 `#857D72`(희끗한 잿밤빛 — `--an-hair` `#8E8A84`보다 따뜻하고 어둡다), 삽날 `--ce-tin` `#7F7B74` / `-sh`, 날에 묻은 흙 `--st-ground`, 자루 `--sc-knob`, 판자 `--parch-3` · 진흙 가장자리 `--st-wall`, 조끼 끈 선 색. 카탈도 머리털 · 수염 `--sa-hair`, 삿대 바랜 잿밤빛 나무 `#7A6E62` / `#665C52`(우고 바지 값 — 베네데토 지팡이의 밝은 `--sc-knob`과 갈림), 허리띠 선 색, 주머니 `--sa-belt` / `-sh`.
- 새 색은 명세 팔레트에 먼저(`--nf-vest` / `-sh` · `--nf-hair` · `--cd-tunic` / `-sh`. 접두 `--nf-` · `--cd-`는 Grep 0 — 작업 0 ②), 바이블 8절에 옮긴다(결정 195).

8263. **표정 새 줄 둘**(시안은 위 표 — 머뭇거림 · 따짐):
- 표의 줄(바이블 4절 표 + 명세만의 난처 — 작업 0 ⑥이 센다, 어림 48)과 새 둘끼리 **눈썹 · 눈 · 입 가운데 둘 이상이 다르다**(067 1710). 새 둘끼리는 셋 다 다르다(머뭇거림 `bar-low-thin|dot-side|pressed+line` · 따짐 `bar-thick-uneven|dot-front|line+tick`).
- 가까운 줄 — **머뭇거림**: 담담함(눈썹 비슷 — 눈꺼풀 눈 대 비낀 점 · 처진 선 대 문 입술), 고단함(눈썹 비슷 — 눈 · 입), 살핌(눈썹 높이 대 낮게 · 아래 점 대 옆 점 · 몰린 선 대 문 입술), 조심(눈썹 안쪽 들림 · 내리깐 눈 · 세로 네모). **따짐**: 뚝심(이어진 굵은 막대 대 높이가 다른 막대 · 눈가 주름 대 정면 점 · 넓은 선 대 짧은 선 + 보조개), 버팀(낮은 막대 · 속눈썹 점 · 넓은 선 + 턱 그림자), 자부 · 능청(작업 0 ⑥이 줄을 찾아 표로). 줄마다 다른 둘이 갈리는지 S0에서 표로 본다.
- **눈썹 들림은 굳은 확인이다**(085b 2450a · 106b 8063 · 111b 8123): 두 사람 모두 막대마다 안쪽 끝이 바깥 끝보다 높은 양 ≤ 0.03 Fh(스케치 ≤ 0.025 Fh). 카탈도의 "한쪽이 더 높음"은 막대 전체의 높이 차(0.02~0.05 Fh, INFO)이고 막대 안의 기울기가 아니다. 따짐이 의심 · 비웃음 · 화남으로 읽히면 높이 차를 줄이고, 머뭇거림이 슬픔 · 겁 · 토라짐으로 읽히면 입 아래 선을 지운다 — 스케치에서는 0장, 생성 뒤면 `Change:` 한 줄.
- 눈썹이 V자가 아니다. 화남은 쓰지 않는다. **두 사람 모두 뜬 눈(점)** — 감은 눈이면 깜빡임을 붙일 수 없다(7442). 이름 "머뭇거림" · "따짐"이 표에 없는지 Grep 0(있으면 다른 이름 — 8263a). 명세 표정 표에 먼저, 바이블 4절 표와 설명 한 줄에 옮긴다(C1).

8264. **눈 높이 — 굳은 확인**(사용자 판 111b 답 8147): 450×675 손질본에서 두 눈 점의 가운데 y의 평균 E ≤ 코 덩이(선 색 코 윤곽의 세로 범위)의 가운데 y N_mid. 스케치(S0)는 E ≤ N_mid − 4px. 눈썹 아랫끝과 눈 점 윗끝 사이는 INFO(111b2 S5′ — 사이가 길면 멍해 보인다). 걸리면 스케치는 0장 고침, 생성 뒤면 다시 그리기의 `Change:`(`His eyes sit higher, level with the middle of his nose.`) — 111b2처럼 0장으로 눈을 옮기는 길은 쓰지 않는다(옮긴 자리가 이음 · 눈썹 사이를 흔들었다 — 8172b · j).

8265. **프롬프트**:
- 파일 둘: `docs/style/prompts/116b-nofri.txt` · `116b-cataldo.txt`(둘 다 본보기 `111b-modesto.txt`, 한 장 길). 바꾸는 줄은 111b 8124의 목록(5 · 9 · 10 · 14 · 15 · 17 · 19 · 22 — `Subject:` · 구도 둘째(손의 자리) · 셋째(소품이 틀 안) · 둘째 항목 끝의 표정 문장 · 셋째 항목(디테일) · 다섯째 항목(칠) · 일곱째 Do not add · 색 첫째 줄)이고 **작업 2가 `111b-modesto.txt`의 실제 줄 번호를 다시 세어** 그 목록을 굳힌다(111b가 15행의 낱말을 고쳤다). 다시 그리기는 `-2` · `-3`(직전 그림을 넣는 `Change:` 한 줄). 모두 영어 · ASCII · 큰따옴표 없음, F11의 세 구절, 게임 · 작가 · 다른 작품 이름 없음. `Subject:`에 사연(결투 · 칙령 · 물길 다툼 · 삯 다툼 · 판)을 쓰지 않는다(034 막힘).
- 굵은 구절(시안 — 작업 2가 다듬되 **아래 "없어야 할 말"로 이미 걸렀다** — 다듬은 뒤 다시 Grep):
  - 노프리 `Subject:` `a lean, weathered vineyard tenant farmer of about fifty-five`. 머리 `his short grizzled grey-brown hair is cropped close and thin at the temples, and he is clean-shaven; nothing covers his head`. 몸 `his shoulders are narrow, his neck is thin and his cheeks are hollow, with a shadow under each cheekbone`. 옷 `a sleeveless vest of coarse earthen terracotta-brown wool, laced shut with short ties up to his collarbones and worn over bare skin, so both thin arms are bare from the shoulders; his hands are big and knuckly for his thin arms`(판 ① (나)면 `earthen terracotta-brown`을 `dusty khaki`로 — 8262). 소품 `a long-handled spade rests on his shoulder on the viewer's right: its broad, flat, round-ended iron head, dull with dry earth, lies behind the shoulder and shows clearly above it, pointing back and down, and his big hand on that side holds the wooden handle in front of his chest; his other hand, on the viewer's left, holds a short, thick wooden board for closing a water channel upright against his side at the height of his stomach, its lower edge dark with dried mud`.
  - 카탈도 `Subject:` `a broad-shouldered river ferryman of about forty-five`. 머리 `his thick, short dark curly hair and a short dark beard trimmed close along his jaw; nothing covers his head`. 몸 `a thick neck, a square jaw, broad shoulders and strong, thick bare arms`. 옷 `a plain short tunic of deep river-teal wool with a round neck, its short sleeves pushed up onto his shoulders so his arms are bare, belted at the waist with a plain dark leather belt`(판 ② 대안이면 `deep river-teal`을 `deep dusky indigo`로). 소품 `his hand on the viewer's right grips a long, smooth, thick wooden punting pole at the height of his chest; the pole leans outward, away from his head, at a clear slant, its blunt rounded upper end ending above his shoulder inside the picture with a margin, and its lower part runs straight down past the bottom of the picture; his other hand, on the viewer's left, rests on a small, flat, closed leather pouch hanging from his belt at his hip`.
- 표정 문장(둘째 항목 끝): 머뭇거림 `His eyebrows are two thin straight level bars set low, close above his eyes, both ends at the same height. His eyes are round dots glancing a little toward the viewer's left, set level with the middle of his nose. His mouth is a short closed straight line with the lips pressed in, and one very short level line just below it. His character shows in the expression: patient and holding back what he wants to say, not sad, not scared and not sulking.` 따짐 `His eyebrows are two thick straight level bars; the one on the viewer's left sits a little higher than the other, and each bar has both ends at the same height. His eyes are round dots looking straight at the viewer, set level with the middle of his nose. His mouth is a short closed straight line with one short upright crease at its corner on the viewer's right. His character shows in the expression: frank and firm, weighing what is fair, not angry, not mocking and not suspicious.`
- **없어야 할 말**(바꾸는 줄에서 Grep — 막는 구절 `No …` · `nothing …` · `no <말>` · `not <말>` · Do not add 목록 안 · 칠 줄의 hex는 세지 않는다, **낱말 앞머리로**):
  - 둘 다: 111b의 공통(`seal` · `wax` · `flame` · `fire` · `lantern` · `lamp` · `glow` · `blood` · `red` · `crimson` · `scarlet` · `knife` · `blade` · `glove` · `judge` · `duel`)과 083b 목록(명세 2063행 — `hammer` · `mallet` 포함), 그리고 `sword` · `weapon` · `spear` · `lance` · `pike` · `axe` · `club` · `mace` · `staff` · `stick` · `cane` · `walking` · `pilgrim` · `hat` · `cap` · `hood` · `apron` · `rope` · `cord`(노프리의 조끼 끈은 `laced shut with short ties`로만) · `chain` · `coin` · `gold` · `silver` · `jewel` · `earring` · `tattoo` · `bandage` · `scar` · `wound` · `sunburn` · `tan` · `grey-blue` · `slate`. `blade`가 `shoulder blade`를 막으니 삽은 `iron head`로만 쓴다.
  - 노프리: `shirt` · `beard`(`clean-shaven`만) · `moustache` · `mustache` · `straw` · `grape` · `vine`(Subject의 `vineyard`는 꼴이라 둔다 — 예외 한 줄) · `wine` · `purple` · `pitchfork` · `fork` · `scythe` · `sickle` · `hoe` · `shield` · `book` · `smith` · `anvil` · `rose` · `pink` · `khaki`((가)일 때만). (`sleeveless` · `spade` · `earth` · `mud` · `board` · `vest`는 그의 꼴이라 쓴다.)
  - 카탈도: `oar` · `paddle` · `anchor` · `net` · `fish` · `hook` · `harpoon` · `trident` · `knob` · `box` · `purse`(주머니는 `pouch`로) · `money` · `navy` · `indigo`(② 청록일 때) · `purple` · `violet` · `kerchief` · `scarf` · `vest` · `bald`. (`teal` · `pole` · `pouch` · `belt` · `beard` · `curly`는 그의 꼴이라 쓴다. `chest`는 몸의 자리 말로 쓴다 — 상자는 `box`로 막는다.)
- 일곱째 Do not add(시안): 노프리 `a shirt` · `a hat` · `a cap` · `a beard` · `a sword` · `a scabbard` · `any weapon` · `an axe` · `a pitchfork` · `a badge` · `an emblem` · `armor` · `gloves` · `jewelry` · `lettering` · `a wax seal` · `a flame` · `blood` · `an apron` · `grapes` · `a rope`. 카탈도 `a hat` · `a cap` · `a sword` · `a scabbard` · `any weapon` · `a spear` · `a hook` · `an oar` · `an anchor` · `a net` · `a walking staff with a knob` · `a badge` · `an emblem` · `armor` · `gloves` · `jewelry` · `an earring` · `lettering` · `a wax seal` · `a flame` · `blood` · `an apron` · `a rope` · `coins` · `a box`.
- 명세에 "계획 116b의 줄" 절(공통 · 사람마다 바꾸는 줄 · 새 색 · 표정 둘 · 판정 줄)을 더하고, 바이블 13.3 표의 "의뢰인" 줄은 그대로 쓴다(새 블록 없음).

8266. **판(굳은 확인과 눈 확인)**: 아래 "판" 절. 서른일곱에 견주는 문턱은 작업 0 ⑤가 잰 뒤 스케치 단계(0장)에서 맞추고, 맞출 수 없으면 그 줄을 어떻게 바꿀지 적고 멈춘다.
- 재기는 `docs/style/tools/clientmeasure.ps1`(표에 없는 사람은 `-Pal`), 손질은 `cutpocket.ps1`(닫힌 틈 — 노프리의 삽 자루 · 팔 · 목 사이, 판자 든 팔과 몸 사이 · 카탈도의 삿대와 팔 사이, 주머니 얹은 팔과 몸 사이) · `fitclient.ps1`(450×675). 모든 의뢰인 자는 450×675 손질본에서 잰다.
- 그림 준비(지우기 · 손질 · 재기 · 칠 옮김 · 판 합성)는 `sonnet` 하위 에이전트가 하고 **판 하나마다 새로** 부른다. 재기 출력은 `%TEMP%\bravi-116b\measure-<판>.txt`로 돌려 판정 줄만 받는다. 지시문에 "문서는 Edit로만"(106b2-3).
- 작업 도구는 `%TEMP%\bravi-111b\` · `%TEMP%\bravi-111b2\`(`gen.ps1` · `run-codex-*.ps1` · `color35` · `window-scan` · `s0measure` · `boards-s0` · `s1a\` · `s1b\` · `recolor-111b.ps1` · `s2\ms2.ps1`(C# 재기 — 111b2-5))를 `%TEMP%\bravi-116b\`로 복사해 이름 · 경로 · 사람 · 표지만 바꿔 쓴다. 복사한 뒤 박힌 `bravi-111b` 경로를 먼저 Grep 0(111b2-5), `gen.ps1`의 호출 폴더는 `nofri-1-plan116b` 꼴(111b2-4). 표지의 자(삽 · 삿대 · 주머니 · 판자 · 기울기)는 사람마다 새로 쓴다(111b-9 — 사본이 소품에 안 맞았다). 저장소 도구는 고치지 않는다(106b-8). 사본 폴더가 지워졌으면 저장소 `clientmeasure.ps1` 위에 새로 쓰고 작업 0 ④에 적는다.
- **카운터 윗선 자**(106b-4 · 111b): 450×675 손질본에서 판자 · 주머니 · 그것을 쥔 손 덩이마다 가운데 y ≤ 590 · 덩이 화소의 70% 이상이 y < 630. 삽 자루 · 삿대는 그림 아래로 나가는 것이 꼴이라 이 자에서 빼고, 그것을 **쥔 손**의 가운데 y ≤ 590만 본다.
- **블라인드 한 줄**(114b 8253에서 배움 — 막지 않음): S0 · S1의 눈 에이전트와 따로, 이름 · 직함 · 사연을 주지 않은 새 sonnet에게 장 하나씩 "직업 · 나이 · 성격 한 줄 짐작"을 받는다. 노프리가 농부 · 일꾼, 카탈도가 뱃사람 · 짐꾼 · 어부 쪽으로 읽히면 PASS, 대장장이 · 군인 · 순례자 · 수도사로 읽히면 S0 고침(0장)이나 판 116b의 물음으로.
- **메인은 장을 Read하지 않는다.** 사용자에게 보일 장은 `start`로 띄운다.

8267. **고름 — 판 116b-S0(①만 막을 수 있음) · 판 116b(막지 않음)**:
- **판 116b-S0**(작업 1 뒤, 생성 전): `%TEMP%\bravi-116b\board-S0.html` 한 장 — 스케치 셋(노프리 (가) · (나), 카탈도 청록. ② 대안 남빛은 카탈도 스케치의 칠만 바꾼 작은 장 하나), 카운터 합성(게임 크기), 짝 줄(아래 "판" 절 S0 ③), 갈색 면 서른일곱의 색조 × Y 점 그림(노프리 (가) · (나)의 자리 표시), 사연 첫 문장, 물음 셋과 기본값. 메인이 `start`로 띄우고 선택창으로 묻는다.
  - ① 노프리의 조끼 색 — 기본(권함) **(가) 흙 붉은 갈색 · 규칙 예외**, 대안 (나) 바랜 황토 · 규칙 통과, (다) 사용자가 말하는 색(작업 0 ⑤의 도구로 재어 다시 띄움). **8262의 "없으면"일 때만 막는다** — 답 전에는 C1 · 생성 0.
  - ② 카탈도의 웃옷 — 기본 "물빛 청록", 대안 "짙은 남빛". 막지 않음.
  - ③ 소품의 꼴(어깨에 멘 삽 · 옆구리의 판자 / 비스듬한 삿대 · 허리의 주머니)과 표정 둘 — 기본 "이대로". 막지 않음(반대하면 스케치 0장 고침 뒤 다시 띄움).
  - 답이 이 판에서 오면 생성 알림(8259)을 같은 자리에서 한다.
- **판 116b**(생성 · 넣기 뒤 — 111b 8126의 꼴): `%TEMP%\bravi-116b\board-116b.html` — 사람마다 카운터 합성, 노프리 곁에 토마소 · 에밀리오 · 베네데토 · 라파엘레, 카탈도 곁에 바르톨로 · 타데오 · 베네데토 · 빈첸차(전신), 굳은 확인 요약(PASS 수 · 넘긴 줄 · 칠 옮김), 블라인드 한 줄, 잰 색 겹침, 감은 눈 나란히, 맨 아래 서른아홉 한 줄. 띄우고 기다리지 않는다. 물음(기본은 모두 "이대로"): ① 노프리의 색 ② 카탈도의 색 ③ 얼굴 · 소품 ④ 노프리-토마소 · 카탈도-베네데토 · 카탈도-빈첸차의 갈림 ⑤ 눈 높이. 답에 따라 달라지는 것: ① · ②는 칠 옮김 0장(그림 · 감은 눈 장 · MANIFEST sha256의 덧계획 116b2), ③ · ④ · ⑤는 남은 몫 안의 생성 1장과 같은 덧계획.
- 버린 길: 사람마다 후보 둘 — 상한 4로는 다시 그리기가 0이 된다(085b 2453 · 111b 8126).

8268. **데이터 · 테스트**(아래 "테스트" 절):
- 의뢰 여섯마다 세 줄 — 1행 `load_steps`를 하나 올림(**`vineyard_1` · `vineyard_4` · `ferry_1` · `ferry_2`는 7 → 8, `vineyard_3` · `ferry_4`는 9 → 10**, 숫자와 `format` 사이 띄어쓰기 하나 — 085b 2457a), 마지막 ext_resource 줄 바로 다음에 `[ext_resource type="Texture2D" path="res://assets/art/clients/<nofri|cataldo>.png" id="<N>_portrait"]`:
  - `vineyard_1` · `vineyard_4` · `ferry_1` · `ferry_2`: `6_portrait`, 새 8행(7행 `5_stage` 다음).
  - `vineyard_3`: `7_portrait`, 새 9행(**8행 `6_timed` 다음** — `6_`이 이미 쓰였다).
  - `ferry_4`: `7_portrait`, 새 9행(8행 `6_stage` 다음).
  - `[resource]`의 `stage = ExtResource(...)` 줄 바로 다음에 `client_portrait = ExtResource("<N>_portrait")`. 다른 칸 0줄.
- 새 테스트 ID 없음. T77 · T167 ③의 표와 주석, T866 `BLINK_BOXES` 줄(8269), 의뢰인 찍기 31 → 33. `RENAMED` · `stage6_tests.gd` · `chapter_tests.gd` 0줄.
- **판정 · 뇌 · 채점 · 일정 · 상대 파일(`data/opponents/`) · 날 파일 · 이야기(`data/tales/`) · 장(`data/story/`) · `data/day_schedule.tres` · `scripts/` · `tests/duel_stats.gd` · `tests/story_tables.gd` · `tests/impact.psd1` · 골든 · 노트 0줄.**

8269. **깜빡임 — 넣는다**(G10의 길, 생성 0장 — 111b 8128과 같은 까닭: 두 사람 모두 뜬 점 눈, 서른일곱 가운데 스물넷이 깜빡임, 도구 · 판정 꼴(`docs/plans/G10-blink-all.md` 70~81행 W1 · W2)이 있음, T866은 장이 있는 사람만 봄(7445) — 막지 않음):
- 꼴: 7442 · 7443, 시작 값은 굵기 6 · 선 색은 **눈 점의 가장 어두운 쪽 화소**(111b-7 — 중앙값에서 시작하면 `allow_hits=other`가 13 · 20). **노프리는 옆으로 비낀 점**이라 감은 선을 점이 있던 자리(가운데가 아님)에 두고, 문 입술 아래 선 · 눈썹은 `-Protect`. **카탈도는 높이가 다른 눈썹** — 덮개 상자를 두 눈 따로 잡아 눈썹이 상자에 들지 않게.
- 차례: 그림을 게임에 넣은 뒤(작업 6) W1(덮개 · `-Verify`) → W2(눈 판정 — 다른 새 sonnet, 다섯 물음 ⓐ~ⓔ, ⓓ에 노프리 "졸음 · 눈 흘김으로 읽히지 않는가" · 카탈도 "윙크로 읽히지 않는가") → 고침 한 번(W3) → 두 번 걸리면 그 사람은 **깜빡임 없음**(BACKLOG 116b-n — G10 7448의 길). 생성으로 고치지 않는다.
- 파일: `docs/style/tools/blink-<nofri|cataldo>.psd1`, `assets/art/clients/blink/<이름>.png`(저장소 경로의 덮개로 다시 돌린 `final.png`가 W1의 것과 sha256 같음), `tests/ambient_motion_tests.gd` `BLINK_BOXES`에 이름순 — `"cataldo.png"`는 26행 `"bruno.png"` 뒤, `"nofri.png"`는 38행 `"nella.png"` 뒤 — `Rect2i(x0, y0, x1 − x0 + 1, y1 − y0 + 1)`(W1 allow 합), MANIFEST의 blink 줄 모음(`blink/modesto.png` 줄 아래).

8270. **확인 — Q01의 꼴**(아래 "확인" 절): 자동 확인은 메인이 `tests/check.ps1 -Turn arttools -Budget 300`을 **전경으로**(`$env:BRAVI_CHECK_FG_SEC='480'`) 돌려 요약만 읽는다. `PARTIAL`이면 같은 명령을 다시. verifier는 부르지 않는다. 의뢰인 찍기는 check.ps1이 고르지 않으니 판 S5의 playtester. 새 PNG의 `.import`(그림 둘 · 감은 눈 둘)는 첫 check의 가져오기가 만들고, **커밋할 트리(`.import` 포함)에서 `-Full`을 한 번 더**. UI 장은 이 의뢰를 세우지 않으니(`ui_shots.gd`에 `vineyard` · `ferry` 0) SAME이어야 한다 — DIFF면 111b 8129의 길(새 sonnet이 바탕 장과 기계로 견줘 2387a의 세 상자 안이면 누출로 받아 8270a에 적고, 밖이면 멈춘다).

8271. **걸리면**:
- ① 굳은 확인에 걸린 줄을 눈 에이전트가 "자의 한계"라 하면 메인이 넘기고 판 116b와 덧줄에 적는다. **넘기지 않는 줄**: 두 사람의 "붉은 덩이 0"(단 111b 8137처럼 3~6화소 폭의 어두운 선 가장자리뿐이고 V ≥ 0.40의 붉은 화소 0이면 눈으로 받는다 — 그 수를 적는다) · 눈썹 들림 · 눈 높이(8264), 노프리의 "토마소와 갈림"(토마소 부류 0) · "셔츠 없음" · "삽날이 넓적함", 카탈도의 "빈첸차와 갈림"(밧줄 · 쪽잿빛 · 황토 부류 0) · "베네데토와 갈림"(삿대 기울기 ≥ 15°) · "수염 있음", 카운터 윗선 자.
- ② 대표 면의 **잰 색만** 걸리면(꼴은 통과) 다시 그리지 않고 칠을 옮긴다(바이블 13.8 — `recolor-111b.ps1`의 사본 `recolor-116b.ps1`에 색 값만, 0장). 테두리 · 살 · 머리털 · 소품은 건드리지 않는다. 옮긴 뒤 같은 판을 다시 잰다. 카탈도의 청록과 노프리의 (가)는 이 길이 기본이다(창이 좁거나 규칙 밖의 약속 값).
- ③ 아니면 다시 그리기(8259 — 직전 그림과 `Change:` 한 줄, `-2` · `-3`의 `Change:` 줄도 8265의 없어야 할 말을 Grep). 노프리: 삽날이 도끼 · 창 → `The spade head is broad, flat and rounded, resting behind his shoulder.`, 셔츠가 생김 → `He wears no shirt under the sleeveless vest; his arms and the base of his neck are bare.`, 손이 작음 → `His hands are clearly big for his thin arms.`, 슬픔 · 겁 → `He looks patient and quiet, not sad.`. 카탈도: 삿대가 지팡이 · 창 → `The pole is thick and plain, leaning at a clear slant, with a blunt rounded end.`, 주머니가 돈주머니로 들림 → `His hand rests on the pouch, which hangs from his belt.`, 화남 · 의심 → `He looks frank and calm, not angry or suspicious.`. 둘 다 눈이 낮음 → 8264의 `Change:`. 화풍이 어긋나면 `basis/client-benedetto.png`를 둘째 그림으로 더한다 — 가를 이웃(토마소 · 에밀리오 · 바르톨로 · 타데오 · 빈첸차)의 그림은 넣지 않는다(닮게 끌린다).
- ④ 몫 안에서 넘지 못한 사람은 그림을 두지 않는다 — 그 의뢰는 `NO_PORTRAIT`에 남고 찍기 줄도 그대로, BACKLOG 116b-n. 다른 사람은 그대로 넣는다. 119b의 몫을 당겨 쓰지 않는다.

8272. **커밋의 차례**: C0p(계획 — 메인) → [판 116b-S0의 답 — ①이 막을 때] → C1(견본 스케치 · 명세 · 바이블 · 프롬프트, 생성 0 · Godot 0) → [생성 — 호출 전후 `git status` 깨끗] → C1b · C1c(다시 그리기 프롬프트 — 쓸 때만, **그 호출 전에** 덧커밋) → C2(그림 · 감은 눈 장 · `.import` · 원본 · 덮개 · 기록 · 의뢰 여섯 · 테스트 — V3 `-Full` OK 트리) → C3(문서). 생성이 도는 동안 저장소를 고치지 않는다 — 넣기 · 깜빡임 · 데이터 · 테스트(작업 6~8)는 모든 생성 · 다시 그리기 · 칠 옮김이 끝난 뒤다. 판 116b-S0 ①의 답이 (나)면 C1의 프롬프트 · 명세 · 바이블 팔레트가 그 값으로 들어간다(C1 앞이라 덧커밋 없음).

8273. **애셋 기록**: `assets/MANIFEST.md` 의뢰인 절에 두 줄(`art/clients/modesto.png` 줄 뒤 — 파일 · 쓰는 의뢰 · 450×675 · `generated` · 원본 `docs/style/basis/client-<이름>.png` · 프롬프트 · thread · 손질(칠 옮김을 했으면 그 색) · sha256 · 굳은 확인의 PASS/넘긴 줄 · 밉맵 끔)과 blink 줄 둘(`blink/modesto.png` 줄 뒤 — 상태 `edited`, 출처 = 원 그림 + `facetouch.ps1` + 덮개, sha256, "눈 상자 밖 바뀐 화소 0 · 알파 같음 · 깜빡임 장(116b)"). 원본 둘을 `docs/style/basis/`에 올리고 `basis/README.md`에 한 줄씩("메인이 대신 고름 — 116b"). `docs/style/GENERATION.md` 끝에 "계획 116b" 절(몫 · 호출 · 재기 · 칠 옮김 · 배운 것 — `gen-log.md`에서 옮김). 바이블 4절 "의뢰인" 문단 끝에 둘의 한 줄, 표정 설명 한 줄, 8절 팔레트(`--cc-lemon` 줄 뒤)에 새 색, 쓸 만한 배운 것이 있으면 13.8에 한 줄(특히 8262의 "갈색 띠가 찼다"). `docs/style/tools/README.md`는 고치지 않는다(106b-8). `docs/style/act2-faces.md` 259행 · 282행 "쓰는 파일" 줄 끝에 "— **116b 끝**(결정 8258, 그림 `nofri.png` / `cataldo.png`)" 한 구절씩(C3, 덧붙임만 — 106b가 단 꼴. 111b의 212 · 235행은 BACKLOG 111b-10대로 뼈대의 몫이라 건드리지 않는다).

## 판

작업 폴더 `%TEMP%\bravi-116b\`. 판의 장은 sonnet 에이전트가 만들고, 메인은 판정 줄만 받는다.

| 판 | 무엇을 나란히 | 굳은 확인(수) | 눈 확인(새 sonnet 에이전트 — S5만 playtester) |
|---|---|---|---|
| **S0** 스케치(0장) | ① 스케치(노프리 (가) · (나), 카탈도 청록 + 남빛 칠 장)를 카운터 방 합성(의뢰인 자리 (80, 120) 300×450)에 서른일곱 의뢰인과 한 줄로. ② 한 색 실루엣 줄. ③ 짝 줄 — 노프리 · 토마소 · 에밀리오 · 베네데토 · 라파엘레 · 브루노 · 안셀모 · `basis/diamante-front.png` · `lamberto-front.png` / 카탈도 · 바르톨로 · 타데오 · 아델레 · 실비오 · 베네데토 · 브루노 · `basis/vincenza-front.png` · `rosanna-front.png` / 노프리 · 카탈도 · 모데스토(같은 2막 손님). ④ 표정 둘과 표의 모든 줄 | 054의 ⓐ 얼굴 높이(클라라 · 비토리오 평균 ±15%) · ⓒ 틀(위 4줄 · 위쪽 450행 좌우 4열 불투명 0 — 삽날 · 삿대 윗끝 포함, 여유 ≥ 16px) · ⓓ 구멍 0 · ⓔ 얼굴 상자 안 소품 0 · 대표 면(8262) · 표정의 둘 이상 다름(8263) · 눈썹 들림 ≤ 0.025 Fh · 눈 높이 E ≤ N_mid − 4px(8264) · 카운터 윗선 자(8266) · 사람마다의 표지(아래) | 둘이 서른일곱과 섞이지 않는다. 노프리가 마르고 손 큰 늙은 소작인으로 읽히고 토마소 · 에밀리오 · 베네데토와 한눈에 다르며, 삽이 땅 파는 연장으로(도끼 · 창 아님), 판자가 물꼬 판자 · 널빤지로(방패 · 책 아님) 읽힌다. 카탈도가 어깨 넓은 뱃사공으로 읽히고 바르톨로 · 타데오 · 베네데토 · 빈첸차와 한눈에 다르며, 삿대가 창 · 지팡이가 아니라 배를 미는 긴 장대로, 주머니가 허리에 단 주머니로 읽힌다. 소품이 실제로 쓰이는 꼴(8145). 블라인드 한 줄(8266) |
| **판 116b-S0** 띄움(8267) | `board-S0.html` | — | 메인이 `start` · 선택창. ①이 막을 때는 답을 기다린다 |
| **S1a** 노프리 · **S1b** 카탈도(생성 뒤, 사람마다 — 8259의 차례) | 생성 원본 · 지운 장 · 450 손질본 · 카운터 합성, 그 사람의 짝 줄(S0 ③) | 034 작업 4(H3 · H4 · H5 · K1 · K2′ · K3′ · K5 · K6 · G8) + S0의 줄을 잰 색으로 + d2 20화소 이상 덩이 0(필요하면 `cutpocket.ps1`) + 눈썹 들림 ≤ 0.03 Fh + 눈 높이 E ≤ N_mid + 카운터 윗선 자 + 사람마다의 표지 | 노프리: 머뭇거림 — 말을 삼키는 참는 사람, 슬픔 · 겁 · 토라짐 · 졸음으로 읽히지 않는다. 카탈도: 따짐 — 따지는 · 곧은 사람, 화남 · 비웃음 · 의심으로 읽히지 않는다. 둘 다 칼 · 피 · 글자 · 모자 · 앞치마 · 밧줄 없음, 눈이 뜬 점, 눈이 낮아 멍해 보이지 않는다(8264). 블라인드 한 줄 |
| **W1 · W2** 감은 눈(8269 — 0장) | G10 계획 70~81행 그대로: 덮개 · `-Verify` 세 값 · `look\<이름>-face.png` · `-game.png` | `-Verify` `outside_changed=0 · foreign_color=0 · allow_hits=other:0,protect:0` | ⓐ~ⓔ 다섯 물음(G10 W2) + 8269의 ⓓ 덧물음. 판정 줄 붙임 / 고침 / 뺌 |
| **판 116b** 띄움(막지 않음 — 8267) | `board-116b.html` | — | 메인이 `start`로 띄우고 기다리지 않고 작업 6으로 간다(감은 눈 칸은 작업 7 뒤에 채워 다시 띄움). 답이 오면 8267의 길 |
| **S5** 게임(작업 9 — playtester) | 의뢰인 찍기 서른셋(창 — `-Shots`) | `RESULT: OK (CLIENT SHOTS OK 33, 1280x720, …)`, `portrait,` 33줄이 모두 (80, 120) 300×450 ± 2 | `counter-nofri` · `counter-cataldo` 두 장: 이름 글 · 말풍선과 다투지 않는다, 삽날 · 삿대 윗끝 · 머리 윗끝이 위 벽 줄에, 판자 · 주머니 · 쥔 손이 카운터 앞 띠(y 540)에 묻히지 않는다, 삿대가 이름 글과 겹치지 않는다, 눈이 코 중간보다 낮아 보이지 않는다. `RESULT:`가 실패면 C2 전에 고친다. 눈에 걸린 것은 그림을 바꾸지 않고 HANDOFF_BOARDS의 판 116b 줄로 |

**사람마다의 표지**(S0 · S1의 굳은 확인. 문턱은 작업 0 ⑤의 표로 고친다. 부류는 **가장 가까운 부류가 이기는** 꼴(106b-6), 살빛 · 나무와 겹치는 부류는 그 확인에서 빼고 덧줄에 적는다 — 085b 2452a의 꼴):
- **노프리**: 대표 면(조끼)의 잰 색이 판 ①의 값 ± (색조 4° · Y 0.03)(밖이면 칠 옮김). **토마소와 갈림**: 토마소 조끼 부류(`7F5835`) · 셔츠 부류(`BAA382`) 덩이 0(① (가)일 때 조끼가 토마소 부류로 잡히면 칠 옮김 — 넘기지 않음). **에밀리오와 갈림**: `886F53` 덩이 0. **셔츠 없음**: 조끼 목둘레 위 · 겨드랑이에 천 덩이 0, 어깨 아래 맨 팔 살 덩이 둘. 머리 위에 머리털 부류 밖 덩이 0(쓰개 없음), 수염 부류 0. **삽날**(`--ce-tin` 부류) 덩이 1 · 폭 ≥ 0.5 Fw · 폭 ÷ 높이 ≥ 0.6(넓적한 날 — 도끼 · 창 막음) · 얼굴 상자와 겹침 0 · 틀 여유 ≥ 16px. **판자**(`--parch-3` 부류) 덩이 1 · 허리 높이(턱 + 1.0 Fh 아래) · 카운터 윗선 자 · 얼굴 상자 밖. 큰 손: 손 살 덩이 폭 ÷ Fw INFO(어림 ≥ 0.45). 붉은 덩이 0, 신호 구역 덩이 0.
- **카탈도**: 대표 면(웃옷)의 잰 색조 169~177.5° · Y 0.415~0.433(② 대안이면 239~243° · 0.387~0.449 — 8262, 밖이면 칠 옮김). **빈첸차와 갈림**: 쪽잿빛 부류(`--vc-slate` `535A64`) · 황토 앞치마 부류(`--vc-apron` `9E6A50`) · 밧줄 부류(`--vc-rope` `A08C68`) 덩이 0. **바르톨로 · 타데오와 갈림**: `687680` · `4A5B62` 부류 덩이 0. **수염 있음**: 턱 아래 · 볼 아래 머리털 부류(`--sa-hair`) 덩이 ≥ 1. 머리 위 머리털 부류 밖 덩이 0. 맨 팔: 어깨 아래 살 덩이 둘. **삿대**(`#7A6E62` 부류) 덩이 1 · 곧음(중심선 잔차 ≤ 3px) · 세로에서 기울기 15~30°(**베네데토의 ≤ 10°와 가름** — 넘기지 않음) · 길이 ≥ 1.5 Fh · 윗끝 틀 여유 ≥ 16px · 얼굴 상자와 겹침 0 · 쥔 손 가운데 y ≤ 590. **주머니**(`--sa-belt` 부류) 덩이 1 · 허리 높이 · 카운터 윗선 자 · 얼굴 상자 밖. 눈썹 두 막대의 높이 차 INFO(0.02~0.05 Fh). 붉은 덩이 0, 신호 구역 덩이 0.
- 문 입술 아래 선 · 보조개 선 · 비낀 눈은 눈 확인(작은 선이라 재지 않는다).

## 테스트(결정 8268 — 새 ID 없음)

| ID · 파일 | 고침 |
|---|---|
| T77 · `tests/counter_art_tests.gd` `PORTRAITS`(9~65행) | 64행 뒤(65행 `}` 앞)에 한 줄(탭 하나로 들여 씀): `"vineyard_1.tres": "nofri.png", "vineyard_3.tres": "nofri.png", "vineyard_4.tres": "nofri.png", "ferry_1.tres": "cataldo.png", "ferry_2.tres": "cataldo.png", "ferry_4.tres": "cataldo.png",` |
| T77 · 같은 파일 66 · 69 · 72행 | 66행 끝 "(111b가 다시 비웠다)" → "(116b가 노프리 · 카탈도의 여섯을 옮겼다 — 남은 rite_lamberto는 109b2)". 69행 → `## 116이 노프리 · 카탈도의 여섯(vineyard_1 · 3 · 4, ferry_1 · 2 · 4)을 더했고 116b가 그림을 넣어 PORTRAITS로 옮겼다(결정 3044 · 8258).` 72행 → `const NO_PORTRAIT: Array[String] = ["rite_lamberto.tres"]`(타입 그대로) |
| T167 ③ · 같은 파일 73 · 74행 | 74행 `NEW_THREE` 끝(`"concetta.png"` 뒤)에 `, "nofri.png", "cataldo.png"`. 73행 끝 "… 111b의 둘." → "… 111b의 둘, 116b의 둘." |
| T167 ① · 같은 파일 71행 `RENAMED` | 고침 0 |
| T866 · `tests/ambient_motion_tests.gd` 21~46행 `BLINK_BOXES` | 붙인 사람만 이름순 한 줄씩(8269): `"cataldo.png": Rect2i(…)`는 26행 `"bruno.png"` 뒤, `"nofri.png": Rect2i(…)`는 38행 `"nella.png"` 뒤. 붙이지 않으면 고침 0 |
| T176 · T198 ⑨ | 고침 0 — 폴더의 PNG를 다 보고(d2), `NO_PORTRAIT` 밖의 여섯이 그림으로 센다 |
| 찍기 · `tests/client_shots.gd` 41행 뒤 | 두 줄 — `["counter-nofri", "res://data/commissions/chains/vineyard_1.tres"],` · `["counter-cataldo", "res://data/commissions/chains/ferry_1.tres"],`. 3행 머리 주석 "의뢰인 서른하나" → "의뢰인 서른셋", "… 111b가 둘을 더했다" → "… 111b가 둘을, 116b가 둘을 더했다" |
| 찍기 · `tests/run_client_shots.ps1` 6 · 7 · 8 · 27행 | `$count = 33`. 6행 "(31 shots -plan … plan 111b two)" → "(33 shots -plan … plan 111b two, plan 116b two)", 7행 "CLIENT SHOTS OK 31" → "33" · "thirty-one" → "thirty-three", 8행 "thirty-one" → "thirty-three"(ASCII · BOM 없음) |

## 작업 목록

차례대로 한다. 완료 확인은 메인의 diff · 파일 읽기, 재기 도구의 판정 줄, check.ps1의 요약이다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기**(고치지 않는다). ① 가지 `art-116b`, `git status` 깨끗, 머리 `b938eb2` 또는 그 뒤의 계획 커밋(C0p), 전제의 check OK 요약 줄. `git log --oneline --first-parent -15`로 이 가지가 담은 곁 계획과 뼈대 116 · 116c를 적는다. 8258의 `git diff 3569c90 b938eb2 -- …`가 `pasqua_shelf`의 그림 줄 둘 · `PORTRAITS`의 `pasqua_shelf` 항목을 보인다. 여섯 의뢰의 `client_name` · ext_resource id · `load_steps` · sub_resource 수 · `stage =` 줄을 Grep(근거 표와 같은가 — 특히 `vineyard_3`의 `6_timed`와 `ferry_4`의 `6_stage`). ② 이 나무와 공용 `stage6-content`(`git grep` — 읽기만)에서 8258~8273 · `nofri.png` · `cataldo.png` · `--nf-` · `--cd-` · `116b-` · `머뭇거림` · `따짐`이 없는가. ③ `~/.codex/config.toml`의 해시, 의뢰인 서른일곱 · `basis/` 짝 그림(디아만테 · 람베르토 · 빈첸차 · 로산나 전신)의 SHA-256. ④ 도구 사본(8266)과 박힌 경로 Grep 0, 감싸개는 넣는 그림의 해시 · `git-before.txt` · `git-after.txt` · `-TimeoutSec 170`, 한 장 꼴 — 안에서 `docs/style/tools/run-codex.ps1`을 `&`로 부른다. ⑤ **서른일곱의 표와 창**(sonnet 에이전트): `table35.txt`의 줄은 ③의 해시가 `%TEMP%\bravi-111b2\hashes-before.txt`(없으면 `bravi-111b\hashes-now.txt`)와 같으면 그대로 쓰고 `modesto` · `concetta`와 짝 전신 넷(INFO)만 새로 잰다. 8262의 시안 넷((가) · (나) · 청록 · 남빛)과 그림자의 규칙 판정, `window-scan`으로 노프리 조끼(색조 0~60° × Y 0.30~0.80)와 카탈도 웃옷(색조 150~260° × Y 0.30~0.60)의 통과 창, 가장 얇은 여유, 표지의 문턱을 수로. ⑥ 바이블 4절 표 · 명세에만 있는 표정 줄을 센다(어림 48), 머뭇거림 · 따짐과 줄마다 다른 칸 수. ⑦ `check.ps1 -DryRun`("확인" 절) | `%TEMP%\bravi-116b\task0.md` | 일곱 답이 기록에 있다. ⑤의 창으로 판 116b-S0 ①이 막는지가 정해진다(8262 — 덧줄 8262a). 시안이 붙으면 옮긴 값과 까닭. 넘을 수 없는 문턱이 있으면 그 줄을 어떻게 바꿀지 적고 멈춘다 |
| 1 | **견본 스케치와 판 S0 · 판 116b-S0**(0장). `docs/style/samples/116b-clients.html` — 스케치 둘(노프리는 `111b-clients.html`의 모데스토 몸 · 걷은 팔에서 셔츠를 걷어내고 조끼, 카탈도는 `087b-clients.html`의 타데오 손 · 걷은 팔을 굵게, 220×390 틀) + 노프리 조끼 칠 둘 · 카탈도 칠 둘의 토글. `docs/style/tools/bake026.ps1`로 `docs/style/generated/in/116b-in-client-<nofri\|cataldo>.png`(1024×1536, 바탕 `#D8D8D8`, 로컬 — 노프리는 판 ① 답의 칠로 다시 굽는다). 판 S0(sonnet 준비 · sonnet 눈 · 블라인드). 시안의 색 · 표정 줄 · 표지 문턱 · 소품 자리(8260 · 8261의 고침)를 고친다. 그 뒤 `board-S0.html`을 만들어 메인이 띄우고 묻는다(8267) | 견본 하나, 로컬 `in/116b-*` 둘, `board-S0*.png` · `board-S0.html` · `measure-S0.txt` | 판 S0의 굳은 확인과 눈 확인을 스케치 둘이 넘는다. 판 116b-S0 ①의 답(막을 때)이 `gen-log.md`에 있다 |
| 2 | **명세 · 바이블 · 프롬프트**. 명세 팔레트 표(`--cc-lemon` 줄 뒤 — Grep)에 `--nf-vest` / `-sh` · `--nf-hair` · `--cd-tunic` / `-sh`(판 ① · ②의 답 값), 명세 끝(114b의 줄 뒤)에 "계획 116b의 줄" 절(공통 · 사람마다 바꾸는 줄 · 새 색 · 표정 둘 · 판정 줄 — 판정 줄의 수치는 이 계획의 값 그대로, ① (가)면 "규칙 예외 — 사용자 답"을 적음), 바이블 4절 표(`너스레` 줄 뒤) 두 줄 · 설명 한 줄 · "의뢰인" 문단 끝의 둘, 8절 팔레트(`--cc-lemon` 뒤) 새 색. 프롬프트 둘(8265) | `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md`, `docs/style/prompts/116b-nofri.txt` · `116b-cataldo.txt` | ASCII · 큰따옴표 0 · 금지 이름 0 · 8265의 없어야 할 말 0(Grep — 낱말 앞머리, 적어 둔 예외 둘만). 바꾸지 않은 블록이 `111b-modesto.txt`와 글자까지 같다(diff — 바뀐 줄이 8265의 목록뿐). F11 세 구절. `docs/style/tools/check027.ps1`의 못 찾은 수가 HEAD와 같다(111b-8 — 0이 아니어도 새로 생긴 것 0). 마른 실행(`-DryRun`)의 명령에 `gpt-6.2-sol` · `high` · `read-only`, `--image` 하나. 판정 줄의 수치가 이 계획과 같다 |
| 3 | **C1 커밋** — 1 · 2의 파일(생성 0 · Godot 0) | — | `git status` 깨끗 — 생성 전 조건 |
| 4 | **알림 → 생성 2장**(8259의 차례 — 노프리 → 카탈도). 첫 호출 전에 장 수를 알린다(판 116b-S0의 자리에서 했으면 다시 하지 않는다). 호출마다 `gen-log.md`에 먼저 적는다. 한 장이 나오면 지우기 → `cutpocket.ps1`(필요하면) → `fitclient.ps1` 450×675 → 칠 옮김(필요하면 — 8271 ②) → 판 S1(그 사람, 새 sonnet + 블라인드). 걸리면 8271(칠 옮김 → 다시 그리기, 상한 4 안). **다시 그리기 프롬프트(`-2` · `-3`)는 그 호출 전에 C1b · C1c로 덧커밋**. 그 밖에는 저장소를 고치지 않는다 | 로컬 `docs/style/generated/116b-<이름>.png`, 작업 폴더의 손질본 · `measure-S1<a\|b>.txt` · `board-S1<a\|b>.png` · `gen-log.md` | 판 S1a · S1b의 판정 줄. 호출 전후 `git status` 깨끗 · 설정 해시 같음. 쓴 장 ≤ 4 |
| 5 | **판 116b 띄움**(8267). sonnet 에이전트가 `board-116b.html`을 만들고 메인이 `start`로 띄운다. 기다리지 않는다 | `%TEMP%\bravi-116b\board-116b.html` | 띄웠다는 기록이 `gen-log.md`에 있다 |
| 6 | **그림을 게임에**. 손질본 → `assets/art/clients/<nofri\|cataldo>.png`(판에서 본 장과 같은 해시), 원본 → `docs/style/basis/client-<이름>.png`, `basis/README.md` 두 줄, `assets/MANIFEST.md` 두 줄, `gen-log.md`를 `docs/style/GENERATION.md` "계획 116b"로(8273) | 위 파일 | 해시 대조. 기존 의뢰인 서른일곱 · 짝 전신의 해시가 작업 0 ③과 같다 |
| 7 | **감은 눈 장**(8269 — W1 → W2 → 필요하면 W3, 0장). 붙인 사람만 덮개 · 장 · MANIFEST blink 줄. 저장소 경로로 다시 돌린 `final.png`의 sha256이 W2가 본 장과 같다 | `docs/style/tools/blink-<이름>.psd1`, `assets/art/clients/blink/<이름>.png`, MANIFEST | `-Verify` 세 값 0, W2 판정 줄 "붙임"(아니면 깜빡임 없음과 까닭을 `gen-log.md`에) |
| 8 | **데이터 · 테스트**(구현자 — Sonnet, Edit로만, 다시 읽지 않기, 세션 폴더 밖이라 고칠 범위를 한 번 Read, 새 이름 Grep). 의뢰 여섯(8268의 세 줄 — 지시문에 파일마다의 `load_steps` 새 값(넷은 8, `vineyard_3` · `ferry_4`는 10) · 새 줄의 자리(넷은 8행 / 둘은 9행) · id(넷은 `6_portrait` / `vineyard_3` · `ferry_4`는 `7_portrait`) · 그림 파일을 근거 표로 못박고, "숫자와 `format` 사이 띄어쓰기 하나", "`client_portrait`는 `stage =` 줄 바로 다음"), "테스트" 절의 표 | `data/commissions/chains/vineyard_1.tres` · `vineyard_3.tres` · `vineyard_4.tres` · `ferry_1.tres` · `ferry_2.tres` · `ferry_4.tres`, `tests/counter_art_tests.gd` · `ambient_motion_tests.gd`(붙였을 때) · `client_shots.gd` · `run_client_shots.ps1` | 의뢰마다 diff 세 줄, 1행을 메인이 `load_steps=(8\|10) format=3`으로 Grep(여섯 — 10은 `vineyard_3` · `ferry_4` 둘), `_portrait` id가 파일 안에서 하나씩(Grep). 테스트 diff가 표 · 주석 · 찍기 줄뿐. `run_client_shots.ps1`은 ASCII · BOM 없음. `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `data/commissions/variants/pasqua_shelf.tres` · `tests/golden/` · `tests/chapter_tests.gd` · `tests/story_tables.gd` · `tests/impact.psd1` diff 0 |
| 9 | **V1 → `.import` 봄 → V2(판 S5) → V3 `-Full` → C2 커밋**("확인" 절). C2 = 그림 둘 · 감은 눈 장(붙인 만큼) · `.import` · 원본 둘 · 덮개 · `basis/README.md` · MANIFEST · GENERATION.md · 의뢰 여섯 · 테스트(다시 그리기 프롬프트는 C1b · C1c에 이미). V3 뒤에 트리를 고치면 V3를 다시 | — | "확인" 절의 기대 요약. C2의 트리가 V3가 OK를 낸 트리와 같다 |
| 10 | **문서 → C3 커밋 → 멈춤**. 아래 "커밋" 절의 C3. 곁 세션의 HANDOFF에 "합칠 수 있음 · 끝 커밋"을 적고, 다음 곁 계획은 사용자가 고른다(109b2 · 114b2 · 109b4 · G06b · 판 116b의 답이 부르면 116b2 — 119b는 뼈대 119 커밋이 이 나무에 든 뒤) | 문서 | `check027.ps1`의 못 찾은 수가 C1 때와 같다. 10장 형식의 보고. `git status` 깨끗 |

## 확인(결정 8270 — 메인의 check.ps1 · S5만 playtester)

명령은 모두 `C:\godot\bravi-arttools`에서, check.ps1은 전경(PowerShell timeout 600000)이고 요약만 읽는다. 매 명령 앞에 `$env:BRAVI_CHECK_FG_SEC='480'`.

- **작업 0 ⑦**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -DryRun` → Godot 0. `check:` 줄의 바탕(전제의 합친 트리 check가 OK면 그 트리)과 바뀐 경로를 적는다.
- **V1**(작업 8 뒤): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Budget 300` → 기대 요약: `import: OK`, 고른 테스트 ALL PASS(`counter_art_tests`(T77 · T167 · T176) · `stage6_tests`(T198 ⑨) · `ambient_motion_tests`(T866 · T875) · 의뢰 폴더를 읽는 테스트 — 수는 그 실행의 고름 줄 그대로), `storygold` · `storygold100` SAME, UI(`counter-*` · `select-*`) SAME, 마지막 줄 `CHECK: OK`. `PARTIAL`이면 같은 명령을 다시. 끝나면 메인이 `git status`로 새 `.import`(그림 둘 · 감은 눈 장)를 보고 `uid=` · `mipmaps/generate=false`를 Grep(`assets/art/clients/modesto.png.import`와 같은 꼴).
- **V2 = 판 S5**(playtester): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받은 뒤 이름을 넘긴다. playtester는 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_client_shots.ps1 -Shots %TEMP%\bravi-116b\shots`를 한 번(창) 돌려 `RESULT: OK (CLIENT SHOTS OK 33, 1280x720, …)`와 `portrait,` 33줄이 (80, 120) 300×450 ± 2인지 보고, `counter-nofri.png` · `counter-cataldo.png`를 "판" 절 S5의 눈 확인으로 본다. 끝나면(실패해도) 메인이 `-Release`. `sleep` 폴링 없음.
- **V3**(C2 직전, `.import`가 든 마지막 트리): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Full -Budget 300`을 OK까지(PARTIAL이면 다시) → 기대 요약: 테스트 ALL PASS(수는 전제의 합친 트리 check와 같음 — 새 ID 0) · 스모크 · 카운터 · 걷기 골든 SAME · 상대 · 패턴 · UI SAME · `CHECK: OK`. 이 트리로 C2를 만든다. C3는 문서만이라 더 돌리지 않는다.
- 돌리지 않는 것: verifier · 봇 단계(새 상대 · 새 규칙이 아니다) · `-Long`(그림 칸은 걷기 · 기록에 닿지 않는다 — 골든에 그림 칸 0) · 녹화(깜빡임은 T866 · T875가 덮는다).
- 다르면: 테스트 FAIL은 `fail:` 줄과 `logs:`의 걸음 로그로 원인을 좁혀 고치고(그림 · 데이터 · 테스트 표 안), 골든이 다르면 멈춘다(그림은 걷기 · 기록에 닿지 않아야 한다). UI DIFF는 8270의 길.

## 커밋

- C0p — 계획(메인 — 이미 있는 C0 `b938eb2`와 이름이 겹치지 않게).
- C1 — 견본 스케치 · 명세 · 바이블 · 프롬프트 둘(생성 0 · Godot 0). 판 116b-S0 ①이 막으면 그 답 뒤.
- C1b · C1c — 다시 그리기 프롬프트(쓸 때만, 그 호출 전에).
- C2 — 그림 · 감은 눈 장 · `.import` · 원본 · 덮개 · 기록 · 의뢰 여섯 · 테스트. V3(`-Full`) OK 트리.
- C3 — 문서:
  - `docs/DECISIONS.md` 끝에 "계획 116b" 절 8258~8273(+ 덧줄 · 8274부터의 실행 줄 — 판 116b-S0의 답, 쓴 몫, 잰 색, 칠 옮김, 눈썹 들림 · 눈 높이, 깜빡임 붙임/뺌, V1 · V3 요약, 합치는 쪽에 알릴 것, 다음 빈 결정).
  - 보고서 `docs/reports/116b-nofri-cataldo-portraits.md`(4번에 "메인이 대신 고른 것"과 판 116b의 물음).
  - `docs/rules/commissions.md` 16행 — 표 칸 끝(마지막 ` |` 앞)에 " 116이 `vineyard_1 · 3 · 4` · `ferry_1 · 2 · 4`를 `NO_PORTRAIT`에 넣었다가 계획 116b가 노프리 · 카탈도를 더해 그림 서른아홉 — `NO_PORTRAIT`에는 `rite_lamberto`(109b2) 하나가 남았다." 한 문장(덧붙임만).
  - `docs/HANDOFF_BOARDS.md` — 판 116b-S0(물음 셋 · 답)과 판 116b(물음 다섯 · 기본값 · 띄운 HTML 경로)의 줄.
  - `docs/BACKLOG.md` — 새 줄이 있으면 `116b-n`(넘긴 자의 한계 · 깜빡임을 뺀 사람 · 넘지 못한 사람 · ① (가)를 골랐으면 "규칙 예외 — 갈색 띠가 찼다, 119b · 3막 앞에 규칙을 좁힐지 사용자 결정"), 그리고 **합칠 때 달 것** 한 줄(아래 절).
  - `docs/style/act2-faces.md` 259 · 282행 "쓰는 파일" 줄 끝(8273).
  - `docs/PROGRESS.md` 끝, 이 곁 세션 폴더의 `docs/HANDOFF.md`(그림 곁 줄 — "116b 끝 · 가지 `art-116b` 끝 커밋 · 합칠 수 있음 · 판 116b 열림").
  - `CLAUDE.md` · 로드맵 097은 고치지 않는다(뼈대가 합칠 때).

넘지 못한 사람이 있으면(8271 ④) 그 사람의 줄만 C2에서 빠지고 `NO_PORTRAIT`에 그 의뢰가 남는다(C3의 수도 그만큼).

## 합치는 쪽에 알릴 것(뼈대 — C3의 HANDOFF 문단과 BACKLOG `116b-n`에 옮긴다)

- **이 가지가 담는 것**: `art-116b`는 `art-114b`(`a0f1757`)가 담은 곁 계획 전부와 뼈대 `story-116`(`ff4034f` — 116 · 116c)까지를 통째로 담고(C0m `3569c90` · C0 `b938eb2`), 그 위에 이 계획의 C0p~C3을 더한다. 뼈대가 이미 앞의 곁 가지를 합쳤다면 그만큼은 같은 커밋이라 겹치지 않는다.
- **C0 `b938eb2`가 한 것**: `pasqua_shelf.tres`에 파스콰 그림 줄 · `PORTRAITS` 56행 — BACKLOG 116c-2의 몫이 끝났다(닫는 표시는 뼈대가). 결정 3053의 "106b를 합칠 때 옮김"이 된 것.
- **겹칠 수 있는 파일**(이 계획은 `story-116` 위에서 고쳤다). 메인이 C3 전에 볼 명령(읽기만, 결과는 HANDOFF 문단에 한 줄로) — 먼저 `git -C C:\godot\bravi-096e2 branch --list "story-11*" "story-12*"`로 뼈대의 지금 가지를 보고:
  `git -C C:\godot\bravi-arttools diff --stat ff4034f <뼈대의 지금 가지> -- data/commissions/chains/vineyard_1.tres data/commissions/chains/vineyard_3.tres data/commissions/chains/vineyard_4.tres data/commissions/chains/ferry_1.tres data/commissions/chains/ferry_2.tres data/commissions/chains/ferry_4.tres tests/counter_art_tests.gd tests/ambient_motion_tests.gd tests/client_shots.gd tests/run_client_shots.ps1 assets/MANIFEST.md docs/style/STYLE_SPEC.md docs/STYLE_BIBLE.md docs/style/GENERATION.md docs/rules/commissions.md docs/style/act2-faces.md`
  - 데이터: 여섯 의뢰의 그림 줄 셋. 뼈대가 이 파일에 ext_resource를 더했으면 합칠 때 `load_steps`를 ext_resource + sub_resource + 1로 다시 세고 id가 겹치지 않게 한다(`vineyard_3` · `ferry_4`는 이미 `6_`이 둘 — 이 계획은 `7_portrait`). 글 줄은 3방향(097 414행).
  - `tests/counter_art_tests.gd`: `PORTRAITS`(덧붙임 — 두 쪽 다 남김), `NO_PORTRAIT`(**합친 나무에서 다시 셈** — 116b가 뺀 여섯 말고 뼈대가 117 · 118 · 119에서 더한 것은 남긴다), 66 · 69 · 73행 주석은 낱말 단위 3방향, `NEW_THREE`(덧붙임). 줄 번호가 아니라 상수 이름으로 맞춘다.
  - `tests/ambient_motion_tests.gd` `BLINK_BOXES`(덧붙임), `tests/client_shots.gd` · `run_client_shots.ps1`(찍기 수 — 합친 나무에서 다시 셈).
  - 그림 · 기록: `assets/art/clients/nofri.png` · `cataldo.png` · `blink/`(+ `.import`), `assets/MANIFEST.md`, `docs/style/`(명세 · GENERATION · prompts · samples · basis · tools의 덮개 · `act2-faces.md` 두 줄 끝), `docs/STYLE_BIBLE.md` 4 · 8 · 13.8절 — 덧붙임끼리는 두 쪽을 다 남긴다.
- **합칠 때 달 것**(이 계획은 0줄로 둔다): `CLAUDE.md` 9장의 116b 끝 표시, 로드맵 097의 116 줄 "곁 116b" · 385행(곁 계획 표)의 116b 끝 표시.
- **글(뼈대의 뒤 판 · 2막 장)**: 노프리 · 카탈도를 글로 그릴 때 그림의 꼴을 따른다 — 노프리는 짧게 친 희끗한 머리, 마른 몸, 맨살 위 소매 없는 조끼(판 ①의 색), 큰 손, 어깨에 멘 삽과 물꼬 판자. 카탈도는 짙은 곱슬머리와 짧은 수염, 넓은 어깨와 맨 팔, 짙은 물빛 웃옷(판 ②의 색), 비스듬히 쥔 삿대, 허리의 삯 주머니(삯 통은 나루에 — `ferry_4`의 글과 맞음).
- 0줄: `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `pasqua_shelf.tres` · `tests/duel_stats.gd` · `tests/impact.psd1` · `tests/chapter_tests.gd` · `tests/story_tables.gd` · 골든 · UI 장.

## 위험

- **R1 노프리의 "흙 붉은 갈색"이 색 규칙을 못 넘는다**(서른일곱의 갈색 면이 띠를 채웠다): → 작업 0 ⑤의 창 찾기, 없으면 판 116b-S0 ①을 막는 물음으로(8262). (가)를 고르면 규칙 예외를 DECISIONS · 명세 판정 줄에 적고, 가름은 셔츠 없는 맨 팔 · 마른 몸 · 소품 · 머리와 토마소 부류 0(굳은 확인)이 진다.
- **R2 카탈도의 청록 창이 좁다**(Y 0.018 폭): → 칠 옮김(0장)이 기본 길, 판 S1의 표지가 창을 수로 잰다. 창 밖으로 옮겨야만 읽히면 판 116b ②의 대안(남빛).
- **R3 삿대가 베네데토의 지팡이 · 창으로 읽힌다**: → 보는 쪽 오른손 · 기울기 15~30°(굳은 확인) · 굵고 꼭지 없음 · 바랜 잿밤빛, 없어야 할 말 `staff` · `stick` · `cane` · `walking` · `spear` · `knob`, S0 · S1 짝 줄에 베네데토.
- **R4 삽이 무기(도끼 · 창)로 읽힌다**: → 넓적하고 둥근 날(폭 ≥ 0.5 Fw · 폭 ÷ 높이 ≥ 0.6), 날 끝이 뒤 · 아래, 마른 흙, 없어야 할 말 `blade` · `axe` · `spear`, 블라인드 한 줄.
- **R5 노프리가 토마소로 읽힌다**(가난한 일꾼 · 갈색 조끼 — 꾸러미가 짚은 이웃): → 셔츠 없음 · 희끗한 머리 · 꺼진 볼 · 삽과 판자, 조끼 색을 토마소의 누른 갈색(28°)에서 떨어뜨림, 토마소 부류 0, 짝 줄 첫째.
- **R6 눈이 낮아 멍해 보인다**(111b2 S5′): → 눈 높이 굳은 확인(8264), 비낀 점 · 정면 점(내리깐 점 없음), 표정 문장의 `level with the middle of his nose`.
- **R7 표정이 슬픔 · 겁(머뭇거림) · 비웃음 · 의심(따짐)으로 읽힌다**: → 눈썹 들림 ≤ 0.03 Fh, 따짐의 높이 차는 막대 전체로만, 걸리면 `Change:` 한 줄.
- **R8 생성이 셔츠 · 앞치마 · 모자를 더한다**: → Do not add, 표지의 "셔츠 없음" · 머리 위 덩이 0, 걸리면 다시 그리기의 `Change:`.
- **R9 삽날 · 삿대 윗끝이 틀에 닿는다**(T167 ③ — 위 4줄 · 좌우 4열): → 틀 여유 ≥ 16px 굳은 확인, S0 고침(자루를 눕힘 · 삿대를 짧게).
- **R10 소품이 카운터 앞 띠에 묻힌다**(106b-4): → 카운터 윗선 자, S5 눈 확인.
- **R11 몫 4가 모자란다**: → 칠 옮김 · 자의 한계로 아끼고(8271 ①의 넘기지 않는 줄만 빼고), 넘지 못한 사람은 `NO_PORTRAIT`에 남긴다. 늘리는 것은 사용자만.
- **R12 구현자가 `load_steps` · id를 잘못 쓴다**(`vineyard_3`의 `6_timed`가 `stage` 뒤에 있다): → 지시문에 파일마다 새 값 · 자리 · id를 못박고 메인이 V1 전에 Grep.
- **R13 뼈대와 겹친다**: 위 "합치는 쪽에 알릴 것".

## 되돌리기

- 쉽다. 한 사람을 빼면 8258의 되돌리기. 둘을 다 빼면 C2를 되돌리고 `NO_PORTRAIT`에 여섯이 돌아온다.
- 색만 바꾸는 것(판 116b ① · ②)은 칠 옮김 0장 — 그림 파일 · 감은 눈 장(같은 덮개로 다시 돌림) · MANIFEST sha256 · 팔레트 줄을 바꾸는 덧계획.

## 넘기는 것

- **뼈대**: 다음 계획의 작업 0에서 `art-116b`를 합친다(097 413행). 위 "합치는 쪽에 알릴 것".
- **119b(도메니코 · 리차르다)**: 이 계획의 색 표(작업 0 ⑤의 서른일곱 + 새 둘)를 바탕으로 쓴다. 갈색 띠(0~40°)와 청록(169~178°)이 찼다 — C3가 남은 빈 곳을 보고서 5번에 한 줄로 적는다. ① (가)를 골랐다면 "규칙을 좁힐지"의 사용자 결정이 119b 앞에 온다.
- **114b2(빈첸차의 의뢰인 그림)**: 서는 판이 생기면. 카탈도의 청록 · 맨 팔 · 수염 · 삿대와 겹치지 않게(그녀는 쪽잿빛 머릿수건 · 황토 앞치마 · 밧줄 띠 — 114b의 몸).

## 사용자 결정 필요

- **판 116b-S0 ① — 노프리의 조끼 색(막을 수 있음)**: 작업 0 ⑤가 규칙을 넘는 붉은 갈색 창을 찾지 못하면(어림) 생성 전에 묻는다. (가) 흙 붉은 갈색 그대로 · 규칙 예외(메인의 권함) / (나) 바랜 황토 · 규칙 통과(붉지 않고 디아만테의 조끼와 가깝다) / (다) 다른 색. 답에 따라 달라지는 것: 프롬프트의 칠 구절 하나 · 명세 · 바이블 팔레트의 `--nf-vest` 값 · 판정 줄의 "규칙 예외" 한 줄 · BACKLOG의 "규칙을 좁힐지" 줄. 창을 찾으면 막지 않고 그 값으로 간다.
- **알림(묻지 않음)**: 생성 2장(사람마다 1), 상한 4(다시 그리기 2 — 의뢰인 몫 16 가운데 106b · 111b가 8을 써 남은 8에서 이 계획이 4, 뒤 119b에 4), `gpt-6.2-sol` · `high`. 판 116b-S0를 띄운 자리에서 한다 — 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다.
- **판 116b-S0 ② · ③(막지 않음)**: ② 카탈도의 웃옷 — 기본 물빛 청록(대안 짙은 남빛) ③ 소품의 꼴 · 표정 둘 — 기본 이대로.
- **판 116b(막지 않음 — 답이 없으면 기본값)**: ① 노프리의 색 ② 카탈도의 색 ③ 얼굴 · 소품 ④ 노프리-토마소 · 카탈도-베네데토 · 카탈도-빈첸차의 갈림 ⑤ 눈 높이 — 기본 모두 이대로. ① · ②는 칠 옮김 0장, ③~⑤는 남은 몫 안의 생성 1장(덧계획 116b2).
- 단계: 9장의 단계를 넘지 않는다(진행 중 ① 2막 로드맵의 곁 계획).
