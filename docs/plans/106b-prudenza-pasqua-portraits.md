# 계획 106b: 2막 의뢰인 그림 둘 — 프루덴차 · 파스콰

- 버전: v1 (2026-12-14)
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리(2막 로드맵 `docs/plans/097-act2-roadmap.md`)의 곁 계획(376행 106b 줄, "곁 세션의 몫" 368~416행). 단계를 넘지 않는다. 그림 곁 세션이 맡고, 이 계획의 결정은 모두 **메인이 대신 고름 · 임시**다. 사용자에게 막는 물음은 없다(판 106b는 기본값으로 지나간다).
- 번호: 결정 **8058~8072**(100b 8000~8029 · 104b 8030~8057 — 작업 0 ②가 8058 이후 Grep 0을 다시 본다). **새 테스트 ID 없음**(T802는 비어 있으나 쓰지 않는다) — T77 · T167 ③ · T455 ③ · T866의 표와 의뢰인 찍기 수만 고친다.
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `art-106b`(머리 `2ac914e` — `art-104b` `ae41518`에 뼈대 `story-106` `dc334ec`를 받은 트리). 모든 경로는 이 나무 기준. 차례표 이름 `arttools`. 작업 폴더 `%TEMP%\bravi-106b\`.
- 시작 수: 의뢰인 그림 서른둘(`assets/art/clients/*.png`), `NO_PORTRAIT` 여덟, 깜빡임 장 열아홉(`BLINK_BOXES`), 의뢰인 찍기 26. `scripts/` 0줄.

## 근거

- **그림 꾸러미** `docs/style/act2-faces.md` 144~188행(쓴 사람: 099 결정 2786 · 2787, 쓰는 파일: 106 결정 2864). 프루덴차 — 20대 후반 · 가늚 · 키 중간 · 단정히 올린 머리 · 수수한 귀족 드레스 · 한 색 "자노비와 같은 집안 색을 더 짙게" · 소품 편지와 작은 장부 · 견줄 상대 자노비 · 조반나 · 피할 이웃 조반나. 파스콰 — 50대 · 둥긂 · 키 작은 쪽 · 머릿수건 · 앞치마 · 한 색 "구리 냄비빛" · 소품 열쇠 꾸러미와 촛대 · 견줄 상대 넬라 · 오르솔라 · 피할 이웃 굴리엘모. 노트(겉의 바람 · 속의 필요 · 장점이 곧 약점)는 꾸러미의 줄을 읽기만 한다.
- **자노비**(프루덴차의 오라비, 상대 15 — 100b 결정 8000~8029, 명세 201~205 · 2206~2223행): 더블릿 `--za-doublet` `#A6657C`(339° · Y 0.46), 머리털 `--za-hair` `#50443F`, 표정 "결의"(눈꼬리 주름 없는 둥근 점 눈). 원본 `docs/style/basis/zanobi-front.png`.
- **선례**: 계획 `docs/plans/087b-relic-physician-portraits.md` v1과 보고서 3 · 5번 — 꼴 · 판 · 자 · 몫 · 커밋 단위를 그대로 따른다. 배운 것: ① 판 S1이 하나씩 FAIL이었으나 "자의 한계"로 넘긴 줄(살빛 그늘 · 소매 그늘의 부류)이 있었다 ② 명세 판정 줄의 수치를 구현자가 바꿔 적어 메인이 되돌렸다 ③ `%TEMP%\bravi-087b\s0measure.ps1`의 눈썹 들림 부호가 거꾸로이고 PowerShell 변수 대소문자 덮어쓰기(`$Fb`/`$fb`) 함정 — BACKLOG 087b-1. 여자 의뢰인의 본보기는 085b(`prompts/085b-giovanna.txt`, 명세 2072~2079행 — 바꾸는 줄의 목록 · 085b의 없어야 할 말).
- **곁 세션의 몫**(097 2768 · 226~236행): 새 의뢰인 여덟에 어림 8장 · 몫 16 — 이 계획은 그 가운데 **기준 2 · 상한 4**. 3절(399 · 400행): 넘겨받은 의뢰 파일은 그림 줄 셋뿐, 테스트는 그림 표만. 5절(410~416행): 뼈대가 `art-106b`를 합친다.
- **규칙 문서**: `docs/rules/art-and-folders.md` 32행(같은 사람의 새 그림은 파츠 합성이 먼저 — 두 사람 모두 그림이 처음이라 해당 없음. 프루덴차는 자노비와 다른 사람이라 생성으로 그리고 닮음은 머리털 색 · 눈 꼴 · 집안 색으로만), 바이블 4절 "의뢰인" 문단(180행 — 성격은 표정 · 옷 하나 · 소품 하나, 칼 · 피 · 상처 · 붕대 없음, 허리 위, G8 얼굴 가림 없음), 표정 표 116~155행(40줄) + 명세의 난처 = 41줄.
- **데이터에서 읽은 사실**(여덟 모두 `client_portrait` 없음):

| 파일 | `client_name` | 1행 `load_steps` | 마지막 ext_resource(행 · id) | 상대 | `stage =` 행 |
|---|---|---|---|---|---|
| `data/commissions/story/circuit_prudenza.tres` | 자노비의 누이 프루덴차 | 7 | 7행 `5_stage` | 15 자노비 | 23 |
| `data/commissions/chains/letter_1.tres` | 자노비의 누이 프루덴차 | 9 | 8행 `6_forbid` | 01 바르톨로 | 26 |
| `letter_2.tres` | 자노비의 누이 프루덴차 | 9 | 8행 `6_stage` | 03 로렌초 | 27 |
| `letter_3.tres` | 자노비의 누이 프루덴차 | 7 | 7행 `5_stage` | 12 페루초 | 23 |
| `letter_4.tres` | **프루덴차** | 9 | 8행 `6_forbid` | 15 자노비 | 29 |
| `inn_1.tres` | 여관 안주인 파스콰 | 7 | 7행 `5_stage` | 08 코르넬리아 | 23 |
| `inn_2.tres` | 여관 안주인 파스콰 | 9 | 8행 `6_stage` | **13 마르치아** | 27 |
| `inn_3.tres` | 여관 안주인 파스콰 | 7 | 7행 `5_stage` | 11 로산나 | 24 |

- **테스트에서 읽은 사실**: `tests/counter_art_tests.gd` 9~56행 `PORTRAITS`(55행이 끝 줄), 57 · 58행 주석, 60행 `RENAMED`(아델레 하나), 61행 `NO_PORTRAIT`(여덟), 62행 주석 · 63행 `NEW_THREE`(끝 `"taddeo.png"`), 154행 T77의 수 검사(`PORTRAITS + NO_PORTRAIT` = 의뢰 수), 230~253행 T167 ①(이름 → 그림 한 값, 그림 → 이름 한 값 — 둘째 이름은 `RENAMED`가 있어야 통과). **`letter_4`의 이름 "프루덴차"는 다른 일곱과 글이 달라 `RENAMED`에 줄이 없으면 T167 ①이 깨진다.** `tests/chapter_tests.gd` 1307행 T455 ③이 `circuit_prudenza`(곁 의뢰)에 **그림이 없다고** 단언한다 — 뒤집는다. `tests/stage6_tests.gd` 376 · 377행 T198 ⑨는 고침 0(비면 여덟이 그림으로 센다). `tests/client_shots.gd` 3행 머리 주석("스물여섯", "087b가 둘을 더했다") · 10~37행(36행 `counter-taddeo`가 끝). `tests/run_client_shots.ps1` 6 · 7 · 8행 주석(26 · twenty-six) · 27행 `$count = 26`. `tests/ambient_motion_tests.gd` 19행 `BLINK_DIR` · 21~41행 `BLINK_BOXES`(이름순 열아홉), T866은 장이 있는 사람만 보고 "모든 의뢰인이 장을 가짐"은 단언하지 않는다(결정 7445). golden · `event_digest`에 그림 칸 없음(087b에서 storygold SAME).
- **잰 색 표**: `%TEMP%\bravi-087b\table29.txt`(스물일곱 의뢰인 + 마르치아 넷 면 + 루치아 · 조반나, 087b 작업 0 ⑤)와 087b가 넣은 두 색(베네데토 `#617A61` · 타데오 `#475A63` — 087b 판 S0이 그대로 굳힘). **바르톨로(G02) · 베네데토 · 타데오의 넣은 그림은 아직 재지 않았다** — 작업 0 ⑤가 잰다. 아래 여유는 이 표의 잰 hex에서 셈한 값이고 작업 0 ⑤가 도구로 다시 잰다(085b 2449a — 계획의 수를 믿지 않는다).

## 목표와 범위

**확인할 결과**:

1. 80일차부터 6장 곁과 ㉠ · ㉡(88~132일차)에 색 도형으로 서던 여덟 의뢰가 제 사람의 그림으로 선다. `NO_PORTRAIT`가 빈다(그림 빠짐 0, 그림 서른넷).
2. 프루덴차가 장부를 쥔 신중한 젊은 귀족 여인으로 읽히고, 자노비의 누이로 보인다(같은 짙은 머리털 색 · 둥근 점 눈 · 같은 포도주 집안 색을 더 짙게). 조반나 · 세라피나와 한눈에 갈린다.
3. 파스콰가 푸근한 여관 안주인으로 읽히고, 같은 판에 서는 마르치아(`inn_2`의 상대 — 녹슨 두건 · 크림 앞치마)와, 굴리엘모(흰 앞치마) · 오타비아(열쇠 · 등불) · 넬라와 한눈에 갈린다.
4. 두 사람의 감은 눈 장(0장 — 덮개)이 붙어 카운터 · 정산에서 깜빡인다(걸리면 그 사람만 뺀다 — 8068).
5. 판정 · 채점 · 일정 · 사연 글 · `scripts/` 0줄. check.ps1 OK, 마지막 트리의 `-Full` OK, 의뢰인 찍기 26 → 28.

**범위 밖**: 사연 · 한마디 · 의뢰의 다른 칸, `docs/story/`(노트 · 자리 표 — 읽기만), 자노비의 의뢰인 그림(11장 계획의 몫), 바르톨로 · 베네데토 · 타데오의 깜빡임(BACKLOG G10-2 — 이미 감은 눈).

## 의뢰 → 그림 표(결정 8058)

| 의뢰 파일 | 그림 파일 |
|---|---|
| `story/circuit_prudenza.tres` · `chains/letter_1.tres` · `letter_2.tres` · `letter_3.tres` · `letter_4.tres` | `prudenza.png` |
| `chains/inn_1.tres` · `inn_2.tres` · `inn_3.tres` | `pasqua.png` |

## 인물의 꼴 — 스케치가 정하는 시안(결정 8060 · 8061)

사람마다 **한 장**이다(후보 a · b 없음 — 8059). 판 S0에서 메인이 서른둘 의뢰인 · 짝 상대와 나란히 놓고 고친다.

| 사람 | 실루엣 · 몸 · 옷 | 소품 · 몸짓 | 표정(새 줄 시안 — 8063) | 가까운 짝과 가르는 것 |
|---|---|---|---|---|
| **프루덴차**(자노비의 누이, 빚 장부를 맡아 온 사람) | 스물여덟 안팎의 가는 젊은 여자, 곧은 자세, 작은 갸름한 얼굴. **짙은 머리털**(자노비와 같은 `--za-hair`)을 가운데 가르마로 매끈하게 빗어 **정수리 뒤 높은 곳에 작은 쪽**으로 올렸다(머리에 쓴 것 · 베일 · 리본 없음, 쪽은 정수리 뒤에서 조금 보인다). 소매 긴 무늬 없는 **짙은 포도주빛 드레스**(몸판이 몸에 붙고 네모 목둘레 안에 쇄골까지 오는 좁은 크림 천, 레이스 · 수 · 보석 없음) | **작은 장부**(무늬 없는 갈색 가죽 표지, 닫힘)를 두 손으로 허리 앞에 세워 든다. 장부 위에 **접은 편지 한 장**(밝은 종이, 봉랍 · 글자 없음)이 놓여 보는 쪽 오른손 엄지 아래 눌린다. 장부 · 편지는 얼굴 상자 밖 · 허리 높이 | **신중** — 같은 높이의 가는 수평 곧은 막대 둘, 미간이 좁다(막대 길이의 절반 아래) / 눈꼬리 주름 없는 둥근 점 둘(자노비와 같은 집안의 표지) / 다문 짧은 곧은 선과 바로 아래의 아주 짧은 가로 선 하나(입술을 지그시 문) | **조반나**(피할 이웃 — 짙은 올리브 드레스 · 낮게 쪽진 머리 · 두 팔뚝의 장밋빛 비단 · 넉넉한 몸) 대 포도주 · 높은 쪽 · 가는 몸 · 장부. **세라피나**(모브 긴 옷의 여자 — 잰 색 328°) · 루치아(라일락 · 머리띠 · 북) · 아델레(공증인 견습 — 문서) · 안셀모(자주 예복) · 오르솔라와 머리 · 소품 · 대표 면으로. **자노비**와는 닮아야 한다(머리털 색 · 점 눈 · 집안 색) — 옷 꼴(더블릿 · 망토 · 칼띠)은 나누지 않는다 |
| **파스콰**(여관 안주인) | 쉰다섯 안팎의 작고 둥근 여자, 둥글고 부드러운 어깨, **둥글고 넓적한 얼굴**. **머릿수건**이 머리털을 다 덮고 목덜미 뒤에서 작은 매듭으로 묶였다(앞으로 늘어진 끝 없음, 수건 아래 끝은 눈썹 위 — 귀와 얼굴 전체가 보인다). 소매 긴 무늬 없는 **짙은 병녹색 드레스**, 그 위에 **가슴받이가 달린 긴 앞치마**(바랜 쑥빛 리넨 — 머릿수건과 같은 칠, 주머니 · 얼룩 · 무늬 없음) | 보는 쪽 왼손이 **구리 손촛대**의 고리 손잡이를 쥐어 가슴 높이에 든다(둥글고 얕은 구리 접시 가운데 **불 켜지 않은** 짧은 초 하나 — 얼굴 상자 밖). **열쇠 꾸러미**(무늬 없는 짙은 쇠 열쇠 서넛이 고리 하나에)가 보는 쪽 오른쪽 허리의 앞치마 끈에 걸려 있고 오른손이 그 위에 얹힌다 | **푸근함** — 조금 든 얕은 호 둘(안쪽 · 바깥 끝 높이 같음) / 점 둘과 각 점 바로 아래의 위로 볼록한 짧은 호(웃어 올라간 볼) / 양 끝이 오른 다문 넓은 호(두 눈 사이 폭) | **마르치아**(`inn_2`의 상대 — 녹슨 갈색 두건 · 곧게 접은 띠 · 크림 앞치마 · 슬레이트 옷 · 잣대) 대 쑥빛 수건과 앞치마 · 병녹색 · 구리 촛대. **굴리엘모**(피할 이웃 — 흰 앞치마 `#EFE9DD`) 대 쑥빛. **오타비아**(열쇠 · 등불 · 짙은 남청 겉옷 · 귀 아래 짧은 머리) 대 등불 아닌 열린 손촛대 · 허리의 열쇠 · 수건. 넬라(풀빛 몸판 101°) · 오르솔라(장밋빛 윗옷) · 조반나 · 체칠리아와 머리 · 소품 · 대표 면으로 |

- 얼굴이 가려지지 않는다(G8): 쪽 · 수건 끝은 눈썹 위, 장부 · 편지 · 촛대 · 열쇠 · 손은 얼굴 상자 밖.
- 둘 다: 칼 · 칼집 · 피 · 상처 · 붕대 · 글자 · 십자 · 문장 · 배지 · 보석 · 장갑을 그리지 않는다. 편지에 붉은 봉랍을 두지 않는다(피로 읽힘). 촛대의 초는 불을 켜지 않는다(불꽃은 신호 구역 S ≥ 55% · V ≥ 85%의 노랑이고 빛 효과는 바이블 밖).
- 프루덴차에게 레이스 · 부채 · 깃펜 · 동전 · 돈주머니 · 베일 · 숄 · 곱슬 앞머리를 두지 않는다(깃펜은 니노, 돈주머니는 비토리오의 표지). 파스콰에게 등불 · 칼 · 국자 · 빵 · 병 · 잔 · 베일 · 두건 꼴의 곧은 띠 · 모자를 두지 않는다.
- 키 자리(꾸러미의 "중간" · "작은 쪽")는 상대의 키 순위라 허리 위 의뢰인 그림에는 재지 않는다(T166 · T256 · T415는 상대 몸에만 걸린다). 파스콰의 작은 키는 넓고 둥근 몸과 머리 위 여백으로 보이고 S0이 INFO로 적는다.

## 설계 결정

모두 **메인이 대신 고름 · 임시**다. 실행 중에 정한 값(잰 색 · 표정 줄 · 문턱 · 쓴 장)은 그 결정의 덧줄(`8062a` 꼴)로 DECISIONS에 적는다.

8058. **범위 — 둘, 의뢰 여덟**: 위 표. 같은 사람의 의뢰는 같은 그림(T167 ①), `letter_4`의 "프루덴차"는 `RENAMED`로 같은 사람임을 적는다. 되돌리기: 쉽다 — 한 사람을 빼면 그 그림 · `.import` · 원본 · 감은 눈 장 · MANIFEST 줄, 그 의뢰의 세 줄씩, `PORTRAITS` 줄을 `NO_PORTRAIT`로, `NEW_THREE` · `BLINK_BOXES` · 찍기 한 줄, T455 ③을 되돌림.

8059. **몫과 차례**: 그림 **2장**(사람마다 하나) + 다시 그리기 **2** = **상한 4**(097 2768의 몫 16 안).
- 후보 a · b를 두지 않는다 — 장 1이고 사용자 고름 판이 막지 않는다(8066). 꼴은 판 S0에서 메인이 닫는다.
- 다시 그리기 둘은 사람과 상관없이 쓴다(한 사람에 둘까지). 쓰는 때: 판 S1에서 굳은 확인에 걸렸고, 눈 에이전트가 "자의 한계"가 아니라고 하고, 칠 옮김(8070 ②)으로 풀리지 않을 때. 파스콰가 마르치아로 읽히거나(녹슨 두건 · 크림 앞치마 · 곧게 접은 띠) 프루덴차가 세라피나 · 조반나로 읽히면 자의 한계로 넘기지 않는다.
- 생성 차례는 게임에서 먼저 서는 사람부터: 프루덴차(80일차 곁) → 파스콰(88일차).
- 돌리기 전에 메인이 사용자에게 알린다(묻지 않음): "2장(사람마다 1), 상한 4(다시 그리기 2), 모델 `gpt-6.2-sol` · 추론 `high`"와 판 S0의 스케치 줄 한 장(`start`로 띄우기만). 호출마다 이번 · 쓴 장 · 남은 몫을 `%TEMP%\bravi-106b\gen-log.md`에 먼저 적고 한 줄로 알린다. `docs/style/GENERATION.md`로는 생성이 다 끝난 뒤(C2)에 옮긴다.
- 막힌 호출은 장으로 세지 않는다. 같은 프롬프트로 한 번 더, 또 막히면 그 사람을 멈추고 8070 ④.

8060. **프루덴차 — 새 얼굴(한 장 길), 자노비의 누이**: 위 "인물의 꼴" 표. 본보기 `085b-giovanna.txt`의 차례 · 블록 그대로(넣는 그림은 스케치 `docs/style/generated/in/106b-in-client-prudenza.png` 하나), 바꾸는 줄은 명세 2076행(085b "공통")의 목록만. `She` / `Her`.
- 닮음은 세 가지로만 준다: 머리털 칠 `--za-hair`, 눈꼬리 주름 없는 둥근 점 눈, 포도주 집안 색의 짙은 쪽. 자노비의 몸 · 옷을 빌리지 않는다(다른 사람 — `art-and-folders.md` 32행은 같은 사람에만).
- 버린 길: 곱슬 머리(자노비의 짧은 곱슬을 여자의 머리에 옮기면 쪽이 부스스해 "단정히 올린 머리"와 어긋남) · 낮은 쪽(조반나의 머리) · 머리 쓰개(꾸러미에 없음, 베일은 과부 · 수녀로 읽힘) · 장부를 가슴에 껴안기(얼굴 상자에 닿기 쉬움) · 펼친 장부(글자 · 숫자를 그리게 됨) · 깃펜(니노의 소품) · 붉은 봉랍.
- S0의 고침(0장, 고치면 덧줄 8060a): 장부와 편지가 한 덩이로 읽혀 편지가 안 보이면 편지를 장부 위 모서리 밖으로 조금 내민다. 세라피나와 섞이면 크림 목 천을 넓히지 않고 쪽을 더 높이 둔다(실루엣의 머리 꼴로 가른다).

8061. **파스콰 — 새 얼굴(한 장 길), 마르치아와 가른다**: 위 표. 본보기 `085b-giovanna.txt` 그대로(넣는 그림은 `106b-in-client-pasqua.png` 하나), 바꾸는 줄은 8060과 같은 목록(구도 둘째는 촛대를 든 손과 열쇠 위의 손, 셋째는 촛대 · 열쇠가 틀 안 · 얼굴 상자 밖).
- **한 색 "구리 냄비빛"을 대표 면이 아니라 소품(손촛대)에 둔다**: 구리빛(색조 15~25°)은 잰 표에서 대표 면 자리가 없다 — 라파엘레 `#785540`(22.5° · Y 0.357 · 점유 42%)와 비토리오(3.3° · 0.348) 사이이고, 그 위 Y 0.35~0.91에는 갈색 · 베이지 면 열남짓(087b 2523의 "갈색 줄")이 빽빽하다. 머릿수건을 구리빛으로 두면 같은 판의 상대 마르치아의 녹슨 두건(`#9C6D5B` 16.6°)과 같은 꼴 · 같은 색이 된다. 그래서 구리빛은 점유 10% 아래인 손촛대 하나가 지고(규칙 밖), 큰 면 둘은 빈 자리(8062)에 둔다. 판 106b의 물음 ①로 띄운다(막지 않음).
- 버린 길: 크림 · 흰 앞치마(굴리엘모 `#EFE9DD` · 마르치아 앞치마 `#C5B59C` · 레안드로 둘째 면 `#DFD7CC` 사이에 Y 빈 곳 없음 — 087b 2523 "가장 넓은 틈 Y 0.76도 0.078", 그리고 굴리엘모가 피할 이웃), 갈색 가죽 앞치마(갈색 줄), 손에 든 열쇠 꾸러미와 등불(오타비아), 주전자 · 잔(술집으로 읽힘 — 바이블의 의뢰인 소품 하나), 곧게 접은 띠 꼴 두건(마르치아). 자두빛 드레스(292~297° · Y 0.30~0.42가 비어 있음)는 대안으로 남긴다 — S0에서 넬라와 초록끼리 섞이면 옮긴다(0장, 8061a).
- S0의 고침(0장): 열쇠가 허리에서 안 읽히면 고리를 앞치마 끈 앞쪽으로 당겨 오른손 손가락에 건다. 촛대가 등불로 읽히면 접시를 넓히고 초를 낮춘다.

8062. **색**(규칙: 034 348 · 080b 2307 · 083b 2381 · 085b 2449 · 087b 2523 — 서른둘 의뢰인의 대표 면과 점유 10% 이상의 큰 면, 그리고 서로와 색조 차 ≥ 20° 또는 Y 차 ≥ 0.08, S ≤ 40%, Y ≥ 0.30, 신호 구역(S ≥ 55% · V ≥ 85%) 밖. 목표는 색조 30° 또는 Y 0.10. 새 사람 쪽도 점유 10% 이상의 면만 규칙에 건다. 짝 상대(자노비 · 마르치아)는 규칙이 아니라 눈 확인):
- **프루덴차 대표 면(드레스)** 시안 짙은 포도주 `#6C4653`(339.5° · S 35 · Y 0.310), 그림자 `#5A3A45`(Y 0.26). 자노비 더블릿 `#A6657C`(339°)와 같은 색조에 Y 0.15 낮다 — "같은 집안 색을 더 짙게". 잰 hex에서 셈한 여유: 안셀모 `#725369`(317.4° · Y 0.358) 22.1° · Y 0.048, 비토리오 `#824E4B`(3.3° · 0.348) 23.8° · Y 0.038, 오르솔라 `#8D5E63`(353.6° · 0.409) 14.1° · **Y 0.099**, 세라피나 `#916D80`(328.3° · 0.463) 11.2° · Y 0.153, 레안드로 `#997793` 28.9°, 조반나 비단 `#D8A9A8` Y 0.40, 넬라 둘째 면 `#A57365`(13°) 33.6°.
  - **창이 가장 좁은 색이다**: 색조는 안셀모 쪽 337.4° · 비토리오 쪽 343.3° 사이(양쪽 여유 2~4°), Y는 바닥 0.30 · 오르솔라 쪽 0.329 사이. 생성이 색조를 9° 안팎 옮긴 일이 있으니(083b 2381a) **칠 옮김(8070 ② — 0장)을 기본 길로 둔다.** 다른 빈 곳은 없다 — 위로 올리면 세라피나 · 오르솔라(Y), 330° 아래는 안셀모, 350° 위는 오르솔라 · 비토리오 · 체칠리아에 걸린다. 295° 자두빛은 비었지만 제비꽃빛이라 "자노비와 같은 집안 색"이 아니다(자노비 명세가 피한 색).
  - 목 천은 `--cl-ribbon` `#E2D3B4`, 장부 표지는 `--sa-belt` `#5B4630`, 편지는 `--parch-1`, 머리털은 `--za-hair` `#50443F` — 모두 점유 10% 아래(판 S0이 잰다).
- **파스콰 대표 면(드레스)** 시안 짙은 병녹색 `#3E5947`(140° · S 30 · Y 0.321), 그림자 `#33493A`(Y 0.26). 여유: 니노 `#496145`(111.4° · 0.352) 28.6° · 베네데토 `#617A61`(120° · 0.451) 20° · Y 0.130, 베아트리체 `#618070`(149°) 9° · Y 0.151, 산드로(142.5°) Y 0.258, 아델레 `#455A58`(174.3° · 0.335) 34°, 실비오 28.8°, 넬라(101.3°) 38.7°. 가장 얇은 곳은 니노(색조 여유 8.6°).
- **파스콰 둘째 큰 면(앞치마 + 머릿수건 — 한 칠)** 시안 바랜 쑥빛 리넨 `#ADC4A9`(111° · S 14 · Y 0.742), 그림자 `#93A890`(Y 0.64). 여유: 넬라 `#7B9171`(101.3° · 0.541) 9.8° · Y 0.201, 산드로 31°, 클라라 38°, 크림 줄(35~41° · 0.65~0.91 — 굴리엘모 · 마르치아 앞치마 · 아고스티노 · 레안드로 둘째 면) 70° 넘게. **S가 낮아 생성이 색조를 크림 쪽(60° 아래)으로 끌면 마르치아 앞치마 · 아고스티노와 걸린다** — 그때는 칠 옮김.
- **파스콰 소품(규칙 밖, 점유 10% 아래)**: 구리 `--pq-copper` `#A8683F` / `#8A5433`(23° · S 62 · V 66 — 신호 구역 밖. 마르치아 두건 `#9C6D5B`와 채널 차 > 24 — 같은 부류로 잡히지 않게), 초는 `--cl-ribbon`, 열쇠는 `--ce-tin` `#7F7B74` / `#67635D`, 고리 · 끈은 선 색.
- 새 색은 명세 팔레트에 먼저(`--pr-gown` · `--pq-dress` · `--pq-linen` · `--pq-copper` — 각 `-sh`, 접두 `--pr-` · `--pq-`는 Grep 0), 바이블 8절에 옮긴다(결정 195).
- 작업 0 ⑤가 시안 셋을 서른둘(+ 마르치아 면 · 조반나 비단 · 자노비 더블릿 INFO)에 도구로 다시 잰다. 걸리면 판 S0 전에 옮기고 까닭을 8062a에 적는다.

8063. **표정 새 줄 둘**(시안은 위 표 — 신중 · 푸근함):
- 표의 41줄(바이블 4절 40 + 명세의 난처 — 작업 0 ⑥이 센다)과 새 둘끼리 **눈썹 · 눈 · 입 가운데 둘 이상이 다르다**(067 1710). 새 둘끼리는 셋 다 다르다.
- 가까운 줄 — **신중**: 채점(가는 수평 막대 — 미간 넓음 대 좁음, 입: 오른쪽 세로 눌림 선 대 아래 가로 선), 결의(자노비 — 눈이 같다, 눈썹: 안쪽 끝이 낮은 짧은 막대 대 같은 높이의 가는 막대, 입: 턱 듦 대 아래 가로 선), 셈(눈이 같다 — 눈썹 바깥 끝 처짐 · 입 타원), 외움(미간 주름 · 열린 네모 입), 대기 · 근심 · 다짐. 눈이 자노비와 같은 것은 일부러다(집안의 표지). **푸근함**: 대기 · 시치미(눈썹 얕은 호 — 눈 · 입이 다르다), 자부(입: 넓은 호가 같다 — 눈썹 굵은 막대 · 눈 감음), 들뜸(높이 든 호 · 크게 벌린 반달), 고단함(눈 밑 호가 아래로 굽음 대 위로 볼록 — 눈썹 · 입), 당부(안쪽 들린 호 · 입꼬리 내림). 줄마다 다른 둘이 갈리는지 S0에서 표로 본다.
- **눈썹 들림은 굳은 확인이다**(085b 2450a · 087b 2524): 두 사람 모두 눈썹 안쪽 끝이 바깥 끝보다 높은 양 ≤ 0.03 Fh(스케치 ≤ 0.025 Fh). 재는 도구는 087b-1의 부호를 고친 사본(8065). 신중이 근심 · 언짢음으로 읽히면 입 아래 가로 선을 짧게, 푸근함이 웃음 터짐(들뜸)으로 읽히면 입을 다문 채 얕게 — 스케치에서는 0장, 생성 뒤면 `Change:` 한 줄.
- 눈썹이 V자가 아니다. 화남은 쓰지 않는다. **두 사람 모두 뜬 눈(점)** 이어야 한다 — 감은 눈이면 깜빡임을 붙일 수 없다(7442). 명세 표정 표에 먼저, 바이블 4절 표와 설명 한 줄에 옮긴다(C1).

8064. **프롬프트**:
- 파일 둘: `docs/style/prompts/106b-prudenza.txt` · `106b-pasqua.txt`(둘 다 한 장 길). 다시 그리기는 `-2` · `-3`(직전 그림을 넣는 `Change:` 한 줄 — 083b 2383a의 `-First`). 모두 영어 · ASCII · 큰따옴표 없음, F11의 세 구절, 게임 · 작가 · 다른 작품 이름 없음. `Subject:`에 사연(결투 · 판관 · 편지의 뜻 · 빚 · 시비 · 칙령)을 쓰지 않는다(034 막힘). `She` / `Her`.
- 굵은 구절(시안 — 작업 2가 다듬는다): 프루덴차 `Subject:` `a composed young noblewoman of about twenty-eight`, 머리 `her smooth dark hair is parted in the middle and pinned up into a small neat bun high at the back of her head; nothing covers her head`, 드레스 `a plain long-sleeved gown of deep muted wine, fitted at the bodice, with a square neckline filled by a narrow plain cream cloth up to the collarbones`, 소품 `she holds a small closed account book with a plain brown leather cover upright in front of her waist with both hands; one folded letter of pale paper lies on top of the book under her thumb on the viewer's right; the letter has no seal and nothing written on it`. 파스콰 `Subject:` `a warm, round, short woman of about fifty-five who keeps a busy town inn`, 수건 `a plain kerchief of pale sage linen covers all her hair and is tied in a small knot at the back of her neck; no ends hang in front, and it ends above her eyebrows so her ears and whole face are clear`, 옷 `a plain long-sleeved dress of dark bottle green under a long bib apron of the same pale sage linen as her kerchief, pinned flat across her chest, with no pocket, no stain and no pattern`, 소품 `in her hand on the viewer's left she holds by its ring handle a small polished copper chamberstick, a round shallow dish with one short unlit candle standing in the middle, at the height of her chest and away from her face; a ring of three or four plain dark iron keys hangs from her apron string at her waist on the viewer's right, and her other hand rests on the keys`.
- 표정 문장(둘째 항목 끝): 신중 `Her eyebrows are two thin straight level bars set close together, both at the same height. Her eyes are plain round dots with no crease lines around them. Her mouth is a short closed straight line with one tiny short line just below it, as if she presses her lips together. Her character shows in the expression: careful and measured, weighing her words, not sad, not stern and not smiling.` 푸근함 `Her eyebrows are two shallow arcs raised a little, both ends at the same height. Her eyes are round dots, each with a short arc curving upward just below it where her cheeks lift. Her mouth is a wide closed curve with both corners turned up, as wide as the space between her eyes. Her character shows in the expression: warm and welcoming, glad to see a guest, not laughing out loud.`
- **없어야 할 말**(바꾸는 줄에서 Grep — 막는 구절 `No …` · `nothing …` · `no <말>`(예: `has no seal`) · `not <말>`(예: `not lit` — 쓰지 않으면 `unlit`) · `holds no sword` · Do not add 목록 안 · 칠 줄의 hex는 세지 않는다, 낱말 앞머리로):
  - 둘 다: 085b의 목록(명세 2079행 — 083b 목록 + `nun` · `veil` · `wimple` · `coif` · `hood` · `cowl` · `widow` · `maid` · `servant` · `scissors` · `needle` · `spindle` · `bride` · `wedding` · `dowry` · `crown` · `jewel` · `necklace`)에 `seal` · `wax` · `flame` · `fire` · `lantern` · `lamp` · `glow` · `blood` · `red` · `crimson` · `scarlet` · `knife` · `blade` · `glove` · `judge` · `duel`을 더한다.
  - 프루덴차는 여기에 `pink` · `rose` · `violet` · `purple` · `plum` · `lilac` · `mauve` · `lace` · `fan` · `quill` · `pen` · `ink` · `coin` · `purse` · `shawl` · `scarf` · `kerchief` · `apron` · `curl` · `ribbon`.
  - 파스콰는 여기에 `rust` · `orange` · `brown`(구리 · 가죽 말고 — 칠 줄 밖) · `grey` · `gray` · `slate` · `blue` · `white` · `cream`(초는 칠 줄의 hex로만) · `band` · `rod` · `ruler` · `staff` · `bread` · `flour` · `baker` · `ladle` · `jug` · `cup` · `mug` · `bottle` · `wine` · `tavern` · `hat` · `cap`.
- 일곱째 Do not add(시안): 둘 다 `a sword` · `a scabbard` · `a badge` · `an emblem` · `armor` · `gloves` · `jewelry` · `lettering` · `a wax seal` · `a flame` · `a lantern` · `blood`. 프루덴차는 더해 `a hat` · `a veil` · `a headscarf` · `a shawl` · `a fan` · `a quill` · `coins` · `lace`, 파스콰는 더해 `a hat` · `a veil` · `a wimple` · `a shawl` · `a pocket` · `stains` · `a knife` · `a ladle` · `bread` · `a jug` · `a cup`.
- 명세에 "계획 106b의 줄" 절(사람마다 바꾸는 줄 · 새 색 · 표정 둘 · 판정 줄)을 더하고, 바이블 13.3 표의 "의뢰인" 줄은 그대로 쓴다(새 블록 없음).

8065. **판(굳은 확인과 눈 확인)**: 아래 "판" 절. 서른둘에 견주는 문턱은 작업 0 ⑤가 잰 뒤 스케치 단계(0장)에서 맞추고, 맞출 수 없으면 그 줄을 어떻게 바꿀지 적고 멈춘다.
- 재기는 `docs/style/tools/clientmeasure.ps1`(표에 없는 사람은 `-Pal`), 손질은 `cutpocket.ps1`(닫힌 틈 — 프루덴차의 장부 든 두 팔과 몸 사이, 파스콰의 촛대 든 팔과 몸 사이 · 열쇠 위 손) · `fitclient.ps1`(450×675). 모든 의뢰인 자는 450×675 손질본에서 잰다.
- 그림 준비(지우기 · 손질 · 재기 · 칠 옮김 · 판 합성)는 `sonnet` 하위 에이전트가 하고 **판 하나마다 새로** 부른다. 재기 출력은 `%TEMP%\bravi-106b\measure-<판>.txt`로 돌려 판정 줄만 받는다.
- `%TEMP%\bravi-087b\`의 작업 도구(`gen.ps1` · `run-codex-087b.ps1` · `an.ps1` · `color29.ps1` · `s0measure.ps1` · `boards-s0.ps1` · `faces.ps1` 등)를 `%TEMP%\bravi-106b\`로 복사해 이름 · 경로 · 사람만 바꿔 쓴다. 복사할 때 **087b-1의 두 함정을 고친다** — 눈썹 들림은 안쪽 끝이 높을 때 양수, 대소문자만 다른 변수 이름을 가른다. 저장소 도구는 고치지 않는다.
- **메인은 장을 Read하지 않는다.** 사용자에게 보일 장은 `start`로 띄운다.

8066. **고름 — 판 106b는 막지 않는다**: 사람마다 한 장이라 메인이 판 S1의 판정으로 넣는다. 판 106b(HTML 한 장 — 아래 "판" 절의 S-D)는 띄우고 기다리지 않으며, 물음은 답이 없으면 기본값으로 지나간다:
- ① 파스콰의 한 색 "구리 냄비빛"을 손촛대에 둔 것(8061) — 기본 "이대로". 대안 "드레스를 자두빛으로"(0장 칠 옮김 — 넣은 뒤면 그림 파일 하나 · MANIFEST sha256을 바꾸는 덧커밋).
- ② 프루덴차의 포도주가 자노비의 누이로 읽히는가 — 기본 "이대로". 대안 "더 밝게 / 더 어둡게"는 규칙 창(8062) 안에서만 칠 옮김.
- ③ 얼굴 · 소품 — 기본 "이대로". 반대하면 남은 몫 안에서 그 사람만 다시(같은 계획의 덧커밋), 몫이 없으면 BACKLOG `106b-n`.
- 버린 길: 후보 둘과 막는 판 — 상한 4로는 다시 그리기가 0이 된다(085b 2453 · 087b 2527).

8067. **데이터 · 테스트**(아래 "테스트" 절):
- 의뢰 여덟마다 세 줄 — 1행 `load_steps`를 하나 올림(7 → 8 · 9 → 10, **숫자와 `format` 사이 띄어쓰기 하나** — 085b 2457a), 마지막 ext_resource 줄(근거 표) 바로 다음에 `[ext_resource type="Texture2D" path="res://assets/art/clients/<prudenza|pasqua>.png" id="<N>_portrait"]` — ext_resource가 다섯인 파일(`circuit_prudenza` · `letter_3` · `inn_1` · `inn_3`)은 `6_portrait`, 여섯인 파일(`letter_1` · `letter_2` · `letter_4` · `inn_2`)은 `7_portrait`(`6_forbid` · `6_stage`와 겹치지 않게), `[resource]`의 `stage = ExtResource(...)` 줄 바로 다음에 `client_portrait = ExtResource("<N>_portrait")`. 다른 칸 0줄.
- 새 테스트 ID 없음. T77 · T167 ③의 표와 주석, `RENAMED` 한 쌍, T455 ③ 한 줄, T866 `BLINK_BOXES` 줄(8068), 의뢰인 찍기 26 → 28.
- **판정 · 뇌 · 채점 · 일정 · 상대 파일(`data/opponents/`) · 날 파일 · 이야기(`data/tales/`) · 장(`data/story/`) · `scripts/` · `tests/duel_stats.gd` · 골든 · 노트 0줄.**

8068. **깜빡임 — 넣는다**(G10의 길, 생성 0장):
- 까닭: ① 두 사람 모두 뜬 점 눈으로 그린다(8063) — 7442의 "깜빡임 없음"(이미 감은 눈 · 가려진 눈)에 들지 않는다. ② 서른둘 가운데 뜬 눈의 열아홉이 깜빡이는데, 2막에서 여덟 판을 서는 둘만 안 깜빡이면 한 화면에서 티가 난다. ③ 생성이 없고 도구(`facetouch.ps1` · 덮개 `.psd1`)와 판정 꼴(G10 계획 70~81행 W1 · W2)이 그대로 있다. ④ T866은 장이 있는 사람만 보므로(7445) 한 사람이 두 번 걸려 빠져도 아무것도 안 깨진다 — 막지 않음.
- 꼴: 7442 · 7443 그대로, 시작 값은 BACKLOG G10-6(굵기 5~8px, `LineColor`는 눈 점의 어두운 쪽 색 — 식 9~13px · 눈썹 색이 아님). 파스콰는 눈 밑의 위로 볼록한 볼 호를 지우지 않는다(`EraseRects`가 점만 덮고 볼 호는 `-Protect`로 지킴). 프루덴차의 눈썹 · 입 아래 가로 선도 `-Protect`.
- 차례: 그림을 게임에 넣은 뒤(작업 6) W1(덮개 만들기 · `-Verify`) → W2(눈 판정 — 다른 새 sonnet, 다섯 물음 ⓐ~ⓔ) → 고침 한 번(W3) → 두 번 걸리면 그 사람은 **깜빡임 없음**(장 · 덮개 · 표 줄을 안 넣고 BACKLOG 106b-n — G10 7448의 베아트리체 · 토마소의 길). 생성으로 고치지 않는다(이 계획의 몫은 그림 넷뿐).
- 파일: `docs/style/tools/blink-<prudenza|pasqua>.psd1`(살빛 밖이면 `-cover`도), `assets/art/clients/blink/<이름>.png`(저장소 경로의 덮개로 다시 돌린 `final.png`가 W1의 것과 sha256 같음), `tests/ambient_motion_tests.gd` `BLINK_BOXES`에 이름순으로(`pasqua.png`는 `ottavia.png` 뒤, `prudenza.png`는 `pippo.png` 뒤) `Rect2i(x0, y0, x1 − x0 + 1, y1 − y0 + 1)`(W1 allow 합), MANIFEST의 blink 줄 모음(피포 blink 줄 아래 — G10-3).

8069. **확인 — Q01의 꼴**(아래 "확인" 절):
- 자동 확인은 메인이 `tests/check.ps1`을 **전경으로** 돌려 요약만 읽는다. `PARTIAL`이면 같은 명령을 다시. verifier는 부르지 않는다(긴 견줌이 없다).
- 의뢰인 찍기는 check.ps1이 고르지 않는다(`impact.psd1` 11행 Ignore) — 판 S5의 playtester가 `run_client_shots.ps1 -Shots`로 창을 한 번 띄워 `RESULT:` 줄과 두 장을 본다. 차례는 메인이 `wait_turn.ps1`을 백그라운드로 걸어 받고 끝나면(실패해도) `-Release`. `sleep` 폴링 없음.
- 새 PNG의 `.import`(그림 둘 · 감은 눈 둘)는 첫 check.ps1의 가져오기가 만든다. **커밋할 트리(`.import` 포함)에서 `-Full`을 한 번 더** 돌린다(087b 2529).
- UI 장은 이 의뢰를 세우지 않으니(`tests/ui_shots.gd`에 `prudenza` · `letter_` · `inn_` 0 — Grep) 고른 장 · Full의 UI 모두 SAME이어야 한다. DIFF면 087b 2529의 길(새 `sonnet`이 바탕 장과 기계로 견줘 2387a의 세 상자 안이면 누출로 받아들이고 8069a에 적는다, 밖이면 멈춘다).

8070. **걸리면**:
- ① 굳은 확인에 걸린 줄을 눈 에이전트가 "자의 한계"라 하면 메인이 넘기고 판 106b와 덧줄에 적는다. 파스콰의 "마르치아와 갈림" 줄(녹슨 두건 부류 · 크림 앞치마 부류 · 곧은 띠 0)과 "굴리엘모와 갈림" 줄(흰 앞치마 부류 0), 프루덴차의 "붉은 덩이 0"(봉랍 · 피), 두 사람의 눈썹 들림 줄은 넘기지 않는다.
- ② 대표 면 · 큰 면의 **잰 색만** 걸리면(꼴은 통과) 다시 그리지 않고 칠을 옮긴다(바이블 13.8 — `docs/style/tools/recolor-zanobi.ps1`(가장 최근의 칠 옮김)을 작업 폴더에 `recolor-106b.ps1`로 복사해 색 값만 바꿔 쓴다, 0장). 테두리 · 살 · 머리털 · 소품은 건드리지 않는다. 옮긴 뒤 같은 판을 다시 잰다. 프루덴차는 이 길이 기본이다(8062).
- ③ 아니면 다시 그리기(8059 — 직전 그림과 `Change:` 한 줄). 프루덴차: 쓰개 · 베일 → `Nothing covers her head; her hair is pinned up in a small bun high at the back.`, 봉랍 · 글자 → `The folded letter is plain pale paper with no seal and nothing written on it.`, 장부가 열림 → `The account book is closed.`, 세라피나 · 분홍으로 읽힘 → `Her gown is a very dark muted wine colour.`(`-2` · `-3`의 `Change:` 줄도 8064의 없어야 할 말을 Grep한다), 근심 → `Her eyebrows are level and close together; she looks careful, not worried.`. 파스콰: 두건이 곧은 띠 · 녹슨 색 → `Her kerchief is soft pale sage linen covering all her hair, knotted at the back of her neck.`, 앞치마가 크림 · 흰색 → `Her apron is the same pale sage as her kerchief.`, 초에 불 → `The candle is not lit.`, 등불 → `She holds an open copper dish with one short candle, not a lantern.`, 웃음 터짐 → `Her mouth is closed, a wide gentle curve.`. 화풍이 어긋나면 `basis/client-benedetto.png`를 둘째 그림으로 더한다.
- ④ 몫 안에서 넘지 못한 사람은 그림을 두지 않는다 — 그 의뢰는 `NO_PORTRAIT`에 남고(색 도형), `RENAMED` · T455 ③(프루덴차) · 찍기 줄도 그대로, BACKLOG 106b-n. 다른 사람은 그대로 넣는다. 다른 곁 계획의 몫을 당겨 쓰지 않는다.

8071. **커밋의 차례**: C0(계획) → C1(견본 · 명세 · 바이블 · 프롬프트, 생성 0 · Godot 0) → [생성 — 호출 전후 `git status` 깨끗] → C1b(다시 그리기 프롬프트 — 쓸 때만, **그 다시 그리기 호출 전에** 덧커밋) → C2(그림 · 감은 눈 장 · 덮개 · 데이터 · 테스트 · 기록 — V3 `-Full` OK 트리) → C3(문서 · HANDOFF "합칠 수 있음"). 생성이 도는 동안 저장소를 고치지 않는다 — 넣기 · 깜빡임 · 데이터 · 테스트(작업 6~8)는 모든 생성 · 다시 그리기 · 칠 옮김이 끝난 뒤다.

8072. **애셋 기록**: `assets/MANIFEST.md` 의뢰인 절에 두 줄(파일 · 쓰는 의뢰 · 450×675 · `generated` · 원본 `docs/style/basis/client-<이름>.png` · 프롬프트 · thread · 손질(칠 옮김을 했으면 그 색) · sha256 · 굳은 확인의 PASS/넘긴 줄 · 밉맵 끔)과 blink 줄(붙였으면 — 상태 `edited`, 출처 = 원 그림 + `facetouch.ps1` + 덮개, sha256, "눈 상자 밖 바뀐 화소 0 · 알파 같음 · 깜빡임 장(106b)"). 원본 둘을 `docs/style/basis/`에 올리고 `basis/README.md`에 한 줄씩("메인이 대신 고름 — 106b"). `docs/style/GENERATION.md`에 "계획 106b" 절(몫 · 호출 · 재기 · 칠 옮김 · 배운 것 — `gen-log.md`에서 옮김). `docs/style/tools/README.md`에 덮개 두 줄(덧붙임만). 바이블 4절 "의뢰인" 문단 끝에 둘의 한 줄, 표정 설명 한 줄, 쓸 만한 배운 것이 있으면 13.8에 한 줄.

## 판

작업 폴더 `%TEMP%\bravi-106b\`. 판의 장은 sonnet 에이전트가 만들고, 메인은 판정 줄만 받는다.

| 판 | 무엇을 나란히 | 굳은 확인(수) | 눈 확인(새 sonnet 에이전트 — S5만 playtester) |
|---|---|---|---|
| **S0** 스케치(0장) | ① 스케치 둘을 카운터 방 합성(의뢰인 자리 (80, 120) 300×450)에 서른둘 의뢰인과 한 줄로. ② 한 색 실루엣 줄. ③ 짝 줄 — 프루덴차 스케치 · `basis/zanobi-front.png` · 조반나 · 세라피나 · 루치아 · 아델레 · 안셀모 · 오르솔라 / 파스콰 스케치 · `basis/marzia-front.png` · 굴리엘모 · 오타비아 · 넬라 · 오르솔라 · 조반나 · 체칠리아 · 프루덴차 스케치. ④ 표정 둘과 표 41줄 | 054의 ⓐ 얼굴 높이(클라라 · 비토리오 평균 ±15%) · ⓒ 틀(위 4줄 · 위쪽 450행 좌우 4열 불투명 0 — 쪽 · 촛대 포함) · ⓓ 구멍 0 · ⓔ 얼굴 상자 안 소품 0 · 대표 면과 점유 10% 넘는 면(8062) · 표정의 둘 이상 다름(8063) · 눈썹 들림 ≤ 0.025 Fh · 사람마다의 표지(아래) | 둘이 서른둘과 섞이지 않는다. 프루덴차가 자노비의 누이로 보이고(머리털 · 눈 · 집안 색) 조반나 · 세라피나와 한눈에 다른 사람이며, 장부와 편지가 둘로 읽힌다. 파스콰가 마르치아와 같은 판에서 한눈에 다른 사람이고, 굴리엘모의 앞치마 · 오타비아의 열쇠와 등불이 떠오르지 않으며, 촛대가 등불 · 무기로 읽히지 않는다. 넬라와 초록끼리 섞이면 8061의 자두빛 대안 |
| **S1a** 프루덴차 · **S1b** 파스콰(생성 뒤, 사람마다) | 생성 원본 · 지운 장 · 450 손질본 · 카운터 합성, 그 사람의 짝 줄(S0 ③) | 034 작업 4(H3 · H4 · H5 · K1 · K2′ · K3′ · K5 · K6 · G8) + S0의 줄을 잰 색으로 + d2 20화소 이상 덩이 0(필요하면 `cutpocket.ps1`) + 눈썹 들림 ≤ 0.03 Fh + 사람마다의 표지 | 프루덴차: 신중한 젊은 귀족 여인, 닫힌 장부와 봉랍 없는 편지, 신중이 근심 · 언짢음으로 읽히지 않는다. 파스콰: 푸근한 안주인, 불 없는 구리 손촛대 · 허리의 열쇠, 푸근함이 웃음 터짐으로 읽히지 않는다. 둘 다 칼 · 피 · 글자 · 십자 없음, 눈이 뜬 점 |
| **W1 · W2** 감은 눈(8068 — 0장) | G10 계획 70~81행 그대로: 덮개 · `-Verify` 세 값 · `look\<이름>-face.png` · `-game.png` | `-Verify` `outside_changed=0 · foreign_color=0 · allow_hits=other:0,protect:0` | ⓐ~ⓔ 다섯 물음(G10 W2). 판정 줄 붙임 / 고침 / 뺌 |
| **판 106b** 띄움(막지 않음 — 8066) | `%TEMP%\bravi-106b\board-106b.html` 한 장: 사람마다 카운터 합성(게임 크기), 프루덴차 곁에 자노비 전신 · 조반나 · 세라피나, 파스콰 곁에 마르치아 전신 · 굴리엘모 · 오타비아, 사연 첫 문장, 굳은 확인 요약(PASS 수 · 넘긴 줄 · 칠 옮김), 눈 확인 한 줄, 잰 색 겹침(프루덴차 ↔ 안셀모 · 비토리오 · 오르솔라 · 자노비, 파스콰 ↔ 니노 · 넬라 · 마르치아), 감은 눈 나란히, 8066의 물음 셋과 기본값. 맨 아래 서른넷 한 줄 | — | 메인이 `start`로 띄우고 기다리지 않고 작업 6으로 간다. 답이 오면 8066의 길 |
| **S5** 게임(작업 9 — playtester) | 의뢰인 찍기 스물여덟(창 — `-Shots`) | `RESULT: OK (CLIENT SHOTS OK 28, 1280x720, …)`, `portrait,` 28줄이 모두 (80, 120) 300×450 ± 2 | `counter-prudenza` · `counter-pasqua` 두 장: 이름 글 · 말풍선과 다투지 않는다, 쪽 · 수건의 윗끝이 위 벽 줄에, 장부 · 촛대 · 열쇠가 카운터 앞 띠에 묻히지 않는다. `RESULT:`가 실패면 C2 전에 고친다. 눈에 걸린 것은 그림을 바꾸지 않고 HANDOFF_BOARDS의 판 106b 줄로 |

**사람마다의 표지**(S0 · S1의 굳은 확인. 서른둘 · 짝 상대에 견주는 문턱은 작업 0 ⑤의 표로 고친다. 부류는 채널 차 24 안이고, 살빛 · 나무와 겹치는 부류는 그 확인에서 빼고 덧줄에 적는다 — 085b 2452a의 꼴):
- **프루덴차**: 머리털 덩이가 `--za-hair` 부류(채널 차 ≤ 24), 머리 위에 머리털 부류 밖 덩이 0(쓰개 없음 — 쪽은 머리털 부류), 붉은 덩이 0(색조 345~15° · S ≥ 55%), 장부(`--sa-belt` 부류 덩이)와 편지(`--parch-1` 부류 덩이)가 둘 다 있고 얼굴 상자와 겹침 0 · 위 끝이 턱 + 0.8 Fh보다 아래, 장부 · 편지 · 목 천의 점유 각 < 10%. 대표 면의 잰 색조 337.4~343.3° · Y 0.30~0.329(8062 — 밖이면 칠 옮김). 세라피나 대표 면 부류(`#916D80`) 덩이 0.
- **파스콰**: 머리털 부류 덩이가 이마 위에 0(수건이 다 덮음 — 관자놀이의 작은 덩이는 INFO), 수건 덩이와 앞치마 덩이가 같은 부류(채널 차 ≤ 24) · 수건 아래 끝이 눈썹 위. 마르치아 두건 부류(`#9C6D5B` — `marzia-front.png`에서 다시 잼) 덩이 0, 마르치아 앞치마 부류(`#C5B59C`) 덩이 0, 굴리엘모 앞치마 부류(`#EFE9DD`) 덩이 0. 구리 부류(`--pq-copper`) 덩이가 얼굴 상자 밖 · 점유 < 10%, 신호 구역 노랑(불꽃) 덩이 0. 열쇠(`--ce-tin` 부류) 덩이가 허리 높이(턱 + 1.2 Fh 아래). 얼굴 높이 ÷ 폭 INFO(둥근 칸 0.86~1.05).
- 신중의 입 아래 가로 선 · 푸근함의 볼 호는 눈 확인(작은 선이라 재지 않는다).

## 테스트(결정 8067 — 새 ID 없음)

| ID · 파일 | 고침 |
|---|---|
| T77 · `tests/counter_art_tests.gd` `PORTRAITS`(9~56행) | 55행 뒤에 한 줄: `"circuit_prudenza.tres": "prudenza.png", "letter_1.tres": "prudenza.png", "letter_2.tres": "prudenza.png", "letter_3.tres": "prudenza.png", "letter_4.tres": "prudenza.png", "inn_1.tres": "pasqua.png", "inn_2.tres": "pasqua.png", "inn_3.tres": "pasqua.png",` |
| T77 · 같은 파일 57 · 58 · 61행 | 57행 끝 "(087b가 다시 비웠다)" → "(106b가 다시 비웠다)". 58행 → `## 106이 프루덴차 · 파스콰의 여덟(circuit_prudenza · inn_1~3 · letter_1~4)을 더했고 106b가 그림을 넣어 PORTRAITS로 옮겼다(결정 2864 · 8058).` 61행 → `const NO_PORTRAIT: Array[String] = []`(타입 그대로) |
| T167 ① · 같은 파일 60행 `RENAMED` | `{"adele.png": [...], "prudenza.png": ["자노비의 누이 프루덴차", "프루덴차"]}`(아델레 줄은 글자 그대로) |
| T167 ③ · 같은 파일 62 · 63행 | 63행 `NEW_THREE` 끝에 `"prudenza.png", "pasqua.png"`. 62행 끝 "087b의 둘." → "087b의 둘, 106b의 둘." |
| T455 ③ · `tests/chapter_tests.gd` 1307행 | `_expect(errs, sc.client_portrait != null and sc.client_portrait.resource_path.get_file() == "prudenza.png", "[③] 곁 의뢰의 그림이 prudenza.png가 아니다")`(1299행과 같은 꼴) |
| T866 · `tests/ambient_motion_tests.gd` 21~41행 `BLINK_BOXES` | 붙인 사람만 이름순 한 줄씩(8068). 붙이지 않으면 고침 0 |
| T176 · T198 ⑨ | 고침 0 — 폴더의 PNG를 다 보고(d2), `NO_PORTRAIT`가 비면 여덟이 그림으로 센다 |
| 찍기 · `tests/client_shots.gd` 36행 뒤 | 두 줄 — `["counter-prudenza", "res://data/commissions/story/circuit_prudenza.tres"],` · `["counter-pasqua", "res://data/commissions/chains/inn_1.tres"],`. 3행 머리 주석 "의뢰인 스물여섯" → "의뢰인 스물여덟", "087b가 둘을 더했다" → "087b가 둘을, 106b가 둘을 더했다" |
| 찍기 · `tests/run_client_shots.ps1` 6 · 7 · 8 · 27행 | `$count = 28`. 6행 "(26 shots - … plan 087b two)" → "(28 shots - … plan 087b two, plan 106b two)", 7행 "CLIENT SHOTS OK 26" → "28" · "twenty-six" → "twenty-eight", 8행 "twenty-six" → "twenty-eight"(ASCII · BOM 없음) |

## 작업 목록

차례대로 한다. 완료 확인은 메인의 diff · 파일 읽기, 재기 도구의 판정 줄, check.ps1의 요약이다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기**(고치지 않는다). ① 가지 `art-106b`, `git status` 깨끗, 머리 `2ac914e`(또는 그 뒤의 C0). 여덟 의뢰의 `client_name` · ext_resource id · `load_steps` · `stage =` 줄을 Grep(근거 표와 같은가). ② 이 나무와 공용 `stage6-content`(`git grep` — 읽기만)에서 8058~8072 · `prudenza.png` · `pasqua.png` · `--pr-` · `--pq-` · `106b-`가 없는가. ③ `~/.codex/config.toml`의 해시, 의뢰인 서른둘 · `basis/zanobi-front.png` · `basis/marzia-front.png`의 SHA-256. ④ `%TEMP%\bravi-087b\`의 감싸개(`gen.ps1` · `run-codex-087b.ps1`, `-First` 포함)를 `%TEMP%\bravi-106b\`로 옮겨 이름 · 경로 · `-Name prudenza\|pasqua`만 바꾼다(넣는 그림의 해시 · `git-before.txt` · `git-after.txt` · `-TimeoutSec 170`, 한 장 꼴 — 안에서 `docs/style/tools/run-codex.ps1`을 `&`로 부른다). 없으면 새로 쓴다. ⑤ **서른둘의 표**(sonnet 에이전트 — `table29.txt`의 줄은 ③의 해시가 087b `task0.md` 33~61행과 같으면 그대로 쓰고, `bartolo` · `benedetto` · `taddeo`와 `zanobi-front.png`(더블릿 · 머리털 — INFO) · `marzia-front.png`(두건 · 앞치마 · 옷)만 새로 잰다): 8062의 시안 셋의 규칙 판정(`color29.ps1`의 사본), 가장 얇은 여유, 표지의 문턱을 수로. ⑥ 바이블 4절 표(116~155행) · 명세에만 있는 표정 줄을 센다(어림 41). ⑦ `check.ps1 -DryRun`("확인" 절) | `%TEMP%\bravi-106b\task0.md` | 일곱 답이 기록에 있다. ⑤의 표가 판 S0의 바탕이다. 시안이 붙으면 옮긴 값과 까닭(8062a). 넘을 수 없는 문턱이 있으면 그 줄을 어떻게 바꿀지 적고 멈춘다 |
| 1 | **견본 스케치와 판 S0**(0장). `docs/style/samples/106b-clients.html` — 스케치 둘(`085b-clients.html`의 손, 220×390 틀). `docs/style/tools/bake026.ps1`로 `docs/style/generated/in/106b-in-client-<prudenza\|pasqua>.png`(1024×1536, 바탕 `#D8D8D8`, 로컬). 판 S0(sonnet 준비 · sonnet 눈). 시안의 색 · 표정 줄 · 표지 문턱 · 소품 자리(8060 · 8061의 고침)를 고친다 | 견본 하나, 로컬 `in/106b-*` 둘, `board-S0*.png` · `measure-S0.txt` | 판 S0의 굳은 확인과 눈 확인을 스케치 둘이 넘는다(몫을 쓰기 전에 여기서 닫는다) |
| 2 | **명세 · 바이블 · 프롬프트**. 명세 팔레트 표(218행 `--td-coat` 뒤)에 `--pr-gown` · `--pq-dress` · `--pq-linen` · `--pq-copper`(각 `-sh`), "계획 106b의 줄" 절(사람마다 바꾸는 줄 · 새 색 · 표정 둘 · 판정 줄 — 판정 줄의 수치는 이 계획의 값 그대로), 바이블 4절 표정 두 줄과 설명 한 줄 · "의뢰인" 문단의 둘, 8절 팔레트(새 색). 프롬프트 둘(8064) | `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md`, `docs/style/prompts/106b-prudenza.txt` · `106b-pasqua.txt` | ASCII · 큰따옴표 0 · 금지 이름 0 · 8064의 없어야 할 말 0(Grep). 바꾸지 않은 블록이 `085b-giovanna.txt`와 글자까지 같다(diff). F11 세 구절. `docs/style/tools/check027.ps1`의 못 찾은 수 0. 마른 실행(`-DryRun`)의 명령에 `gpt-6.2-sol` · `high` · `read-only`, `--image` 하나. 판정 줄의 수치가 이 계획과 같다(087b 보고서 3번의 어긋남) |
| 3 | **C1 커밋** — 1 · 2의 파일(생성 0 · Godot 0) | — | `git status` 깨끗 — 생성 전 조건 |
| 4 | **알림 → 생성 2장**(8059의 차례). 첫 호출 전에 사용자에게 장 수를 알리고 판 S0의 스케치 줄 한 장을 `start`로 띄운다(알림이지 물음이 아니다 — 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다). 호출마다 `gen-log.md`에 먼저 적는다. 한 장이 나오면 지우기 → `cutpocket.ps1`(필요하면) → `fitclient.ps1` 450×675 → 칠 옮김(필요하면 — 8070 ②) → 판 S1(그 사람, 새 sonnet). 걸리면 8070(칠 옮김 → 다시 그리기, 상한 4 안). **다시 그리기 프롬프트(`-2` · `-3`)는 그 호출 전에 C1b로 덧커밋**. 그 밖에는 저장소를 고치지 않는다 | 로컬 `docs/style/generated/106b-<이름>.png`, 작업 폴더의 손질본 · `measure-S1<a\|b>.txt` · `board-S1<a\|b>.png` · `gen-log.md` | 판 S1a · S1b의 판정 줄. 호출 전후 `git status` 깨끗. 쓴 장 ≤ 4 |
| 5 | **판 106b 띄움**(8066). sonnet 에이전트가 `board-106b.html`을 만들고(감은 눈 칸은 작업 7 뒤에 채워 다시 띄움) 메인이 `start`로 띄운다. 기다리지 않는다 | `%TEMP%\bravi-106b\board-106b.html` | 띄웠다는 기록이 `gen-log.md`에 있다 |
| 6 | **그림을 게임에**. 손질본 → `assets/art/clients/<prudenza\|pasqua>.png`(판에서 본 장과 같은 해시), 원본 → `docs/style/basis/client-<이름>.png`, `basis/README.md` 두 줄, `assets/MANIFEST.md` 두 줄, `gen-log.md`를 `docs/style/GENERATION.md` "계획 106b"로(8072) | 위 파일 | 해시 대조. 기존 의뢰인 서른둘 · `zanobi-front.png` · `marzia-front.png`의 해시가 작업 0 ③과 같다 |
| 7 | **감은 눈 장**(8068 — W1 → W2 → 필요하면 W3, 0장). 붙인 사람만 덮개 · 장 · MANIFEST blink 줄. 저장소 경로로 다시 돌린 `final.png`의 sha256이 W2가 본 장과 같다 | `docs/style/tools/blink-<이름>.psd1`, `assets/art/clients/blink/<이름>.png`, MANIFEST, `docs/style/tools/README.md` | `-Verify` 세 값 0, W2 판정 줄 "붙임"(아니면 깜빡임 없음과 까닭을 `gen-log.md`에) |
| 8 | **데이터 · 테스트**(구현자 — Sonnet, Edit로만, 다시 읽지 않기, 세션 폴더 밖이라 고칠 범위를 한 번 Read, 새 이름 Grep). 의뢰 여덟(8067의 세 줄 — 지시문에 파일마다의 `load_steps` 새 값 · 새 줄의 자리 · id(`6_portrait` / `7_portrait`) · 그림 파일을 근거 표로 못박고, "숫자와 `format` 사이 띄어쓰기 하나", "`client_portrait`는 `stage =` 줄 바로 다음"), "테스트" 절의 표 | `data/commissions/story/circuit_prudenza.tres` · `data/commissions/chains/letter_1~4.tres` · `inn_1~3.tres`, `tests/counter_art_tests.gd` · `chapter_tests.gd` · `ambient_motion_tests.gd`(붙였을 때) · `client_shots.gd` · `run_client_shots.ps1` | 의뢰마다 diff 세 줄, 1행을 메인이 `load_steps=(8\|10) format=3`으로 Grep(여덟). 테스트 diff가 표 · 주석 · 찍기 줄 · T455 ③ 한 줄뿐. `run_client_shots.ps1`은 ASCII · BOM 없음. `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `tests/golden/` diff 0 |
| 9 | **V1 → `.import` 봄 → V2(판 S5) → V3 `-Full` → C2 커밋**("확인" 절). C2 = 그림 둘 · 감은 눈 장(붙인 만큼) · `.import` · 원본 둘 · 덮개 · `basis/README.md` · `tools/README.md` · MANIFEST · GENERATION.md · 의뢰 여덟 · 테스트(다시 그리기 프롬프트는 C1b에 이미). V3 뒤에 트리를 고치면 V3를 다시 | — | "확인" 절의 기대 요약. C2의 트리가 V3가 OK를 낸 트리와 같다 |
| 10 | **문서 → C3 커밋 → 멈춤**. 아래 "커밋" 절의 C3. 곁 세션의 HANDOFF에 "합칠 수 있음 · 끝 커밋"을 적고, 다음 곁 계획은 사용자가 고른다(곁 101b · 109b · G06b · 104b2 머리 — 메모리의 곁 갈래 줄) | 문서 | `check027.ps1`의 못 찾은 수 0. 10장 형식의 보고. `git status` 깨끗 |

## 확인(결정 8069 — 메인의 check.ps1 · S5만 playtester)

명령은 모두 `C:\godot\bravi-arttools`에서, check.ps1은 전경(PowerShell timeout 600000)이고 요약만 읽는다. 매 명령 앞에 `$env:BRAVI_CHECK_FG_SEC='480'`.

- **작업 0 ⑦**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -DryRun` → Godot 0. `check:` 줄의 바탕(믿는 트리)과 바뀐 경로를 적는다. `story-106`을 받은 뒤 이 가지에서 `-Full`이 돌지 않아 바탕이 `ae41518`이면 "전부"에 가깝게 고를 수 있다 — 그 줄을 적고 V1의 기대 수를 그에 맞춘다.
- **V1**(작업 8 뒤): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Budget 300` → 기대 요약: `import: OK`, 빠른 층의 고른 테스트 ALL PASS(역색인 · 표가 고른 `counter_art_tests`(T77 · T167 · T176) · `chapter_tests`(T455) · `stage6_tests`(T198 ⑨) · `ambient_motion_tests`(T866) · `character_tests` · 의뢰 폴더를 읽는 테스트 · `hand-act2-link-window`의 `week2_frame_tests` · `long_frame_tests` · `chain_tests` — 수는 그 실행의 고름 줄 그대로), `storygold` · `storygold100` SAME, UI(`counter-*` · `select-many` · `select-story` · `select-posture`) SAME, 마지막 줄 `CHECK: OK`. `PARTIAL`이면 같은 명령을 다시. 끝나면 메인이 `git status`로 새 `.import`(그림 둘 · 감은 눈 장)를 보고 `uid=` · `mipmaps/generate=false`를 Grep(`assets/art/clients/lucia.png.import`와 같은 꼴).
- **V2 = 판 S5**(playtester): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받은 뒤 이름을 넘긴다. playtester는 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_client_shots.ps1 -Shots %TEMP%\bravi-106b\shots`를 한 번(창) 돌려 `RESULT: OK (CLIENT SHOTS OK 28, 1280x720, …)`와 `portrait,` 28줄이 (80, 120) 300×450 ± 2인지 보고, `counter-prudenza.png` · `counter-pasqua.png`를 "판" 절 S5의 눈 확인으로 본다. 끝나면(실패해도) 메인이 `-Release`.
- **V3**(C2 직전, `.import`가 든 마지막 트리): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Full -Budget 300`을 OK까지(PARTIAL이면 다시) → 기대 요약: 테스트 ALL PASS(수는 작업 0 ⑦의 바탕 · 104b 끝의 `-Full`(k1-d666f56)에 106이 더한 것과 같음 — 새 ID 0) · 스모크 · 카운터 · 걸음 골든(`storygold` · `storygold100` · `storygold500`) SAME · 상대 57 · 패턴 · UI SAME · `CHECK: OK`. 이 트리로 C2를 만든다. C3는 문서만(Ignore)이라 더 돌리지 않는다.
- 돌리지 않는 것: verifier · 봇 단계(`-Bots` — 새 상대 · 새 규칙이 아니다) · 녹화(`run_motion_reel.ps1` — 깜빡임은 T866 · T875가 덮고, 녹화 장면의 손님은 피포 · 베아트리체라 바뀌지 않는다).
- 다르면: 테스트 FAIL은 `fail:` 줄과 `logs:`의 걸음 로그로 원인을 좁혀 고치고(그림 · 데이터 · 테스트 표 안), 골든이 다르면 멈춘다(그림은 걷기 · 기록에 닿지 않아야 한다). UI DIFF는 8069의 길.

## 커밋

- C0 — 계획(메인).
- C1 — 견본 스케치 · 명세 · 바이블 · 프롬프트 둘(생성 0 · Godot 0).
- C1b — 다시 그리기 프롬프트(쓸 때만, 그 호출 전에).
- C2 — 그림 · 감은 눈 장 · `.import` · 원본 · 덮개 · 기록 · 의뢰 여덟 · 테스트. V3(`-Full`) OK 트리.
- C3 — 문서:
  - `docs/DECISIONS.md` 끝에 "계획 106b" 절 8058~8072(+ 덧줄 · 실행 줄 — 쓴 몫, 잰 색, 칠 옮김, 눈썹 들림, 깜빡임 붙임/뺌, V1 · V3 요약).
  - 보고서 `docs/reports/106b-prudenza-pasqua-portraits.md`(4번에 "메인이 대신 고른 것"과 판 106b의 물음 셋).
  - `docs/rules/commissions.md` 16행 — `NO_PORTRAIT` 문장 끝에 "106이 프루덴차 · 파스콰의 여덟을 넣었다가 계획 106b가 그림을 더해 그림 서른넷 — `NO_PORTRAIT`를 106b가 다시 비웠다."
  - `docs/style/act2-faces.md` 165 · 188행 "쓰는 파일" 줄 끝에 "— **106b 끝**(결정 8058, 그림 `prudenza.png` / `pasqua.png`)" 한 구절(덧붙임만).
  - `docs/HANDOFF_BOARDS.md` — 판 106b의 줄(물음 셋 · 기본값 · 띄운 HTML 경로).
  - `docs/BACKLOG.md` — 새 줄이 있으면 `106b-n`(넘긴 자의 한계 · 깜빡임을 뺀 사람 · 넘지 못한 사람).
  - `docs/PROGRESS.md` 끝, 이 곁 세션 폴더의 `docs/HANDOFF.md`(그림 곁 문단 — "106b 끝 · 가지 `art-106b` 끝 커밋 · 합칠 수 있음 · 판 106b 열림"). `CLAUDE.md` · 로드맵 097의 `b` 끝 표시는 뼈대가 합칠 때 단다(097 413행).

넘지 못한 사람이 있으면(8070 ④) 그 사람의 줄만 C2에서 빠지고 `NO_PORTRAIT`에 그 의뢰가 남는다(C3의 수도 그만큼).

## 합치는 쪽에 알릴 것(뼈대 — C3의 HANDOFF 문단에 옮긴다)

뼈대(작업 폴더 `C:\godot\bravi-096e2`, 가지 `story-108` 이후)가 `art-106b`를 합칠 때 겹칠 수 있는 파일. 이 계획은 `story-106`(`dc334ec`) 위에서 고쳤고, 뼈대의 107 · 108이 같은 파일을 고쳤는지는 이 나무에서 알 수 없다. **메인이 작업 0 또는 C3 전에 볼 명령**(읽기만, 결과는 HANDOFF 문단에 한 줄로):

`git -C C:\godot\bravi-096e2 diff --stat story-106 story-108 -- data/commissions/story/circuit_prudenza.tres data/commissions/chains/letter_1.tres data/commissions/chains/letter_2.tres data/commissions/chains/letter_3.tres data/commissions/chains/letter_4.tres data/commissions/chains/inn_1.tres data/commissions/chains/inn_2.tres data/commissions/chains/inn_3.tres tests/counter_art_tests.gd tests/chapter_tests.gd tests/ambient_motion_tests.gd tests/client_shots.gd tests/run_client_shots.ps1 assets/MANIFEST.md docs/style/STYLE_SPEC.md docs/STYLE_BIBLE.md docs/style/act2-faces.md docs/rules/commissions.md`

(가지 이름이 그 폴더에서 다르면 `git -C C:\godot\bravi-096e2 branch --list "story-10*"`로 먼저 본다. 같은 저장소라 `git -C C:\godot\bravi-arttools diff --stat story-106 story-108 -- …`로도 같은 답이 나온다.)

- 데이터: 여덟 의뢰의 그림 줄 셋(`load_steps` · ext_resource `6_portrait`/`7_portrait` · `client_portrait`). 뼈대가 이 파일에 ext_resource를 더했으면 합칠 때 `load_steps`를 ext_resource + sub_resource + 1로 다시 세고 id가 겹치지 않게 한다. 글 줄은 3방향(097 414행 — 뼈대는 그림 줄 셋을 고치지 않는다).
- `tests/counter_art_tests.gd`: `PORTRAITS`(덧붙임 — 두 쪽 다 남김), `NO_PORTRAIT`(**합친 나무에서 다시 셈** — 106b가 뺀 여덟 말고 뼈대가 107 · 108에서 더한 것은 남긴다), 57 · 58 · 62행 주석은 낱말 단위 3방향, `RENAMED` · `NEW_THREE`(덧붙임). 줄 번호가 아니라 상수 이름으로 맞춘다(뼈대 쪽은 `PORTRAITS`에 줄이 더해져 이미 두 줄 밀렸다 — tech 검토 1회차 권고).
- `tests/chapter_tests.gd` 1307행 T455 ③ — 뼈대의 테스트 파일이다. 뼈대가 T455를 고쳤으면 이 한 줄만 3방향.
- `tests/ambient_motion_tests.gd` `BLINK_BOXES`(덧붙임), `tests/client_shots.gd` · `run_client_shots.ps1`(찍기 수 — 합친 나무에서 다시 셈).
- 그림 · 기록: `assets/art/clients/prudenza.png` · `pasqua.png` · `blink/`(+ `.import`), `assets/MANIFEST.md`, `docs/style/`(명세 · GENERATION · prompts · samples · basis · tools), `docs/STYLE_BIBLE.md` 4 · 8절 — 덧붙임끼리는 두 쪽을 다 남긴다.
- 0줄: `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `tests/duel_stats.gd` · `tests/impact.psd1` · 골든 · UI 장.

## 위험

- **R1 프루덴차의 포도주가 규칙 창을 벗어난다**(창이 색조 ±3° · Y 0.03로 가장 좁다): → 칠 옮김(0장)이 기본 길, 판 S1의 표지가 창을 수로 잰다. 창 밖으로 옮겨야만 읽히면 판 106b 물음 ②로.
- **R2 파스콰가 마르치아로 읽힌다**(같은 `inn_2` 판 — 두건 · 앞치마 · 50대 여자): → 쑥빛 한 칠의 수건과 앞치마 · 병녹색 · 구리 촛대, 수건은 목덜미 매듭(곧은 띠 없음), 없어야 할 말(`rust` · `band` · `rod` · `cream` · `white`), 표지의 마르치아 부류 0, S0 · S1 짝 줄 첫째에 `marzia-front.png`. 걸리면 자의 한계로 넘기지 않고 다시 그리기.
- **R3 쑥빛 리넨이 생성에서 크림으로 기운다**(S 14라 색조가 잘 흔들린다): → 프롬프트에 칠 hex, 표지의 굴리엘모 · 마르치아 앞치마 부류 0, 걸리면 칠 옮김.
- **R4 파스콰가 넬라와 "초록 옷의 일하는 여자"로 섞인다**: → 병녹 Y 0.32 대 넬라 풀빛 0.54 · 머릿수건 · 촛대, S0 눈 확인. 걸리면 자두빛 대안(8061 — 0장).
- **R5 촛대가 등불(오타비아) · 무기로, 불꽃이 신호 구역으로 읽힌다**: → 열린 얕은 접시 · 불 켜지 않은 초 · 가슴 높이, `flame` · `lantern` 없음, 신호 노랑 덩이 0.
- **R6 프루덴차가 세라피나 · 조반나와 섞인다**(귀족 여인 · 쪽진 머리): → 높은 쪽 · 장부 · 짙은 포도주(세라피나와 Y 0.15), S0 짝 줄.
- **R7 표정이 근심(신중) · 웃음 터짐(푸근함)으로 읽힌다**: → 눈썹 들림 ≤ 0.03 Fh 굳은 확인, 입 아래 선은 짧게 · 푸근함은 다문 입. 걸리면 `Change:` 한 줄.
- **R8 `letter_4`의 다른 이름이 T167 ①을 깬다**: → `RENAMED` 한 쌍(8067). V1의 T167이 잡는다.
- **R9 T455 ③을 잊는다**(뼈대 테스트가 "그림 없음"을 단언): → 테스트 표에 못박고 V1의 고름에 `chapter_tests`가 든다(의뢰 폴더 · 이야기의 역색인).
- **R10 깜빡임 덮개가 볼 호 · 입 아래 선을 지운다**: → `-Protect`, W2 ⓓ. 두 번 걸리면 그 사람만 깜빡임 없음(막지 않음).
- **R11 몫 4가 모자란다**: → 칠 옮김 · 자의 한계로 아끼고(R2 · 눈썹 · 붉은 덩이 줄만 빼고), 넘지 못한 사람은 `NO_PORTRAIT`에 남긴다(8070 ④).
- **R12 구현자가 `load_steps`를 잘못 센다**(7 → 8과 9 → 10이 섞임): → 지시문에 파일마다 새 값을 못박고 메인이 V1 전에 Grep.
- **R13 뼈대와 겹친다**: 위 "합치는 쪽에 알릴 것".

## 되돌리기

- 쉽다. 한 사람을 빼면 8058의 되돌리기. 둘을 다 빼면 C2를 되돌리고 `NO_PORTRAIT`에 여덟이 돌아온다(T455 ③도 함께 되돌아간다).
- 색만 바꾸는 것(판 106b ① · ②)은 칠 옮김 0장 — 그림 파일 · 감은 눈 장(같은 덮개로 다시 돌림) · MANIFEST sha256을 바꾸는 덧커밋.

## 넘기는 것

- **뼈대**: 다음 계획의 작업 0에서 `art-106b`를 합친다(097 413행). 위 "합치는 쪽에 알릴 것".
- **110 · 11장**(프루덴차 11장 증인 후보, 8장 매듭): 글이 그녀를 그릴 때 그림의 꼴을 따른다 — 정수리 뒤 높은 쪽의 짙은 머리, 짙은 포도주 드레스, 닫힌 작은 장부와 봉랍 없는 편지. 파스콰는 쑥빛 머릿수건과 앞치마, 병녹 드레스, 불 켜지 않은 구리 손촛대, 허리의 쇠 열쇠.
- **자노비의 의뢰인 그림(11장의 곁 몫)**: 누이와 같은 머리털 칠 · 점 눈을 이미 쓰므로 그 계획이 둘을 나란히 본다.
- **다음 의뢰인 그림(111b · 116b · 119b)**: 이 계획의 색 표(작업 0 ⑤ + 새 넷)를 바탕으로 쓴다 — 큰 면의 빈 자리가 짙은 포도주(340° · Y 0.31) · 병녹(140° · Y 0.32) · 쑥빛(111° · Y 0.74)으로 더 좁아졌다. 남은 어두운 빈 곳은 자두빛(292~297° · Y 0.30~0.42) 정도다.

## 사용자 결정 필요

- **꼭 정할 것 없음**(결정 8058~8072는 메인이 대신 고름 · 임시).
- **알림(묻지 않음)**: 생성 2장(사람마다 1), 상한 4(다시 그리기 2), `gpt-6.2-sol` · `high`. 첫 호출 전에 판 S0의 스케치 줄 한 장을 띄운다 — 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다.
- **판 106b(막지 않음 — 답이 없으면 기본값)**: ① 파스콰의 "구리 냄비빛"을 대표 면이 아니라 손촛대에 둔 것 — 기본 이대로(대안 드레스 자두빛, 0장) ② 프루덴차의 포도주가 자노비의 누이로 읽히는가 — 기본 이대로(대안 규칙 창 안의 밝기 옮김, 0장) ③ 얼굴 · 소품 — 기본 이대로(반대하면 남은 몫으로 그 사람만 다시). 답에 따라 달라지는 것: ① · ②는 그림 파일 하나와 감은 눈 장 · MANIFEST sha256의 덧커밋, ③은 생성 1장과 같은 덧커밋.
- 단계: 9장의 단계를 넘지 않는다(진행 중 ① 2막 로드맵의 곁 계획).
