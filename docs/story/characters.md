# 인물 노트

## 쓰임

이름 있는 인물마다 겉과 속, 장점이 곧 약점인 성질, 막을 거치며 바뀌는 길, 한 번의 놀라움을 적는 작가 · 검토자용 노트다. 게임에는 실리지 않는다(2167). 판의 글(사연 · 한마디 · 흥정 · 정산 줄 · 소식 · 장 글)이 정본이다. 노트는 그 글이 지금 무엇을 보이고 무엇을 아직 안 보이는지, 다음 어느 판이 그것을 보일지를 적는다. 기준은 docs/story/expansion-2026-12-05.md "입체적 인물"의 넷이고, 꼴은 계획 093 결정 2192다. 새 인물을 세우는 계획은 노트를 먼저 쓴다.

파일이 30KB를 넘는다. 한 사람만 볼 때는 ^## <id>를 Grep해 그 머리부터 다음 머리 앞까지만 읽는다.

## 꼴

- 머리: 사람마다 하나, id는 아스키 소문자와 밑줄만. 다른 머리는 한글로 쓴다.
- 칸의 차례: 이름 · 겉의 바람 · 속의 필요 · 장점이 곧 약점 · 바뀜의 궤적 · 한 번의 놀라움 · (상대만) 칼과 사연 · 나오는 판. 콜론 뒤를 비우지 않는다. 궤적은 아래 줄 다섯(S0 1막 · S1 막간 · S2 2막 · S3 3막 · S4 엔딩 뒤)이 다 있고 비지 않는다.
- 보임 표시(줄 끝, 거북등 괄호 안): 판 = 지금 판의 글에서 읽힌다 / 비침 = 한 줄 암시뿐 / 노트만 → 계획 = 아직 판에 없고 그 계획(번호, S4는 '엔딩 뒤'도 — 124 3224)이 보인다. 겉 · 속 · 장점이 곧 약점 · 놀라움 · 칼과 사연 · S0~S4 줄에 붙는다. 계획별로 모으면 배정이 된다(T424).
- 백틱: 궤적 · 놀라움 · 나오는 판 줄의 백틱에는 데이터에 있는 플래그와 판 경로만 둔다. 아직 없는 플래그 · 판은 백틱 없이 "094가 더함"처럼 쓴다. 코드가 남기는 표시(놓침 · 미룸 · 닫힘 · 서장 · 부상)와 장의 열림 · 끝남 표시는 쓰지 않는다.
- 되풀이 의뢰인의 S1~S4 줄에는 판 경로를 백틱으로 쓰지 않는다. 그 줄의 경로가 단계 수다(2194). 새 사본을 만든 계획이 그때 경로를 백틱으로 적는다.
- 거절: 되풀이 판(날 목록 · 꼬리의 의뢰)이나 플래그 없는 이야기를 돌려보내면 남는 데이터 플래그가 없다. 연계 판을 돌려보내면 그 연계가 닫힌다(코드의 표시뿐). 궤적 줄은 거절한 손이 어느 길로 가는지를 적는다.
- S2~S4는 "(방향)"으로 시작하는 한 줄이다. 097(2막 로드맵) · 3막 로드맵이 고칠 수 있다. 1막의 사실(지금 데이터)과 어긋나는 방향은 쓰지 않는다.
- 예정 머리: 이름 줄과 예정 줄 둘. 그 계획이 다른 칸을 채우고 갈래를 바꾼다. 온 예정 노트(099 — 결정 2781): 아직 데이터에 서지 않은 사람도 칸을 다 채울 수 있다. 이름 줄 바로 뒤에 예정 줄을 두고 나머지 칸은 선 사람과 같은 꼴로 쓴다. 그 사람을 처음 세우는 계획이 갈래를 바꾸고 예정 줄을 지운다.
- 길이: 인물당 2~3KB(상대는 `칼과 사연`과 판 경로 때문에 3KB 안팎 — 093이 1~1.5KB 목표에서 넓힘), 칸마다 한두 문장. 깊이는 판의 글을 늘려서가 아니라 판의 수로 쌓는다.

본보기(실제 노트는 줄머리에 "- ", 궤적 아래 줄은 "  - "를 붙인다):

```
## <id>
이름: <한글 이름> — 「<의뢰서 · 상대 이름>」 · <갈래>
<칸 이름>: <한두 문장> <보임 표시>
바뀜의 궤적:
  S0 1막: … <플래그> · <판 경로> … <보임 표시>
  S2 2막: (방향) … <보임 표시>
```

## 목차

- 인물(묶음 ㄱ): bartolo · ines · clara · gasparo · bruno · guglielmo · beatrice · emilio · orsola · vittorio
- 인물(묶음 ㄴ): lorenzo · agostino · cornelia · rosanna · boar · tomaso · nella · raffaele · cecilia
- 인물(묶음 ㄷ): serafina · bastiano · adele · anselmo · nino · matteo · leandro · silvio
- 인물(묶음 ㅁ): pippo · ottavia
- 인물(묶음 ㅂ): ferruccio · sandro · marzia
- 인물(묶음 ㅅ): lucia · giovanna
- 인물(묶음 ㅇ): ugo
- 인물(묶음 ㅈ): benedetto · taddeo
- 인물(2막 — 099): zanobi · diamante · lamberto · vincenza · irene · prudenza · pasqua · modesto · concetta · nofri · cataldo · domenico · ricciarda
- 인물(3막 — 201): gemma · chimenti · bonaiuto · tessa · uliva · jacopo
- 다음 묶음은 제 id를 여기 더하고, 노트를 이 파일의 끝에 넣는다.

## bartolo
- 이름: 바르톨로 — 상대 「바르톨로」(opponent_01) · 되풀이 상대
- 겉의 바람: 이겨서 체면을 세우는 것. 걸핏하면 결투장을 내고, 아버지 칼을 찾자 들떠서 아무에게나 또 낸다. 〔판〕
- 속의 필요: 아버지의 빚과 이름을 제 손으로 갚고 칼을 내려놓아도 되는 자리. 결투로 번 돈이 다 아버지 빚으로 가서 남의 삯을 떼먹는다는 것은 누이의 한 줄로만 비친다. 〔비침〕
- 장점이 곧 약점: 놓지 않는 손. 막혀도 다시 휘두르고 떨어진 칼을 고쳐 쥐는 끈기가 아버지 칼을 되찾게 했고, 같은 손이 결투질과 빚을 놓지 못하게 묶는다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 염색장 웅덩이 둑(`data/commissions/variants/raffaele_pond.tres` — 제 결투장)과 벌통 곁 포도밭(`data/commissions/variants/hive_hireling.tres` — 포도밭 주인의 삯을 받고 나섬)에서 상대로 선다. 품삯 · 빨래 삯 · 모자값을 떼먹은 상대로 선다(`data/commissions/variants/first_blood_poor.tres` → `tomaso_helped`, `washer_done` 뒤의 `data/commissions/variants/washer_hand.tres`). 아버지 칼 연계에서 칼을 되찾고(`chain.fathers_sword.3`), 끝 판 `data/commissions/variants/sister_sword.tres`를 정산하면 결과와 상관없이 `knot.fathers_sword`가 선다. 끝 판을 거절하면 남는 데이터 플래그가 없다. 〔판〕
  - S1 막간: 늦은 단 하나가 날로 선다 — 8단 "끊어 베기"(opponent_01의 tier_8, 38일차 — 매듭 이야기 37일차 바로 뒤, 플래그와 무관해 모든 손에 온다). 이어 베기 셋 뒤에 칼을 고쳐 쥐는 긴 박(1.0초)이 끼고 마지막 베기가 아래까지 온다(빠르게가 아니라 결이 다르게, T113 그대로). 꼬리에서는 바르톨로 판이 이네스 사본보다 먼저 오므로 까닭의 첫 귀띔은 단 하루 전, 매듭 `data/commissions/variants/sister_sword.tres`의 정산 한마디에 있다 — 해냄(`sister_sword_kept`)이면 "밤엔 마당에서 베다가 끊고 칼을 다시 쥐네요" / 부분 · 못 해냄(`knot.fathers_sword`만)이면 "아버지 칼이 무거워 베기가 길어진대요". 이네스의 throw_match 사본 첫 문단이 같은 짝을 이어 말한다. 꼬리의 나머지 셋(feather_cut · first_blood · throw_bet)은 첫 문단을 바꾸지 않는다. 셋째 갈래(`chain.fathers_sword.3` 없음 — 연계를 돌려보내 칼을 못 찾은 손 — "결투장을 하도 내고 다니더니 막혀도 한 박을 더 이어요")와 매듭을 거절했거나 38일차까지 못 만난 손(`knot.fathers_sword` 없음)의 까닭은 79일차부터 막간 꼬리(tail_b1~7)의 이네스 자리에서 S0 대신 서는 같은 판 사본 `data/commissions/variants/throw_match_s1_late.tres`의 첫 문단이 싣는다(096c — 판 · 조건은 S0과 같고 사연만 다르다). 38~78일차에는 그 손들이 여전히 S0만 본다 — 의뢰에 날 칸이 없어 남은 틈(BACKLOG 096c-1, 판 S-L-1 ④). 그 손들도 카운터의 "이어 베기 8단"으로 단이 오른 것은 본다. 87일차, `knot.fathers_sword` 손에서 포목상 에밀리오의 한 번뿐인 판 상대로 선다 — 아버지 칼에 맬 칼띠 감을 외상으로 받는다(`data/commissions/variants/draper_belt.tres`). 남는 것: 버릇 "막히면 큰 베기", 외상 · 품삯 판의 상대 자리. 〔판〕
  - S2 2막: 칙령이 결투로 빚 갚을 길을 막자 그가 자노비의 끝을 보는 판에 이름을 넣으려 한다 — 이네스의 `data/commissions/variants/throw_match_s2.tres`(누이가 붙듦)와 가스파로의 `data/commissions/variants/throw_bet_s2.tres`("진다"에 몰린 판)의 사연이 말하고, 두 판의 상대로 선다. 99일차부터 2막 꼬리(102). 106일차에 둘째 늦은 단(9단 놓지 않는 베기 — 고쳐 쥐는 긴 박이 둘째 자리에 오고 그 뒤로 둘을 더 잇는다). 까닭의 첫 귀띔은 105일차 `data/commissions/chains/letter_1.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 '고쳐 쥐고도 안 놓더군요'), `data/commissions/variants/dandy_refusal.tres`(`knot.dojo`) · `data/commissions/chains/marketday_1.tres`의 첫 문단이 잇는다. 꼬리 S2 사본의 글은 그대로다(112 2928). 〔판〕
  - S3 3막: (방향) 연계 ㉫(칼 맡기는 집)에서 아버지 칼을 맡기러 와, 맡기기 전 마지막 판의 상대로 선다 — 놓지 않던 손이 처음 칼자루를 놓는 판(조건 후보: 무장 해제 — 124 3210의 연계 몫). 208(끝) — `data/commissions/chains/deposito_1.tres`(259일차 — 칼 든 손을 제대로 맞고서야 손이 칼자루를 놓는다, 3318) · `data/commissions/chains/deposito_3.tres`(291일차 — 하루 빌린 칼로 끝을 안 보는 판을 서고 손이 먼저 놓는다). 〔판〕
  - S4 엔딩 뒤: (방향) 떼먹었던 삯을 갚으러 토마소 · 넬라를 찾는 의뢰인으로 카운터에 선다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 체면 때문에 싸우던 사람이 진 판에 웃는다 — `data/commissions/chains/fathers_sword_3.tres` 정산 "지고도 웃더군". 복선은 `data/commissions/throw_match.tres` "한 번만 이기면 … 그만둘 거예요"(그를 채우는 것은 이긴 판이 아니라 아버지 칼로 끝까지 낸 판이었다). 〔판〕
- 칼과 사연: 이어 베기(청록). 한 번 들면 멈추지 않는 베기가 놓지 않는 성미와 같다. 버릇 "막히면 큰 베기"는 누이 · 토마소 · 넬라 · 클라라가 사연마다 "성질을 못 이기고"로 귀띔한다. 단은 4~11일차에 다 오르고 머물다가, 38일차에 늦은 단 하나(8단 끊어 베기 — 아버지 칼을 되찾은 뒤의 박)가 선다. 106일차에 둘째(9단 놓지 않는 베기 — 빚 문서를 쥔 2막의 박)가 선다. 〔판〕
- 나오는 판: `data/commissions/variants/first_blood_poor.tres` · `data/commissions/variants/washer_hand.tres` · `data/commissions/chains/fathers_sword_3.tres` · `data/commissions/variants/sister_sword.tres` · `data/commissions/variants/throw_match_s1_kept.tres` · `data/commissions/variants/throw_match_s1_failed.tres` · `data/commissions/variants/raffaele_pond.tres` · `data/commissions/variants/hive_hireling.tres` · `data/commissions/variants/draper_belt.tres` · 꼬리에서 상대로만: throw_match · feather_cut · first_blood · throw_bet · `data/commissions/variants/throw_match_s2.tres` · `data/commissions/variants/throw_bet_s2.tres` · `data/commissions/variants/throw_bet_s3.tres` · `data/commissions/variants/throw_match_pre_act2.tres` · `data/commissions/variants/throw_bet_pre_act2.tres` · `data/story/chapter_05.tres` · `data/commissions/variants/redirect_serafina_kept.tres` · `data/commissions/variants/redirect_serafina_failed.tres` · `data/commissions/variants/redirect_serafina_declined.tres` · `data/commissions/chains/letter_1.tres` · `data/commissions/variants/dandy_refusal.tres` · `data/commissions/variants/usurer_brow.tres` · ㉣ `data/commissions/chains/marketday_1.tres` · `data/commissions/variants/silvio_pepper.tres` · `data/commissions/chains/deposito_1.tres` · `data/commissions/chains/deposito_3.tres`(208 — 상대)

## ines
- 이름: 이네스 — 「바르톨로의 누이 이네스」 · 되풀이 의뢰인
- 겉의 바람: 오라버니가 결투질을 그만두는 것. 져 주기 · 모자 떨구기 · 칼 떨구기로 그 길을 하나씩 막는다. 〔판〕
- 속의 필요: 오라버니의 뒷수습에서 놓여나 제 이름으로 사는 것. 사연마다 "제가"(제가 판을 잡았어요 · 제가 숨겨 볼게요)가 이어지지만 저를 위한 청은 아직 한 번도 없다. 〔비침〕
- 장점이 곧 약점: 몰래 지키는 손. 오라버니가 모르게 판을 짜는 꼼꼼함이 그를 다치지 않게 하고, 같은 비밀이 그를 아이로 두고 그녀를 묶는다("오라버니는 아무것도 몰라요"). 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 꼬리의 `data/commissions/throw_match.tres` · `data/commissions/variants/sister_hat.tres`로 되풀이하고, 아버지 칼 연계를 연다(`data/commissions/chains/fathers_sword_1.tres` → `chain.fathers_sword.1`). 끝 판 `data/commissions/variants/sister_sword.tres`(`chain.fathers_sword.3` 뒤)를 정산하면 `knot.fathers_sword`. 꼬리 판을 거절하면 남는 플래그가 없고, 끝 판을 거절하면 매듭도 서지 않는다. 〔판〕
  - S1 막간: 꼬리 판(throw_match · sister_hat)의 사본으로 갈린다(꼬리에서 S0 바로 뒤에 선다). 갈림: 해냄 = `sister_sword_kept`(sister_sword의 해냄 — 충족도 70 넘음) → `data/commissions/variants/throw_match_s1_kept.tres` · `data/commissions/variants/sister_hat_s1_kept.tres` / 못 해냄 = `knot.fathers_sword` 있음 · `sister_sword_kept` 없음 → `data/commissions/variants/throw_match_s1_failed.tres` · `data/commissions/variants/sister_hat_s1_failed.tres` / 거절 = 둘 다 없음 → S0 판이 그대로 돈다("제가 숨겨 볼게요" 뒤에도 같은 부탁이 온다 — 거절을 가를 데이터 플래그는 두지 않았다). 79일차부터 막간 꼬리에서는 그 자리에 `data/commissions/variants/throw_match_s1_late.tres`가 선다 — 같은 부탁에 오라버니의 "막혀도 한 박을 더"를 귀띔하고 "한 번만 이기면 그만둘 거라고 저는 아직 믿어요"로 잇는다(096c). 거절의 S2는 097. 부분(칼은 떨궜는데 피를 봄 — "또 이를 갈아요")은 엔진의 해냄 문턱 아래라 못 해냄 쪽에 든다 — 못 해냄 사본은 칼이 어디 있는지 단정하지 않고 "그날 뒤로 … 이를 갈며"로 잇는다. 해냄이면 빈 칼집의 오라버니와 처음 터놓고, "이번엔 오라버니도 알아요"라며 져 주기 대신 대련을 청한다(몰래 짜던 판의 반대는 양쪽이 다 아는 판이다). 못 해냄이면 결투장을 더 내는 그를 위해 "마지막으로" 한 번 더 져 달라 한다 — 뒷수습이 깊어진다. 두 사본의 첫 문단이 오라버니의 바뀐 박(바르톨로 8단)을 귀띔한다. 남는 것: 피를 보지 말라는 조건, 첫 문단의 오라버니 버릇 귀띔, 그녀의 "제가". 〔판〕
  - S2 2막: 99일차부터 2막 꼬리(tail_c2 · c4 · c5 · c7)의 이네스 자리에서 `story.act.2`가 선 손에게 같은 판 사본 `data/commissions/variants/throw_match_s2.tres`(져 주기 × 바르톨로)가 선다. 칙령이 오면 결투로 빚 갚을 길이 막힌다며 오라버니가 자노비의 끝을 보는 판에 이름을 넣으려 하고 그녀가 붙들어 약속을 받는다(이 판에서 한 번 이기면 그 판엔 안 간다) — "우리 같은 집 다툼은 법정에 낼 돈이 없어요, 끝을 안 보는 판이라도 남아야 해요"(칼을 싫어하던 그녀가 끝을 보지 않는 판을 지키는 쪽의 말을 한다). 몰래 짜던 판이 아니라 오라버니가 아는 판이다 — "이제 오라버니한테 숨기는 건 없어요"(S1 해냄 손에게는 대련 뒤의 이어짐, 못 해냄 · 거절 손에게는 처음 털어놓음), 봐준 티 없이는 구경꾼 앞에서 오라버니가 웃음거리가 되지 않게 하려는 것이다. 해냄 한마디 "이젠 제 얘기도 해 볼까 봐요"가 S3의 복선. 1막 매듭을 거절했거나 못 만난 손도 막 표시로 닿는다(094-2). 2막 전 손은 그 자리에서 같은 판 `data/commissions/variants/throw_match_pre_act2.tres`(096c의 늦은 사본 글)를 본다. 첫 문단이 바르톨로 8단의 박을 다시 귀띔한다. sister_hat 자리(c1 · c3 · c6)는 S1 그대로(102 2816 · 2817). 7장 곁은 두지 않음(105 2848). 〔판〕
  - S3 3막: 250일차부터 3막 꼬리(tail_e1 · e2 · e5 · e6 · e7)의 이네스 자리에서 `story.act.3`이 선 손에게 `data/commissions/variants/throw_match_s3.tres`(칼 든 손 · 유효타만 × 코르넬리아)가 선다. 처음으로 저를 위한 의뢰 — 오라버니가 아니라 제 일, 밤마다 자은 실 꾸러미를 성문 세관이 칙령 날짜까지 묶어 둔 것 — 을 들고 와 이의의 대리인 판을 청한다(의뢰서의 이름은 그대로, 바뀜은 S4). 돌려보내면 '제 일은 제가 어떻게든'. 3막 전 손은 같은 자리에서 S2를 본다(204 3264). 〔판〕
  - S4 엔딩 뒤: (방향) 의뢰서의 이름에서 "바르톨로의 누이"가 빠지고, 오라버니와 나란히 빚 장부를 들고 온다. 〔노트만 → 222〕
- 한 번의 놀라움: 결투질을 막으려던 사람이 제 손으로 결투를 산다 — `data/commissions/chains/fathers_sword_1.tres` "그 전에 제가 판을 잡았어요". 복선은 `data/commissions/throw_match.tres`(봐준 티 없이 지게 해 달라 — 결과를 몰래 짜는 사람). 〔판〕
- 나오는 판: `data/commissions/throw_match.tres` · `data/commissions/variants/sister_hat.tres` · `data/commissions/chains/fathers_sword_1.tres` · `data/commissions/variants/sister_sword.tres` · `data/commissions/variants/throw_match_s1_kept.tres` · `data/commissions/variants/throw_match_s1_failed.tres` · `data/commissions/variants/sister_hat_s1_kept.tres` · `data/commissions/variants/sister_hat_s1_failed.tres` · `data/commissions/variants/throw_match_s1_late.tres` · `data/commissions/variants/throw_match_s2.tres` · `data/commissions/variants/throw_match_s3.tres` · `data/commissions/variants/throw_match_pre_act2.tres` · `data/story/chapter_05.tres` · `data/commissions/variants/ines_mill.tres`(91일차 — 의뢰인) · `data/commissions/variants/ines_crowd.tres`(일정 밖 · 연습 화면 — 키멘티의 구경 판)

## clara
- 이름: 클라라 — 「모자 장인 클라라」 · 되풀이 의뢰인
- 겉의 바람: 모자값과 손님. 깃털 · 소매 · 가면처럼 남의 것 하나만 떨궈 제 가게 앞을 되찾는 것. 〔판〕
- 속의 필요: 대리인 뒤가 아니라 제 이름으로 서는 것. 조합 법도대로라면 칼도 제가 들어야 한다는 걸 안다. `data/commissions/chains/lace_2.tres` 해냄 한마디 '칼은 제가 들었어야 해요'. 〔판〕
- 장점이 곧 약점: 조심성. "살갗은 안 돼요, 제가 곤란해져요"가 판을 깔끔하게 하고, 같은 조심이 거절할 때마다 그녀를 뒷문 · 덧문으로 물러서게 한다. lace_2의 '당번만 아니었으면 모른 척했을 거예요'. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 첫 주의 `data/commissions/feather_cut.tres`(바르톨로의 깃털), 꼬리의 `data/commissions/variants/milliner_hold.tres`, 이야기 `data/commissions/variants/rival_milliner.tres`(건너편 베아트리체와 법도의 겨룸). 되풀이 판은 남기는 플래그가 없어 해냄 · 못 해냄 · 거절이 다음 판을 가르지 않는다. 로산나의 되풀이 판 `data/commissions/variants/clara_mask.tres`는 꼬리 6 · 7의 문 자리에서 34일차부터 선다 — 문은 사육제 끝 판의 표시 `knot.carnival`이고, 문이 안 선 손에게는 같은 자리에 milliner_hold의 사본 `data/commissions/variants/milliner_hold_pre_mask.tres`가 선다(079b 2271). 레이스 연계 둘째 판(`chain.lace.2`)에서 조합 당번으로 베아트리체를 같은 법도로 따진다 — 해냄(이김을 물림) · 못 해냄(진 쪽) · 반쯤(법도를 어김) 모두 그녀가 사흘을 선다. 〔판〕
  - S1 막간: 고리는 clara_mask의 사본이다. 갈림: 해냄 = `clara_mask_kept` → `data/commissions/variants/clara_mask_s1_kept.tres` / 못 해냄 = `clara_mask_done`(정산 표시)만 → `data/commissions/variants/clara_mask_s1_failed.tres` / 거절 = 둘 다 없음(S0 판이 그대로 돈다). 못 해냄 사본을 다시 해내면 `clara_mask_kept`가 서서 다음부터 해냄 사본이 선다(되찾음). 해냄이면 구경꾼 몇이 제 가게 모자를 써 보고 산 뒤, 계단의 판을 쫓지 않고 제 가게 앞으로 부른다. 사연의 "뒷문"이 "앞문"이 되고 "제가 곤란해져요"가 한 번 빠진다(맨얼굴 · 가면이 벗겨진 순간에 대한 구경꾼의 반응은 로산나의 놀라움 — 사육제 끝 판의 몫이라 말하지 않는다). 못 해냄이면 덧문을 내린 날이 늘어 한마디가 더 물러선다. 남는 것: 살갗을 금하는 조건, 로산나 상대, 머리(가면) 유효타. clara_mask 묶음 셋은 꼬리 6 · 7의 문 자리에 서고 문은 `knot.carnival`이다(079b 2271 — 34일차부터). 〔판〕
  - S2 2막: 99일차부터 2막 꼬리 c3 · c6의 클라라 자리에서 `story.act.2`가 선 손에게 같은 판 사본 `data/commissions/variants/milliner_hold_s2.tres`(버티기 × 베아트리체)가 선다. 칙령이 조합의 대리 겨룸까지 막는다는 말에, 법도를 피하던 그녀가 진열창 겨룸을 제가 먼저 법도대로 청하고 "끝을 보지 않는 겨룸도 법도예요"라 한다. 첫 문단이 베아트리체 7단("처음 내민 칼이 진짜일 때")을 `knot.lace` 밖 손에게도 귀띔한다. 2막 전 손은 같은 판 `data/commissions/variants/milliner_hold_pre_act2.tres`를 본다. c6은 로산나 문 자리 대신 이 자리다 — c7은 112b가 막 문을 겹쳐 2막 손 가운데 `knot.carnival`이 없는 손에게 `data/commissions/variants/milliner_hold_s2_pre_mask.tres`(같은 판 · 같은 글)를, `knot.carnival` · `knot.inn` 손에게 로산나 판의 2막 사본 `data/commissions/variants/clara_mask_s2.tres`를 세운다(2942 · 2943). 〔판〕
  - S3 3막: 250일차부터 3막 꼬리의 클라라 자리(M — e2 · e3, 가면 자리 — e5 · e6)에서 `story.act.3`이 선 손에게 `data/commissions/variants/milliner_hold_s3.tres`(버티기 × 베아트리체)가, 가면 자리에서는 `knot.carnival` 손에게 `data/commissions/variants/clara_mask_s3.tres`(머리 × 로산나 — `knot.inn`을 묻지 않아 여관 판을 못 본 손도 받는다, 112b-1)와 그 밖의 손에게 같은 판 · 같은 글 `data/commissions/variants/milliner_hold_s3_pre_mask.tres`가 선다. 칙령 날짜 뒤로 겨룸 · 계단 판이 판관 장부에 적히자, 기록되는 판에 대리인은 세우되 의뢰서와 증인 칸에 처음 제 이름을 적는다(204 3266). 〔판〕
  - S4 엔딩 뒤: (방향) 사육제마다 가게 앞 계단이 구경판이 되고, 그 판의 모자를 그녀가 댄다. 〔노트만 → 222〕
- 한 번의 놀라움: 법도의 겨룸을 대리로 이겨 맞수 베아트리체가 사흘 망신을 서게 된 날, 곤란을 피하던 그녀가 "법도대로면 제가 칼을 들었어야 했어요"라며 대리로 얻은 이김을 물리고 사흘을 제가 선다 — 처음 제 이름으로 선다. 법도의 겨룸을 대리로 이긴 날 곤란을 피하던 그녀가 '법도대로면 칼은 제가 들었어야 해요'라며 이김을 물리고 사흘을 제가 선다 — `data/commissions/chains/lace_2.tres` 해냄 한마디(080 2277 — rival_milliner에 표시를 더하지 않고 같은 법도의 겨룸인 이 판에 둠). 복선은 `data/commissions/variants/rival_milliner.tres`의 거절 줄 "법도대로라면 제가 직접 칼을 들어야 하는데"(그녀는 처음부터 대리가 법도에 어긋남을 안다)와 못 해냄 줄 "사흘 동안 제가 고개를 숙이고 다녀야겠네요"(그 사흘의 무게를 안다). 〔판〕
- 나오는 판: `data/commissions/feather_cut.tres` · `data/commissions/variants/clara_mask.tres` · `data/commissions/variants/clara_mask_s1_kept.tres` · `data/commissions/variants/clara_mask_s1_failed.tres` · `data/commissions/variants/milliner_hold.tres` · `data/commissions/variants/milliner_hold_pre_mask.tres` · `data/commissions/variants/milliner_hold_s1_done.tres` · `data/commissions/variants/milliner_hold_s2.tres` · `data/commissions/variants/milliner_hold_pre_act2.tres` · `data/commissions/variants/rival_milliner.tres` · `data/commissions/chains/lace_2.tres` · `data/commissions/variants/hatter_stairs.tres` · `data/commissions/variants/hatter_apprentice.tres`(118일차 — 의뢰인) · `data/commissions/variants/clara_mask_s2.tres` · `data/commissions/variants/milliner_hold_s2_pre_mask.tres` · `data/commissions/variants/milliner_hold_s3.tres` · `data/commissions/variants/milliner_hold_s3_pre_mask.tres` · `data/commissions/variants/clara_mask_s3.tres` · `data/commissions/variants/milliner_sleeve.tres`(젬마 — 202, 일정 밖 · 연습 화면에서만, 문 자리는 3막 계획)

## gasparo
- 이름: 가스파로 — 「노름꾼 가스파로」 · 되풀이 의뢰인(궂은일)
- 겉의 바람: 판돈과 배당. 져 주기 · 머리에 줄 · 세 번 넘어뜨리기, 무엇이든 판으로 건다. 〔판〕
- 속의 필요: 제가 걸었던 사람이 끝까지 서는 것을 보는 것. 첫 판부터 바르톨로 쪽에 걸었다. 제 옳음은 노름판도 셈이 맞아야 한다는 것 — 판을 깎을 때도 약속한 몫은 치른다. `data/commissions/variants/bet_falls.tres` 못 해냄 '섰다면야 거기 건 놈들이 옳았소' — 제 판돈을 잃은 판에서도, 그 양반이 섰다면 선 쪽을 셈해 준다. 〔판〕
- 장점이 곧 약점: 판을 읽는 눈. 사람을 정확히 보고 걸지만, 정을 주어도 판돈의 말로만 한다("그 녀석이 지면 내 돈도 날아가니까"). `data/commissions/variants/customs_dice.tres` 부분 한마디 "셈이 깔끔하지 않소". 〔판〕
- 바뀜의 궤적:
  - S0 1막: 꼬리의 `data/commissions/variants/throw_bet.tres`(받으면 평판이 깎인다) · `data/commissions/variants/bet_head.tres`, 이야기 `data/commissions/variants/bet_falls.tres`는 남기는 플래그가 없다. 아버지 칼 연계의 둘째 · 셋째 판(`data/commissions/chains/fathers_sword_2.tres` → `chain.fathers_sword.2`, `data/commissions/chains/fathers_sword_3.tres` → `chain.fathers_sword.3`)에서 바르톨로의 칼값에 건다. 정산이면 결과와 상관없이 서고, 거절하면 연계가 거기서 닫힌다. 되풀이 판 `data/commissions/variants/bet_hand.tres`(우고 — 79일차부터 `knot.relic`이 선 손의 막간 꼬리 tail_b2 · b5에서 굴리엘모 판 자리, 문 없는 손은 같은 판 사본 `data/commissions/variants/bet_head_pre_hand.tres` — 096c)는 남기는 플래그가 없어 거절은 다음 판을 가르지 않는다. 한 번뿐인 판 `data/commissions/variants/customs_dice.tres`(72일차 — 순례철 성문 밖 판의 주사위 자루, 플래그 없음). 되풀이 판 `data/commissions/variants/bet_witness.tres`(람베르토 — 109, 250일차부터 3막 꼬리 tail_e5 — 204). 〔판〕
  - S1 막간: 갈림은 `knot.fathers_sword` · `sister_sword_kept`. 꼬리의 져 주기 판이 "바르톨로 쪽으로 걸었소"에서, 해냄(`data/commissions/variants/throw_bet_s1_kept.tres`)이면 "판이 또 떨군다에 몰렸을 때 그 녀석이 칼을 끝까지 쥐고 이긴다에 걸었소", 못 해냄(`data/commissions/variants/throw_bet_s1_failed.tres`)이면 "또 그 녀석이 이긴다에 걸었소"로 바뀐다(내기가 바르톨로의 승리를 품어 져 주기의 채점과 맞는다). 37일차부터. 거절 · 못 만난 손은 S0 판 그대로다. 〔판〕
  - S2 2막: 99일차부터 2막 꼬리 c1 · c3 · c4 · c6의 가스파로 자리에서 `story.act.2`가 선 손에게 같은 판 사본 `data/commissions/variants/throw_bet_s2.tres`(져 주기 × 바르톨로)가 선다. 칙령 소문에 광장 노름판이 마르고 남은 판돈이 "바르톨로가 진다"에 몰리자(지면 빚에 몰려 자노비의 끝을 보는 판에 이름을 넣는다), 그가 처음으로 한 푼도 걸지 않고 그 녀석 편에서 몰린 판을 뒤집어 달라 한다 — "몰린 판을 뒤집는 짜고 치기요, 알고 하는 부탁이오"(제 몫 없는 짜고 치기라 궂은일 셈은 S0과 같다. 속의 필요 — 제가 걸었던 사람이 서는 것을 보는 것 — 가 판돈의 말 없이 드러난다). 2막 전 손은 같은 판 `data/commissions/variants/throw_bet_pre_act2.tres`를 본다. 결과로 갈리는 S2는 103으로(102 2819). 〔판〕
  - S3 3막: 250일차부터 3막 꼬리(tail_e2 · e4 · e7)의 가스파로 자리에서 `story.act.3`이 선 손에게 같은 판 사본 `data/commissions/variants/throw_bet_s3.tres`(져 주기 × 바르톨로)가 선다. 칙령 날짜가 붙자 선 마지막 배당판에서 그날 끝에 설 판에 '떨어지되 꺾이지 않는다'를 걸 참이라, 걸기 전에 이 가게 손을 읽으려 티 없이 지는 판을 산다. e5의 가스파로 자리는 `data/commissions/variants/bet_witness.tres`(람베르토, `lamberto_met`)가 잇는다(204 3265 · 3267). 〔판〕
  - S4 엔딩 뒤: (방향) 노름판을 접고 바르톨로 남매의 빚 장부를 셈해 주는 사람으로 가게에 들른다. 〔노트만 → 222〕
- 한 번의 놀라움: 노름꾼이 남의 집 칼값을 마련하려 판을 짠다 — `data/commissions/chains/fathers_sword_2.tres`. 복선은 `data/commissions/variants/throw_bet.tres`(첫 판부터 바르톨로 쪽에 크게 걸었다). 〔판〕
- 나오는 판: `data/commissions/variants/throw_bet.tres` · `data/commissions/variants/bet_head.tres` · `data/commissions/variants/bet_falls.tres` · `data/commissions/chains/fathers_sword_2.tres` · `data/commissions/chains/fathers_sword_3.tres` · `data/commissions/variants/bet_hand.tres` · `data/commissions/variants/customs_dice.tres` · `data/commissions/variants/throw_bet_s1_kept.tres` · `data/commissions/variants/throw_bet_s1_failed.tres` · `data/commissions/variants/bet_head_pre_hand.tres` · `data/commissions/variants/throw_bet_s2.tres` · `data/commissions/variants/throw_bet_pre_act2.tres` · `data/commissions/variants/throw_bet_s3.tres` · `data/commissions/variants/gambler_hand.tres` · `data/commissions/variants/bet_witness.tres` · `data/commissions/variants/gambler_tent.tres`(131일차 — 의뢰인)

## bruno
- 이름: 브루노 — 상대 「브루노」(opponent_02) · 되풀이 상대 · 퇴역병 · ④에서 의뢰인
- 겉의 바람: 광장에서 무시당하지 않는 것. 빵 무게 · 모자 · 춤 · 전당포의 칼을 비웃고는 따지는 사람에게 칼을 뽑는다. 〔판〕
- 속의 필요: 군대에서 돌아와 잃은 쓸모와 자리. 실컷 휘두르게 받아 주면 지고도 웃고 가고, 군모를 떨군 뒤에도 주워 들고 자리에 앉는다. 〔비침〕
- 장점이 곧 약점: 병사의 버팀. 밀려도 자리를 지키는 고집이 그를 버티게 하고, 같은 고집이 회관의 군모 · 벌통 언덕의 담뱃대처럼 남의 자리에 눌러앉게 한다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 첫 판 `data/commissions/variants/close_baker.tres` 뒤, 짝 판의 편에 따라 다른 얼굴로 다시 선다 — `sided_baker`면 `data/commissions/variants/return_baker.tres`(나눔 줄의 아이를 밀침), `sided_hatter`면 `data/commissions/variants/return_hatter.tres`(진열대에 침). 짝 판을 거절하면 다시 서는 판도 없다. 아버지 칼 연계의 첫 판(`chain.fathers_sword.1`)과 길드 회관 · 벌통 언덕의 이야기에서 상대로 선다. ④ 퇴역병 연계에서는 의뢰인이 되어 첫째 판(`data/commissions/chains/veteran_1.tres` — `chain.veteran.1`)과 셋째 판(`data/commissions/chains/veteran_3.tres` — `chain.veteran.3`)을 맡고, 연계의 끝은 `knot.veteran`(해냄이면 `veteran_kept`)이다. 〔판〕
  - S1 막간: 53일차에 늦은 단 하나(8단 둘레 휩쓸기 — 휩쓸던 칼이 한 바퀴를 돌아 처음 줄로). 까닭의 첫 귀띔은 52일차 매듭 `data/commissions/chains/veteran_4.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 '판 둘레를 돈 걸음대로 칼도 둥글게'), 오르솔라의 `data/commissions/variants/legs_only_s1_kept.tres`(`veteran_kept`) · `data/commissions/variants/legs_only_s1_failed.tres`(`knot.veteran`만)의 첫 문단이 잇는다. 매듭을 거절했거나 못 만난 손은 S0 그대로. 99일차부터 2막 손에게는 오르솔라 S2(`data/commissions/variants/legs_only_s2.tres` · `data/commissions/variants/legs_only_s2_kept.tres`)의 첫 문단이 매듭과 상관없이 잇는다(103). 〔판〕
  - S2 2막: (방향) ④의 끝에서 광장의 질서를 맡은 그가 칙령의 2막에 결투를 말리는 쪽에 칼을 차고 선다 — 117 `data/commissions/variants/bruno_yard_kept.tres` · `data/commissions/variants/bruno_yard_failed.tres` · `data/commissions/variants/bruno_yard_declined.tres`(9장 끝 표시로 첫 문단이 갈림, 3061). 189일차에 2막 늦은 단(9단 떼어 놓는 휩쓸기 — 가운데서 한쪽을 밀고 아래로 되짚어 반대쪽 끝까지). 까닭은 같은 사본 셋의 사연('판을 말리는 쪽') · 한마디('떼어 놓는 칼'), `data/story/news/bruno_apart.tres`(9장 첫날 + 25), `data/commissions/variants/concetta_stall.tres` · `data/commissions/variants/pippo_cap.tres`의 첫 문단이 잇는다. 꼬리 사본의 글은 그대로다(120b 3122). 〔판〕
  - S3 3막: (방향) 연계 ㉫에서 퇴역 군도를 칼 맡기는 집에 맡기고, 맡긴 칼들의 문간을 칼 없이 지키는 판에 선다(의뢰인 · 상대는 208이 고름) — 처음으로 칼을 뽑지 않고 자리를 지킨다. 208(끝) — `data/commissions/chains/deposito_2.tres`(266일차 — 사연 속 사람: 군도를 맡기고 칼 없이 문간에 선다). 〔판〕
  - S4 엔딩 뒤: (방향) 굴리엘모 빵집의 아침 줄에 서는 단골이 된다 — 군모 대신 빵 바구니. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 피 한 방울에 칼을 거두고 밀친 아이에게 빵값을 물어 준다 — `data/commissions/variants/return_baker.tres` 정산. 복선은 `data/commissions/variants/close_baker.tres` "지고도 실컷 휘둘렀다며 웃고 갔습죠"(지는 것보다 무시당하는 것을 못 견딘다). 그 놀라움이 `data/commissions/chains/veteran_1.tres`의 골목 법("피 한 방울이면 시비를 거두는")으로 되받아 돌아온다 — 이번엔 그가 칼을 뽑지 못해 대리를 산다. 〔판〕
- 칼과 사연: 휩쓸기(포도주빛). 크게 쓸어 오는 칼은 진영에서 익힌 칼이고, 버릇 "다리를 두 번 스치면 다리를 베고 위로 치켜 올린다"는 남의 발은 밟아도 제 다리는 못 건드리게 하는 성미다. 사연은 `data/commissions/chains/veteran_3.tres`가 해산된 연대와 군적 문서로 칼과 군대를 처음 잇는다. 단은 4~11일차이고 53일차에 늦은 단 하나. 189일차에 둘째(9단 떼어 놓는 휩쓸기). 〔판〕
- 나오는 판: `data/commissions/variants/close_baker.tres` · `data/commissions/variants/return_baker.tres` · `data/commissions/variants/return_hatter.tres` · `data/commissions/chains/fathers_sword_1.tres` · `data/commissions/variants/guild_hat.tres` · `data/commissions/variants/hive_pipe.tres` · `data/commissions/chains/veteran_1.tres` · `data/commissions/chains/veteran_3.tres` · `data/commissions/chains/veteran_2.tres`(의뢰인은 오타비아 — 그녀의 판에 서는 사람) · 꼬리에서 상대로만: legs_only · `data/commissions/variants/legs_only_s1_kept.tres` · `data/commissions/variants/legs_only_s1_failed.tres` · `data/commissions/variants/legs_only_s2.tres` · `data/commissions/variants/legs_only_s2_kept.tres` · `data/commissions/variants/legs_only_pre_act2.tres` · `data/story/chapter_05.tres` · `data/commissions/variants/draper_tent.tres` · `data/commissions/variants/usurer_tavern.tres` · `data/commissions/variants/nella_pipe.tres` · `data/commissions/variants/bruno_yard_kept.tres` · `data/commissions/variants/bruno_yard_failed.tres` · `data/commissions/variants/bruno_yard_declined.tres` · `data/commissions/variants/pippo_cap.tres`(215일차 — 상대) · `data/story/news/bruno_apart.tres`(소식) · `data/commissions/chains/fair_2.tres`(239일차) · `data/commissions/variants/concetta_stall.tres` · `data/commissions/variants/legs_only_s3.tres` · `data/commissions/variants/legs_only_s3_kept.tres` · `data/commissions/chains/deposito_2.tres`(208 — 사연 속 사람)

## guglielmo
- 이름: 굴리엘모 — 「제빵사 굴리엘모」 · 상대 「굴리엘모」(opponent_07)이자 의뢰인
- 겉의 바람: 빵 체면과 식지 않는 가마. 굴뚝 앞 간판 · 문 앞 소금 · 브루노의 칼을 칼로 가리되 "식기 전에!" 끝낸다. 〔판〕
- 속의 필요: 내일도 마주 볼 이웃으로 남는 것. 맞수를 넘어뜨려도 다치게 하지 말라 하고, 진 상대가 웃고 가기를 바란다("내일도 마주 보고 장사할 이웃입죠"). 〔판〕
- 장점이 곧 약점: 이웃의 넉살. 남은 빵을 거저 나누는 넉살이 그를 사랑받게 하고, 같은 넉살이 남의 사프란을 빵값 외상으로 쥐고 비단을 밀가루 손으로 주무르게 한다(실비오 · 에밀리오의 사연). 제 판에서도 `data/commissions/variants/close_baker.tres` 흥정 '모자라면 방앗간 외상에 얹습죠'. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 짝 판에서 편이 갈린다(`sided_baker` / `sided_hatter`). `sided_baker`면 `data/commissions/variants/return_baker.tres`로 다시 오고, `sided_hatter`면 `data/commissions/variants/after_hatter.tres`로 맞수의 일을 들고 온다(`baker_helped`). 둘 다 돌려보내면 남는 플래그가 없다. 레안드로의 `data/commissions/variants/noble_baker.tres`를 해내면 `story.oath_bent`(3장 갈래 글)이고, 3장 곁 이야기 `data/commissions/story/amends_leandro.tres`에서 그 레안드로를 받아 준다. ⑩ 끝 판(`knot.wedding`)에서 맏이의 혼례 아침, 문 앞 겨루기의 신랑 아버지 — 해냄이든 못 해냄이든 문을 연다(`data/commissions/chains/wedding_3.tres`). 신랑 큰아버지는 그의 형이다(이름 없음). 〔판〕
  - S1 막간: 67일차에 늦은 단 하나(7단 선 채 찍기 — 세 번 · 네 번 찍고도 물러서지 않는다, 꺾쇠가 없다). 까닭의 첫 귀띔은 66일차 매듭 `data/commissions/chains/wedding_3.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 '문 앞에선 치고도 선 채 버티겠답니다'). 이어 주는 사본은 아직 없다 — 그의 되풀이 판 `data/commissions/variants/bet_head.tres` · `data/commissions/variants/dance_shove.tres`가 규칙 갈래 R08f의 몫이라 그 뒤로(BACKLOG 096d2-1). 레안드로 판의 `story.oath_bent` 갈림은 이 단의 까닭으로 쓰지 않는다(096d2 2597). 99일차부터 2막 손에게는 에밀리오 S2(`data/commissions/variants/draper_apron_s2.tres`)의 첫 문단이 귀띔한다(103 — 67~98일차는 그대로). 〔판〕
  - S2 2막: (방향) 의뢰소들이 한편이 되는 2막에, 광장 판마다 빵을 나르는 이웃으로 끝을 보지 않는 판의 증인이 된다. 110의 8장 증인 줄은 디아만테 · 프루덴차가 맡아 서지 않았다(2905). 115 끝 — 9장 `data/story/chapter_09.tres`의 증인 줄(해냄 · 못 해냄, ⑩을 맺은 `knot.wedding` 손만): "광장 끝에 빵 바구니를 내려놓고 판이 끝날 때까지 떠나지 않았다". 165일차에 2막 늦은 단(8단 한 줄 찍기 — 한 기둥을 위 · 아래 · 가운데로 찍어 닫는다). 까닭은 `data/story/news/guglielmo_line.tres`(9장 첫날 + 1)가 모든 손에, `data/commissions/variants/beatrice_show.tres` · `data/commissions/variants/giovanna_inlaw.tres`의 첫 문단이 잇는다. 꼬리 S2 사본의 글은 그대로다(120 3111). 〔판〕
  - S3 3막: (방향) 칙령의 날 셈이 끝난 레안드로와 나란히 구경꾼 줄에 선다. 〔노트만 → 221〕
  - S4 엔딩 뒤: (방향) 새벽 나눔 줄에 브루노 · 레안드로가 함께 선다 — 그가 갚아 준 셈들이 한 줄에 모인다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 맞수 베아트리체의 모자를 구긴 손을 제 빵값으로 갚아 준다("값은 제가 치릅죠, 이웃이니까") — `data/commissions/variants/after_hatter.tres`. 복선은 `data/commissions/variants/pair_baker.tres` "내일도 마주 보고 장사할 이웃입죠". 〔판〕
- 칼과 사연: 치고 빠지기. "뜨거운 데서 손 빼듯 뒤로 뛴다"(레안드로의 사연)는 화덕 앞의 걸음이고, 버릇 "붙어 있으면 셋째에 밀친다"는 밀대를 내미는 손이다. 넉살 좋은 사람이 물러설 때 긴 틈을 보인다. 단은 6~16일차이고 67일차에 늦은 단 하나, 165일차에 둘째(8단 한 줄 찍기). 〔판〕
- 나오는 판: `data/commissions/variants/after_hatter.tres` · `data/commissions/variants/close_baker.tres` · `data/commissions/variants/easter_feud.tres` · `data/commissions/variants/pair_baker.tres` · `data/commissions/variants/return_baker.tres` · `data/commissions/variants/noble_baker.tres` · `data/commissions/variants/pair_hatter.tres` · `data/commissions/variants/bet_falls.tres` · `data/commissions/story/amends_leandro.tres` · `data/commissions/chains/fathers_sword_2.tres` · `data/commissions/variants/saffron_hand.tres` · `data/commissions/chains/veteran_1.tres` · `data/commissions/chains/veteran_4.tres` · `data/commissions/chains/wedding_3.tres` · 꼬리에서 상대로만: bet_head · draper_apron · dance_shove · `data/commissions/variants/draper_apron_s2.tres` · `data/commissions/variants/draper_apron_pre_act2.tres` · `data/commissions/variants/tomaso_oven.tres` · `data/commissions/variants/pippo_smoke.tres` · 증인 줄 `data/story/chapter_09.tres` · `data/commissions/variants/ottavia_bread.tres` · `data/commissions/variants/giovanna_silk.tres` · `data/commissions/variants/beatrice_show.tres` · `data/commissions/variants/giovanna_inlaw.tres`(219일차 — 상대) · 소식 `data/story/news/guglielmo_line.tres` · `data/commissions/chains/fair_1.tres`(233일차) · `data/commissions/variants/draper_apron_s3.tres` · `data/commissions/variants/well_woodpile.tres`(208 — 상대)

## beatrice
- 이름: 베아트리체 — 「모자 가게 베아트리체」 · 상대 「베아트리체」(opponent_06)이자 의뢰인
- 겉의 바람: 장사와 체면. 진열창 앞의 손님을 잡고, 외상 · 세는 미루고, 망신을 주거나 피하려 칼을 뽑는다. 〔판〕
- 속의 필요: "못된 이웃" 소리를 벗는 것. 광장의 말이 바뀌기를 바라 제가 이기게 져 달라고까지 한다. 〔판〕
- 장점이 곧 약점: 보여 주는 솜씨. 손님에게 남의 모자를 씌워 보이고 제 모자를 파는 수완이 가게를 살리고, 같은 수완이 외상 · 그을음 · 간판의 다툼마다 그녀를 못된 이웃으로 만든다. `data/commissions/chains/lace_4.tres` '창에 건 건 제 솜씨를 자랑하고 싶어서였어요' — 보여 주는 솜씨가 남의 레이스를 진열창에 걸어 잡혔다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 짝 판 `data/commissions/variants/pair_hatter.tres`에서 그녀 편(`sided_hatter`)이면 `data/commissions/variants/return_hatter.tres`로 다시 오고, 맞은편(`sided_baker`)이면 `data/commissions/variants/after_baker.tres`로 제 상대에게 져 달라 한다(`hatter_rematch`). 둘 다 돌려보내면 남는 플래그가 없다. 실비오의 판에서는 옛 조례를 읊다가 공청 소문에 첫 피로 물러서고, 도장 연계 둘째 판(`chain.dojo.2`)에서 마루를 다툰다. 레이스 연계에서 클라라의 겨룸 상대(`chain.lace.2`)로, 끝 판에서 의뢰인(`knot.lace`)으로 — 저택 집사의 주문이었음을 제 입으로 말한다. 〔판〕
  - S1 막간: 57일차에 늦은 단 하나(7단 내민 베기 — 늘 빈 고리로 내밀던 왼 위 첫 칸이 진짜로 온다). 까닭의 첫 귀띔은 56일차 매듭 `data/commissions/chains/lace_4.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 '처음 내민 칼에도 진짜를 섞겠다' — 남의 레이스를 진열창에 건 것이 제 솜씨 자랑이었다고 털어놓은 판), 클라라의 `data/commissions/variants/milliner_hold_s1_done.tres`(`knot.lace`)의 첫 문단이 잇는다. 매듭을 거절했거나 못 만난 손은 S0 그대로. 1막의 `hatter_rematch` 갈림은 이 단의 까닭으로 쓰지 않는다(096d2 2597). 〔판〕
  - S2 2막: (방향) 옛 조례를 읊던 입으로 끝을 보지 않는 판을 광장에 판다 — 구경거리를 파는 솜씨가 2막의 편이 된다. 판은 117 `data/commissions/variants/beatrice_show.tres`(205일차 — 관중 앞에서), 206일차에 2막 늦은 단(8단 다시 내민 베기 — 내민 첫 칸 뒤 셋째가 처음 내민 왼 줄로 돌아온다). 까닭은 그 판의 한마디 넷(해냄 · 부분 · 못 해냄 '처음 내민 쪽으로 한 번 더요', 거절 '다음엔 제 칼도 보여 줄래요')이 모든 손에 싣는다. 206 뒤 그녀가 서는 판은 꼬리뿐이라 글은 그대로다(120b 3122). 〔판〕
  - S3 3막: (방향) 3막 늦은 단의 첫 판(단을 두지 않으면 214가 고른 3막 판의 첫 문단)에서 기록되는 판 앞에 속임을 거두고 선다 — 보여 주는 것과 파는 것이 처음 갈린다. 〔노트만 → 214〕
  - S4 엔딩 뒤: (방향) 건너편 클라라와 진열창 하나를 나눈다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 대리인을 사서 제 상대로 세우고 져 달라 한다(평판까지 깎이는 판) — `data/commissions/variants/after_baker.tres`. 복선은 `data/commissions/variants/pair_hatter.tres` 반쯤 해냄의 줄 "저까지 못된 이웃 소리를 듣잖아요?". 〔판〕
- 칼과 사연: 속임 베기. 휘두르는 척을 섞는 칼은 남의 모자를 씌워 보이고 제 모자를 파는 손과 같다(클라라의 사연 "모자 고르듯 처음 내민 쪽을 덥석 막지 마세요"). 버릇 "소매를 두 번 스치면 챙 베기로 위를 두 번"은 모자 가게의 칼이다. 단은 5~15일차이고 57일차에 늦은 단 하나. 206일차에 둘째(8단 다시 내민 베기). 〔판〕
- 나오는 판: `data/commissions/variants/after_baker.tres` · `data/commissions/variants/pair_hatter.tres` · `data/commissions/variants/return_hatter.tres` · `data/commissions/variants/rival_milliner.tres` · `data/commissions/story/market_silvio.tres` · `data/commissions/chains/dojo_2.tres` · `data/commissions/chains/lace_2.tres` · `data/commissions/chains/lace_4.tres`(의뢰인) · `data/commissions/variants/draper_silk.tres` · `data/commissions/variants/easter_feud.tres` · `data/commissions/variants/pair_baker.tres` · `data/commissions/variants/silvio_band.tres` · 꼬리에서 상대로만: sister_hat · milliner_hold · `data/commissions/variants/milliner_hold_s1_done.tres` · `data/commissions/variants/milliner_hold_s2.tres` · `data/commissions/variants/milliner_hold_s3.tres` · `data/commissions/variants/milliner_hold_s3_pre_mask.tres` · `data/commissions/variants/milliner_hold_pre_act2.tres` · usurer_hand · `data/story/chapter_02.tres` · `data/commissions/variants/beatrice_show.tres`

## emilio
- 이름: 에밀리오 — 「포목상 에밀리오」 · 되풀이 의뢰인
- 겉의 바람: 이름과 값. 장터에서 더럽혀진 이름, 밀가루 손과 좀 핑계로 떼인 비단 값을 피 한 방울 · 한 줄로 받는 것. 〔판〕
- 속의 필요: 다음 장날에도 같은 사람들과 장사하는 것. 얼굴을 두라는 까닭이 늘 "다음 장날에도 마주쳐야 하니"다. 〔판〕
- 장점이 곧 약점: 바른 셈. "셈이 맞지 않소"의 엄격함이 장터의 믿음을 사고, 같은 엄격함이 흠 하나에도 값을 깎아 칼잡이와 이웃을 멀게 한다. `data/commissions/variants/draper_awning.tres`의 부분 한마디 "셈이 맞지 않소. 깎겠소". 〔판〕
- 바뀜의 궤적:
  - S0 1막: 첫날의 `data/commissions/first_blood.tres`(바르톨로), 꼬리의 `data/commissions/variants/draper_apron.tres`(굴리엘모), 이야기 `data/commissions/variants/draper_silk.tres`(베아트리체). 남기는 플래그가 없어 해냄 · 못 해냄 · 거절이 다음 판을 가르지 않는다. 되풀이 판 `data/commissions/variants/draper_gown.tres`(페루초 — 79일차부터 `knot.town_gown`이 선 손의 막간 꼬리 tail_b1 · b6에서 첫날 판 자리, 문 없는 손은 같은 판 사본 `data/commissions/variants/first_blood_pre_gown.tres` — 096c). 한 번뿐인 판 `data/commissions/variants/draper_awning.tres`(로산나 — 63일차, 플래그 없음). 되풀이 판 `data/commissions/variants/draper_proxy.tres`(디아만테 — 104, 250일차부터 3막 꼬리 tail_e6(문 `diamante_met`) — 204). 〔판〕
  - S1 막간: 갈림은 `data/commissions/variants/draper_silk.tres`의 정산 표시 `draper_silk_done`과 해냄 표시 `draper_silk_kept`(096이 더함, 19일차부터). 해냄이면 `data/commissions/variants/draper_apron_s1_kept.tres`(장부를 접는 대신 베아트리체에게 외상을 다시 터 준 사람 — 세관이 영수증 없는 비단을 압류하고 세라피나가 맞은편 대리로 선다), 못 해냄이면 `data/commissions/variants/draper_apron_s1_failed.tres`(외상 장부를 접고 현금만 받는 사람)로 사본이 갈린다. 상대는 둘 다 04 세라피나. **거절한 손은 S0 그대로**(거절은 데이터 플래그를 남기지 못한다 — 결정 2243 · 2536). 79일차 뒤 한 번뿐인 판 `data/commissions/variants/draper_belt.tres`(87일차 — 놀라움). 〔판〕
  - S2 2막: 99일차부터 2막 꼬리 c2 · c7의 에밀리오 자리에서 `story.act.2`가 선 손에게 같은 판 사본 `data/commissions/variants/draper_apron_s2.tres`(몸통 × 굴리엘모)가 선다. 칙령이 장터 다툼을 법정으로 보내려 하자, 흠 하나에 값을 깎던 그가 밀가루 손 시비를 굴리엘모와 마주 앉아 광장의 한 줄로 닫기로 정하고 셈과 증인 칸에 제 이름을 적는다 — 판결이 장부에 오르면 이웃의 빵 좌판이 끝나니(속의 필요 — 다음 장날에도 같은 사람들과 장사하는 것). 해냄 한마디 "빵은 내가 사러 가리다". 첫 문단이 굴리엘모 7단(선 채 찍기)을 모든 2막 손에게 귀띔한다(096d2-1의 글 몫). 2막 전 손은 같은 판 `data/commissions/variants/draper_apron_pre_act2.tres`를 본다. c4의 S1 사본(× 세라피나)은 그대로(103 2825 · 2826). 185일차 ㉧ 과부의 판 첫째를 맡은 손에게는 187일차부터 꼬리의 페루초 판 자리에 같은 판 사본 `data/commissions/variants/draper_gown_s1_paid.tres`가 선다 — 학생이 학위 날 전에 남은 가운 값을 치르고 갔고, 그는 그 장부를 닫는다(120d2 3158). 〔판〕
  - S3 3막: 250일차부터 3막 꼬리(tail_e1 · e4 · e7)의 에밀리오 자리에서 `story.act.3`이 선 손에게 같은 판 사본 `data/commissions/variants/draper_apron_s3.tres`(몸통 × 굴리엘모)가 선다. 장터 시비까지 판관 장부에 오르자 셈해 줄 칼이 이 가게뿐이라, 흠 하나에 값을 깎던 그가 처음으로 "깎을 건 깎지만 한 줄 난 몫은 제값이오. 고맙소"라 한다(부분 한마디 — 보수는 충족도 그대로, 205 3274). e6의 에밀리오 자리는 `data/commissions/variants/draper_proxy.tres`가 잇는다. 3막 전 손은 같은 자리에서 S2를 본다. 〔판〕
  - S4 엔딩 뒤: (방향) 장터에서 바르톨로와 다시 마주쳐 첫날의 셈을 웃으며 닫는다. 〔노트만 → 222〕
- 한 번의 놀라움: 장터에서 제 이름을 더럽혔던 바르톨로가 아버지 칼을 찾고 그에게 결투장을 내밀자, 칼집을 맨 낡은 띠를 보고 새 칼띠 감을 외상으로 대 준다 — 판의 결과와 상관없이(해냄 · 못 해냄 · 돌려보냄 모두). `data/commissions/variants/draper_belt.tres`(87일차, `knot.fathers_sword`가 있는 손에서만 — 칼을 되찾고 누이의 끝 판까지 치른 손, sister_sword의 결과는 묻지 않는다. 끝 판을 거절했거나 못 만난 손에는 서지 않는다 — 096c2 2569). 복선은 `data/commissions/first_blood.tres` "다음 장날에도 마주쳐야 하니"(그는 원수도 다음 장날의 손님으로 본다). 〔판〕
- 나오는 판: `data/commissions/first_blood.tres` · `data/commissions/variants/draper_apron.tres` · `data/commissions/variants/draper_silk.tres` · `data/commissions/variants/draper_gown.tres` · `data/commissions/variants/draper_gown_s1_paid.tres` · `data/commissions/variants/draper_awning.tres` · `data/commissions/variants/draper_apron_s1_kept.tres` · `data/commissions/variants/draper_apron_s1_failed.tres` · `data/commissions/variants/first_blood_pre_gown.tres` · `data/commissions/variants/draper_belt.tres` · `data/commissions/variants/draper_apron_s2.tres` · `data/commissions/variants/draper_apron_pre_act2.tres` · `data/commissions/variants/draper_proxy.tres` · `data/commissions/variants/draper_customs.tres` · `data/commissions/variants/draper_tent.tres`(96일차 — 의뢰인) · `data/commissions/variants/draper_apron_s3.tres`

## orsola
- 이름: 오르솔라 — 「무용 교사 오르솔라」 · 되풀이 의뢰인
- 겉의 바람: 제자들의 마당과 박자. 발을 밟고 · 밀치고 · 천막을 친 사람에게 "한 줄만, 군더더기 없이". 〔판〕
- 속의 필요: 춤이 칼과 같은 무게의 기예로 인정받는 것. 사범과 박자로 겨루고 그가 "제자들 박자를 다시 보겠대요"에 가장 기뻐한다. 〔판〕
- 장점이 곧 약점: 정확함. 군더더기 없는 박자를 요구하는 눈이 제자를 키우고, 같은 빠른 셈이 빚진 사범의 마루를 무도회장으로 빌리게 한다("마루가 놀면 빚도 안 줄어요"). `data/commissions/variants/dance_hall.tres`에서 같은 셈이 '마루가 놀면 빚도 안 줄잖아요'로 사범의 빚을 돕는다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 꼬리의 `data/commissions/variants/legs_only.tres`(브루노) · `data/commissions/variants/dance_shove.tres`(굴리엘모), 이야기 `data/commissions/variants/dance_beat.tres`(아고스티노) · `data/commissions/variants/dance_booth.tres`(코르넬리아), 도장 연계 둘째 판 `data/commissions/chains/dojo_2.tres`(`chain.dojo.1` 뒤 → `chain.dojo.2`). 연계 판을 거절하면 연계가 닫혀 `knot.dojo`가 서지 않고, 나머지 판의 거절은 남는 플래그가 없다. 되풀이 판 `data/commissions/variants/dance_dawn.tres`(자노비 — 100, 일정 밖 · 연습 화면에서만, 문 자리는 2막 계획). 〔판〕
  - S1 막간: 갈림은 `knot.dojo`(한 갈래 — 32일차부터). 있으면 `data/commissions/variants/dance_shove_s1_done.tres`(다시 문을 연 도장에 마루 대신 제자의 발 수업을 청하고, 사범 아고스티노의 칼 든 팔에 한 줄 — 상대 05), 없으면(도장 연계를 돌려보내 닫힌 손) S0 `data/commissions/variants/dance_shove.tres`가 그대로 돈다 — S0의 사연이 굴리엘모의 빵 수레 이야기라 사범 이야기를 이미 피한다. 79일차 뒤 한 번뿐인 판 `data/commissions/variants/dance_hall.tres`(90일차 — 놀라움). 〔판〕
  - S2 2막: 99일차부터 2막 꼬리 c1 · c2 · c4 · c7의 오르솔라 자리에서 `story.act.2`가 선 손에게 같은 판 사본(다리 × 브루노)이 선다 — 결과로 갈리는 사람(103 2827): 6장을 해낸 손(`story.end.circuit.kept`)은 `data/commissions/variants/legs_only_s2_kept.tres`("판관이 적어 둔 그 한 줄을 광장에서 다시 보여 줄 거예요"), 그 밖의 2막 손(열린 채 · 못 해냄 · 돌려보냄)은 `data/commissions/variants/legs_only_s2.tres`("칙령이 오기 전에 한 번은 보여 줄 거예요"). 제자의 발을 밟은 사람에게 갚던 그녀가, 칙령 소문에 광장에서 칼을 물리겠다는 브루노의 다리에 한 줄을 청해 끝을 보지 않는 칼을 제자들 북에 맞춰 구경꾼에게 보여 준다. 첫 문단이 브루노 8단(둘레 휩쓸기)의 까닭을 모든 2막 손에게 준다(096d-1). 2막 전 손은 같은 판 `data/commissions/variants/legs_only_pre_act2.tres`를 본다(103 2825~2827). 〔판〕
  - S3 3막: 250일차부터 3막 꼬리(tail_e2 · e4 · e5 · e6)의 오르솔라 자리에서 `story.act.3`이 선 손에게 같은 판 사본(다리 × 브루노)이 선다 — 결과로 갈리는 사람(205 3273): 10장을 해낸 손(`story.end.draft.kept` — 판관이 예외 한 줄을 지우지 않음)은 `data/commissions/variants/legs_only_s3_kept.tres`("그 한 줄을 제자들과 광장에 원을 그려 보여 줄 거예요"), 그 밖의 3막 손은 `data/commissions/variants/legs_only_s3.tres`("원 안의 판이 춤으로라도 남는지"). 방향의 대련은 같은 판으로 바꿨다(205 3275 — 대련 × 브루노 판이 이미 둘). 〔판〕
  - S4 엔딩 뒤: (방향) 무도회에서 칼 없는 결투를 춤으로 올리고, 아고스티노가 박을 친다. 〔노트만 → 222〕
- 한 번의 놀라움: 도장이 다시 열린 뒤, 사범의 도장 마루를 빌리겠다고 다투던 그녀가 제 무도회장 마루를 사범의 공개 시합 자리로 내주고 제자들의 북으로 박을 맞춘다 — `data/commissions/variants/dance_hall.tres`(90일차, `knot.dojo`가 있는 손에서만, 해냄 · 못 해냄 모두 마루는 계속 내준다). 복선은 `data/commissions/chains/dojo_2.tres` '마루가 놀면 빚도 안 줄어요'(그녀는 마루를 소유가 아니라 쓰임으로 본다 — 이번엔 제 마루로 그 말을 되받는다). 〔판〕
- 나오는 판: `data/commissions/variants/legs_only.tres` · `data/commissions/variants/dance_shove.tres` · `data/commissions/variants/dance_beat.tres` · `data/commissions/variants/dance_booth.tres` · `data/commissions/chains/dojo_2.tres` · `data/commissions/variants/dance_shove_s1_done.tres` · `data/commissions/variants/dance_hall.tres` · `data/commissions/variants/legs_only_s1_kept.tres` · `data/commissions/variants/legs_only_s1_failed.tres` · `data/commissions/variants/dance_dawn.tres` · `data/commissions/variants/legs_only_s2.tres` · `data/commissions/variants/legs_only_s2_kept.tres` · `data/commissions/variants/legs_only_pre_act2.tres` · `data/commissions/variants/dance_masque.tres`(102일차 — 의뢰인) · `data/commissions/variants/orsola_moot.tres`(137일차 — 의뢰인) · `data/commissions/variants/legs_only_s3.tres` · `data/commissions/variants/legs_only_s3_kept.tres`

## vittorio
- 이름: 비토리오 — 「대금업자 비토리오」 · 되풀이 의뢰인(궂은일)
- 겉의 바람: 빌려준 돈과 세를 받는 것. 사기꾼 소리 · 미룬 세 · 잡힌 도장을 칼로 셈한다. 〔판〕
- 속의 필요: 사람이 아니라 셈이 끝나는 것 — "나는 건물이 아니라 돈이 필요하오". 제 옳음은 빌린 돈을 갚아야 도시가 돈다는 것이다. 〔판〕
- 장점이 곧 약점: 솔직한 셈. "이자를 좀 세게 받긴 했지"를 숨기지 않아 거래가 깨끗하고, 같은 솔직함이 망신까지 값으로 매겨 늙은 사범의 머리를 노리게 한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 꼬리의 `data/commissions/variants/first_blood_usurer.tres`(로렌초 — 받으면 평판이 깎인다) · `data/commissions/variants/usurer_hand.tres`(베아트리체). 대련(`sparred_master`) 뒤의 `data/commissions/variants/dun_master.tres`를 맡으면 `dunned_master`가 서고 1장 사범의 갈래 글이 "빚쟁이 편"으로 바뀐다. 거절하면 그 플래그가 없어 1장 글은 "대련 상대"로 남는다. 도장 연계 셋째 판 `data/commissions/chains/dojo_3.tres`(`chain.dojo.2` 뒤 → `chain.dojo.3`). 꼬리 판의 거절은 남는 플래그가 없다. 되풀이 판 `data/commissions/variants/usurer_exam.tres`(마르치아 — 79일차부터 `knot.masterpiece`가 선 손의 막간 꼬리 tail_b3 · b7에서 로렌초 판 자리, 문 없는 손은 같은 판 사본 `data/commissions/variants/first_blood_usurer_pre_exam.tres` — 096c). 남기는 플래그가 없어 거절은 다음 판을 가르지 않는다. 〔판〕
  - S1 막간: 갈림은 `knot.dojo` 하나(한 갈래). 매듭이 있으면 공개 시합으로 빚을 덮은 셈을 기억하고, 꼬리의 `data/commissions/variants/usurer_hand_s1_done.tres`(베아트리체, 32일차부터)가 "판값으로 갚는 길"을 먼저 꺼내 구경 값을 세에서 빼 준다. `dunned_master`만 있는 손과 둘 다 없는 손(dun_master를 거절하거나 대련이 없어 못 만났고, 도장 연계도 닫힘)은 S0이 그대로 돈다 — S0의 "냉정한 셈"이 그 손에도 어긋나지 않는다(셋째 사본은 한 줄에 사본 둘까지의 꼴을 넘는다). 거절 = 플래그 없음, S0 그대로. 〔판〕
  - S2 2막: 99일차부터 2막 꼬리 c5 · c6의 로렌초 자리와 c3(마르치아 문 자리를 2막 문 자리로 — 096d-2)에서 `story.act.2`가 선 손에게 같은 판 사본 `data/commissions/variants/first_blood_usurer_s2.tres`(첫 피 × 로렌초)가 선다. 칙령이 오면 결투 구경 값으로 빚 갚던 길이 막히니, 끝을 보지 않는 판의 구경 값을 셈하는 쪽에 서기로 하고 그 첫 판에 저를 사기꾼이라 한 로렌초를 세운다 — 얼굴을 두라는 까닭이 망신의 값에서 "다음 판에도 세워야 하니"로 바뀐다(속의 필요 — 셈이 끝나는 것). 여전히 제 장사의 판이라 궂은일 셈은 S0과 같다. 첫 문단이 로렌초 7단(거두어 찌르기)의 까닭을 모든 2막 손에게 준다(096d-1). 2막 전 손은 같은 판 `data/commissions/variants/first_blood_usurer_pre_act2.tres`를 본다. c7의 마르치아 문 자리는 112b가 막 문을 겹쳐 `knot.masterpiece`가 없는 2막 손에게 `data/commissions/variants/first_blood_usurer_s2_pre_exam.tres`(같은 판 · 같은 글)를 세운다(2942). 되풀이 판 `data/commissions/variants/usurer_wharf.tres`(빈첸차 — 114, 일정 밖 · 연습 화면에서만, 문 자리는 2막 계획). 〔판〕
  - S3 3막: 250일차부터 3막 꼬리의 로렌초 자리(tail_e3 · e4 · e5)에서 `story.act.3`이 선 손에게 같은 판 사본 `data/commissions/variants/first_blood_usurer_s3.tres`(첫 피 × 로렌초), 마르치아 문 자리(tail_e6 · e7)에서 `knot.masterpiece` 손에게 같은 판 사본 `data/commissions/variants/usurer_exam_s3.tres`(대련 × 마르치아), 그 밖의 3막 손에게 같은 판 · 같은 글 `data/commissions/variants/first_blood_usurer_s3_pre_exam.tres`가 선다. 판관의 판에 걸 돈을 빌리러 온 노름꾼들에게 돈놀이 평생 처음 한 푼도 내주지 않고, 내기도 구경 값도 걸지 않은 판을 맡긴다(205 3276). 〔판〕
  - S4 엔딩 뒤: (방향) 이자를 낮춘 장부를 보이며 "돈이 급하면 언제든 오시오"를 다른 뜻으로 말한다. 〔노트만 → 222〕
- 한 번의 놀라움: 도장을 빼앗으려던 대금업자가 건물 대신 광장의 공개 시합으로 빚을 덮자고 한다 — `data/commissions/chains/dojo_3.tres`. 복선은 `data/commissions/chains/dojo_2.tres` "비토리오는 대리끼리 칼로 정하래요"(그는 다툼을 판으로 셈하는 사람이다). 〔판〕
- 나오는 판: `data/commissions/variants/first_blood_usurer.tres` · `data/commissions/variants/usurer_hand.tres` · `data/commissions/variants/dun_master.tres` · `data/commissions/chains/dojo_3.tres` · `data/commissions/variants/usurer_exam.tres` · `data/commissions/variants/usurer_hand_s1_done.tres` · `data/commissions/variants/first_blood_usurer_pre_exam.tres` · `data/commissions/variants/first_blood_usurer_s1_kept.tres` · `data/commissions/variants/first_blood_usurer_s1_failed.tres` · `data/commissions/variants/first_blood_usurer_s2.tres` · `data/commissions/variants/first_blood_usurer_pre_act2.tres` · `data/commissions/variants/usurer_brow.tres` · `data/commissions/variants/usurer_tavern.tres`(111일차 — 의뢰인) · `data/commissions/variants/usurer_wharf.tres`(일정 밖 · 연습 화면) · `data/commissions/variants/first_blood_usurer_s2_pre_exam.tres` · `data/commissions/variants/first_blood_usurer_s3.tres` · `data/commissions/variants/first_blood_usurer_s3_pre_exam.tres` · `data/commissions/variants/usurer_exam_s3.tres`

## lorenzo
- 이름: 로렌초 — 상대 「로렌초」(opponent_03) · 되풀이 상대(빌려 쓰이는 칼) · ⑥에서 의뢰인
- 겉의 바람: 보이는 것. 남의 모자를 촌스럽다며 구기고, 굽 높은 장화로 부두를 드나들고, 다리 위에서 시비를 건다. 〔판〕
- 속의 필요: 빌려 쓰이는 칼이 아니라 제 칼로 배워 서는 자리. 건너편 의뢰소가 판마다 빌린 값을 셈한다는 줄과 "제대로 배우고 싶다나"로만 비친다. `data/commissions/chains/lace_1.tres`에서 처음 의뢰인으로 서서 '이번엔 내 돈으로 대리를 사겠소', `data/commissions/chains/lace_3.tres`에서 빌려 쓰이지 않은 제 칼로 한 판을 서고, 이기면 '오늘 칼은 제 것이었다'며 이름을 댄다. 〔판〕
- 장점이 곧 약점: 멋. 몸을 뺐다가 뛰어드는 대담함이 그를 팔리는 칼로 만들고, 같은 멋이 긁히면 못 참아 성나 뛰어들게 한다. 손님 이름을 입에 올리지 않는 멋(lace_1)과 한 판을 서고 나서야 말하는 멋(lace_3)이 같은 성질이다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 굴리엘모 · 넬라 · 코르넬리아의 판에서 상대로 서고, 꼬리에서는 비토리오를 사기꾼이라 부른 입으로 선다. 도장 연계에서 쫓겨났다가(`chain.dojo.1`) 끝 판의 입문 시험으로 `knot.dojo`가 선다. 염색장에는 건너편 의뢰소가 빌려 세운다(`chain.dyers.1` · `chain.dyers.2`). 도장 첫 판을 거절하면 연계가 닫혀 입문도 없다. 레이스 연계에서 의뢰인(`chain.lace.1`)으로, 다음엔 상대(`chain.lace.3`)로 선다 — 모자장이가 제 이름으로 사흘을 섰다는 말에 손님 이름을 대기로 한다. 첫 판을 거절하면 연계가 닫혀 그의 이름은 게시판에 걸린 채다. ⑧ 둘째 판(`chain.town_gown.2`)에서 도제들이 돈을 모아 건너편에서 빌려 세운 칼. ⑩ 둘째 판(`chain.wedding.2`)에서 신랑 큰아버지가 건너편에서 산 칼 — 문간에서 혼례를 물리라 하고, 첫 피에서 칼을 거둔다. 〔판〕
  - S1 막간: 33일차에 늦은 단 하나(7단 거두어 찌르기 — 뛰어들기를 막히면 칼을 가슴께로 거두었다가 한 박 뒤에 찌른다). 까닭의 첫 귀띔은 32일차 입문 시험 `data/commissions/chains/dojo_4.tres`의 정산 한마디(해냄 '칼 거두는 법부터 가르치마' / 부분 · 못 해냄 '혼자 익히겠다더군' — 해냄 표시 `dojo_kept`), 비토리오의 `data/commissions/variants/first_blood_usurer_s1_kept.tres`('사범한테 참는 법을 배웠다') · `data/commissions/variants/first_blood_usurer_s1_failed.tres`('거울 앞에서 혼자 고친 칼')의 첫 문단이 잇는다. 거절한 손은 `knot.dojo`가 없어 S0 그대로(096d 2585). 99일차부터 2막 손에게는 비토리오 S2(`data/commissions/variants/first_blood_usurer_s2.tres`)의 첫 문단이 매듭과 상관없이 잇는다(103). 〔판〕
  - S2 2막: (방향) 칙령으로 빌려 쓰일 판이 줄자 자노비의 옛 끝을 보는 판이 그를 부른다. `knot.dojo`가 있는 손에서는 거절하고, 없는 손에서는 자노비 쪽 상대로 선다. 115일차에 둘째 늦은 단(8단 두 번 거두기 — 거두어 찌르기의 거둠이 두 번). 까닭의 첫 귀띔은 114일차 `data/commissions/chains/letter_2.tres`의 정산 한마디(모든 결과 '칼을 한 번 더 거두겠답니다'), `data/commissions/variants/hive_verdict.tres`(`knot.appeal`)의 첫 문단이 잇는다. 까닭이 얇은 손에게는 191일차 `data/commissions/variants/raffaele_sluice.tres`의 첫 문단이 잇는다(120). 106이 ㉠ 둘째 판 `data/commissions/chains/letter_2.tres`(114일차 — 상대)와 `knot.dojo` 손의 거절 `data/commissions/variants/dandy_refusal.tres`(128일차 — 의뢰인)를 세웠다. 〔판〕 `knot.dojo` 없는 손의 자노비 쪽은 2막에 서지 않았고(131), 208의 로렌초 제 판이 그 손에게 '2막 내내 자노비의 끝 판 둘레에서 빌려 쓰일 자리를 찾다 칙령의 날짜에 놓친 칼'로 말한다(사본 하나 더 또는 글 갈래 — 208이 고름, 3281: 그 한 문장은 도장 매듭 손에게는 거짓이라 205의 같은 판 사본에 싣지 못했다). 〔노트만 → 211〕
  - S3 3막: (방향) 연계 ㉫에서 건너편이 빌려 주던 칼을 칼 맡기는 집에 맡기고 제 칼 하나만 남긴다 — 그 칼로 끝을 보지 않는 판의 상대를 자청해, 모자를 떨군 날처럼 웃으며 진다. 208(끝) — `data/commissions/variants/lorenzo_peg.tres`(275일차 — 연계 ㉫의 곁, 테사의 판 · 도장 매듭 손 `knot.dojo`). 〔판〕
  - S4 엔딩 뒤: (방향) 아고스티노 도장의 사범 대리로 입문자들의 모자를 떨군다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 쫓겨난 마루의 첫 입문자가 된다 — `data/commissions/chains/dojo_4.tres` "그 멋쟁이가 웃더군". 복선은 `data/commissions/chains/dojo_1.tres` "칼집을 챙겨 나갔다"(성나 뛰어들지 않고 물러난 판)와 `data/commissions/variants/first_blood_usurer.tres`(비토리오를 사기꾼이라 부른 바른 입). 〔판〕
- 칼과 사연: 뛰어드는 찌르기(자홍). 몸을 뒤로 뺐다가 뛰어드는 과시가 멋의 칼이고, 버릇 "칼이 세 번 스치면 성나서 뛰어든다"는 멋이 긁히면 못 참는 성미다. 단은 7~15일차에 오르고 머문다 — 33일차에 늦은 단 하나, 115일차에 둘째(두 번 거두기). 〔판〕
- 나오는 판: `data/commissions/variants/after_hatter.tres` · `data/commissions/variants/washer_ledger.tres` · `data/commissions/variants/customs_boots.tres` · `data/commissions/chains/dojo_1.tres` · `data/commissions/chains/dojo_4.tres` · `data/commissions/chains/dyers_1.tres` · `data/commissions/chains/dyers_2.tres` · `data/commissions/chains/lace_1.tres`(의뢰인) · `data/commissions/chains/lace_3.tres` · `data/commissions/chains/town_gown_2.tres` · `data/commissions/chains/wedding_2.tres` · ㉠ `data/commissions/chains/letter_2.tres`(상대) · `data/commissions/variants/dandy_refusal.tres`(의뢰인) · 꼬리에서 상대로만: first_blood_usurer · `data/commissions/variants/first_blood_usurer_s1_kept.tres` · `data/commissions/variants/first_blood_usurer_s1_failed.tres` · `data/commissions/variants/first_blood_usurer_s2.tres` · `data/commissions/variants/first_blood_usurer_pre_act2.tres` · `data/commissions/variants/hive_verdict.tres` · `data/commissions/variants/raffaele_sluice.tres` · `data/commissions/chains/debt_1.tres`(229일차) · `data/commissions/chains/vineyard_2.tres` · `data/commissions/variants/first_blood_usurer_s3.tres` · `data/commissions/variants/lorenzo_peg.tres`(208 — 상대)

## agostino
- 이름: 아고스티노 — 「검술 사범 아고스티노」 · 의뢰인이자 상대(opponent_05)
- 겉의 바람: 봐주지 않는 칼 상대와 제 마루. 제자들은 늙은 스승을 봐주고, 빚에 잡힌 마루는 남에게 세 들었다. 〔판〕
- 속의 필요: 끝까지 가르치는 사람으로 남는 것. 진 판에도 "박자는 나쁘지 않았다"를 붙이고, 끝을 보는 판에 몰려서도 "끝을 보고 싶은 얼굴은 아니었어요"(1장). 〔판〕
- 장점이 곧 약점: 법도. 대련과 싸움을 가르는 엄격함이 그를 스승으로 세우고, 같은 체면("빚쟁이와 칼싸움한 늙은이가 된다")이 제 칼로 서지 못하게 해 대리를 사게 한다. 같은 법도가 `data/commissions/chains/physician_3.tres`에서 그를 서른 해 무릎을 봐 준 원로 편에 세운다 — 역병 때 제자들을 본 것은 맞은편의 의사인데도. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 대련(`sparred_master`) 뒤 비토리오가 그 머리를 노리는 판(`dunned_master`)이 선다. 1장 `data/story/chapter_01.tres`의 첫 문단이 그 둘로 갈린다(머리를 노린 칼 / 대련을 서 준 칼 / 빚에 몰린 사람). 도장 연계에서 의뢰인 · 상대로 서고 `knot.dojo`로 문을 다시 연다. 대련을 거절하면 두 플래그가 없어 1장은 "빚에 몰린 사람"으로 연다. 사 간 후추를 다시 달아 보고 광장에서 결투장을 낸 상대(`data/commissions/variants/silvio_scale.tres` — 칼만 떨구는 판)로도 선다 — 도장의 갈림(`knot.dojo`)과 상관없는 판. ⑧ 끝 판(`knot.town_gown`)에서 대학이 부른 학칙 판의 시험관 — 이것도 도장의 갈림과 상관없는 판. ⑫ 끝 판(`knot.physician`)에서 원로가 세운 회관 앞의 칼. 〔판〕
  - S1 막간: 072가 1막의 끝에 니노를 견습으로 받게 한다(① → 072). 75일차에 늦은 단 하나(7단 늘인 엇박 — 긴 박에 한 셈을 더 센 아주 긴 박이 든 세 박 길 둘, 박자 막대가 그만큼 길다). 까닭의 첫 귀띔은 74일차 매듭 `data/commissions/chains/physician_3.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 '박 하나를 더 길게 세겠다 하오' — 법도대로 원로 편에 섰다가 역병 때 제자들을 본 의사와 칼을 맞댄 판), 90일차 `data/commissions/variants/dance_hall.tres`(문 `knot.dojo`) 첫 문단이 잇는다. 노트가 갈림으로 두었던 `knot.dojo`는 쓰지 않는다 — 단은 결과로 갈리지 않고 75일차 뒤 그가 서는 일정의 판이 모두 그 문 뒤다(096e2 2622). `data/commissions/variants/dance_shove_s1_done.tres` 첫 문단의 귀띔은 R08f 뒤다. 〔판〕
  - S2 2막: (방향) 칙령이 칼을 막자 도장을 칼 없는 박자 수업으로 남길 길을 찾고, 끝을 보는 판에 몰렸던 사람으로 몸통에 한 줄에서 멈추는 판의 상대에 선다 — 6장 열쇠 `data/commissions/story/circuit_adele.tres`(판관 앞, 해낸 끝 글에서 그 한 줄에 칼을 내린다). 도장의 칼 없는 박자 수업은 뒤 계획. 149일차 `data/commissions/variants/dojo_zanobi.tres`는 이 궤적의 앞 — 아고스티노는 제 도장의 법으로 받기만 했고 자노비는 아직 끝까지다. 130 끝 — 막간 손님 판 `data/commissions/variants/adele_agostino_kept.tres`의 상대(사본 셋 — 차례, 칼 든 팔 스침 → 몸통). 〔판〕
  - S3 3막: (방향) 16장 곁(곁을 두지 않으면 16장 증인 줄)에서, 자노비가 키멘티에게 낸 '첫 피까지'의 도전장이 끝으로 번지지 않게 "무너진 사람을 치는 건 싸움"이라는 제 법도를 판 하나로 맡긴다. 149일차 `data/commissions/variants/dojo_zanobi.tres`는 이 궤적의 앞 — 아고스티노는 제 도장의 법으로 받기만 했고 자노비는 아직 끝까지다. 〔노트만 → 218〕
  - S4 엔딩 뒤: (방향) 도장을 제자에게 넘기고, 다시 봐주지 않는 대련 상대를 사러 온다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 끝을 보는 판에 선 그가 첫 피에 칼을 내리고 고개를 숙인다 — `data/commissions/story/sheath_adele.tres` 정산. 복선은 `data/commissions/spar.tres` "무너진 늙은이를 치는 건 대련이 아니라 싸움이지". 〔판〕
- 칼과 사연: 엇박 찌르기(물빛). 박자를 입으로 세며 한 줄로 찌르는 칼이 가르치는 손이고, 버릇 "막기만 하면 꾸짖듯 찌른다"는 싸움 중에도 고쳐 주려는 스승이다. 패리 뒤 내내 머리가 닿는 예외가 비토리오의 "반들반들한 머리" 판과 맞물린다. 늦은 단(75일차 7단 늘인 엇박)은 긴 박을 한 셈 더 센다 — 가르치는 박자가 길어진 스승이다. 〔판〕
- 나오는 판: 의뢰인 `data/commissions/spar.tres` · `data/commissions/chains/dojo_1.tres` · `data/commissions/chains/dojo_4.tres` · `data/commissions/variants/dojo_zanobi.tres`(149일차) / 상대 `data/commissions/variants/dun_master.tres` · `data/commissions/variants/dance_beat.tres` · `data/commissions/story/sheath_adele.tres` · `data/commissions/chains/dojo_3.tres` · `data/commissions/variants/silvio_scale.tres` · `data/commissions/chains/town_gown_4.tres` · `data/commissions/chains/physician_3.tres` · `data/commissions/variants/dance_shove_s1_done.tres` · `data/commissions/variants/dance_hall.tres` · `data/commissions/variants/notary_adele_kept.tres` · `data/commissions/variants/notary_adele_failed.tres` · `data/commissions/variants/notary_adele_declined.tres` · `data/story/chapter_05.tres` · `data/commissions/story/circuit_adele.tres` · `data/story/chapter_06.tres` · `data/commissions/variants/watch_ring.tres` · ㉢ `data/commissions/chains/leaflet_3.tres` · `data/commissions/variants/adele_agostino_kept.tres` · `data/commissions/variants/adele_agostino_failed.tres` · `data/commissions/variants/adele_agostino_declined.tres`(130 — 상대) · `data/commissions/variants/cobbler_lesson.tres`(208 — 상대)

## cornelia
- 이름: 코르넬리아 — 「세관 검사관 코르넬리아」 · 상대(opponent_08)이자 의뢰인
- 겉의 바람: 규정대로. "신고할 것 없소?" 하고 향신료 자루에서 백작의 마차까지 송곳을 넣는다. 〔판〕
- 속의 필요: 법이 백작에게도 품팔이에게도 같은 글자로 서는 것. 문장 찍힌 마차를 세우고, 저를 묶는 항구 법("먼저 칼을 들 수 없소")도 지켜 대리인을 산다. 2막의 칙령이 이 믿음을 시험한다. lace_4에서 언덕 위 저택 창고와 모자 가게 진열창에 같은 글자의 봉인을 붙이러 간다(해냄 · 못 해냄 모두 저택에 봉인). 〔판〕
- 장점이 곧 약점: 글자 그대로. 장화 밑창의 레이스를 잡아내는 철저함이 같은 손으로 남의 자루를 뚫고 벌을 봉한다. `data/commissions/chains/lace_4.tres`가 양날을 한 판에 둔다 — 같은 글자가 저택을 봉인하고 작은 가게의 진열창도 봉인한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 한 번뿐인 판 · 이야기에서 상대로 서고 장화 판에서 의뢰인이 된다. 2장 열쇠 hearing_anselmo에서 조례 편에 서고, 4장 곁 guild_matteo에서 조례에 적힌 그대로 마테오에게 결투를 청한다. 그녀가 남기는 플래그는 레이스 연계의 끝 표시뿐이고, 그녀의 말은 2장의 해낸 끝(kept)에만 있다. 2장 판을 거절하면 조례가 그대로 읽힌다. 한 번뿐인 판 `data/commissions/variants/customs_dice.tres`(72일차 — 가스파로의 주사위 자루, 플래그 없음). 레이스 연계에서 상대(`chain.lace.1` · `knot.lace`)와 의뢰인(`chain.lace.3` — '검사관은 먼저 칼을 들 수 없소')으로 선다. 〔판〕
  - S1 막간: 51일차에 늦은 단 하나(7단 봉인 가림 — 세 번 두드림 둘과 같은 길에서 가림의 짝만 바꿔, 검사를 마친 두 줄을 송곳으로 가리고 마지막에 짚은 줄만 비운다. 표지는 예비 시작에 다 보인다). 까닭의 첫 귀띔은 50일차 `data/commissions/chains/lace_3.tres`의 정산 한마디(그녀 자신 — 해냄 · 부분 · 못 해냄 모두 '검사한 줄은 봉하겠소', 증인이 댄 이름이 언덕 위 저택으로 이어진 판)이고, 56일차 `data/commissions/chains/lace_4.tres`와 72일차 `data/commissions/variants/customs_dice.tres`의 첫 문단이 잇는다. 단은 결과로 갈리지 않는다(091 2171) — 2장 끝의 소문 둘은 쓰지 않고 S2의 갈림이 맡는다(096e3 2634). 〔판〕
  - S2 2막: (방향) 칙령도 글자 그대로 지키려 한다. 9장 첫날 + 13의 소식이 2장 끝으로 갈린다 — 2장을 해낸 손에서는 '글자는 고칠 수 있다'던 사람으로 판관 앞 기록에 결투 판을 적고(`data/story/news/cornelia_record.tres`), 그 밖의 손에서는 칙령 쪽 증인으로 판관 앞에 선다(`data/story/news/cornelia_witness.tres`). 178일차에 2막 늦은 단(8단 서명 가림 — 봉인과 엇갈리게 비스듬히 세 줄을 긋고 처음 짚은 줄만 비운다). 까닭은 177일차 `data/commissions/chains/ferry_3.tres`의 정산 한마디 셋('칼도 서명하듯 긋겠다'), 같은 소식 둘, 190일차 `data/commissions/chains/lastsheath_1.tres`의 첫 문단이 싣는다. 늦은 단 첫 판의 사본은 짓지 않았다 — 그 판이 연계 판이다(120c 3136). 〔판〕
  - S3 3막: (방향) 인물을 잇는 판 ㄹ에서 항구 세관의 이의 하나를 대리인 판으로 가리고, 그 판에 처음 '끝 없음' 검사필을 긋는다 — 연계 밖 판의 사본 둘이 2막 끝 갈래를 받는다(BACKLOG 120c-1). 〔노트만 → 216〕
  - S4 엔딩 뒤: (방향) 항구의 이의를 대리인 판으로 가리는 규정을 제 손으로 써서 의뢰하러 온다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 조례 편의 검사관이 떨어진 모자를 손수 주워 쓰며 "글자는 고칠 수 있겠지만"이라 한다 — `data/story/chapter_02.tres` 해낸 끝. 복선은 `data/commissions/variants/customs_boots.tres` "검사관은 혐의자에게 먼저 칼을 들 수 없소. 그래서 대리인을 사러 왔소"(글자 안에서 길을 찾는 사람). 〔판〕
- 칼과 사연: 송곳 가림(녹청). 열린 빈틈도 가린 줄로 치면 송곳에 걸려 닫힌다 — 틈이 있어도 절차로 막는 검사관이다. 버릇 "몸통(제복)을 세 번 스치면 검사필 빗금을 긋는다"는 제복에 닿은 것을 직무로 되받는 손이다. 단은 11~21일차이고, 51일차에 늦은 단 하나(봉인 가림 — 검사를 마친 줄을 봉하고 마지막 줄을 비운다. 백작에게도 품팔이에게도 같은 글자다). 178일차에 둘째(서명 가림 — 봉인과 엇갈리게 비스듬히 그어 뒤 두 줄을 가리고 처음 짚은 줄만 비운다, 봉인의 짝. 판관의 기록에 이름을 남기는 사람의 칼이다). 〔판〕
- 나오는 판: 의뢰인 `data/commissions/variants/customs_boots.tres` / 상대 `data/commissions/variants/spice_armband.tres` · `data/commissions/chains/veteran_3.tres` · `data/commissions/variants/swarm_customs.tres` · `data/commissions/story/hearing_anselmo.tres` · `data/commissions/story/guild_matteo.tres` · `data/commissions/variants/count_toll.tres` · `data/commissions/variants/dance_booth.tres` · `data/commissions/chains/lace_1.tres` · `data/commissions/chains/lace_4.tres` · `data/commissions/variants/customs_dice.tres` · `data/commissions/chains/inn_1.tres` · `data/commissions/variants/draper_customs.tres` / 의뢰인 `data/commissions/chains/lace_3.tres` / 상대 `data/commissions/chains/ferry_3.tres` · `data/commissions/chains/lastsheath_1.tres` · `data/commissions/chains/marketday_4.tres` · `data/commissions/variants/giovanna_chest.tres` · 상대 `data/commissions/variants/ottavia_seal.tres`(218일차) / 소식 `data/story/news/cornelia_record.tres` · `data/story/news/cornelia_witness.tres` · `data/commissions/chains/debt_2.tres`(236일차) / 상대 `data/commissions/variants/throw_match_s3.tres` · `data/commissions/variants/brine_gate.tres`(208 — 상대)

## rosanna
- 이름: 로산나 — 상대 「로산나」(opponent_11) · 사육제의 가면 결투사(연계 ③ · ④ · ⑪의 상대)
- 겉의 바람: 사육제 내내 지지 않는 가면. 남의 가게 계단에서도 내기 판을 벌여 구경꾼과 판돈을 모은다. `data/commissions/chains/carnival_1.tres` · `data/commissions/chains/carnival_2.tres`에서 피포가 놀이 판의 체면과 행렬의 길을 놓고 그녀를 부른다. 〔판〕
- 속의 필요: 피포 공방 뒷방에서 십 년 남의 가면에 색만 칠하던 도제 — 반전이 아니라 피포가 둘째 판(`data/commissions/chains/carnival_2.tres`)에서 그냥 말한다. 맨얼굴로 서도 사람들이 보러 오는 것이 그녀의 필요고, 가면 밑은 숨긴 정체가 아니라 아무도 눈여겨보지 않던 평범한 얼굴이다. 〔판〕
- 장점이 곧 약점: 놀이. 같은 예비 동작에서 두 길을 고르는 장난기가 구경꾼을 모으고, 같은 놀이가 남의 문을 막고 사육제의 끝(③의 끝 판 — 모두 가면을 벗는 날 혼자 벗지 않는다)을 받아들이지 못하게 한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: carnival 셋(`data/commissions/chains/carnival_1.tres` 18일차 · `data/commissions/chains/carnival_2.tres` 25일차 · `data/commissions/chains/carnival_3.tres` 30일차)과 `data/commissions/chains/veteran_2.tres`(41일차)에서 상대로 서고, ⑪ 셋째 판 `data/commissions/chains/relic_3.tres`(73일차 — 놀이패의 성인 놀이, 가면을 쓴 채)에서 다시 선다. 되풀이 판 `data/commissions/variants/clara_mask.tres`는 꼬리 6 · 7의 문 자리에서 34일차부터 선다(079b 2271). 문이 사육제 끝 판의 표시 `knot.carnival`이라 끝 판까지 치르지 않은 손에게는 클라라의 계단 판도 서지 않는다. ③의 결과 표시는 `carnival_kept`. 어느 판이든 거절하면 연계가 닫히고 사육제는 가면을 쓴 채 저문다. 맨얼굴은 사육제 끝 판의 절 한 번뿐이다. 한 번뿐인 판 `data/commissions/variants/draper_awning.tres`(63일차 — 에밀리오의 가게 앞 판, 가면을 쓴 채). `carnival_kept` 뒤에도 판에서는 가면을 쓴다 — 가면은 그녀의 무대다(결투 화면의 머리 셋도 모두 가면, 2270). 뒤 계획(096 늦은 단 · 087 ⑪)의 글은 그녀가 판에서 맨얼굴로 선다고 쓰지 않는다. 〔판〕
  - S1 막간: 1막에는 늦은 단을 두지 않는다(096e3 2635). 매듭 `data/commissions/chains/carnival_3.tres`(30일차)가 사다리 끝(34일차)보다 앞이고, 그 뒤 그녀가 서는 이야기는 `data/commissions/chains/veteran_2.tres` · `data/commissions/chains/relic_3.tres`(남의 연계)뿐이다. 되풀이 판 `data/commissions/variants/clara_mask.tres` 묶음은 34일차부터 같은 글이라 단의 까닭을 실을 첫 문단이 없다. 2막의 첫 늦은 단은 097이 정하고, 까닭 후보는 소문 둘 — 해냄 손에는 '맨얼굴로 칼을 고쳐 잡더래요', 못 해냄 · 거절 손에는 '가면을 새로 맞췄대요'(결과로 갈리지 않게 한 줄로 묶는 일까지 097이 한다). 맨얼굴을 판에 세운다는 뜻이 아니다. 112b가 2막에 세웠다 — 122일차 6단 새 가면(같은 가면 예비에서 왼 아래 첫 칸의 쌍이 더해진다). 까닭의 첫 귀띔은 121일차 `data/commissions/chains/inn_3.tres`의 정산 한마디('놀이를 새로 짜겠대요'), 7장 뒤 소식 `data/story/news/rosanna_face.tres`(`carnival_kept`) · `data/story/news/rosanna_mask.tres`(그 밖)와 150일차 `data/commissions/chains/marketday_2.tres` 첫 문단이 잇는다. 맨얼굴은 판 밖의 소문이다. 〔판〕
  - S2 2막: 칙령 앞에서 가면 결투가 "놀이냐 결투냐"는 물음이 된다. 판관의 여관에서 끝을 보지 않는 판의 가장 오랜 꼴로 선 판이 `data/commissions/chains/inn_3.tres`(106)이고, 그 뒤 클라라의 계단 판이 2막 사본(`data/commissions/variants/clara_mask_s2.tres` — `knot.carnival` · `knot.inn` 손)으로 선다. 〔판〕
  - S3 3막: (방향) 칙령의 날 맨얼굴로 구경꾼 줄을 이끌어, 끝을 보라는 함성을 웃음으로 돌린다. 〔노트만 → 221〕
  - S4 엔딩 뒤: (방향) 사육제마다 가면 없는 놀이 결투판을 열고 우리 가게에 심판을 의뢰한다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 사육제 끝 판에서 가면이 벗겨진 뒤 고쳐 쓰지 않고 맨얼굴로 구경꾼에게 절한다 — `data/commissions/chains/carnival_3.tres` 해냄 한마디. 스치기만 해도 가면부터 고쳐 쓰던 버릇을 거스르는 단 한 번. 복선은 `data/commissions/chains/carnival_2.tres` "십 년을 내 뒷방에서 남의 가면에 색만 칠하던 도제"(가면은 그녀가 숨은 곳이 아니라 처음 맡은 자리였다)와 `data/commissions/variants/clara_mask.tres` "맨얼굴이 드러나면 구경꾼도 흩어질 거예요"(계단 구경꾼에 대한 클라라의 바람 — 맨얼굴은 그 판보다 앞선 끝 판에서 처음 나온다). 〔판〕
- 칼과 사연: 가면 놀이(라일락빛). 같은 예비 · 같은 첫 칸에서 휩쓸기와 이어 베기가 갈리는 칼이 고르는 사람의 놀이이고, 버릇 "가면(머리)을 스치면 고쳐 쓰고 가운데를 위아래로 찌른다"는 얼굴이 드러날 뻔하면 그것부터 지키는 손이다. 1단은 첫 판 18일차부터이고, 단 다섯(2단부터 25 · 28 · 31 · 34일차)은 사육제 창 뒤에 선다. 1막에 늦은 단은 없고(096e3 2635), 2막 122일차에 첫 늦은 단(6단 새 가면 — 112b)이 선다. 〔판〕
- 나오는 판: `data/commissions/chains/carnival_1.tres` · `data/commissions/chains/carnival_2.tres` · `data/commissions/chains/carnival_3.tres` · `data/commissions/chains/veteran_2.tres` · 되풀이 판 `data/commissions/variants/clara_mask.tres`(꼬리 6 · 7의 문 자리, 34일차부터 — 079b) · `data/commissions/variants/draper_awning.tres` · ⑪ `data/commissions/chains/relic_3.tres` · ㉡ `data/commissions/chains/inn_3.tres` · `data/commissions/variants/porter_stage.tres` · ㉣ `data/commissions/chains/marketday_2.tres` · 2막 사본 `data/commissions/variants/clara_mask_s2.tres` · 3막 사본 `data/commissions/variants/clara_mask_s3.tres` · `data/commissions/variants/dance_masque.tres` · `data/commissions/variants/modesto_playbill.tres` · `data/commissions/variants/nofri_harvest.tres`(224일차 — 상대) · `data/commissions/chains/debt_4.tres`(248일차) · `data/commissions/chains/ferry_2.tres` · `data/commissions/chains/widow_2.tres` · `data/commissions/chains/cartello_2.tres`(208 — 상대)

## boar
- 이름: 멧돼지 — 상대 「멧돼지」(opponent_09) · 칸은 마테오와의 사이로 쓴다(2169)
- 겉의 바람: (몰이 의뢰가 말하는 짐승) 축제 마지막 날 광장에 풀려 앞발을 들고 달려드는 시험거리. 정수리 리본을 끊는 사람이 그해의 몰이꾼이다. 〔판〕
- 속의 필요: (마테오가 그 짐승에게서 보는 것) 아버지가 저를 세우는 자리. 장부 넘기는 손뿐인 그에게 짐승은 비키지 않고 맞서야 멈추는 것 — 아버지의 기대 그 자체다. `data/commissions/variants/boar_ledger.tres` '장부를 들고 서 있던 제 앞에서 멈춰 섰어요. 비키지 않았을 뿐인데요' — 그 기대는 칼이 아니라 비키지 않은 몸 앞에서 멈춘다. 〔판〕
- 장점이 곧 약점: 곧음. 곧게 달려드는 돌진이 광장을 떨게 하고, 같은 곧음이 가슴께를 먼저 찌르는 칼에 멈춰 선다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 몰이 판이 12~14일차에만 선다. 플래그는 없다. 해내면 "아버지가 저를 몰이꾼이라 부릅니다", 거절하면 "그럼 제가 직접 광장에 서야 합니까?"로 끝나고 남는 데이터가 없다. ⑪ 둘째 판 `data/commissions/chains/relic_2.tres`(67일차 — 순례 구호소 텃밭에 내려오는 숲의 짐승, 축제의 그 짐승인지는 말하지 않는다, 먼저 칼을 대지 않는 받아 주기)에서 다시 선다. 〔판〕
  - S1 막간: 길드가 축일에 광장 몰이를 한 번 더 열고 지난 축제의 그 짐승이 다시 풀린다 — 마테오가 이번 리본은 제 손으로 풀겠다며, 장부를 든 채 비키지 않을 테니 가슴께를 먼저 찔러 세워 달라 청한다(`data/commissions/variants/boar_ledger.tres`, 76일차 — 4단). 앞서 3장 첫날 + 9일(늘 해냄 손 42일차) 폐점에 소식 `data/story/news/boar_feast.tres`. 문 없음 · 한 글(095 2707) — boar_drive의 결과(리본을 누가 끊었는지)를 말하지 않는다. 이 판의 거절 = 플래그 없음, 마테오 S1과 같은 판이다. 〔판〕
  - S2 2막: (방향) 칙령이 결투를 막아도 축제의 몰이는 결투가 아니다 — 길드가 칼 없이 리본만 끊는 몰이를 놀이로 지킨다. 107(끝)이 130일차 `data/commissions/variants/boar_ribbon.tres`(마테오 · 모자 리본 스침도 + 찌르기 금지, 자세 5 · 3)로 세웠다 — 1막의 맞받아 찌르기가 막혀 받아넘긴 틈 · 크게 치받은 틈에만 리본이 닿는다. 〔판〕
  - S3 3막: (방향) 마테오의 S3 판의 상대로 칙령의 날을 앞둔 몰이 축제에 서고, 칼을 차지 않은 마테오 앞에서 짐승이 다리 스침으로 멎은 뒤 리본이 끊긴다. 209(끝) — `data/commissions/variants/matteo_ribbon.tres` · `data/commissions/variants/matteo_ribbon_kept.tres`(321일차 — 차례: 다리 스침 → 리본 모자 유효타). 〔판〕
  - S4 엔딩 뒤: (방향) 마테오가 길드장이 된 해, 몰이는 리본만 끊는 축제가 된다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 이듬해 광장에서 짐승이 장부를 든 마테오 앞에 멈춰 선다 — 칼이 아니라 비키지 않은 몸 앞에서. 복선은 `data/commissions/variants/boar_drive.tres` "비키지 말고 가슴께를 먼저 찌르면 멈춰 선다더군요"와 "돼지는 멀쩡하고요". 판은 `data/commissions/variants/boar_ledger.tres` 첫 문단(엊그제 우리에서 풀린 짐승이 장부를 든 마테오 앞에 멈춤). 〔판〕
- 칼과 사연: 돌진(밝힌 먹빛). 예비 동작 안에 가운데 중단을 맞받아 찌르면 그 길이 끊기는 칼이 "비키지 말고 가슴께를 먼저"라는 몰이의 말 그대로다. 조준 표(aim_table)는 윗줄 머리 · 가운데 몸통 · 아랫줄 다리뿐이라 칼 든 팔도 손도 없다 — 무장 해제도 손 의뢰도 걸 수 없는 짐승이고, 의뢰가 씌우면 정수리 리본이 몰이의 표다. 버릇 "연속 3회 막히면 크게 휘두른다"는 엄니다. 단(15~21일차)은 몰이 창 뒤라 몰이 판은 1단, ⑪ 둘째 판(67일차)과 축일 몰이 판(76일차, 몸통 — 가운데 중단을 맞받아 찌르는 바로 그 길)은 4단이다. 〔판〕
- 나오는 판: `data/commissions/variants/boar_drive.tres` · `data/commissions/chains/relic_2.tres` · `data/commissions/variants/boar_ledger.tres` · 소식 `data/story/news/boar_feast.tres` · `data/commissions/variants/boar_ribbon.tres` · `data/commissions/variants/hive_boar.tres` · `data/commissions/variants/matteo_ribbon.tres` · `data/commissions/variants/matteo_ribbon_kept.tres`(321일차 — 상대)

## tomaso
- 이름: 토마소 — 「품팔이 토마소」 · 의뢰인
- 겉의 바람: 떼인 품삯. 바르톨로에게는 "피 한 방울만", 다리 위 시비꾼 로렌초에게는 머리에 한 줄. 〔판〕
- 속의 필요: 도둑이 아니라는 이름. 삯보다 "저를 도둑이라 불렀습니다"가 먼저 나오고, 못 해낸 판의 말도 "또 저를 도둑이라 하겠지요"다. 〔판〕
- 장점이 곧 약점: 낮춤. 고개 숙이고 곁에서 오래 본 눈이 나리의 허우적임을 알아채고 넬라를 이 가게로 데려왔지만, 같은 낮춤("제 주제에")이 제 몫 앞에서 늘 먼저 물러서게 한다. `data/commissions/variants/first_blood_poor.tres` 해냄 '떼인 삯은 이제 됐습니다. 도둑 소리만 거둬지면요' — 이긴 판에서도 제 몫을 먼저 접는다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 첫 판을 거절하면 사흘 뒤 한 번 더 서고, 정산하면 `tomaso_helped`가 서서 넬라의 장부 판이 온다. 2장 곁에서는 염색장의 통을 나르며 로렌초의 머리를 청한다(`chain.dyers.2`). 두 번 거절하면 넬라의 빨래터 판도 오지 않는다. 〔판〕
  - S1 막간: 도둑 소리를 듣던 품팔이가 처음 제 입으로 값을 부른다 — 순례철 끝물 성문 밖 짐꾼 삯을 '짐 하나에 두 닢'으로 부르고, 값을 정하던 길잡이 우고의 칼 든 팔에 한 줄을 청한다(`data/commissions/variants/porter_price.tres`, 80일차). 문은 `knot.dyers` 하나 — dyers_3을 정산한 손(결과와 상관없이)이고, 그 손은 dyers_2에서 토마소를 만났다(첫 판을 두 번 거절한 손도 매듭이 서면 받는다 — 095b 2711). 첫 판의 결과에 기대지 않고 그 사연의 사실(석 달 치 삯 · 도둑 소리)만 되받는다. 해냄 · 못 해냄 · 돌려보냄 모두 값을 부른 것은 선다. 매듭이 없는 손의 토마소는 S0 그대로. 이 판의 거절 = 플래그 없음. 〔판〕
  - S2 2막: (방향) 칙령이 대리 결투를 막으면 법정에 갈 돈 없는 품삯 다툼이 갈 곳을 잃는다(2166 ③) — 품팔이들의 다툼을 모아 이 가게의 판 하나로 가져온다 — 7장 곁 `data/commissions/story/purse_tomaso.tres`(105 끝, 장 첫날 + 2): 성문 밖 상단이 짐꾼 삯 다툼을 법정으로 가져가겠다 하자 품팔이 열둘의 다툼을 모아 판 하나로 가져오고, 상단 호위로 선 우고에게 피 없이 세 번 무너뜨리는 대련(`data/story/news/gate_escort.tres`가 그 호위를 먼저 전한다). 〔판〕
  - S3 3막: (방향) 12장 증인 줄 — 광장에 붙은 칙령 앞에 품팔이들을 모아 날짜를 읽어 준다(203 끝 — `data/story/chapter_12.tres` 증인 줄 넷, 10장의 끝과 12장의 끝으로 갈림). 〔판〕
  - S4 엔딩 뒤: (방향) 바르톨로가 밀린 삯을 들고 오면 "도둑" 소리를 거두게 하는 것으로 셈을 끝낸다(바르톨로 S4와 짝). 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 얼굴은 건드리지 말라던 사람이 "나리" 머리에 한 줄을 청한다 — `data/commissions/chains/dyers_2.tres` "한철은 거울 앞에서 나오지 않으실 겁니다". 복선은 `data/commissions/variants/first_blood_poor.tres` "나리는 베고 나면 한참 허우적댑니다"(곁에서 오래 본 눈). 〔판〕
- 나오는 판: `data/commissions/variants/first_blood_poor.tres` · `data/commissions/chains/dyers_2.tres` · `data/story/chapter_02.tres` · `data/commissions/variants/porter_price.tres` · `data/commissions/story/purse_tomaso.tres` · `data/story/chapter_07.tres` · 소식 `data/story/news/gate_escort.tres` · `data/commissions/variants/porter_stage.tres`(95일차 — 의뢰인) · `data/commissions/variants/tomaso_oven.tres`(101일차 — 의뢰인) · `data/commissions/variants/tomaso_yardgate.tres`(227일차 — 의뢰인) · `data/story/chapter_12.tres`(12장 증인 줄 넷)

## nella
- 이름: 넬라 — 「세탁부 넬라」 · 의뢰인
- 겉의 바람: 빨래터의 몫 — 얼룩 없는 천과 밀린 빨래 삯. 〔판〕
- 속의 필요: 아낙들의 목소리로 서는 것. 판값은 늘 "빨래 삯을 모은 돈"이고 흥정에는 "아낙들한테 더 걷어 볼게요"라 한다 — 그녀의 다툼은 혼자의 것이 아니다. 〔판〕
- 장점이 곧 약점: 따지는 입. 바르톨로에게 따지다 손등을 칼등으로 맞았고, 같은 입이 아낙들을 모아 삯을 걷고 토마소의 한마디에 이 가게를 찾게 했다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: `tomaso_helped` 뒤 장부 판(받아 주기 × 로렌초 → `washer_done`), 그 뒤 손등 판(× 바르톨로). 2장 곁 첫 판으로 염색장 연계를 연다(`chain.dyers.1`). 장부 판을 거절하면 `washer_done`이 없어 손등 판이 오지 않는다. 〔판〕
  - S1 막간: 웅덩이 뒤 윗물로 돌아온 빨래터 — 라파엘레와 아침 물을 먼저 쓰기로 약조하고(소식 `data/story/news/dyers_pact.tres`, 3장 첫날 + 10일(늘 해냄 손 43일차)), 85일차 견직 길드가 그 자리를 명부에 올리며 시험관 마르치아를 세우자 아낙들의 말도 셈에 넣으라며 피 한 방울을 청한다(`data/commissions/variants/washer_bank.tres`). 문은 `knot.dyers` 하나(dyers_3을 정산한 손 — 결과와 상관없이, 두 갈래 사본을 버림 — 095b 2711). 염색장 연계를 돌려보냈거나 못 마친 손에는 판 대신 같은 날 소식 `data/story/news/washer_downstream.tres`(물 다툼이 끝나지 않은 빨래터)가 선다. 돌려보내도 아낙들과 길드 회관 앞에 선다. 이 판의 거절 = 플래그 없음. 〔판〕
  - S2 2막: (방향) 칙령 뒤 법정에 갈 돈 없는 빨래터의 다툼(2166 ③) — 아낙들의 삯을 모아 판을 산 쪽이 세운 대리 투사와 맞설 끝을 보지 않는 판을 이 가게에 청한다 — 7장 열쇠 `data/commissions/story/purse_nella.tres`(105 끝, 늘 해냄 108일차, 표시 `diamante_met`): 길드가 칙령 초안 뒤 빨래터 자리 다툼을 법정으로 가져가자 아낙들 삯으로 법정 안뜰의 판 하나를 얻고, 길드가 산 대리 투사 디아만테의 칼을 여덟 합 다 받아 준 뒤 이겨 달라 청한다(먼저 치면 길드가 그것부터 적는다). 118 끝 — 10장 증인 줄(`story.end.purse.kept`, 7장을 해낸 손만 — "법정 뒤 계단에 앉아 디아만테의 합을 손가락으로 셌다"). 130 끝 — `data/commissions/variants/nella_dyke.tres`(231일차 — 빨래터 둑, 아낙들 삯을 모아 산 판). 〔판〕
  - S3 3막: (방향) 인물을 잇는 판 ㄷ에서 빨래터와 염색장의 마지막 물값 셈을 라파엘레와 한 판으로 가린다 — 강 위 사람들이 판관 순회 전에 셈을 닫는다(넬라가 의뢰인, 라파엘레는 글에 이름으로 선다). 209(끝) — `data/commissions/variants/nella_share.tres`(315일차 — 의뢰인 · 문 `knot.dyers` · 차례: 다리 스침 → 칼 든 팔 유효타). 〔판〕
  - S4 엔딩 뒤: (방향) 바르톨로가 삯을 갚으러 오는 판에서 그의 셔츠를 꿰매 준다(바르톨로 S4와 짝). 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 손등을 맞은 사람이 상대의 셔츠는 털끝도 베지 말라 한다 — `data/commissions/variants/washer_hand.tres` "그 셔츠 꿰매는 것도 결국 우리 빨래터 일이거든요". 복선은 `data/commissions/variants/washer_ledger.tres` "실컷 받아 준 다음에 이기면 돼요"(이기되 먼저 상하게 하지 않는 셈). 〔판〕
- 나오는 판: `data/commissions/chains/dyers_1.tres` · `data/commissions/variants/washer_hand.tres` · `data/commissions/variants/washer_ledger.tres` · `data/commissions/variants/washer_bank.tres` · 소식 `data/story/news/dyers_pact.tres` · 소식 `data/story/news/washer_downstream.tres` · `data/commissions/story/purse_nella.tres` · `data/story/chapter_07.tres` · `data/commissions/variants/nella_pipe.tres` · `data/commissions/variants/nella_dyke.tres`(231일차 — 의뢰인) · `data/commissions/variants/nella_share.tres`(315일차 — 의뢰인)

## raffaele
- 이름: 라파엘레 — 「염색 장인 라파엘레」 · 의뢰인
- 겉의 바람: 빌린 칼 값의 계약을 끝내는 것. 세라피나의 다리에 한 줄이면 길드가 계약을 끝으로 쳐 준다. 〔판〕
- 속의 필요: 강을 제 손으로 맑히는 장인의 이름. 찌꺼기는 웅덩이를 파 가라앉히기로 했고, 정산 줄은 "강물은 이제 내 손으로 맑히겠소"다. 〔판〕
- 장점이 곧 약점: 장인의 자존. 제 염색장을 스스로 지키려 건너편 의뢰소의 칼을 빌렸고, 같은 자존이 그 빌린 칼 값의 장부에 한철을 묶였다. `data/commissions/variants/raffaele_pond.tres`에서 '예전 같으면 칼을 빌려 그자를 강가에서 쫓았을 거요' — 칼을 빌리던 자존이 둑을 제 손으로 쌓는 자존으로 돌아선다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 2장 곁 끝 판(× 세라피나 다리)은 `chain.dyers.2` 뒤에 서고, 정산하면 결과와 상관없이 `knot.dyers`가 서서 3장의 문이 찬다. 거절하면 연계가 닫혀 3장은 늦은 날(50일차)까지 기다린다. 〔판〕
  - S1 막간: 080c의 판(`data/commissions/variants/raffaele_pond.tres`, 44일차) — 웅덩이 둑에 걸려 넘어진 바르톨로의 결투장을 대신 받게 하고, 팔에 한 줄이면 사흘 동안 둑을 제 손으로 다시 쌓겠다 한다. `knot.dyers`가 있는 손에서만 서고(못 해냄 손은 dyers_3 다음 날부터), 없는 손에는 서지 않는다. 거절 = 플래그 없음, 그 판만 지나간다. 3장 첫날 + 10일(늘 해냄 손 43일차), `knot.dyers` 손의 폐점에 넬라와의 약조가 소식으로 선다(`data/story/news/dyers_pact.tres` — 아침 물은 빨래터가 먼저). 85일차 넬라의 `data/commissions/variants/washer_bank.tres`가 그 약조를 길드 명부 앞에 세운다(095b). 그림은 080b가 그렸다. 〔판〕
  - S2 2막: 157일차 — 칙령이 대리 결투를 막으면 길드는 강 다툼을 가릴 길을 잃는다 — 칼 없이 웅덩이로 셈을 끝낸 그가 "아침 물은 빨래터가 먼저"라는 약조를 노프리에게 본보기로 내민다(`data/commissions/chains/vineyard_2.tres`). 〔판〕
  - S3 3막: (방향) 넬라와 같은 판에서 염색장 쪽의 셈을 진다 — 강 위 사람들의 셈을 칼 없이 닫는 쪽에 선다. 209(끝) — 판이 아니라 `data/commissions/variants/nella_share.tres`(315일차)의 글에 이름으로 나온다. 〔판〕
  - S4 엔딩 뒤: (방향) 빨래터 아낙들의 천을 값 없이 물들이는 날을 정한다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 빨래터와 다투던 염색장 쪽 사람이 "빨래터 사람들이 찾던 가게"라며 우리를 찾고, 장부 든 손은 베지 말라 한다 — `data/commissions/chains/dyers_3.tres`. 복선은 `data/commissions/chains/dyers_1.tres` "염색장이 찌꺼기 통을 덮었어요"(먼저 물러선 쪽이 염색장이었다). 〔판〕
- 나오는 판: `data/commissions/chains/dyers_3.tres` · `data/commissions/variants/raffaele_pond.tres` · 소식 `data/story/news/dyers_pact.tres` · `data/commissions/chains/vineyard_2.tres` · `data/commissions/variants/raffaele_sluice.tres` · 이름으로만 `data/commissions/variants/nella_share.tres`(315일차 — 글에 이름으로 나옴, 판에는 서지 않음)

## cecilia
- 이름: 체칠리아 — 「양봉가 체칠리아」 · 의뢰인
- 겉의 바람: 벌을 지키는 것 — 언덕은 법정에서, 분봉한 무리는 세관 봉인에서, 벌통은 밤의 담배 연기에서. 〔판〕
- 속의 필요: 이웃 사이에서 벌치기로 받아들여지는 자리. 벌이 쏘면 "벌보다 제가 먼저 욕을 먹습니다" — 그녀가 지키는 것은 벌과 이웃 사이다. `data/commissions/variants/hive_hireling.tres` '벌치기가 이 동네에 남으려면 이웃과 등지면 안 됩니다' — 이겨도 덮개를 하나 더 친다. 〔판〕
- 장점이 곧 약점: 참는 손. 피 냄새 하나 없이 판을 바라는 조심성이 벌을 살리고, 같은 조심성이 거절의 말마다 "덮개를 하나 더", "연기 깡통"으로 제가 먼저 물러서게 한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 법정 결투(× 세라피나, 평판 ±4), 세관 봉인(× 코르넬리아, 피 없이 세 번), 한 번뿐인 판(× 브루노 손등), 포도밭 판(39일차, × 바르톨로). 플래그는 없고 거절해도 남는 것이 없다. 〔판〕
  - S1 막간: ⑦ 벌통 언덕 항소(3장 곁 — `chain.appeal.1` · `knot.appeal`): 항소 앞 봉인에 '다 받아 주시고'(`data/commissions/chains/appeal_1.tres`), 끝 판에서 백작 댁 정원 담에 쪽문을 먼저 청한다. 결과 표시는 두지 않았다(083 2364 — 097이 S2를 쓸 때 `data/commissions/chains/appeal_2.tres`에). 〔판〕
  - S2 2막: (방향) 칙령이 대리 결투를 막으면 다시 법정만 남는다 — 법정 결투로 언덕을 지켰던(또는 잃었던) 그녀가 판관 앞에서 그 판의 값을 말한다. 107(끝)이 125일차 `data/commissions/variants/hive_verdict.tres`(로렌초 · 몸통 유효타만 + 시간 창 종 뒤, 문 `knot.appeal` — 언덕의 결과는 말하지 않는다)로 세웠다 — 판관 앞에서 그 판의 값을 말하고 이번엔 제가 먼저 물러서지 않겠다고 한다. 〔판〕
  - S3 3막: (방향) 인물을 잇는 판 ㄷ에서 언덕의 벌통 곁 다툼 하나를 판관 순회 전에 이 가게의 판으로 닫는다 — `knot.appeal` 문 없이 서고 첫 문단이 항소의 까닭을 모든 손에게 준다(BACKLOG 107-3). 209(끝) — `data/commissions/variants/cecilia_steps.tres`(313일차 — 의뢰인 · 우고 × 칼 든 팔 스침도 · 덧조건 멀리로 물러섬 금지). 〔판〕
  - S4 엔딩 뒤: (방향) 언덕의 꿀을 판의 사례로 내는 의뢰인으로 온다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 항소가 끝나는 판에서 백작 댁 정원 담에 쪽문을 내 달라고 먼저 청한다 — 벌에게는 봄 꽃이 필요하니까(`data/commissions/chains/appeal_3.tres` 사연 — 해냄 · 못 해냄 모두 '제가 먼저 청했다'). 복선은 `data/commissions/variants/court_beehive.tres` "언덕을 정원으로 삼겠다며"와 "벌들이 겨울을 나야 합니다"(바란 것은 땅이 아니라 벌의 겨울). 〔판〕
- 나오는 판: `data/commissions/variants/court_beehive.tres` · `data/commissions/variants/swarm_customs.tres` · `data/commissions/variants/hive_pipe.tres` · `data/commissions/variants/hive_hireling.tres` · `data/commissions/chains/appeal_1.tres` · `data/commissions/chains/appeal_3.tres` · `data/story/chapter_05.tres` · `data/commissions/variants/hive_verdict.tres` · `data/commissions/variants/hive_boar.tres`(143일차 — 의뢰인) · `data/commissions/variants/cecilia_drill.tres`(212일차 — 의뢰인) · `data/commissions/variants/cecilia_steps.tres`(313일차 — 의뢰인)

## serafina
- 이름: 세라피나 — 상대 「세라피나」(opponent_04) · 건너편 의뢰소 · 3장 열쇠의 의뢰인이자 상대
- 겉의 바람: 맞는 장부. "우리 장부가 맞지 않지요"(도전장) · "우리 장부엔 빈칸뿐"(3장)이라며 제 칼로 셈하러 온다. 〔판〕
- 속의 필요: 제가 적어 온 끝을 보는 판들이 바른 셈이었는지 아는 것. "지면 그만인 판인지 제 칼로 보겠어요"와, 진 판에도 "정정하겠습니다"를 적는 손에서 비친다. 첫 판 `data/commissions/variants/proxy_challenge.tres` '끝을 본 판만 적어 온 장부라, 첫 피에서 멈추는 셈도 맞는지'. 〔판〕
- 장점이 곧 약점: 기록. 적는 손이 법정의 믿음을 사고 빵 장수 일을 거절하게 하지만, 같은 장부가 백작의 이름을 거리에 돌려 제 칼 든 손을 노리게 한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 법정 대리 · 도전장 · 궂은일의 과녁(해내면 `story.oath_bent` — 3장 첫 문단 "장부끼리의 셈") · 염색장 끝 판(`knot.dyers` — 3장의 문). 3장 대련에 니노의 그날 쪽을 걸고, 해내면 찢어 두고 못 해내면 한 줄을 읽어 주며 거절해도 그 이름은 건너온다(`story.end.ledger.*`). ⑦ 항소에서 백작 댁 대리로 두 번(`chain.appeal.1` · `knot.appeal`) — 벌통을 적는 장부, 쪽문의 판. 〔판〕
  - S1 막간: 088b — 3장 끝 뒤 간판 소식 둘(`story.oath_bent`로 가름 — '첫 피까지도 받음'을 새기고, 갈래면 '펜 쥔 손은 베지 않음'을 덧붙임) · 1막 끝 뒤 「건너편 의뢰소 세라피나」의 판(끝을 보는 판을 사러 온 손님을 이리로 보내고 바르톨로 × 대련으로 고쳐 적음, 해내면 '정정하겠습니다'). 〔판〕
  - S2 2막: (방향) 칙령 앞에서 처음 이 가게와 한편이 되고, 건너편 장부의 "끝을 보지 않은 판"을 걸고 8장 열쇠 판을 이 가게에 맡긴다. 110(끝)이 세웠다 — 8장 열쇠 `data/commissions/story/league_serafina.tres`(본보기 날의 판 — 칼 든 팔 유효타만 × 자노비, 늘 해냄 136일차. "걸 것은 우리 장부의 끝을 보지 않은 판들이에요"), `data/story/chapter_08.tres`의 열림 글(장부 한 권과 쪽지) · 해낸 끝 글("두 가게의 이름을 한 줄에 적었다"), 7장 뒤 소식 `data/story/news/league_talk.tres`(의뢰소들을 돌며 장부를 맞춰 보자 함). 사연 둘째 문단은 `story.oath_bent`로 갈린다. 〔판〕
  - S3 3막: 13장 곁 `data/commissions/story/signs_vincenza.tres` 에서 빈첸차가 이 가게에 맡긴 판의 상대로 서서 건너편 간판의 첫 피를 칼로 보인다 — 가게 대 가게(207, BACKLOG 119-7). 늦은 단은 그 뒤 217. 〔판〕
  - S4 엔딩 뒤: (방향) 맞수로 남는다 — 건너편 간판도 첫 피까지가 되고, 두 가게가 같은 손님을 두고 다툰다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 끝을 보는 판을 청하러 온 손님을 이쪽 가게로 돌려보낸다 — 서장 간판 "그 너머는 건너편 가게로"의 거꾸로. 복선은 `data/story/news/cross_notice.tres`(붙었다 떨어진 쪽지)와 `data/commissions/variants/proxy_challenge.tres` "…정정하겠습니다". 드러남은 `data/commissions/variants/redirect_serafina_kept.tres`, 복선에 간판 소식 둘. 〔판〕
- 칼과 사연: 층층 찌르기(장밋빛). 한 기둥에서 높이만 바꾸는 칼은 "숨길 것도 없지요" — 한 줄에 칸만 바꿔 적는 장부의 칼. 버릇 "물러서면 파고든다"는 "한 번만 봐 드립니다", 두 번째에는 셈을 받는다. 단은 7~15일차에 오르고 머문다. 〔판〕
- 나오는 판: `data/commissions/story/ledger_serafina.tres` · `data/commissions/variants/proxy_challenge.tres` · `data/commissions/variants/court_beehive.tres` · `data/commissions/variants/noble_ledger.tres` · `data/commissions/chains/dyers_3.tres` · `data/commissions/chains/appeal_1.tres` · `data/commissions/chains/appeal_3.tres` · `data/commissions/variants/draper_apron_s1_kept.tres` · `data/commissions/variants/draper_apron_s1_failed.tres` / 이름만 `data/commissions/variants/noble_baker.tres` · `data/commissions/variants/washer_ledger.tres`, 088b: `data/story/news/serafina_sign_bent.tres` · `data/story/news/serafina_sign_plain.tres` · `data/commissions/variants/redirect_serafina_kept.tres` · `data/commissions/variants/redirect_serafina_failed.tres` · `data/commissions/variants/redirect_serafina_declined.tres`, 110: `data/commissions/story/league_serafina.tres`(8장 열쇠) · `data/story/news/league_talk.tres` · `data/story/chapter_08.tres`(열림 글 · 끝 글), 111: `data/commissions/chains/marketday_3.tres` · `data/commissions/variants/silvio_weights.tres`(238일차), 207: `data/commissions/story/signs_vincenza.tres`(13장 곁)

## bastiano
- 이름: 바스티아노 — 상대 「바스티아노」(opponent_10) · 4 · 5장의 맞수(신념형 — 074 2016)
- 겉의 바람: 조례가 서 있는 것. 옛 조례대로 끝을 보는 결투를 제 이름으로 청하고, 막혀도 도전장을 다시 써 보낸다. 〔판〕
- 속의 필요: 조례 말고도 칼을 묶는 끈이 있다고 받아들이는 것. 칼이 떨어진 뒤 "제 빈손을 오래 보다가" 칼집에 넣는 줄에만 비친다. 〔비침〕
- 장점이 곧 약점: 절차에 대한 믿음. 증인과 공증이 끝을 확인하는 조례가 그날 그의 손을 지켰고, 같은 믿음이 니노의 그날을 "조례대로 세웠을 뿐"인 판으로 여기게 한다. 그의 옳음 — 조례가 없으면 칼은 골목에서 절차 없이 끝을 본다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 3장 끝 줄이 그 이름을 니노에게 닿게 하고, 4장 첫 문단이 `story.end.ledger.kept`로 갈린다. 4장에서 손등에 줄을 받고(거절이면 "칼을 무서워한다"고 떠든다 — `story.end.scar.*`), 5장에서 도전장을 낸다. 바뀌기의 거부는 다시 쓴 도전장 둘과 거절의 끝 "끝을 보는 칼을 피했다"에, 칼집에 넣는 손은 해낸 끝에만 있다(`story.end.edict.*`). 〔판〕
  - S1 막간: 072 — 1막 끝 뒤 제 이름으로 첫 피의 결투장을 내고 이 가게와 선다(상대 — 의뢰인은 안셀모, 사본 셋). 못 해냄 · 거절의 손에서는 막간 판에서 광장 건너 가게 문을 보고(`data/story/chapter_05.tres`의 막간 줄), 해낸 손의 판은 C3. 088c — 4장 끝 뒤 소식 하나(끝마다: 손등의 줄을 공증인에게 보이고 증서를 받음 / 멀쩡한 손을 들어 조례를 말하나 잔은 들지 않음 / 니노가 다시 오지 않았다는 말에 술집에서 일찍 일어남 — `data/story/news/bastiano_after_kept.tres` · `data/story/news/bastiano_after_failed.tres` · `data/story/news/bastiano_after_declined.tres`). 〔판〕
  - S2 2막: (방향) 칙령이 조례째 칼을 막으려 하자 처음 위의 법과 맞선다 — 조례가 고쳐진 손에서는 고친 조례의 증인으로, 남은 손에서는 옛 판의 절차를 아는 사람으로 자노비 곁에. 115 끝 — 9장 열쇠 `data/commissions/story/rite_anselmo.tres`의 상대(대련 — 세 번 주저앉고 세 번 일어나 제 발로 광장을 걸어 나간다, 끝 단)이고, 사연의 둘째 문단이 5장의 끝으로 갈린다: 해낸 손(`story.end.edict.kept`)은 "고친 조례에 증인으로 이름을 올린 사람", 그 밖의 손은 "자노비 곁에서 옛 절차를 일러 주고" 있는 사람. 8장 뒤 소식 둘이 같은 갈림을 먼저 비친다 — `data/story/news/bastiano_copy.tres`(고친 조례 사본을 들고 판관석 앞에 — "칼을 거두는 칙령엔 증인으로 못 서겠다나") / `data/story/news/bastiano_yard.tres`(옛 결투장 터에 드나들며 자노비에게 조례의 절차를 일러 준다). 판관 앞 꼴의 S2(2783). 165일차에 2막 단 하나(4단 — 엇박 찌르기를 내려놓고 굴리엘모 7단의 치고 빠지기를 빌린다). 첫 귀띔은 `data/commissions/story/rite_anselmo.tres`의 정산 한마디 셋('물러서도 다시 서는 칼'), `data/story/news/bastiano_stand.tres`(9장 첫날 + 3) · `data/commissions/variants/lucia_remeasure.tres` · `data/commissions/variants/cecilia_drill.tres`의 첫 문단이 잇는다(120 3110). 〔판〕
  - S3 3막: (방향) 연계 ㉬(옛 판의 증인들)에서 옛 공증 장부를 펼쳐, 진 쪽의 이름이 지워진 줄을 젬마에게 보이고 '끝'을 확인하지 않는 공증의 꼴을 판 하나로 맡긴다. 〔노트만 → 213〕
  - S4 엔딩 뒤: (방향) 제 칼집에도 끈을 감고, 이 가게의 판에 증인으로 온다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 칼이 떨어지자 도전장을 다시 쓰지 않고 제 손으로 칼을 주워 칼집에 넣는다 — `data/story/chapter_05.tres` 해낸 끝. 복선은 `data/story/news/bastiano_tavern.tres`(그가 지키려던 것은 조례가 아니라 손)와 `data/story/chapter_04.tres` 해낸 끝의 "가는 줄 하나". 〔판〕
- 칼과 사연: 빌린 손(쪽빛). 이 도시 칼잡이들의 고유 검술을 판정 값째 옮긴 사본 — 조례의 판을 곁에서 보며 모은 칼이라 제 결이 없고, 버릇도 바르톨로의 "세 번 막히면 큰 베기"다. 단(17 · 23일차)은 첫 판(46일차~)에 다 올라 있다. 165일차에 2막 단 하나(빵집 굴리엘모의 칼). 〔판〕
- 나오는 판: `data/commissions/story/scar_nino.tres` · `data/commissions/story/edict_anselmo.tres` · `data/story/chapter_04.tres` · `data/story/chapter_05.tres` · `data/story/news/bastiano_tavern.tres` · `data/story/news/bastiano_after_kept.tres` · `data/story/news/bastiano_after_failed.tres` · `data/story/news/bastiano_after_declined.tres` · `data/commissions/variants/anselmo_bastiano_kept.tres` · `data/commissions/variants/anselmo_bastiano_failed.tres` · `data/commissions/variants/anselmo_bastiano_declined.tres` · 9장 열쇠 `data/commissions/story/rite_anselmo.tres`(164일차 — 상대) · `data/story/chapter_09.tres`(갈래 둘 · 끝 글) · `data/story/news/bastiano_copy.tres` · `data/story/news/bastiano_yard.tres` · `data/commissions/variants/lucia_remeasure.tres`(199일차 — 상대) · `data/commissions/variants/cecilia_drill.tres`(212일차 — 상대) · 소식 `data/story/news/bastiano_stand.tres` / 이름만 `data/story/chapter_03.tres` · `data/commissions/variants/nella_dyke.tres`(231일차) · `data/commissions/variants/candle_steps.tres`(208 — 상대)

## adele
- 이름: 아델레 — 「니노의 누이 아델레」 · 1장 열쇠 의뢰인 · 6장 열쇠 의뢰인(「공증인 견습 아델레」)
- 겉의 바람: 동생이 받은 끝을 보는 결투장을 첫 피로 끝내 줄 대리인. "칼집을 묶은 대리인이 있다길래요." 〔판〕
- 속의 필요: 동생의 손을 가져간 칼이 정말 묶였는지 제 눈으로 보는 것. 간판의 "첫 피까지"를 두 번 읽고 갔다가, 판이 끝난 뒤에야 "그날 그 칼, 당신이었죠"라 한다. 〔판〕
- 장점이 곧 약점: 적힌 것을 보는 눈. 판을 늘 "적혔어요"로 세는 셈이 그날의 칼에게 동생의 판을 맡길 만큼 그녀를 차분하게 하고, 같은 셈이 그날을 놓지 못하게 한다 — 해낸 끝에도 그녀는 용서가 아니라 확인을 말한다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 1장 열쇠(받아 주기 × 아고스티노). 첫 문단은 `dunned_master` / `sparred_master` / 없음으로 갈린다. 해내면 "이번엔 끝을 안 봤네요"와 이 판이 길드로 들어가 2장에 잇고, 못 해내면 확인만 남고, 거절하면 건너편 문을 두드려 그 판의 끝은 말해지지 않는다(`story.end.sheath.*`). 〔판〕
  - S1 막간: 088b — 1장 끝 뒤 서류 꾸러미를 안고 공증인 사무소 앞에 줄을 섰다는 소식(`data/story/news/adele_copyist.tres`) · 5장 해낸 끝 글의 '받아 적는 견습' · 1막 끝 뒤 「공증인 견습 아델레」의 판(아고스티노 × 다리 — 제 기록은 고치지 않는다, `story.end.edict.*`의 사본 셋). 〔판〕 / 088의 남은 몫 — 1장 첫날 뒤 니노의 소식과 가벼운 부탁, 4장 첫날 뒤 공증인 견습이 된 소식과 부탁, 5장 사건 글(조례 개정을 받아 적음, `story.end.sheath.*`로 가름). (131 — 1막이 닫혀 버림)
  - S2 2막: (방향) 공증인 견습으로 칙령을 받아 적으며(2166 "1막의 실"), 끝을 보지 않은 판의 기록을 판관 앞에 낸다 — 6장 열쇠 `data/commissions/story/circuit_adele.tres`(장부 맨 앞 장의 두 이름, 제 동생 이름과 맞은편 아고스티노를 판관 이레네 앞에 다시 세운다. 판관 앞 꼴의 S2 — 2783). 2막 끝 증인은 129(2785) — 129 끝: 11장 거절 끝의 증인 줄(`story.end.circuit.kept` 손 — 판이 서지 않은 날 그날의 칸을 비운 채 펜을 내려놓았다, `data/story/chapter_11.tres`). 130 끝 — 막간 손님 판 `data/commissions/variants/adele_agostino_kept.tres`(11장 끝의 사본 셋 — 판관의 장부를 베끼는 일, 6장 열쇠와 같은 아고스티노). 〔판〕
  - S3 3막: (방향) 칙령의 날, 판관의 칼이 떨어진 판에 공증의 펜을 든다. 〔노트만 → 221〕
  - S4 엔딩 뒤: (방향) 최종 엔딩의 증인 — 공증인이 되어 칙령의 날 뒤 마지막 판의 기록을 맡는다(칼집 끈의 끝 모습은 072가 막간으로 당겼다). 〔노트만 → 222〕
- 한 번의 놀라움: 동생의 판을 대리인에게 맡겼던 사람이 판을 받아 적는 쪽 — 공증인 견습 — 이 되어 다시 온다. 복선은 `data/commissions/story/sheath_adele.tres`의 정산 줄("판은 우리가 진 걸로 적혔어요" · "먼저 찔렀다고 한 줄 적혔어요")과 `data/story/chapter_01.tres` 해낸 끝 "길드에도 이 판 이야기가 들어갔다". 드러남은 `data/story/chapter_05.tres` 해낸 끝과 `data/commissions/variants/notary_adele_kept.tres`, 복선에 `data/story/news/adele_copyist.tres`. 〔판〕
- 나오는 판: `data/commissions/story/sheath_adele.tres` · `data/story/chapter_01.tres` · `data/story/chapter_05.tres` · `data/story/news/adele_copyist.tres` · `data/commissions/variants/notary_adele_kept.tres` · `data/commissions/variants/notary_adele_failed.tres` · `data/commissions/variants/notary_adele_declined.tres` · `data/commissions/story/circuit_adele.tres` · `data/story/chapter_06.tres` · `data/commissions/variants/adele_pass.tres`(126일차 — 의뢰인) · `data/commissions/variants/adele_record.tres`(210일차 — 의뢰인) · `data/story/chapter_11.tres`(증인 줄) · `data/commissions/variants/adele_agostino_kept.tres` · `data/commissions/variants/adele_agostino_failed.tres` · `data/commissions/variants/adele_agostino_declined.tres`(130 — 의뢰인)

## anselmo
- 이름: 안셀모 — 「길드장 안셀모」(모직 길드 — 결정 2362) · 2 · 5 · 9장 열쇠 의뢰인
- 겉의 바람: 조례를 고치는 것. 공청에 첫 피에서 멈춘 판 하나를 본보기로 세우고(2장), 피 없이 끝난 판을 시 공증인 앞에 세워 조례를 고칠 자리를 얻는다(5장). 〔판〕
- 속의 필요: 떨리는 손이 펜을 놓기 전에, 아들에게 넘길 길드를 칼이 끝을 보지 않아도 서는 곳으로 남기는 것. 획 끝마다 떨리는 쪽지 글씨와 아들의 "아버지가 오랜만에 웃으시더군요"에서만 비친다. 〔비침〕
- 장점이 곧 약점: 절차를 아는 신중함. 공청 · 공증 · 본보기로 조례 편이 물고 늘어질 틈을 막아 판을 피 없이 끝내게 하고, 같은 신중함이 칼 앞에는 늘 남 — 이 가게와 몰이꾼으로 내보낸 아들 — 을 세운다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 2장 모자 판 — 해내면 코르넬리아가 모자를 주워 쓰고, 못 해내면 공청을 미루고, 거절하면 조례가 그대로 읽힌다(`story.end.hearing.*`). 니노를 필경사로 들이고 한 표가 모자라 공증에 맡긴다(소식 둘). 5장 무장 해제 판의 첫 문단은 `story.end.scar.kept`면 니노의 "자기도 놓겠다"이고, 거절하면 조례가 남는다(`story.end.edict.*`). 〔판〕
  - S1 막간: 072 — 막간의 폐점 형편 줄(고친 조례의 사본 / 옛 조례를 그대로 읽음)과 1막 끝 뒤 판 하나: 바스티아노의 첫 피 결투장을 이 가게에 맡긴다 — 해낸 손은 고친 조례의 첫 판, 못 해냄 · 거절 손은 '다음 안에 한 표가 모자라지 않게'(`data/commissions/variants/anselmo_bastiano_kept.tres` · `data/commissions/variants/anselmo_bastiano_failed.tres` · `data/commissions/variants/anselmo_bastiano_declined.tres`). 〔판〕
  - S2 2막: (방향) 칙령 앞에서 고친 조례를 대련 판 하나로 이 가게에 맡기거나(고친 손), 조례째 칼을 빼앗길 처지에서 이 가게를 다시 찾는다(남은 손). 115 끝 — 9장 열쇠 `data/commissions/story/rite_anselmo.tres`의 의뢰인: 자노비가 옛 절차대로 끝을 보는 도전장을 내자, 판관 앞에서 "절차가 끝을 보지 않고도 선다"를 바스티아노와의 대련 한 판으로 보이려 한다. 사연의 둘째 문단이 갈래 둘 — 5장을 해낸 손(`story.end.edict.kept`)은 고친 조례의 증인 바스티아노, 그 밖의 손은 "옛 절차에도 끝 없는 결판이 서는 셈". 거절하면 "길드는 다른 칼을 세우지 않겠소". 〔판〕
  - S3 3막: (방향) 15장 증인 줄 — 아들을 내보내지 않고 제가 입회인 명부 곁 증인석에 앉는다(끝마다 한 줄). 〔노트만 → 215〕
  - S4 엔딩 뒤: (방향) 길드장 자리를 마테오에게 넘기고, 길드 장부의 끝을 본 판 쪽을 덮는다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 조례를 고칠 안의 표결에서 제 표를 넣지 않고 공증의 판에 맡긴다 — 길드장이 제 안에 표를 던지면 조례를 업신여긴 셈이라며. 복선은 `data/story/news/guild_vote.tres` "한 표가 모자라"와 `data/commissions/story/guild_matteo.tres` "먼저 칼을 대면 길드가 조례를 업신여긴 셈". 드러남은 `data/story/news/anselmo_abstain.tres`(4장 뒤 — `guild_vote` 이틀 뒤). 〔판〕
- 나오는 판: `data/commissions/story/hearing_anselmo.tres` · `data/commissions/story/edict_anselmo.tres` · `data/story/chapter_02.tres` · `data/story/chapter_05.tres` · `data/story/news/guild_vote.tres` · `data/story/news/anselmo_abstain.tres` · `data/commissions/variants/anselmo_bastiano_kept.tres` · `data/commissions/variants/anselmo_bastiano_failed.tres` · `data/commissions/variants/anselmo_bastiano_declined.tres` · 9장 열쇠 `data/commissions/story/rite_anselmo.tres`(164일차 — 의뢰인) · `data/story/chapter_09.tres` · `data/commissions/variants/anselmo_measure.tres`(225일차 — 의뢰인) / 이름만 `data/commissions/story/guild_matteo.tres` · `data/commissions/variants/boar_drive.tres`

## nino
- 이름: 니노 — 「옛 결투사 니노」 · 4장 열쇠 의뢰인 · 서장 "그 칼의 마지막 판"의 상대
- 겉의 바람: 그날의 판을 꾸민 바스티아노의 칼 든 손등, 그날 당신 칼이 지나간 그 자리에 "가져가지 않는 줄" 하나. 〔판〕
- 속의 필요: 끝을 보지 않고도 사람이 꺾이는지 제 눈으로 보고 그날을 놓는 것 — 해낸 끝에서 그는 오히려 주인공을 놓아 준다("이 가게를 저 때문에 열었다면 이제 놓아도 돼요"). 〔판〕
- 장점이 곧 약점: 쥐는 힘. 망가진 손을 펜까지 다시 쥐게 한 끈기가, 같은 손으로 바스티아노의 이름을 놓지 못하게 한다 — 거절의 줄 "그 이름은 제가 조금 더 쥐고 있을게요". 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1장에는 누이의 사연 속 "동생"뿐, 2장 뒤 길드 필경사가 되고(소식) 3장 끝 줄로 그 이름을 듣는다. 4장 첫 문단은 `story.end.ledger.kept`로 갈린다. 해내면 주인공을 놓아 주고 장부에 "첫 피까지"를 적으며 5장 첫 문단에서 "자기도 놓겠다"고 하고, 못 해내면 말없이 돌아가고, 거절하면 다시 오지 않는다(`story.end.scar.*`). 〔판〕
  - S1 막간: 072 — 1막 끝 다음 날 막간 판의 줄(4장 · 5장을 해낸 가게): 펜을 쥐겠다, 카운터 곁에서 사연을 받아 적겠다(`data/story/chapter_05.tres`의 막간 줄). 칼 쓰는 견습은 090의 이름 없는 젊은 검사 — 도장 연계를 맺은 가게에는 사범이 보낸다는 쪽지 줄. 못 해냄 · 거절의 손에서는 "묶인 채로"의 엔딩이 그의 빈자리를 받는다. 088c — 3장 끝 뒤 그 이름이 닿은 날 필경실에서 한 줄도 베끼지 못했다는 소식(`data/story/news/nino_hears_name.tres`). 〔판〕
  - S2 2막: (방향) 펜을 쥔 손으로 칙령의 조문을 베끼고 기록되는 판의 장부를 적는다 — 칼 든 손을 잃은 사람이 칼 없는 법을 가장 먼저 읽는다. 10장 열쇠 `data/commissions/story/draft_nino.tres`(118 끝 — 192일차 늘 해냄, 의뢰인으로 서서 칙령 초안의 "끝을 보지 않는 판" 예외 한 줄을 본보기 판으로 청함 · 소식 `data/story/news/nino_pen.tres`). 129 끝 — 2막 막간 줄(10장을 해낸 손: 예외 한 줄을 베낀 사본을 카운터에 두고 간다, `data/story/chapter_11.tres`). 〔판〕
  - S3 3막: (방향) 12장 열쇠에서 붙은 칙령을 베끼다 그 곁에 붙은 젬마의 도전장을 함께 베끼고, 그 끝을 끌어내기의 판으로 이 가게에 맡긴다(203 끝 — `data/commissions/story/posted_nino.tres` · `data/story/chapter_12.tres`). 〔판〕 17장 증인 줄에서는 이긴 판의 상대에게서 놓여나지 못한 판관 이레네 앞에, 진 쪽에서 먼저 놓아 본 사람으로 선다(220). 〔노트만 → 220〕
  - S4 엔딩 뒤: (방향) 그날의 칼이 연 가게의 카운터에서 사연을 받아 적는다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 줄을 청한 그가, 그 줄을 본 뒤 주인공을 놓아 준다 — `data/story/chapter_04.tres` 해낸 끝. 복선은 `data/commissions/story/scar_nino.tres` "끝을 보지 않고도 그가 꺾이는지 제 눈으로 볼 거예요"(바란 것은 벌이 아니라 증거). 〔판〕
- 나오는 판: `data/commissions/story/scar_nino.tres` · `data/story/chapter_04.tres` · `data/story/chapter_05.tres` · `data/story/news/nino_scribe.tres` · `data/story/news/nino_ledger.tres` · `data/story/news/nino_hears_name.tres` · 10장 열쇠 `data/commissions/story/draft_nino.tres` · `data/story/chapter_10.tres` · `data/story/news/nino_pen.tres` · `data/story/chapter_11.tres`(막간 줄) · 12장 열쇠 `data/commissions/story/posted_nino.tres` · `data/story/chapter_12.tres` / 이름만 `data/commissions/story/sheath_adele.tres` · `data/commissions/story/guild_matteo.tres` · `data/story/news/bastiano_after_declined.tres`

## matteo
- 이름: 마테오 — 「길드장의 아들 마테오」 · 이야기 의뢰인(몰이 · 군모 · 4장 곁)
- 겉의 바람: 아버지의 체면. 몰이꾼의 자리, 회관의 법, 조례를 고칠 아버지의 안이 웃음거리가 되지 않는 것. 〔판〕
- 속의 필요: 장부 넘기는 손이 아니라 제 이름으로 서는 것. 거절의 줄이 "제가 직접 광장에 서야 합니까?"에서 "그럼 제가 서야겠죠. 장부 넘기는 손으로요."로 바뀌는 데서만 비친다. `data/commissions/variants/boar_ledger.tres` '이번 리본은 제 손으로 풀겠다고 아버지께 말씀드렸어요' · 거절 '그럼 이번엔 제가 서 볼게요'. 〔판〕
- 장점이 곧 약점: 반듯함. 장부대로 값을 맞추고 "깊은 칼자국은 하나도 안 됩니다" · "군모 말고 다른 데를 베면"으로 선을 긋는 반듯함이 판을 깨끗이 끝내게 하고, 같은 반듯함이 "장부가 허락하지 않아요"로 늘 대리인을 사게 한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 몰이(12~14일차, × 멧돼지 리본) · 회관의 군모(22일차~, × 브루노) · 4장 곁 받아 주기(× 코르넬리아 — 니노가 이 가게를 일러 준다). 플래그는 없고 셋 다 거절해도 남는 데이터가 없다 — 거절의 줄만 그가 직접 서는 쪽으로 기운다. 〔판〕
  - S1 막간: 095c의 축일 몰이 판(`data/commissions/variants/boar_ledger.tres`, 76일차 — 멧돼지 S1과 같은 판, 문 없음 · 한 글)을 두고. 088c가 1막 끝 뒤 판 하나를 더한다 — 5장 끝 표시의 사본 셋(`data/commissions/variants/matteo_signature_kept.tres` · `data/commissions/variants/matteo_signature_failed.tres` · `data/commissions/variants/matteo_signature_declined.tres`): 해냄 손은 고쳐진 조례의 장부에 증인으로 적은 제 이름, 못 해냄 · 거절 손은 아버지가 다시 낼 안의 첫 서명 때문에 조례 편 원로들이 페루초를 대리로 세웠고, 그는 값을 길드 장부가 아니라 제 주머니에서 낸다(× 페루초 · 무장 해제). 거절 = 플래그 없음. 〔판〕 095의 이듬해 몰이 판은 (131 — 1막이 닫혀 버림).
  - S2 2막: (방향) 칙령이 결투를 막아도 축제의 몰이는 결투가 아니라며, 칼 없이 리본만 끊는 몰이를 길드의 놀이로 지킨다. 107(끝)이 130일차 `data/commissions/variants/boar_ribbon.tres`로 세웠다 — "리본 말고는 스치지도"로 선을 긋는다(멧돼지 S2와 같은 판). 130 끝 — 막간 연계 ㉩ 축제의 자리 `data/commissions/chains/fair_1.tres` ~ `data/commissions/chains/fair_3.tres`(233 · 239 · 246일차, 해냄 `fair_kept` — 축제 장부에 제 이름을 적고 대리인 칸은 비운다). 〔판〕
  - S3 3막: (방향) 인물을 잇는 판 ㄷ에서 길드 장부를 든 채 대리인을 사지 않는 판을 처음 제 이름으로 맡긴다 — 몰이 축제 × 멧돼지, ㉩ 끝 표시(`fair_kept` 있음 / 없음) 사본 둘(BACKLOG 130-8). 209(끝) — `data/commissions/variants/matteo_ribbon.tres` · `data/commissions/variants/matteo_ribbon_kept.tres`(321일차 — 의뢰인 · 문 `knot.fair`로 갈리는 사본 · 차례: 다리 스침 → 리본 모자 유효타). 〔판〕
  - S4 엔딩 뒤: (방향) 길드장이 된 해, 대리인을 사지 않는 길드장으로 몰이를 리본만 끊는 축제로 만든다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 회관의 법을 지키려던 그가, 연회 자리의 브루노 군모만은 쓴 채 두자고 아버지에게 청한다 — 법을 고치는 아버지의 아들이 처음 예외를 청한다. 복선은 `data/commissions/variants/guild_hat.tres`의 "아저씨가 주워 들고 자리에 앉았어요"와 거절의 줄 "아버지께 다른 길을 여쭤 볼게요". 드러남은 `data/commissions/variants/matteo_signature_kept.tres`의 둘째 문단(사본 셋 모두). 〔판〕
- 나오는 판: `data/commissions/variants/boar_drive.tres` · `data/commissions/variants/guild_hat.tres` · `data/commissions/story/guild_matteo.tres` · `data/commissions/variants/matteo_signature_kept.tres` · `data/commissions/variants/matteo_signature_failed.tres` · `data/commissions/variants/matteo_signature_declined.tres` · `data/commissions/variants/boar_ledger.tres` · `data/commissions/variants/boar_ribbon.tres` · `data/commissions/variants/matteo_yard.tres` · `data/commissions/chains/fair_1.tres` · `data/commissions/chains/fair_2.tres` · `data/commissions/chains/fair_3.tres`(130) · `data/commissions/variants/matteo_ribbon.tres` · `data/commissions/variants/matteo_ribbon_kept.tres`(321일차 — 의뢰인)

## leandro
- 이름: 레안드로 — 「젊은 백작 레안드로」 · 궂은일 의뢰인 → 3장 곁 의뢰인
- 겉의 바람: 이름에 걸린 모욕을 칼로 갚는 것 — 창으로 드는 빵 냄새, 거리에 돌려진 제 이름, 송곳이 박힌 문장의 마차. "돈은 얼마든 주지." 〔판〕
- 속의 필요: 거리에서 셈이 끝난 이름으로 서는 것. "내 이름이 온 거리에 오르내릴 테니" 첫 피로 칼을 줄이고, 빵 한 덩이를 "셈이 끝났다는 뜻"으로 받는 줄에서 드러난다. 〔판〕
- 장점이 곧 약점: 넉넉함. "얼마든 주지"의 돈이 다리와 손을 사는 궂은일을 부르고, 같은 넉넉함이 "빚은 넉넉히 갚는 법이지"로 제가 다 맞아 주는 판의 값을 낸다. 그의 옳음 — 마차의 송곳과 거리에 돌린 장부는 실제 모욕이었다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 법정 판의 원고(이름만) → 궂은일 둘(굴리엘모의 다리 · 세라피나의 손 — 해내면 `story.oath_bent`, 3장 첫 문단 "백작 댁 일") → 첫 피면 족한 세관 판 → 3장 곁에서 굴리엘모의 결투를 다 받아 주는 판. 궂은일을 돌려보내면 "칼은 또 있네"로 끝나고 남는 플래그가 없다. 〔판〕
  - S1 막간: `data/commissions/chains/appeal_2.tres` — 집사가 세운 학생 검객에 맞서 양봉가 쪽 대리 값을 제가 치른다('내 이름으로 남의 겨울을 빼앗았다는 말은 듣지 않겠소'). 갈림은 `story.oath_bent`로 가른 소식 둘(`data/story/news/appeal_count_bent.tres` · `data/story/news/appeal_count_plain.tres`). 〔판〕
  - S2 2막: (방향) 끝을 보는 판을 되살리려는 자노비를 같은 젊은 귀족으로 알아보고, 다리를 사려던 제 옛 판을 들어 제 입으로 말린다. 110(끝)이 8장 곁 `data/commissions/story/league_leandro.tres`로 세웠다 — "남의 다리를 사려던 나라서 그 길을 알지"라며 자노비의 스승 람베르토에게 첫 피까지의 판을 청하고, 못 해내면 "자노비에게는 내 입으로 다시 말해 보겠네"(늘 해냄 138일차). 173일차 `data/commissions/variants/leandro_tally.tres` — 상대가 산 칼 앞에서 "예전의 나처럼". 〔판〕
  - S3 3막: (방향) 연계 ㉪(마지막 철의 도전장)에서 끝 판 도전장을 받고, 백작 가의 돈으로 대리를 사는 대신 제 이름으로 첫 피 판을 맡긴다 — 판의 값을 돈이 아니라 이름으로 단다. 208(끝) — `data/commissions/chains/cartello_3.tres`(270일차). 〔판〕
  - S4 엔딩 뒤: (방향) 저택 앞 새벽 빵 줄을 그대로 두고, 체칠리아의 언덕과 이은 정원을 연다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 다리를 사려던 제빵사가 결투를 청하자 피하지도 되갚지도 않고 다 받아 준 뒤 가볍게 끝내 달라 한다 — "그 값이면 차라리 내가 맞겠네"(`data/commissions/story/amends_leandro.tres`). 복선은 `data/commissions/variants/count_toll.tres` "관리를 크게 다치게 하면 내 이름이 온 거리에 오르내릴 테니"(돈이 덮지 못하는 소문을 배운 손). 〔판〕
- 나오는 판: `data/commissions/story/amends_leandro.tres` · `data/commissions/variants/noble_baker.tres` · `data/commissions/variants/noble_ledger.tres` · `data/commissions/variants/count_toll.tres` · `data/commissions/chains/appeal_2.tres` · 소식 `data/story/news/appeal_count_bent.tres` · `data/story/news/appeal_count_plain.tres` · 8장 곁 `data/commissions/story/league_leandro.tres` / 이름만 `data/commissions/variants/court_beehive.tres` · `data/commissions/variants/leandro_tally.tres` · `data/commissions/chains/cartello_3.tres`(208 — 도전장을 받은 사람)

## silvio
- 이름: 실비오 — 「향신료 상인 실비오」 · 이야기 의뢰인(2장 곁 포함)
- 겉의 바람: 손해를 셈해 받는 것 — 부두에 쏟아진 후추, 쥐어 간 사프란 한 줌, 장터 한복판의 시비. 〔판〕
- 속의 필요: 바다 건너 짐을 들여오는 장사꾼이 이 장터에서 쫓겨나지 않고 셈이 바른 사람으로 남는 것. "저까지 시장에서 쫓겨납니다" · "제가 잡혀간단 말입니다"에 비치고, `data/commissions/variants/silvio_scale.tres` '바다 건너 짐을 들이는 장사꾼이 칼까지 들면 이 장터에서 쫓겨납니다' · '제 저울이 바르다는 걸 장터가 보기만 하면 됩니다'. 〔판〕
- 장점이 곧 약점: 조심스러운 셈. "얼굴은 두시고요" · "깊게는 마십시오" · "완장만"으로 칼을 덜 쓰게 하는 셈이 판을 가볍게 하고, 같은 셈이 제 몸은 늘 판 밖에 두고 모든 다툼을 값으로만 돌린다("물감 값보다 비싸면 곤란합니다"). 〔판〕
- 바뀜의 궤적:
  - S0 1막: 세관 완장(8일차, × 코르넬리아) · 2장 곁 첫 피(× 베아트리체 — 옛 조례를 읊다 공청 소문에 첫 피로 물러선 맞수) · 사프란 손(31일차, × 굴리엘모) · 저울 판(40일차, × 아고스티노). 플래그는 없고, 거절하면 손해를 제 몫으로 지고("자물쇠 달린 상자") 남는 데이터가 없다. 〔판〕
  - S1 막간: 베아트리체가 사프란 물감에 바랬다던 모자 띠를 제 돈으로 다시 물들이고, 거저 받는 모양은 못 하겠다는 그녀의 칼만 장터가 보는 앞에서 떨궈 달라 청한다(`data/commissions/variants/silvio_band.tres`, 83일차 — 베아트리체 7단). 문 없음 · 한 글(095 2707) — market_silvio의 결과를 말하지 않고 그 사연의 다툼(띠가 바랬다며 읊은 조례)만 되받는다. 못 해냄에도 띠를 제 가판에 걸고, 돌려보내도 이름 없이 그 가게 문 앞에 둔다. 이 판의 거절 = 플래그 없음. 〔판〕
  - S2 2막: 칙령 소문에 장터의 다툼이 값과 법정으로만 가려 하자 — 셈을 믿던 그가 값으로 끝나지 않는 다툼을 처음 들고 온다(`data/commissions/chains/marketday_2.tres` — 150일차, 사연 "값으로 안 끝나는 다툼은 저도 처음입니다"). 130 끝 — `data/commissions/variants/silvio_weights.tres`(238일차 — 장터 저울 앞에서 받아만 주다 이기는 판). 〔판〕
  - S3 3막: (방향) 연계 ㉪에서 장터 저울 다툼 끝에 끝 판 도전장을 받자, 늘 판 밖에 있던 그가 처음 제 이름으로 의뢰서에 서명한다. 208(끝) — `data/commissions/chains/cartello_1.tres`(255일차). 〔판〕
  - S4 엔딩 뒤: (방향) 굴리엘모 · 베아트리체와 한 장터의 이웃으로, 빵의 사프란과 띠의 물감을 댄다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 바랜 띠를 제 값으로 다시 물들여 베아트리체에게 보낸다 — 셈하던 사람이 셈 밖의 값을 낸다. 복선은 `data/commissions/story/market_silvio.tres` "얼굴은 두시고요"(내일도 같은 장터에 설 상대)와 `data/commissions/variants/saffron_hand.tres` "반죽할 손이니 깊게는 마십시오". 판은 `data/commissions/variants/silvio_band.tres` 사연 '그 띠들을 제 돈으로 다시 물들였습니다. 셈에는 없는 값입니다', 복선의 되받음은 둘째 문단 '띠를 꿰맬 손이니 깊게는 마십시오' · 흥정 받음 '대신 깊게는 베지 마십시오'(saffron_hand '반죽할 손이니 깊게는 마십시오'). 〔판〕
- 나오는 판: `data/commissions/variants/spice_armband.tres` · `data/commissions/story/market_silvio.tres` · `data/commissions/variants/saffron_hand.tres` · `data/commissions/variants/silvio_scale.tres` · `data/commissions/variants/silvio_band.tres` · ㉣ `data/commissions/chains/marketday_2.tres` · `data/commissions/variants/silvio_pepper.tres` · `data/commissions/variants/silvio_weights.tres`(238일차 — 의뢰인) · `data/commissions/chains/cartello_1.tres`(208 — 도전장을 받은 사람)

## pippo
- 이름: 피포 — 「가면 공방 주인 피포」 · 연계 의뢰인(③ 사육제의 가면)
- 겉의 바람: 사육제의 놀이 결투가 놀이로 끝나는 것. 조합장으로서 한 판도 안 지는 가면 결투사를 한 번은 무너뜨려 아이들이 다시 가면을 사러 오게 한다. 〔판〕
- 속의 필요: 제 공방 뒷방에서 십 년 남의 가면에 색만 칠하던 도제를 그 자리에 둔 일을 바로잡는 것. 그는 처음부터 그 가면이 제 공방 것임을 안다. 〔판〕
- 장점이 곧 약점: 장인의 눈. 가면만 보고도 누구 솜씨인지 아는 눈이 가면 뒤의 얼굴은 한 번도 보지 않았다. `pippo_law` 해냄 한마디가 "가면이 떨어졌네. 앳된 얼굴이더군. 이번엔 얼굴부터 봤네"로 가면 뒤의 얼굴을 처음 본다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: `data/commissions/chains/carnival_1.tres` → `chain.carnival.1`, `data/commissions/chains/carnival_2.tres` → `chain.carnival.2`, `data/commissions/chains/carnival_3.tres` → `knot.carnival`(해냄이면 `carnival_kept`). 판은 사육제의 날(18 · 25 · 30)에 머리로 서고 마감은 없다. 어느 판이든 거절하면 그 자리에서 연계가 닫히고 사육제는 가면을 쓴 채 저문다. 〔판〕
  - S1 막간: `carnival_kept`면 공방 간판 아래 로산나의 자리를 다시 낸다는 소식, 없으면 공방 문에 도제를 구한다는 쪽지. 107(끝)이 판이 아니라 6장 뒤 소식 둘(`data/story/news/pippo_sign_kept.tres` · `data/story/news/pippo_sign.tres`, 결정 2873)로 세웠다 — 099 표의 "첫 문단 갈림"과 다른 꼴. 〔판〕
  - S2 2막: (방향) 칙령이 가면 결투를 놀이냐 결투냐 물을 때 사육제 판의 법(세 번 · 피 없음)을 제 의뢰의 조건으로 걸어 판을 맡긴다. 107(끝)이 116일차 `data/commissions/variants/pippo_law.tres`(페루초 · 머리 유효타만 — 가면이 떨어지면 놀이는 끝)로 세웠다 — 노트의 "세 번 · 피 없음"이 아니라 사육제 판의 "가면을 벗는 게 법"을 이었다. 〔판〕
  - S3 3막: (방향) 연계 ㉪에서 가면 쓴 끝 판 도전장을 받자, 사육제 판의 법(세 번 · 피 없음)으로 답장을 써 도전장 대서인에게 맡긴다. 208(끝) — `data/commissions/chains/cartello_2.tres`(263일차). 〔판〕
  - S4 엔딩 뒤: (방향) 공방 간판에 로산나의 이름을 나란히 건다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 맨얼굴로 절하는 옛 도제 앞에서 "내가 졌네" — `data/commissions/chains/carnival_3.tres` 해냄 한마디. 복선은 `data/commissions/chains/carnival_2.tres`의 "십 년을 내 뒷방에서"(그는 늘 그녀를 뒤에 두었다). 〔판〕
- 나오는 판: `data/commissions/chains/carnival_1.tres` · `data/commissions/chains/carnival_2.tres` · `data/commissions/chains/carnival_3.tres` · 소식 `data/story/news/carnival_face.tres` · `data/story/news/carnival_mask.tres` · `data/story/chapter_05.tres` · `data/commissions/variants/pippo_law.tres` · 소식 `data/story/news/pippo_sign_kept.tres` · `data/story/news/pippo_sign.tres` · `data/commissions/variants/pippo_smoke.tres`(129일차 — 의뢰인) · `data/commissions/variants/pippo_cap.tres`(215일차 — 의뢰인) · `data/commissions/chains/cartello_2.tres`(208 — 도전장을 받은 사람)

## ottavia
- 이름: 오타비아 — 「야경대장 오타비아」 · 연계 의뢰인(④ 퇴역병 브루노)
- 겉의 바람: 광장의 질서. 야경대는 시민에게 먼저 칼을 들 수 없으니 판은 대리인에게 맡기고 줄은 사람으로 지킨다. 〔판〕
- 속의 필요: 칼을 뽑지 않고도 서 있을 수 있는 사람을 곁에 두는 것. 그녀가 브루노에게서 보는 것은 칼 솜씨가 아니라 칼집에서 떨어진 손이다. 〔판〕
- 장점이 곧 약점: 규정에 대한 충실. 먼저 칼을 들지 않는 규정이 야경대를 믿게 하고, 같은 규정 때문에 광장의 일마다 남의 칼을 사야 한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: `data/commissions/chains/veteran_2.tres` → `chain.veteran.2`, `data/commissions/chains/veteran_4.tres` → `knot.veteran`(해냄이면 `veteran_kept`). 둘째 판을 거절하면 연계가 닫히고 브루노의 시험은 판에 서지 않는다. 70일차 `data/commissions/variants/watch_gown.tres`(문 `knot.veteran` — 먼저 칼을 들지 않는 규정대로 학생의 칼을 다 받아 내는 판) 〔판〕
  - S1 막간: 칙령의 소문에 야경대가 결투를 말리라는 명을 받고, 대리인 판을 시민의 일로 적어 둔다. 107(끝)이 133일차 `data/commissions/variants/watch_ring.tres`(문 `knot.veteran` — 첫 피 + 멀리로 물러섬 금지)에서 줄 쪽으로 물러서면 야경대가 판을 막은 걸로 적힌다는 규정으로 세웠다. 〔판〕
  - S2 2막: (방향) 규정과 칙령 사이에서 브루노의 줄을 판을 막는 줄이 아니라 판을 지키는 줄로 적는다. 107(끝)이 같은 `data/commissions/variants/watch_ring.tres`에서 브루노가 선 줄을 판을 지키는 줄로 적는다. 〔판〕
  - S3 3막: (방향) 인물을 잇는 판 ㄷ에서 야경대 문간의 다툼 하나를 이 가게의 판으로 맡기고 그 판 둘레를 야경대로 두른다 — `knot.veteran` 문 없이 서고 첫 문단이 까닭을 모든 손에게 준다(BACKLOG 107-3). 209(끝) — `data/commissions/variants/ottavia_curfew.tres`(322일차 — 의뢰인 · 페루초 × 몸통 유효타만 · 덧조건 밀착에서 끝내기). 〔판〕
  - S4 엔딩 뒤: (방향) 야경대 규정에 대리인 판의 둘레를 지킨다는 줄을 한 줄 더 쓴다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 규정의 사람이 "문서가 어찌 되든" 브루노를 광장 조에 세운다 — `data/commissions/chains/veteran_4.tres` 사연. 복선은 `data/commissions/chains/veteran_2.tres` "칼집에 손이 가면 시험은 끝이에요"(그녀가 본 것은 문서가 아니라 손이었다). 〔판〕
- 나오는 판: `data/commissions/chains/veteran_2.tres` · `data/commissions/chains/veteran_4.tres` · 소식 `data/story/news/veteran_sergeant.tres` · `data/story/news/veteran_line.tres` · `data/commissions/variants/watch_gown.tres` · `data/commissions/variants/watch_ring.tres` · `data/commissions/variants/ottavia_bread.tres` · `data/commissions/variants/ottavia_seal.tres`(218일차 — 의뢰인) · `data/commissions/variants/ottavia_curfew.tres`(322일차 — 의뢰인)

## ferruccio
- 이름: 페루초 — 상대 「페루초」(opponent_12) · 대학의 학생 검객(연계 ⑧ · ⑦ · ⑫의 상대, ⑧의 한 판은 의뢰인)
- 겉의 바람: 교본대로 이기는 것. 학칙과 검술 교본에 적힌 대로 하면 늘 옳다는 것을 장터 앞에서 보이려 하고, 외상도 학칙대로 학위 받는 날에 갚겠다고 한다(`data/commissions/variants/draper_gown.tres`). 〔판〕
- 속의 필요: 책 밖에서도 설 자리가 있다는 것. 방앗간 집 장학생이라 교본은 그가 가진 유일한 자격이고, 한 번 틀리면 대학에서 밀려난다고 믿는다. ⑧에서 학생들의 칼로 나서는 까닭이 그것이다. `data/commissions/chains/town_gown_2.tres`에서 학장의 경고 뒤 학칙의 대리 조항으로 제 장학금에서 대리를 산다 — '책 말고는 가진 게 없습니다'. 〔판〕
- 장점이 곧 약점: 정확함. 박자가 한 번도 어긋나지 않는 칼이 그를 대학의 대표로 세우고, 같은 박자가 그를 읽히게 한다 — 마지막에 친 줄을 늘 닫으니 다른 줄은 늘 열려 있다. 판 밖에서도 학칙을 지키는 손이 남의 셈을 미룬다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 되풀이 판 `data/commissions/variants/draper_gown.tres`(에밀리오의 가운 값 — 지금은 연습 화면에만). ⑧에서 학생 쪽 칼(`chain.town_gown.1` — 38일차 첫 얼굴 · `chain.town_gown.3`)과 의뢰인(`chain.town_gown.2`), ⑦에서 백작 댁 집사가 세운 법학부 대리(`chain.appeal.2`). 꼬리 판 draper_gown의 문은 `knot.town_gown`(⑧을 끝까지 맡은 손만 — 어느 판이든 돌려보내면 서지 않는다), 꼬리 자리는 79일차부터의 막간 꼬리 tail_b1 · b6(096c — 그 손의 되풀이 상대가 된다). ⑫ 첫 판 `data/commissions/chains/physician_1.tres`(64일차 — 의사 조합 원로가 제 돈으로 산 대리, 조항을 쥔 칼). 〔판〕
  - S1 막간: 55일차에 늦은 단 하나(6단 교본에 없는 박 — 한 줄을 차례로 세 번 치되 셋째 앞에서 한 박을 더 쉰다. 마지막 줄은 그대로 가린다. 이름과 세는 말 '하나, 둘 — 셋'이 예비 시작에 보인다). 까닭의 첫 귀띔은 54일차 매듭 `data/commissions/chains/town_gown_4.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 '교본에 없는 한 박을 넣겠답니다' — 시험관 아고스티노의 엇박을 본 판), 64일차 `data/commissions/chains/physician_1.tres` 첫 문단이 잇는다. 단은 결과로 갈리지 않는다(091 2171 — 해냄 표시 `town_gown_kept`는 놀라움의 자리로 남긴다). 되풀이 판 `data/commissions/variants/draper_gown.tres` 첫 문단의 귀띔은 규칙 갈래 R08f 뒤다(096e2 2622). 70일차 야경대 판 `data/commissions/variants/watch_gown.tres`의 상대(받아 주기 × 6단). 〔판〕
  - S2 2막: (방향) 칙령 앞에서 법을 배우는 학생으로 판관의 법정 편에 섰다가, 판이 다툼을 피 없이 닫는 것을 제 눈으로 본 증인이 된다 — 7장 증인 줄(`data/story/chapter_07.tres`, 표시 `knot.town_gown`): "법학부 학생 페루초는 법정 편 자리에서 합을 끝까지 세었다"(105 끝). 나머지 "피 없이 닫는 판"의 증인은 3막 S3로. 186일차에 2막 늦은 단(7단 앞당긴 셈 — 넘김과 같은 칸에서 송곳을 마지막에 친 줄이 아니라 처음 연 줄에 세운다). 까닭은 185일차 `data/commissions/chains/widow_1.tres`의 정산 한마디 셋('셈도 칼도 먼저 연 것부터 닫겠다' — 끝을 본 판에서 남편을 잃은 과부의 판), 213일차 `data/commissions/variants/taddeo_tent.tres`의 첫 문단이 싣는다. 〔판〕
  - S3 3막: (방향) 3막 늦은 단의 첫 판(단을 두지 않으면 217이 고른 3막 판의 첫 문단)에서 교본이 아니라 제 손으로 적은 판의 절차로 선다. 〔노트만 → 217〕
  - S4 엔딩 뒤: (방향) 대학에서 판의 교본을 새로 쓰고, 그 첫 장에 우리 가게를 적는다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 학위 날을 기다리지 않고 에밀리오의 남은 가운 값을 제 발로 치른다 — 학칙보다 셈을 먼저 지키는 단 한 번. 복선은 `data/commissions/variants/draper_gown.tres` 해냄 한마디 "나머지는 학위 날이라나"(그는 떼먹는 사람이 아니라 적힌 날을 지키는 사람이다)와 버릇 "교본 첫 장"(틀리면 처음부터 다시 한다). 판은 `data/commissions/variants/draper_gown_s1_paid.tres`(꼬리에서 `draper_gown` 바로 뒤 — 문은 knot.town_gown과 과부의 판 첫째의 표시, 그 판을 맡은 손만, 실제 첫 자리 187일차): 첫 문단 "학위 날을 기다리지 않고 남은 가운 값을 제 발로 치르고 갔소" · "결투장은 적힌 날대로 치르겠다오", 해냄 한마디 "학위 날 전에 다 받았으니 이 장부는 닫겠소" — 결과와 상관없이 값은 이미 치렀다(120d2 3158). 학생의 다짐은 185일차 `data/commissions/chains/widow_1.tres` 정산 한마디 '셈도 칼도 먼저 연 것부터 닫겠다'가 먼저 비춘다. 〔판〕
- 칼과 사연: 교본대로(올리브빛). 한 줄에서 높이를 차례로 치고 마지막에 친 줄을 닫는다. 고유 길과 버릇은 모든 단에서 박자가 한 박이고 예비가 두 박이다. 5단의 넘김은 세 층 뒤 이웃 줄로 한 장을 넘긴다. 버릇 "칼 든 손을 두 번 스치면 교본 첫 장으로 돌아가 허리께를 왼쪽 오른쪽으로 벤다"는 흐트러지면 처음부터 다시 하는 학생의 손이다. 1단은 첫 판 `town_gown_1`(38일차)부터이고, 단 다섯은 2단부터 41 · 44 · 47 · 50일차이고 55일차에 늦은 단 하나(교본에 없는 박 — 셋째 앞에서 한 박을 쉰다), 186일차에 둘째(앞당긴 셈 — 송곳을 처음 연 줄에 세워 마지막에 친 줄을 비운다. 셈을 적힌 날까지 미루지 않게 된 학생의 칼이다). 〔판〕
- 나오는 판: 되풀이 판 `data/commissions/variants/draper_gown.tres`(79일차부터 막간 꼬리 tail_b1 · b6, 문 knot.town_gown — 096c) · ⑧ `data/commissions/chains/town_gown_1.tres` · `data/commissions/chains/town_gown_2.tres`(의뢰인) · `data/commissions/chains/town_gown_3.tres` · ⑦ `data/commissions/chains/appeal_2.tres` · ⑫ `data/commissions/chains/physician_1.tres` · `data/story/chapter_05.tres` · ㉢ `data/commissions/chains/leaflet_2.tres` · 1막 끝 뒤 `data/commissions/variants/matteo_signature_kept.tres` · `data/commissions/variants/matteo_signature_failed.tres` · `data/commissions/variants/matteo_signature_declined.tres` · 70일차 `data/commissions/variants/watch_gown.tres`(오타비아 의뢰, 문 knot.veteran) · 7장 증인 줄 `data/story/chapter_07.tres` · ㉠ `data/commissions/chains/letter_3.tres` · `data/commissions/variants/gambler_hand.tres` · `data/commissions/variants/pippo_law.tres` · `data/commissions/variants/orsola_moot.tres` · ㉧ `data/commissions/chains/widow_1.tres`(185일차 — 상대) · `data/commissions/variants/taddeo_tent.tres`(213일차 — 상대) · `data/commissions/variants/draper_gown_s1_paid.tres`(187일차부터 — 상대, 놀라움) · `data/commissions/chains/cartello_3.tres`(208 — 상대)

## sandro
- 이름: 산드로 — 「도제 우두머리 산드로」 · 연계 의뢰인(⑧ 학생 대 장인)
- 겉의 바람: 도제들이 대학 앞 길에서 비키지 않는 것 — 수레가 지나가게 한다. 〔판〕
- 속의 필요: 제가 못 간 길을 간 사람이 그 길에서 밀려나지 않는 것. 같은 방앗간 마을에서 장학 시험을 같이 보고 떨어져 길드에 들었다(`data/commissions/chains/town_gown_4.tres`). 〔판〕
- 장점이 곧 약점: 앞장서는 의리. "우리 애들" 몫을 제가 지는 고집이 도제를 묶고, 같은 고집이 다툼을 판마다 키운다(칼을 못 차 대리를 산다). 〔판〕
- 바뀜의 궤적:
  - S0 1막: `data/commissions/chains/town_gown_1.tres` → `chain.town_gown.1`, `data/commissions/chains/town_gown_3.tres` → `chain.town_gown.3`, `data/commissions/chains/town_gown_4.tres` → `knot.town_gown`(해냄이면 `town_gown_kept`). 어느 판이든 돌려보내면 연계가 닫혀 도제들은 길을 돌아간다. 〔판〕
  - S1 막간: 도제와 학생이 다툼을 적는 장부(길드의 장부가 아니다 — 2362에 맞춤)의 첫 서명인이 된다 — `data/commissions/chains/leaflet_2.tres` 사연 "첫 서명이 제 이름입니다". 〔판〕
  - S2 2막: 칙령 앞에서 도제들의 판값을 길드가 아니라 제 이름으로 낸다 — 같은 판 사연 "판값은 길드 말고 제 이름으로 냅니다". 〔판〕
  - S3 3막: (방향) 16장 증인 줄 — 광장의 도제와 학생을 한 줄에 세워 구경꾼 줄이 판으로 번지지 않게 한다(끝마다 한 줄). 〔노트만 → 218〕
  - S4 엔딩 뒤: (방향) 방앗간 마을의 길을 도제와 학생이 함께 닦는 의뢰인으로 온다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 학생의 장학 자리를 제 돈으로, 녀석 몰래 지킨다 — `data/commissions/chains/town_gown_4.tres` 사연. 복선은 `data/commissions/chains/town_gown_1.tres` "어릴 적부터 책에 적힌 대로만"과 `data/commissions/chains/town_gown_3.tres` "방앗간 마을에 못 돌아갑니다". 〔판〕
- 나오는 판: `data/commissions/chains/town_gown_1.tres` · `data/commissions/chains/town_gown_3.tres` · `data/commissions/chains/town_gown_4.tres` · 소식 `data/story/news/town_gown_table.tres` · `data/story/chapter_05.tres` · ㉢ `data/commissions/chains/leaflet_2.tres` · `data/commissions/variants/sandro_gauntlet.tres`

## marzia
- 이름: 마르치아 — 상대 「마르치아」(opponent_13) · 견직 길드의 시험관(연계 ⑨ 셋 · ⑩ 첫 판의 상대)
- 겉의 바람: 시험은 적힌 잣대대로 치르는 것. 도제의 걸작이든 대금업자가 잡아 둔 비단이든 같은 규칙으로 재고, 규칙 밖의 사정은 듣지 않는다(`data/commissions/variants/usurer_exam.tres`). 〔판〕
- 속의 필요: 제가 치른 시험이 옳았다는 것. 그녀는 여자라는 까닭으로 장인 시험을 두 해 미뤄 받았고, 잣대를 한 치도 굽히지 않아야 그때 받은 자격도 굽지 않는다고 믿는다. `data/commissions/chains/masterpiece_2.tres`에서 루치아가 들은 말로 선다("시험관도 과부의 도제였대요 … 그래서 더 굽히지 않는대요"). 〔판〕
- 장점이 곧 약점: 공정함. 누구에게나 같은 물음을 내는 손이 도제들의 믿음을 사고, 같은 손이 낡은 규칙까지 그대로 지켜 사정을 보지 않는다. 칼에서도 물음은 늘 가운데 줄에서 오고 틀이 서면 답을 받는다 — 공정해서 읽힌다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 되풀이 판 `data/commissions/variants/usurer_exam.tres`(비토리오의 저당 잡힌 비단 — 79일차부터 막간 꼬리 tail_b3 · b7, 문은 `knot.masterpiece` — 096c). ⑨에서 루치아의 시험관(`chain.masterpiece.1` — 46일차 첫 얼굴 · `chain.masterpiece.2` · `knot.masterpiece`), ⑩ 첫 판(`chain.wedding.1`)에서 길드 밖 혼수 비단에 표를 찍지 않는 시험관. ⑨의 어느 판이든 돌려보낸 손에게는 `knot.masterpiece`가 서지 않아 비토리오의 시험 판도 서지 않는다(096c가 문 자리를 넣음). 〔판〕
  - S1 막간: ⑨의 결과를 겪은 뒤 물음 하나를 바꾼다 — 늦은 단 하나(2171의 꼴). 59일차에 늦은 단 하나(6단 열어 둔 물음 — 허리로 묻는 맞받을 길 가운데 둘이, 답하지 않고 채점까지 받은 응시자에게도 짧은 틈을 남긴다. 과녁 틀은 그대로라 답하는 손은 지금과 같다). 까닭의 첫 귀띔은 58일차 매듭 `data/commissions/chains/masterpiece_3.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 "대답 못 해도 틈을 남기는 물음을 섞겠대요" — 제 잣대가 틀렸을지 모른다고 처음 인정한 판), 비토리오의 `data/commissions/variants/usurer_exam.tres`(문 `knot.masterpiece` — 79일차부터의 꼬리) 첫 문단이 잇는다. 매듭을 거절했거나 못 만난 손에게는 그 판이 서지 않는다(096e 2610). 〔판〕
  - S2 2막: 칙령이 시험장 밖의 다툼까지 법정으로 보내려 할 때, 물음이 정해진 시험의 상대로 선다 — 201일차 ㉦ `data/commissions/chains/lastsheath_2.tres`에서 견직 길드가 보낸 시험관으로 칼집 장인 도메니코의 끈 비단에 길드 표를 줄지를 물음 여덟으로 가린다(받아 주기 여덟). 해냄 한마디 "물음이 정해진 판이라 따질 것도 없더군"이 정해진 판이 다툼을 닫는 것을 보이고, 못 해냄 한마디도 "시험관은 잣대대로 했다 하더이다"로 같은 쪽을 말한다. 202일차에 2막 늦은 단(7단 다 읽는 물음 — 허리 물음을 더 오래 들고 틀이 늦게 실선이 된다. 이르게 답하면 막힐 뿐이다). 까닭은 같은 판의 정산 한마디 셋('물음은 끝까지 읽고서 답을 받겠다'), 225일차 `data/commissions/variants/anselmo_measure.tres`의 첫 문단이 싣는다. 〔판〕
  - S3 3막: (방향) 인물을 잇는 판 ㄹ에서 루치아가 맡긴 첫 시험의 상대로 서서, 이긴 쪽이 아니라 약속을 지킨 쪽을 채점표에 적는다. 〔노트만 → 216〕
  - S4 엔딩 뒤: (방향) 시험관의 잣대를 루치아에게 넘기고 제 베틀로 돌아간다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 제가 낙제를 준 걸작을 제 이름으로 길드에 다시 재 달라고 청한다 — 제 채점이 틀렸을 수 있다고 처음 인정하는 단 한 번. 복선은 `data/commissions/variants/usurer_exam.tres` 해냄 한마디 "비단 한 필은 재 보겠다더군"(그녀는 규칙보다 잣대를 믿는다)과 버릇 "되묻기"(맞힌 답도 한 번 더 의심한다). `data/commissions/chains/masterpiece_3.tres` 사연(해냄 · 못 해냄 모두 "청은 거두지 않았다"). 〔판〕
- 칼과 사연: 문답(오디빛). 물음은 늘 가운데 줄에서 오고, 허리로 묻고 과녁 틀이 서면 찔러 답하고 위 · 아래로 묻거나 틀 없이 되물으면(4단부터) 막고 채점까지 받은 뒤 친다. 답하지 않은 물음에는 틈이 없다. 버릇 "허리를 두 번 스치면 되묻는다"는 맞힌 응시자를 한 번 더 시험하는 손이다. 1단은 첫 판 `data/commissions/chains/masterpiece_1.tres`(46일차)부터이고, 단 다섯은 2단부터 49 · 52 · 55 · 58일차이고 59일차에 늦은 단 하나이고 202일차에 둘째(다 읽는 물음 — 정해진 물음 여덟을 치른 뒤 물음을 끝까지 다 읽고서야 답을 받는다). 〔판〕
- 나오는 판: 상대 파일 `data/opponents/opponent_13.tres`(연습 화면 — 1단부터) · 되풀이 판 `data/commissions/variants/usurer_exam.tres`(79일차부터 막간 꼬리 tail_b3 · b7, 문 knot.masterpiece — 096c) · `data/commissions/chains/masterpiece_1.tres` · `data/commissions/chains/masterpiece_2.tres` · `data/commissions/chains/masterpiece_3.tres` · `data/commissions/chains/wedding_1.tres` · `data/commissions/variants/washer_bank.tres`(85일차, 문 knot.dyers — 095b) · ㉡ `data/commissions/chains/inn_2.tres`(100일차) · `data/commissions/variants/hatter_stairs.tres` · ㉢ `data/commissions/chains/leaflet_1.tres` · `data/commissions/variants/gambler_tent.tres` · `data/commissions/variants/giovanna_silk.tres` · ㉦ `data/commissions/chains/lastsheath_2.tres`(201일차 — 상대, 길드의 시험관) · `data/commissions/variants/anselmo_measure.tres`(225일차 — 상대) · `data/commissions/variants/usurer_exam_s3.tres` · `data/commissions/chains/cartello_1.tres`(208 — 상대)

## lucia
- 이름: 루치아 — 「견직 길드 도제 루치아」 · 연계 의뢰인(⑨ 장인 시험)
- 겉의 바람: 장인 시험 명부에 제 이름 한 줄 — 과부 마님의 도제도 시험을 본다는 것(`data/commissions/chains/masterpiece_1.tres`). 〔판〕
- 속의 필요: 마님의 베틀에서 배운 손이 제대로 배운 손이었다는 것. 조항은 마님을 스승 없는 사람으로 친다. "제 스승이 베틀집 과부 마님인데"로만 비친다. 〔비침〕
- 장점이 곧 약점: 끈기. 옛 장부를 뒤져 다른 조항을 찾아내는 끈기가 길을 열고(`data/commissions/chains/masterpiece_2.tres`), 같은 끈기가 낙제 뒤에도 시험관 앞에 한 판을 더 세운다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: `chain.masterpiece.1`(`data/commissions/chains/masterpiece_1.tres` 46일차) · `chain.masterpiece.2`(`data/commissions/chains/masterpiece_2.tres` 51일차) · `knot.masterpiece`(`data/commissions/chains/masterpiece_3.tres` 58일차). 어느 판이든 돌려보내면 연계가 닫혀 걸작은 마님 베틀에 걸린 채다. 〔판〕
  - S1 막간: (방향) 다시 잰 날 뒤 — 장인이 되든 한 해를 더 짜든 마님의 베틀을 제 이름으로 잇는다(117 — `data/commissions/variants/lucia_remeasure.tres`의 해냄 · 부분 · 못 해냄 한마디가 가름, 3060). 〔판〕
  - S2 2막: 칙령이 길드 조항까지 다시 적을 때 과부의 도제 조항을 고치는 청에 제 이름을 건다 — 206일차 ㉧ `data/commissions/chains/widow_3.tres`의 의뢰인으로 서서 "청을 제 이름으로 올렸어요. 제 스승도 베틀집 과부 마님이었거든요"라 말하고 리차르다 도제의 이름도 함께 올린다. 못 해냄 한마디가 "그래도 이름은 안 지울 거예요"로 건 이름을 지킨다. 다시 잰 날(`data/commissions/variants/lucia_remeasure.tres`)의 끝은 말하지 않는다. 〔판〕
  - S3 3막: (방향) 인물을 잇는 판 ㄹ에서 과부의 도제 조항을 고친 뒤 첫 시험을 이 가게에 맡기고, 그 물음과 채점을 제 손으로 적는다 — 상대 겸 채점관은 마르치아. 〔노트만 → 216〕
  - S4 엔딩 뒤: (방향) 마르치아의 잣대를 물려받는다(마르치아 S4와 짝). 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 다시 재는 날, 제 걸작의 흠을 먼저 짚는다 — 이긴 시험보다 맞는 잣대를 바란다(마르치아의 놀라움과 짝) — 199일차 `data/commissions/variants/lucia_remeasure.tres`(문 `knot.masterpiece`). 〔판〕
- 나오는 판: `data/commissions/chains/masterpiece_1.tres` · `data/commissions/chains/masterpiece_2.tres` · `data/commissions/chains/masterpiece_3.tres` · 소식 `data/story/news/masterpiece_clause.tres` · `data/commissions/variants/lucia_remeasure.tres` · ㉧ `data/commissions/chains/widow_3.tres`(206일차 — 의뢰인)

## giovanna
- 이름: 조반나 — 「신부 어머니 조반나」 · 연계 의뢰인(⑩ 혼사의 명예)
- 겉의 바람: 딸의 혼례를 흠 없이 — 혼수에 피 묻은 이야기도, 문간의 칼도 없이(`data/commissions/chains/wedding_1.tres` · `data/commissions/chains/wedding_2.tres`). 〔판〕
- 속의 필요: 집 베틀로 짠 비단의 집이 길드 표 없이도 사돈과 마주 서는 것 — 큰아버지의 "가난한 집 딸"에 맞선다. `data/commissions/variants/giovanna_silk.tres`(170일차)가 길드 표 없는 비단을 걷으라는 말로 그 속을 판에 세운다. 〔판〕
- 장점이 곧 약점: 옛말. 옛 풍습과 법도를 아는 것이 혼삿길을 지키고(첫 피면 끝난다는 법도 · 문 앞 겨루기), 같은 옛말이 혼삿길에 칼을 세 번 부른다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: `chain.wedding.1`(`data/commissions/chains/wedding_1.tres` 55일차) · `chain.wedding.2`(`data/commissions/chains/wedding_2.tres` 61일차) · `knot.wedding`(`data/commissions/chains/wedding_3.tres` 66일차). 어느 판이든 돌려보내면 연계가 닫힌다(혼례는 글 밖에서 치러진다). 〔판〕
  - S1 막간: (방향) 사돈이 된 굴리엘모네 새벽 빵 줄에 딸의 비단을 내건다. 106이 `data/commissions/chains/inn_2.tres`의 해냄 한마디에 세웠다. 〔판〕
  - S2 2막: (방향) 칙령이 혼사의 시비까지 법정으로 보내려 할 때, 첫 피에서 끝난 혼사를 증언한다. 106이 `data/commissions/chains/inn_2.tres`(100일차)의 사연에서 판관 앞의 증언을 말로만 세웠다. 〔판〕
  - S3 3막: (방향) 연계 ㉭(칙령의 종)에서 딸의 혼례를 낭독의 종 전에 끝나는 판으로 맞춰 청한다 — 끝을 보지 않은 혼사의 본보기를 종소리로 닫는다. 〔노트만 → 213〕
  - S4 엔딩 뒤: (방향) 딸의 집 베틀에서 짠 비단이 길드 표 없이 장터 좌판에 걸린다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 칼을 산 신랑 큰아버지를 첫 피 뒤 혼례 빵 자리에 먼저 부르겠다 한다 — `data/commissions/chains/wedding_2.tres` 사연. 복선 `data/commissions/chains/wedding_1.tres` "옛말에 혼삿길엔 칼집을 닫아 두랬지요". 〔판〕
- 나오는 판: `data/commissions/chains/wedding_1.tres` · `data/commissions/chains/wedding_2.tres` · `data/commissions/chains/wedding_3.tres` · 소식 `data/story/news/wedding_talk.tres` · ㉡ `data/commissions/chains/inn_2.tres`(의뢰 사연 · 해냄 한마디) · `data/commissions/variants/giovanna_chest.tres`(107일차 — 의뢰인) · `data/commissions/variants/giovanna_silk.tres` · `data/commissions/variants/giovanna_inlaw.tres`(219일차 — 의뢰인)

## ugo
- 이름: 우고 — 상대 「우고」(opponent_14) · 순례길의 옛 용병(연계 ⑪ 첫 판 · 끝 판 · ⑫ 둘째 판의 상대)
- 겉의 바람: 값을 받고 길을 지키는 것. 정한 값이면 누구의 짐이든 성문까지 데려다주고, 값 밖의 싸움에는 칼을 빼지 않는다 — 노름판에 이름이 걸려도 판돈은 남의 일이다(`data/commissions/variants/bet_hand.tres`). 〔판〕
- 속의 필요: 제 칼이 한 번은 값 없이 쓰였다는 것. 젊어서 품삯이 끊긴 밤에 용병대와 함께 순례 행렬을 두고 물러섰고, 그 밤에 칼 팔에 화살을 맞았다. 그 뒤 길을 떠나지 못한다. `data/commissions/chains/relic_4.tres`에서 구호소 사람들의 말로 선다 — 그 고개, 품삯이 끊긴 밤, 칼 팔의 화살. `data/commissions/chains/physician_2.tres`의 '오래된 화살 자국'이 앞서 비춘다. 〔판〕
- 장점이 곧 약점: 물러설 때를 아는 것. 질 싸움에서 빠지는 손이 그를 늙도록 살렸고, 같은 손이 지켜야 할 자리에서도 먼저 물러서게 한다. 칼에서도 붙으면 밀어내고 치고 나면 물러선다 — 제 간격을 지켜서 읽힌다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 되풀이 판 `data/commissions/variants/bet_hand.tres`(가스파로의 여관 골목 내기 — 79일차부터 막간 꼬리 tail_b2 · b5, 문은 `knot.relic` — 096c). ⑪ 첫 판(`chain.relic.1` — 62일차 첫 얼굴, 여관 주인들의 값으로 선 길목) · 끝 판(`knot.relic` — 78일차, 옛 용병의 법), ⑫ 둘째 판(`chain.physician.2` — 69일차, 같은 여관 주인들의 값). ⑪의 어느 판이든 돌려보낸 손에게는 `knot.relic`이 서지 않아 가스파로의 골목 판도 서지 않는다(096c가 문 자리를 넣음). 〔판〕
  - S1 막간: ⑪의 결과를 겪은 뒤 한 번 물러서지 않는다 — 늦은 단 하나(2171의 꼴). 79일차에 늦은 단 하나(6단 버텨 서기 — 세 걸음 빠지기 둘에 꺾쇠 없는 짝이 더해져, 치고도 그 자리에 선다. 따라붙은 손은 밀착에서 그의 밀치기를 부른다). 까닭의 첫 귀띔은 78일차 매듭 `data/commissions/chains/relic_4.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 "치고도 물러서지 않는 칼을 섞겠답니다"), 가스파로의 `data/commissions/variants/bet_hand.tres`(문 `knot.relic` — 79일차부터의 꼬리) 첫 문단이 잇는다. 빠지는 길을 바꾸지 않고 짝을 더한 것은 T113의 읽을 양 때문이다(096e 2609). 〔판〕
  - S2 2막: (방향) 칙령이 사사로운 호위를 막자 칼을 맡기고 순례 행렬을 법정 서기 앞까지 맨손으로 데려간다. 7장 곁의 상단 호위(`data/commissions/story/purse_tomaso.tres` 대련 × 우고 · 소식 `data/story/news/gate_escort.tres` — 105 끝)를 `data/commissions/chains/ferry_3.tres`(177일차)가 이어받는다 — 사연의 "우고 씨는 행렬이 성을 지나는 동안 칼을 항구 의뢰소에 맡기고 맨손으로 앞장섭니다". 〔판〕
  - S3 3막: (방향) 항구 의뢰소 벽에 맡겼던 칼을 찾아 가, 3막 늦은 단의 첫 판(단을 두지 않으면 217이 고른 3막 판의 첫 문단)에서 물러설 자리가 있어도 끝까지 길목에 선다 — 값 없이. 〔노트만 → 217〕
  - S4 엔딩 뒤: (방향) 순례길 첫 여관의 문지기로 칼을 벽에 걸어 둔다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 값을 받지 않고 순례자의 성유물을 제 등에 지고 간다 — 품삯으로만 칼을 쓰던 사람이 처음 공짜로 짐을 지는 단 한 번. 복선은 `data/commissions/variants/bet_hand.tres` 해냄 한마디 "셈도 안 하고 성문 쪽 순례자들한테 가더군"과 버릇 "발목 베기"(옛 상처를 건드리면 처음으로 버틴다). ⑪ 끝 판 `data/commissions/chains/relic_4.tres`의 해냄 · 못 해냄 한마디(칼이 떨어지든 아니든 함을 제 등에 지고 값을 받지 않는다). 〔판〕
- 칼과 사연: 길목 지키기(밤길빛). 같은 예비 동작에서 숙여 밀치는 길과 치고 물러나는 길(꺾쇠)이 갈리고, 밀착에 선 손은 밀치기에 한 칸 빠져야, 교전에 선 손은 빠지기에 따라붙어야 틈을 얻는다. 1~3단은 가운데 줄이 밀치기 · 옆 줄이 빠지기이고 4단부터 옆 줄에서도 민다. 버릇 "칼 팔을 세 번 스치면 옛 상처를 감싸고 발목을 벤다"는 물러서던 칼이 처음 버티는 손이다. 1단은 첫 판 `relic_1`(62일차)부터이고, 단 다섯은 2단부터 65 · 68 · 71 · 74일차이고 79일차에 늦은 단 하나. 〔판〕
- 나오는 판: 상대 파일 `data/opponents/opponent_14.tres`(연습 화면 — 1단부터) · 되풀이 판 `data/commissions/variants/bet_hand.tres`(79일차부터 막간 꼬리 tail_b2 · b5, 문 knot.relic — 096c) · `data/commissions/variants/porter_price.tres`(80일차, 문 knot.dyers — 095b) · ⑪ `data/commissions/chains/relic_1.tres` · `data/commissions/chains/relic_4.tres` · ⑫ `data/commissions/chains/physician_2.tres` · 소식 `data/story/news/pilgrim_road.tres` · 7장 곁 `data/commissions/story/purse_tomaso.tres` · 소식 `data/story/news/gate_escort.tres` · `data/commissions/variants/ines_mill.tres` · `data/commissions/variants/adele_pass.tres` · `data/commissions/chains/ferry_3.tres`

## benedetto
- 이름: 베네데토 — 「순례자 베네데토」 · 연계 의뢰인(⑪ 순례자와 성유물)
- 겉의 바람: 산골 마을 성당의 함을 큰 성지까지 지고 가 축복받아 마을로 돌아가는 것 — 길목의 값도 숲의 짐승도 놀이패도 함을 비켜 가게 한다(`data/commissions/chains/relic_1.tres` · `data/commissions/chains/relic_2.tres` · `data/commissions/chains/relic_3.tres`). 〔판〕
- 속의 필요: 함 속이 정말 성인의 것인지 그도 모른다. 그가 지키는 것은 뼈가 아니라 마을 사람들이 함에 맡긴 기도다 — `data/commissions/chains/relic_3.tres` 사연. 〔판〕
- 장점이 곧 약점: 우직한 걸음. 둘러 가지 않는 걸음이 산골에서 이 성까지 그를 데려왔고, 같은 걸음이 값을 치르지도 둘러 가지도 않아 길목마다 칼을 부른다(`data/commissions/chains/relic_1.tres` · `data/commissions/chains/relic_4.tres`). 〔판〕
- 바뀜의 궤적:
  - S0 1막: `chain.relic.1`(`data/commissions/chains/relic_1.tres` 62일차) · `chain.relic.2`(`data/commissions/chains/relic_2.tres` 67일차) · `chain.relic.3`(`data/commissions/chains/relic_3.tres` 73일차) · `knot.relic`(`data/commissions/chains/relic_4.tres` 78일차). 어느 판이든 돌려보내면 연계가 닫히고 그는 함을 지고 혼자 다른 길을 찾는다. 〔판〕
  - S1 막간: 큰 성지에서 돌아오는 길에 축복받은 함을 지고 이 성을 다시 지난다 — 우고가 앞장서 온다(우고 S2와 짝, `data/commissions/chains/ferry_3.tres` 177일차). 〔판〕
  - S2 2막: 칙령이 사사로운 호위를 막자 나루 다툼의 증인으로 판관 앞에 선다 — "판관 나리 앞에서 그대로 말하겠습니다"(`data/commissions/chains/ferry_3.tres`, 우고 S2와 짝). 130 끝 — `data/commissions/variants/benedetto_yard.tres`(240일차 — 옛 결투장 터 담 밑의 순례자 잠자리). 〔판〕
  - S3 3막: (방향) 14장 뒤 소식 — 순례철 행렬이 칙령의 날짜를 피해 길을 잡고, 그가 함을 지고 맨 앞에 선다. 〔노트만 → 211〕
  - S4 엔딩 뒤: (방향) 엔딩 뒤에도 순례철마다 함을 지고 이 성을 지난다 — 막과 상관없이 서는 길의 이야기(074). 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 순례 행렬을 두고 물러섰던 칼이라는 말을 듣고도 그 사람 등에 함을 맡기고 싶다 한다 — `data/commissions/chains/relic_4.tres` 사연. 복선 `data/commissions/chains/relic_1.tres` 해냄 "길을 비키며 함을 한참 보더군요". 〔판〕
- 나오는 판: `data/commissions/chains/relic_1.tres` · `data/commissions/chains/relic_2.tres` · `data/commissions/chains/relic_3.tres` · `data/commissions/chains/relic_4.tres` · `data/commissions/chains/ferry_3.tres` · `data/commissions/variants/benedetto_yard.tres`(240일차 — 의뢰인)

## taddeo
- 이름: 타데오 — 「의사 타데오」 · 연계 의뢰인(⑫ 역병 뒤의 의사)
- 겉의 바람: 의사로 일할 자리 — 회관의 조항에도 약방을 열고(`data/commissions/chains/physician_1.tres`), 성문 밖에 천막을 쳐 들어오는 순례자를 보는 것(`data/commissions/chains/physician_2.tres`). 〔판〕
- 속의 필요: 역병 때 남은 것이 용기가 아니었다고 말하는 것 — 갈 별장이 없어 남았을 뿐이다. 사람들이 부르는 "남은 의사"가 그에게는 짐이다(`data/commissions/chains/physician_3.tres` 사연). 〔판〕
- 장점이 곧 약점: 남는 고집. 떠나지 않는 고집이 역병 한 해를 버티게 했고, 같은 고집이 조항 앞에서도 길가에서도 물러서지 않아 칼을 부른다(못 해냄 "약은 계속 짓겠소" · "순례자 낯빛만 보겠소"). 〔판〕
- 바뀜의 궤적:
  - S0 1막: `chain.physician.1`(`data/commissions/chains/physician_1.tres` 64일차) · `chain.physician.2`(`data/commissions/chains/physician_2.tres` 69일차) · `knot.physician`(`data/commissions/chains/physician_3.tres` 74일차). 어느 판이든 돌려보내면 연계가 닫히고 그는 혼자 약방 문에 선다. 〔판〕
  - S1 막간: 072 — 막간 판의 줄(`knot.physician`): 들러 붕대 한 꾸러미를 선반에 얹는다. 〔판〕
  - S2 2막: 칙령이 결투를 막을 때, 판이 피를 덜 흘리게 한다는 것을 상처를 꿰맨 의사로 증언한다 — 198일차 ㉧ `data/commissions/chains/widow_2.tres`의 사연이 "타데오 선생이 판관 나리 앞에서, 일찍 멈춘 판은 붕대 한 꾸러미로 끝난다고 말하겠대요"로 옮기고, 해냄 한마디에서는 꾸러미를 풀지도 않고 들고 가며 못 해냄 한마디에서는 선반에 얹고 간다(이름으로만 선다 — 의뢰인은 리차르다). 〔판〕
  - S3 3막: (방향) 인물을 잇는 판 ㄷ에서 성문 밖 천막에 끝 판을 치르러 온 떠돌이가 들르자, 붕대를 들고 먼저 막아서며 첫 피 판을 이 가게에 맡긴다 — 첫 문단이 역병 뒤의 줄(소식 physician_queue)을 못 본 이른 손에게도 말이 되게(BACKLOG 087-1). 209(끝) — `data/commissions/variants/taddeo_troupe.tres`(326일차 — 의뢰인 · 로산나 × 첫 피 · 덧조건 찌르기 금지). 〔판〕
  - S4 엔딩 뒤: (방향) 성문 밖 천막이 순례철마다 서는 자리가 된다(베네데토 · 우고의 길과 겹침). 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 역병 때 떠난 원로에게 다음 역병엔 둘이 남자고 청한다 — 남은 사람이 떠난 사람을 탓하지 않는 단 한 번. `data/commissions/chains/physician_3.tres` 사연(해냄 "원로가 등불을" · 못 해냄 "청은 했소"). 복선 `data/commissions/chains/physician_1.tres` "역병 한 해에 볼 피는 다 봤소". 〔판〕
- 나오는 판: `data/commissions/chains/physician_1.tres` · `data/commissions/chains/physician_2.tres` · `data/commissions/chains/physician_3.tres` · `data/story/chapter_05.tres` · 소식 `data/story/news/physician_queue.tres` · 이름으로만 ㉧ `data/commissions/chains/widow_2.tres`(198일차 — 사연 · 한마디의 증언) · `data/commissions/variants/taddeo_tent.tres`(213일차 — 의뢰인) · `data/commissions/variants/taddeo_troupe.tres`(326일차 — 의뢰인)

## zanobi
- 이름: 자노비 — 상대 「자노비」(opponent_15) · 젊은 귀족 결투사, 2막의 맞수 · 말씨는 반듯한 하오체에 짧은 문장, 아버지 이야기에서만 말이 길어진다
- 겉의 바람: 칙령에 칼을 빼앗기기 전에 옛 끝을 보는 판을 되살려, 조례의 판에서 진 아버지의 이름을 제 칼로 다시 받는 것. 같은 젊은 귀족 레안드로가 다리를 사려던 제 옛 판을 들어 말려도, 바스티아노가 조례의 절차를 일러 주어도 도전장을 접지 않는다. 그의 옳음 — 칙령이 칼을 거두면 진 쪽은 다시 설 판조차 잃는다. 〔판〕
- 속의 필요: 끝을 보지 않고도 이름이 선다는 것을 제 칼로 겪는 것. 아버지가 진 그 판 뒤 집안의 이름은 공증 장부에 진 쪽으로만 남았고, 그는 끝까지 가야만 그 줄이 지워진다고 믿는다. 누이 프루덴차가 맡기는 판마다 "다리에 줄 하나"에서 멈추는 칼이 그 믿음을 조금씩 깎는다. ㉠의 끝 판 `data/commissions/chains/letter_4.tres`가 누이가 제 이름으로 청한 "집안의 판"에서 그 다리 줄을 한 판 더 보인다. 〔비침〕
- 장점이 곧 약점: 용기. 헛쳐도 물러서지 않고 다시 드는 칼이 그를 맞수로 세우고, 같은 칼이 그를 무모함으로 몬다 — 칙령 앞의 마지막 판이라며 판돈(가스파로가 처음으로 걸기를 거절한다)과 빌려 쓰일 칼(도장에 들지 않은 로렌초)과 빚 갚을 판을 찾는 손(바르톨로)까지 제 쪽으로 끌어들인다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 다른 도시의 옛 결투장을 돌며 끝을 보는 판의 절차를 배웠다. 〔판〕
  - S1 막간: 1막에 서지 않는다 — 5장의 조례 소식(고쳐졌든 남았든)과 칙령 소문을 듣고 이 도시로 돌아온다. 〔비침〕
  - S2 2막: (방향) 6장 곁 `data/commissions/story/circuit_prudenza.tres`에서 누이의 의뢰로 다리에 스침을 받고(101 끝 — 첫 얼굴, 표시 `zanobi_met`), 8장 열쇠 `data/commissions/story/league_serafina.tres`에서 칼 든 팔에 한 줄을 받고(110 끝 — 본보기 날에 낸 도전장, 늘 해냄 136일차 4단 · 138일차부터 5단. 받는 줄이 다리 → 다리 → 칼 든 팔로 올라간다 — 2904. 8장 곁 `data/commissions/story/league_leandro.tres`에서는 스승의 첫 피 판을 지켜보는 사람으로 말에만 선다), 9장에서는 람베르토에게 배운 절차대로 이 가게에 끝을 보는 도전장을 내고 곁 `data/commissions/story/rite_lamberto.tres`의 상대로 선다(115 끝 — 차례: 먼저 다리에 칼끝 한 번, 그다음 칼 든 팔에 한 줄이 결판. 이 가게가 그에게 낸 줄 — 다리 · 칼 든 팔 — 을 절차로 한 판에 다시 받는다, 3013. 늘 해냄 166일차 · 모든 손에서 5단. 입회인은 람베르토이고, 5장을 해내지 못한 손에서는 바스티아노가 그 곁에서 옛 절차를 일러 준다 — 소식 `data/story/news/yard_writ.tres` · `data/story/news/bastiano_yard.tres`), 11장에는 제 도전장을 들고 의뢰인으로 한 번 카운터에 서서 무장 해제를 청한다. 레안드로 · 바르톨로 · 로렌초 · 가스파로가 그 길목마다 한쪽에 선다(갈림은 각 장 계획이 정한다). 6장 곁 · 8장 열쇠 · 9장 곁은 〔판〕, 나머지(11장)는 129. 149일차 `data/commissions/variants/dojo_zanobi.tres`는 이 궤적의 앞 — 아고스티노는 제 도장의 법으로 받기만 했고 자노비는 아직 끝까지다. 129 끝 — 11장 열쇠 `data/commissions/story/unended_zanobi.tres`(220일차 늘 해냄 — 의뢰인으로 처음, 무장 해제 네 번 × 자노비 5단) · 다시 청함 문단과 끝 글(`data/story/chapter_11.tres`) · 10장 뒤 소식 `data/story/news/zanobi_last_writ.tres` · 2막 막간 줄(11장을 못 해냈거나 거절한 손). 〔판〕
  - S3 3막: (방향) 16장 열쇠에서 떠돌이 키멘티가 청한 마지막 끝 판에 '첫 피까지'의 도전장으로 답하고, 판관 앞에서 아버지의 이름을 그 판으로 공증 장부에 다시 적게 한다 — 첫 문단이 11장 끝으로 갈린다(해냈거나 못 해낸 손은 그어 둔 줄, 거절한 손은 처음 듣는 말). 〔노트만 → 218〕
  - S4 엔딩 뒤: (방향) 옛 결투장 터에서 람베르토의 자리를 이어, 끝을 보지 않는 판의 입회인이 된다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 11장 다시 청함의 둘째 판 앞에서, 끝까지를 고집하던 그가 제 도전장의 "끝까지"에 줄을 긋고 처음 "첫 피까지"를 묻는다. 복선은 6장 곁 누이의 의뢰 `data/commissions/story/circuit_prudenza.tres` 사연의 "판관 앞에 서기 전에 동생 다리에 줄 하나" — 그 줄을 받고도 이름이 꺾이지 않았던 날. 드러남은 129 끝 — `data/story/chapter_11.tres`의 첫 다시 청함 문단 · 해낸 끝 글(처음 "첫 피까지"를 묻는다) · 못 해낸 끝 글(그은 줄을 지우지 않는다), 결정 3168. 〔판〕
- 칼과 사연: 끝 보기(제비꽃빛). 같은 예비 1.6초에서 칼끝을 뒤로 크게 끌고 어깨를 다 연 단발(다 연 어깨 — 막기를 뗐다 다시 올려야 받아낸다)과, 들어오면 끝까지 몰아쳐 늘 가운데 찌르기로 끝나는 이어 찌르기가 갈린다. 4단부터 다 연 어깨의 가운데가 높이를 고른다. 버릇 "두 번 물러서 헛치게 하면 곧장 다시 든다"는 아버지가 진 판에서 내준 한 걸음을 다시는 내주지 않으려는 손이다. 1단은 6장 곁(늘 해냄 손 82일차 — 101의 걷기 값이 가정과 같아 단의 날은 그대로, 2814. 늦은 손은 그날의 단으로 처음 만난다)부터, 2단부터 96 · 110 · 124 · 138일차. 〔판〕
- 나오는 판: 상대 파일 `data/opponents/opponent_15.tres`(연습 화면 — 1단부터) · `data/commissions/variants/dance_dawn.tres`(139일차부터 둘째 꼬리 세트 첫 파일의 맨 앞(113b) · 연습 화면) · `data/commissions/story/circuit_prudenza.tres`(6장 곁 — 첫 얼굴) · ㉠ 끝 판 `data/commissions/chains/letter_4.tres`(124일차) · 8장 열쇠 `data/commissions/story/league_serafina.tres`(136일차 — 칼 든 팔) · `data/story/chapter_08.tres`(끝 글 · 증인 줄) · 이름만 `data/commissions/story/league_leandro.tres` · `data/story/news/yard_gate.tres`("젊은 귀족 하나") · `data/commissions/variants/hatter_apprentice.tres` · `data/commissions/variants/dojo_zanobi.tres` · 9장 곁 `data/commissions/story/rite_lamberto.tres`(166일차 — 차례, 다리 → 칼 든 팔) · 이름만 `data/commissions/story/rite_anselmo.tres` · `data/story/news/yard_writ.tres` · `data/story/news/bastiano_yard.tres` · `data/commissions/variants/pasqua_shelf.tres` · `data/commissions/variants/sandro_gauntlet.tres` · 11장 열쇠 `data/commissions/story/unended_zanobi.tres`(220일차 — 의뢰인이자 상대) · `data/story/chapter_11.tres` · `data/story/news/zanobi_last_writ.tres` · `data/commissions/chains/widow_4.tres`

## diamante
- 이름: 디아만테 — 상대 「디아만테」(opponent_16) · 법정 대리 투사(다툼의 한쪽이 판마다 사는 칼, 법정의 사람이 아니다) · 말씨는 사무적인 "-습니다", 무엇이든 수로 말한다("세 합에 한 걸음입니다")
- 겉의 바람: 절차와 기록이 있는 법정 결투가 골목의 결투보다 옳다는 것을 판마다 보이는 것. 판값과 합의 수와 물러선 걸음을 다 적게 하고, 적힌 대로만 친다. 법을 배우는 페루초가 그 박에서 제 교본을 보고, 칙령을 베끼는 니노의 장부에 그녀의 판이 가장 먼저 적힌다. 세라피나가 끝을 적어 왔다면, 그녀는 합을 센다. 7장에서는 "받아 준 합을 다 세고" 판값은 장부에 적는 사람으로 서고(`data/story/chapter_07.tres` 끝 글 · 열쇠 `data/commissions/story/purse_nella.tres`의 "먼저 치면 길드가 그것부터 적어요"), 페루초는 증인 줄에서 합을 끝까지 센다. 니노의 장부에 가장 먼저 적히는 것은 7장 글에 서지 않았다. "세라피나가 끝을 적어 왔다면, 그녀는 합을 센다"는 8장 `data/story/chapter_08.tres`의 증인 줄(110 끝 — 7장을 해낸 손에게만: "본보기 날의 합을 제 장부에도 세어 두었다")이 보인다. 물러선 걸음까지 기록에 — `data/commissions/variants/leandro_tally.tres`의 덧조건(멀리로 물러섬 금지). 〔판〕
- 속의 필요: 진 쪽의 이름이 지워지지 않는 판. 골목의 판은 이긴 쪽의 말로만 남고 진 쪽은 이름째 잊힌다 — 법정은 적어도 끝을 적는다. 그래서 지는 판에서도 기록인 앞에 제 이름을 먼저 댄다. 그녀의 옳음이 이것이다. 7장 해낸 끝 글에서 "진 쪽 줄에 제 이름을 먼저 댔다". 〔판〕
- 장점이 곧 약점: 정확함. 정한 박(셋 겨루고 한 번 물러섬)을 어기지 않는 칼이 공정하고, 같은 정확함이 "판값은 판값입니다"로 누가 왜 그 판을 샀는지에는 눈을 감게 한다 — 넬라의 빨래터 다툼에서 법정에 갈 돈이 있는 쪽의 칼로 서는 까닭. 7장 열쇠는 그녀를 "길드가 산" 칼로, 정한 박(세 합에 한 걸음)을 지키는 칼로 보이되, 누가 왜 샀는지에 눈을 감는 면은 아직 말로 나오지 않는다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 칙령의 초안이 먼저 붙은 다른 도시들의 법정에서 대리 투사로 섰다. 소식 `data/story/news/diamante_towns.tres`(118 끝 — 9장 뒤 열 이틀째, 초안이 먼저 붙은 도시들의 법정을 돌다 건너옴 · 판값은 누가 냈는지까지 적음). 〔판〕
  - S1 막간: 1막에 서지 않는다 — 칙령 초안이 이 도시에도 붙는다는 말을 따라 막간에 건너온다. 같은 소식 `data/story/news/diamante_towns.tres`(118 끝)가 건너옴을 말한다. 〔판〕
  - S2 2막: (방향) 7장 열쇠에서 넬라의 빨래터 다툼에 맞은편이 산 칼로 선다 — 이 가게는 아낙들의 삯으로 그녀를 받아 준 뒤 이기는 판을 맡는다(받아 주기). 니노가 그 판을 적고, 페루초는 법정 편에서 지켜본다. 10장 열쇠에서 다시 상대로 선다 — 판값을 낸 쪽의 셈을 처음 묻는 판. 7장 열쇠 `data/commissions/story/purse_nella.tres`(105 끝 — 첫 얼굴 108일차, 늘 해냄 기준)는 〔판〕, 10장 열쇠 `data/commissions/story/draft_nino.tres`(118 끝 — 192일차 5단 법정, 니노의 차례 몸통 스침 → 다리 유효타)는 〔판〕
  - S3 3막: (방향) 15장 열쇠에서 람베르토가 청한 판값을 낸 쪽 없는 대련에 처음 선다 — 셋째 합 뒤에 물러서지 않는다. 〔노트만 → 215〕
  - S4 엔딩 뒤: (방향) 법정을 떠나 골목의 판도 맡는 떠돌이 투사가 된다 — 판값을 받기 전에 누가 왜 내는지부터 묻는다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 10장 열쇠에서 판을 산 쪽이 부당했음을 알자 이미 받은 판값을 돌려주고, 기록의 진 쪽 줄 곁에 제 이름을 적어 남긴다 — 수로만 말하던 사람이 셈을 거꾸로 돌리는 단 한 번. 복선은 7장 끝 글 둘의 한마디 "판값은 장부에 적습니다, 누가 냈는지까지"(`data/story/chapter_07.tres` — 105가 세움, 해냄 · 못 해냄 모두). 놀라움은 118이 세웠다 — `data/story/chapter_10.tres`의 해낸 끝 글 · 못 해낸 끝 글(두 끝 모두 판값을 돌려주고 진 쪽 줄 곁에 제 이름, 거절한 끝은 판이 서지 않아 없음)과 `data/commissions/story/draft_nino.tres`의 해냄 · 못 해냄 한마디(니노의 입으로 같은 일). 〔판〕
- 칼과 사연: 합 세기(진달래빛). 예비 두 박(1.4초)에 박 0.7로 늘 셋을 치고, 둘째는 늘 다른 줄, 셋째는 첫째의 자리로 돌아온다 — 박은 판 내내 같아 셀 것이 없고 읽을 것은 자리뿐이다. 4단부터 돌아오는 셋째의, 5단부터 둘째의 높이를 고른다. 버릇 "제 칼이 세 합 내리 막히면 한 걸음 물러서며 낮게 벤다 — 그사이 상대가 한 대라도 맞으면 셈은 처음부터"는 기록인에게 합을 세게 하는 자리다. 1단은 7장 열쇠(105 — 108일차 가정)부터, 2단부터 129 · 150 · 171 · 192일차. 〔판〕
- 나오는 판: 상대 파일 `data/opponents/opponent_16.tres`(연습 화면 — 1단부터) · `data/commissions/variants/draper_proxy.tres`(250일차부터 3막 꼬리 tail_e6(그녀를 만난 표시가 문) — 204에서 섬, 그 밖에는 연습 화면) · 7장 열쇠 `data/commissions/story/purse_nella.tres` · `data/story/chapter_07.tres`(끝 글) · `data/story/chapter_08.tres`(증인 줄) · `data/commissions/chains/leaflet_4.tres` · `data/commissions/variants/leandro_tally.tres` · 10장 열쇠 `data/commissions/story/draft_nino.tres` · `data/story/chapter_10.tres`(끝 글 · 증인 줄) · `data/story/news/diamante_towns.tres`(118) · `data/commissions/variants/cataldo_line.tres`(217일차 — 상대) · `data/commissions/chains/debt_3.tres`(243일차) · `data/commissions/chains/vineyard_1.tres` · `data/commissions/chains/vineyard_4.tres` · `data/commissions/chains/widow_3.tres` · `data/commissions/chains/deposito_2.tres`(208 — 상대)

## lamberto
- 이름: 람베르토 — 상대 「람베르토」(opponent_17) · 옛 결투장의 노검객, 끝을 본 판의 마지막 입회인 · 말씨는 느리고, 이제는 쓰지 않는 옛 낱말(입회 · 결판)을 섞는다
- 겉의 바람: 찾아온 자노비에게 옛 결투장의 절차를 처음부터 가르치는 것 — 도전장의 꼴, 입회인의 자리, 합을 세는 법. 바스티아노가 아는 것이 조례의 절차라면 그가 아는 것은 조례보다 오래된 절차다. 광장에서 브루노가 결투를 말리는 쪽에 칼을 차고 서는 동안, 그는 아무도 오지 않는 결투장 터를 지킨다 — 자리를 지키는 두 늙은 병사의 다른 쪽. 8장 곁 `data/commissions/story/league_leandro.tres`의 사연이 "자노비라는 젊은이가 옛 결투장 터의 람베르토 노인에게 끝을 보는 판의 절차를 배운다네"로, 7장 뒤 소식 `data/story/news/yard_gate.tres`가 문을 다시 연 노인으로 세운다(110 끝). 브루노와의 짝은 `data/commissions/variants/bruno_yard_kept.tres` 둘째 문단(117)에 선다. 〔판〕
- 속의 필요: 끝을 본 판의 무게를 다음 사람에게 넘기지 않는 것. 그는 그 판을 끝까지 지켜본 마지막 입회인이고, 그날 끝을 확인하는 줄을 제 입으로 읽었다. 절차를 가르치는 것은 그 줄만은 누구도 다시 읽지 않게 하려는 것이다 — 판관 이레네와 같은 무게를 지고 다른 쪽으로 내려놓는 사람(3막의 거울). 8장 곁 사연 둘째 문단의 "절차를 다 읊다가 마지막 줄 앞에서, 그다음은 늙은이가 잊었소"로만 비친다 — 그 줄의 뜻은 풀지 않는다(115). 〔비침〕
- 장점이 곧 약점: 기억. 절차를 한 줄도 빠짐없이 아는 기억이 그를 스승으로 세우고, 같은 기억이 닫혀 있던 그 판의 문을 여는 열쇠가 된다 — 그가 가르치지 않으면 자노비의 도전장은 꼴을 갖추지 못한다. 그의 옳음 — 절차 없는 칼은 골목에서 끝을 본다. 8장 곁 사연의 "절차를 배운다네"와 소식 `data/story/news/yard_gate.tres`의 "젊은 귀족 하나가 드나든다나"로만 비친다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 문 닫힌 옛 결투장 터를 혼자 지키며 입회인 명부를 간수했다. 소식 `data/story/news/yard_gate.tres`의 "옛 결투장 터를 지키던"으로만 비친다(명부는 아직 글에 없다). 〔비침〕
  - S1 막간: 1막에 서지 않는다 — 막간에 자노비가 터로 찾아와 절차를 묻고, 그는 처음 한 번 문을 닫는다. 110의 글에는 서지 않았다(소식은 문을 "다시 열었다"만 말한다). 115 끝 — 9장 곁 `data/commissions/story/rite_lamberto.tres` 사연 첫 문단의 "자노비가 처음 찾아왔을 땐 문을 닫았소". 〔판〕
  - S2 2막: (방향) 8장 곁에서 레안드로의 의뢰에 상대로 선다 — 자노비를 말리려는 젊은 백작이 그 스승에게 첫 피의 판을 청하고, 그는 옛 절차대로 받는다. 9장 곁에서는 의뢰인으로 카운터에 서고, 9장의 옛 절차 판에 바스티아노와 함께 선다. 8장 곁 `data/commissions/story/league_leandro.tres`(110 끝 — 첫 얼굴 늘 해냄 138일차 1단, 정산하면 표시 `lamberto_met`. 해내면 "첫 피에서 노인이 칼을 거두고 결판이라 하더군")와 9장 곁 `data/commissions/story/rite_lamberto.tres`(115 끝 — 「옛 결투장 터의 람베르토」로 의뢰인에 처음, 늘 해냄 166일차. 자노비의 도전장을 입회인으로서 이 가게에 맡긴다 — 그림은 곁 109b를 합칠 때까지 색 도형, 3015) · 9장 `data/story/chapter_09.tres`의 증인 줄(8장 곁을 맡은 `lamberto_met` 손만: "입회인 의자에서 판 앞의 절차를 한 줄씩 따라 읊었다" — 바스티아노가 서는 열쇠 판의 곁) · 8장 뒤 소식 `data/story/news/yard_writ.tres`("입회인은 람베르토 노인이라나"). 129 끝 — 2막 막간 줄(`lamberto_met` 손 · 11장을 해낸 끝: 입회인 명부의 마지막 쪽을 접어 두었다고 한다, `data/story/chapter_11.tres`). 〔판〕
  - S3 3막: (방향) 15장 열쇠에서 그 옛 판 — 젊은 이레네가 끝을 본 판 — 의 마지막 줄을 읽은 입회인이 저였음을 밝히고, 판값을 낸 쪽 없는 판을 이 가게에 청한다. 17장 증인 줄에서는 이레네의 판에 마지막 입회인으로 서서 끝을 확인하는 줄을 읽지 않고 명부를 덮는다(220). 〔노트만 → 215〕
  - S4 엔딩 뒤: (방향) 입회인 명부를 자노비에게 넘기고, 결투장 터의 문을 끝을 보지 않는 판에만 연다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 9장 곁의 의뢰로, 제가 가르친 절차를 그대로 맡기되 마지막 줄(끝을 봄)만 빼고 판을 청한다 — 한 줄도 빼지 않던 사람이 제 손으로 지우는 단 한 줄. 복선은 8장 곁에서 레안드로에게 절차를 읊다가 마지막 줄 앞에서 멈추는 한마디 "그다음은 늙은이가 잊었소"(110이 세움 — `data/commissions/story/league_leandro.tres` 사연 둘째 문단, 레안드로의 입으로 전해진다). 드러남은 115 끝 — 9장 곁 `data/commissions/story/rite_lamberto.tres` 사연 둘째 문단의 끝 "마지막 줄은 잊은 게 아니오. 내 손으로 지웠소"(해내면 "입회인으로 그 줄까지만 읽었소", 못 해내면 "젊은이는 지운 줄을 다시 써 달라 하겠지"). 〔판〕
- 칼과 사연: 자리 잡기(푸른 쇳빛). 예비 1.8초 · 박 0.8로 늘 먼저 들고, 첫 칼은 늘 아래다. 길은 둘 — 친 두 줄을 지키고 한 줄을 비우는 지킨 자리(비운 줄로 받아친다)와 한 줄에서 치고 물러서는 옮긴 자리(따라붙는다). 막기는 쉽고 읽을 것은 막은 뒤다. 4단부터 둘째의 높이를, 5단부터 지킨 자리에 셋째를 둔다. 버릇 "두 번 닿으면 위에서 크게 받아친다 — 쥔 막기를 뗐다 다시 올려라"는 합을 주고받는 옛 결투장의 예법이다. 1단은 8장 곁(110 — 늘 해냄 손 138일차. 109의 가정 136 안팎과 맞아 단의 날은 그대로, 2907. 못 해내는 손은 174일차에 2단으로 처음 만난다)부터, 2단부터 164 · 192 · 220 · 248일차. 〔판〕
- 나오는 판: 상대 파일 `data/opponents/opponent_17.tres`(연습 화면 — 1단부터) · `data/commissions/variants/bet_witness.tres`(250일차부터 3막 꼬리 tail_e5 — 그를 만난 표시가 문, 204에서 섬) · 8장 곁 `data/commissions/story/league_leandro.tres`(첫 얼굴) · 소식 `data/story/news/yard_gate.tres` · 9장 곁 `data/commissions/story/rite_lamberto.tres`(166일차 — 의뢰인) · `data/story/chapter_09.tres`(증인 줄) · 소식 `data/story/news/yard_writ.tres` · `data/commissions/variants/matteo_yard.tres` · `data/commissions/variants/bruno_yard_kept.tres` · `data/commissions/variants/bruno_yard_failed.tres` · `data/commissions/variants/bruno_yard_declined.tres` · `data/story/chapter_11.tres`(막간 줄) · `data/commissions/variants/benedetto_yard.tres`(240일차) · `data/commissions/chains/vineyard_3.tres` · `data/commissions/variants/adele_record.tres` · `data/commissions/variants/tomaso_yardgate.tres` · `data/commissions/chains/cartello_4.tres`(208 — 상대)

## vincenza
- 이름: 빈첸차 — 상대 「빈첸차」(opponent_18) · 항구 의뢰소 주인(끝을 보는 판도 받던 셋째 가게) · 말씨는 반말이 섞인 거친 항구 말, 셈은 배삯과 물때로 한다
- 겉의 바람: 칙령 앞에서 간판을 지키는 것. 세라피나가 건너편 간판에 "첫 피까지도 받음"을 새겼다는 말을 항구에서 웃어넘기고, "끝까지 받음"을 그대로 걸어 둔다. 그녀의 옳음 — 배가 뜨기 전에 끝나야 하는 항구의 다툼을, 그 간판이 골목 대신 판으로 모았다. 첫 판 사연이 "의뢰소 주인 빈첸차는 간판의 끝까지 받음을 새로 칠했더이다"로 말한다. 〔판〕
- 속의 필요: 첫 피로 간판을 바꿔도 손님이 오는지 아는 것. 그녀의 손님은 다음 물때에 떠날 뱃사람과 짐꾼이고, 간판을 바꾸면 그들이 다툼을 부두로 가져갈까 겁낸다. 세라피나와 같은 물음을 다른 길에서 묻는 한편이다. 끝 판 `data/commissions/chains/ferry_4.tres`의 해냄 · 못 해냄 · 반쯤 한마디가 모두 "첫 피로도 손님이 오나 보겠다"로 선다. 〔판〕
- 장점이 곧 약점: 억셈. 항구의 손님을 끝까지 지키는 억셈이 가게를 세웠고, 같은 억셈이 간판을 바꿀 때를 늦춘다 — 카탈도의 나루 삯 다툼에도 제 손님 편부터 든다 — `data/commissions/chains/ferry_1.tres` 해냄 한마디 "지고도 제 손님 편부터 드는 여자요". 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 5장의 조례 소식은 항구에 닿지 않았고, 항구 의뢰소는 그동안에도 끝을 보는 판을 받았다. `data/commissions/chains/ferry_1.tres`의 "항구 의뢰소에 판을 맡겨"로만 비친다. 〔비침〕
  - S1 막간: 1막에 서지 않는다 — 막간에 건너편 간판이 바뀌었다는 소식을 듣고 제 간판에 칠을 새로 한다(`data/commissions/chains/ferry_1.tres` 사연 "끝까지 받음을 새로 칠했더이다"). 〔판〕
  - S2 2막: 연계 ㉥ 나루의 셈에서 카탈도와 얽혀 상대로 서고(`data/commissions/chains/ferry_1.tres` 155일차 첫 얼굴 · `data/commissions/chains/ferry_4.tres` 187일차 끝 판에서 놀라움), 10장 곁에서 다시 선다. 칙령 앞에 칼을 맡긴 우고의 칼이 그녀의 가게에 있고(`data/commissions/chains/ferry_3.tres` 사연 "칼을 항구 의뢰소에 맡기고"), 벽에 걸고 팔지 않는 갈림은 10장(118)이 세웠다 — 10장 곁 `data/commissions/story/draft_oddone.tres`(118 끝, 194일차 4단 — 부두 짐꾼이 받아 주기 여섯 뒤 이겨 달라 청하고, 둘째 문단 끝에 "가게 벽엔 순례길 용병이 맡긴 칼이 걸렸는데, 큰 배가 값을 불러도 안 판답디다"). 〔판〕
  - S3 3막: 13장 곁 `data/commissions/story/signs_vincenza.tres` 에서 의뢰인으로 처음 카운터에 서서, 항구의 끝 판 손님 하나를 건너편에 보내지 않고 이 가게에 첫 피로 맡긴다 — 세 간판이 같은 손님을 두고 갈린다(207, 상대는 세라피나). 〔판〕
  - S4 엔딩 뒤: (방향) 항구 의뢰소가 첫 피 간판으로 서고, 세 가게가 같은 손님을 두고 다툰다. 벽에는 우고가 찾아간 칼의 빈 못이 그대로 있다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: ㉥의 끝 판에서, 간판을 지키던 그녀가 "끝까지"를 제 손으로 지우고 첫 피 의뢰 하나를 이 가게로 넘긴다 — 세라피나가 끝을 보는 손님을 이쪽으로 보낸 것과 거꾸로 닮은 손. 복선은 ㉥ 첫 판 `data/commissions/chains/ferry_1.tres`의 한마디 "첫 피 값은 남의 간판 값이지"(그녀도 첫 피 값을 이미 셈해 보았다). 끝 판 `data/commissions/chains/ferry_4.tres`가 "간판에서 끝까지라는 말을 긁어 지우더니 첫 피 판 하나는 이리 보내겠다"로 선다. 〔판〕
- 칼과 사연: 뱃전 밀기(해초빛). 예비 1.3으로 늘 같은 박에, 길은 둘 — 몸을 뒤로 감아 가운데로 들이받는 길(막으면 밀착으로 끌려가고 크게 열린다, 붙은 뒤에 오면 빠지지 말고 그 자리에서 막는다)과 어깨를 크게 낮추고 앞발을 끌어 붙여 미는 길(붙었으면 한 칸 빠져 막아야 열린다). 그녀가 간격을 만든다. 4단부터 높이를 뽑고 5단부터 들이받은 뒤 셋째를 친다. 버릇 '붙어서 세 번 버티면 왼 위에서 크게 내리찍는다 — 쥔 막기를 뗐다 다시 올려라'는 붙어 버티는 손님을 끝까지 누르는 억셈이다. 1단은 ㉥ 첫 판 `ferry_1`(155일차)부터, 2단부터 164 · 178 · 192 · 206일차. 〔판〕
- 나오는 판: 상대 파일 `data/opponents/opponent_18.tres`(연습 화면 — 1단부터) · `data/commissions/variants/usurer_wharf.tres`(일정 밖 · 연습 화면) · `data/commissions/chains/ferry_1.tres` · `data/commissions/chains/ferry_3.tres` · `data/commissions/chains/ferry_4.tres` · 10장 곁 `data/commissions/story/draft_oddone.tres` · `data/commissions/chains/fair_3.tres`(246일차) · `data/commissions/chains/lastsheath_3.tres` · 13장 곁 `data/commissions/story/signs_vincenza.tres`(의뢰인)

## irene
- 이름: 판관 이레네 — 순회 판관 · 소식만 사람(main — 2막에는 화면에 서지 않고 남의 입과 "판관이 적었다"로만 보인다. 3막: 14장 열쇠 의뢰인으로 처음(211 — NEWS_ONLY_IDS에서 뺌) · 상대 파일 · 그림 · 일곱째 칸은 219 · 17장 열쇠는 220)
- 겉의 바람: 사적인 결투를 칙령으로 끝내는 것. 도시를 돌며 칙령의 초안을 모으고, 판마다 증인 줄에 "판관이 적었다"를 남긴다. 누구의 부림도 받지 않고, 칙령을 내린 "위"의 이름은 그녀의 입에서도 나오지 않는다. 그녀의 옳음 — 리차르다처럼 끝을 본 판에 사람을 잃은 집이 있다. 〔비침〕
- 속의 필요: 끝을 본 판을 다시는 누구도 보지 않게 하는 것. 2막에서 이 속은 그녀의 말로는 나오지 않고, 끝을 보지 않은 판만 골라 적는 기록의 버릇으로만 비친다 — 6장 끝 글 · 7장 증인 줄 "끝을 보지 않은 판만 장부에 따로 베껴 두었다". 〔비침〕
- 장점이 곧 약점: 기록하는 공정함. 이긴 쪽도 진 쪽도, 판값을 낸 쪽까지 모두 적는 손이 그녀를 믿게 하고, 같은 손이 제 칼만은 적지 않는다 — 파스콰의 여관에서 밤마다 닦이는 칼은 어느 장부에도 없다. ㉡의 `data/commissions/chains/inn_2.tres`가 "밤마다 끝방에서 칼을 닦으시는 분"으로 비친다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 다른 도시들에서 칙령의 초안을 모았다(12장 뒤 소식 `data/story/news/chimenti_season.tres` 이 보인다 — 207 3302). 그보다 앞의 옛 판은 칼과 사연 칸. 〔판〕
  - S1 막간: 1막에 서지 않는다 — 5장의 조례 소식을 듣고 막간에 이 도시로 순회해 온다. 〔비침〕
  - S2 2막: (방향) 장마다 끝 글 · 증인 줄 · 소식으로만 선다(101 끝 — `data/story/chapter_06.tres`의 끝 글 셋과 증인 줄 둘이 처음, 증인 줄의 표시는 5장 끝 표시. 첫 소식 `data/story/news/circuit_draft.tres`(칙령 초안 — 6장 뒤)는 105 끝 — 2808. 7장 열림 글 · 증인 줄 `data/story/chapter_07.tres`("끝을 보지 않은 판만 장부에 따로 베껴 두었다")가 이었고, 110 끝 — 8장 `data/story/chapter_08.tres`의 끝 글 셋(해내면 "판관 이레네가 그 줄을 베껴 갔다", 못 해내면 "끝을 보자는 말까지 그대로 적었다")과 형편 줄의 "판관석"이 이었다. 115 끝 — 9장 `data/story/chapter_09.tres`의 끝 글 셋(해내면 "판관 이레네는 절차의 끝 칸에 결판이라고만 적었다", 못 해내면 "칙령의 초안을 다시 펼쳤다", 거절하면 "절차의 끝 칸을 비워 두었다고 한다")이 이었다. 118 끝 — 10장 `data/story/chapter_10.tres`의 끝 글 셋(해내면 "판관 이레네는 예외 한 줄을 지우지 않았다", 못 해내면 "예외 한 줄 곁에 점 하나를 찍어 두었다", 거절하면 "초안의 예외 한 줄을 괄호로 묶어 두었다")이 이었다. 그 뒤 129가 한 줄). 자노비의 판, 디아만테의 기록, 람베르토의 명부가 그녀의 장부에서 만난다. 129 끝 — 11장 `data/story/chapter_11.tres`의 끝 글 셋(해내면 "판관 이레네가 그 줄을 적었다", 못 해내면 "끝을 보지 않은 판으로 적었다", 거절하면 "장부의 그 칸을 비워 두었다") · 10장 뒤 소식 `data/story/news/irene_binding.tres`(장부를 한 권으로 묶는다) · 2막 막간 판 「판관의 장부」의 본문. 〔판〕
  - S3 3막: (방향) 17장 열쇠 — 칙령의 날, 천에서 꺼낸 제 칼을 빼 들고 카운터에 서서 칙령이 금할 마지막 끝을 보는 판을 청한다. 이 가게는 무장 해제로 받는다 — 칼이 떨어지되 꺾이지 않는 판. 증인 줄은 람베르토 · 니노, 둘레의 사람들은 엔딩 판의 '그날' 줄(221). 〔노트만 → 220〕
  - S4 엔딩 뒤: (방향) 엔딩 판 — 그 판을 제 장부에 처음 적고, 제 칼집에 끈을 감은 채 다음 도시로 순회를 떠난다(끝 셋의 글은 221 — 본문 2문단 · 문단 110자 안, 3230). 〔노트만 → 221〕
- 한 번의 놀라움: 칙령의 날, 사적인 결투를 끝내러 온 판관이 스스로 칼을 빼 들고 카운터에 서서 판을 청한다 — 모두를 적던 손이 처음 제 칼을 적게 하는 판. 복선은 연계 ㉡에서 파스콰가 흘리는 말 "판관 나리가 밤마다 칼을 닦아요"(106이 `data/commissions/chains/inn_2.tres`에 세움)와 14장에 천에 싼 채 카운터에 올린 그 칼(211). 〔노트만 → 220〕
- 칼과 사연: (방향) 끝을 본 판을 이긴 옛 결투사의 칼. 젊은 날 그녀는 판을 산 두 집안의 대리로 끝을 보는 판에 섰고(상대는 젬마의 어머니 — 그쪽도 대리였다, 입회인은 람베르토), 이긴 뒤 칼을 꺾었다고 도시에 알려졌다 — 실은 꺾지 못하고 천에 싸 두었다. 14장에 그 칼을 천에 싼 채 카운터에 올리고(211), 17장에 빼 들며, 이 가게는 그 칼을 떨구되 꺾지 않는다(220). 검술은 2막 맞수 넷(자노비 · 디아만테 · 람베르토 · 빈첸차)의 결을 정해진 자리마다 꺼내는 방향(124 3222 ㉣ · 219 행의 울타리 ①~④), 버릇은 '적는 손'(예: 같은 수를 세 번 보면 그 자리를 먼저 막고 되받는다 — 219가 트리거 넷 가운데 고름), 마지막 단의 from_day는 380 이하. 〔노트만 → 219〕
- 나오는 판: `data/story/chapter_06.tres`(열림 글 · 끝 글 셋 · 증인 줄 둘) · `data/commissions/story/circuit_adele.tres`(사연의 "순회 판관 이레네") · `data/story/news/circuit_draft.tres` · `data/story/chapter_07.tres`(열림 글 · 증인 줄) · `data/commissions/chains/inn_2.tres`(복선) · `data/story/chapter_08.tres`(끝 글 셋) · `data/story/chapter_09.tres`(끝 글 셋) · `data/story/chapter_10.tres`(끝 글 셋) · `data/story/chapter_11.tres`(열림 글 · 끝 글 셋 · 막간 본문) · `data/story/news/irene_binding.tres` · `data/story/news/chimenti_season.tres`

## prudenza
- 이름: 프루덴차 — 「자노비의 누이 프루덴차」 · 6장 곁 의뢰인 · 연계 의뢰인(㉠ 누이의 편지)
- 겉의 바람: 동생 자노비가 옛 끝을 보는 판으로 아버지의 이름을 되찾으려는 것을 말리는 것 — 판관 이레네 앞에 서기 전에 동생의 다리에 줄 하나를 맡겨, 끝까지 가지 않고도 판이 멈춘다는 것을 동생에게 보인다. 〔판〕
- 속의 필요: 제 이름과 셈으로 집안을 다시 세우는 것. 아버지가 판에서 진 뒤 빚 장부를 맡아 온 사람은 그녀인데, 집안의 판은 늘 사내의 칼로만 치러졌다. ㉠의 셋째 판 `data/commissions/chains/letter_3.tres`에서 아버지가 진 판의 판값이 공증 장부에 빚으로 남은 것을 "장부는 제가 맡아 왔고요", 의뢰서엔 "이번에도 동생 이름"이라는 말로만 보인다. 〔판〕
- 장점이 곧 약점: 신중. 셈을 다 해 보고서야 움직이는 손이 동생의 판마다 덜 다치는 길을 찾아내고, 같은 손이 제 이름을 걸 때를 번번이 미룬다 — 판을 맡길 때도 의뢰서에는 늘 동생의 이름을 쓴다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 아버지가 진 판의 뒤처리와 집안 빚을 갚느라 성 안의 셈집을 돌았다. ㉠의 첫 판 `data/commissions/chains/letter_1.tres`(105일차)가 빚 장부의 한 줄 — 빚에 몰린 바르톨로의 빚을 사는 판으로 보인다. 〔판〕
  - S1 막간: 1막에 서지 않는다 — 다른 도시를 돌던 자노비가 5장 조례 고침과 칙령 소문에 돌아오자, 그가 쓴 도전장을 편지로 먼저 받아 서랍에 넣어 둔다. 같은 첫 판 `data/commissions/chains/letter_1.tres`의 사연이 서랍의 편지를 말한다. 〔판〕
  - S2 2막: (방향) 6장 곁 `data/commissions/story/circuit_prudenza.tres`에서 자노비의 다리에 스침 하나를 맡기고(101 끝 — 장 첫날 + 2, 늘 해냄 82일차), ㉠에서는 동생이 옛 판에 부르려던 칼 로렌초를 상대로 판을 맡겨 동생보다 먼저 첫 피에서 끝나는 판을 거리에 보인다. 끝 판이 8장의 매듭이고, 돌려보내면 ㉠이 닫혀 편지는 서랍에 남는다. 106(끝)이 ㉠ 넷을 세웠다 — 105일차 바르톨로(첫 피 + 찌르기 금지) `data/commissions/chains/letter_1.tres` · 114일차 로렌초(첫 피 · 종 전) `data/commissions/chains/letter_2.tres` · 119일차 페루초(칼 든 팔) `data/commissions/chains/letter_3.tres` · 124일차 자노비(다리 + 물러섬 금지) `data/commissions/chains/letter_4.tres`, 해냄 표시 `letter_kept`. 8장 `data/story/chapter_08.tres`의 증인 줄(110 끝 — ㉠을 해낸 손에게만: "광장 끝에서 동생의 칼 든 팔만 보았다"). 11장 증인 줄은 129 끝(`letter_kept` 손 — 판관석 뒤에서 집안 청원서를 끝까지 접지 않았다, `data/story/chapter_11.tres`). 130 끝 — 막간 연계 ㉨ 집안 빚 장부 `data/commissions/chains/debt_1.tres` ~ `data/commissions/chains/debt_4.tres`(229 · 236 · 243 · 248일차, 해냄 `debt_kept` — 장부에 한 줄만 남는다). 〔판〕
  - S3 3막: (방향) 인물을 잇는 판 ㄷ에서 아버지의 판에서 남은 마지막 빚을 제 이름으로 갚는 판을 맡기고 집안 장부를 닫는다 — ㉨ 끝 표시(`debt_kept` 있음 / 없음) 사본 둘(BACKLOG 130-8). 209(끝) — `data/commissions/variants/prudenza_lesson.tres` · `data/commissions/variants/prudenza_lesson_kept.tres`(319일차 — 의뢰인 · 아고스티노 × 첫 피 · 끝 표시 `knot.debt`로 갈리는 사본). 〔판〕
  - S4 엔딩 뒤: (방향) 집안 문패에 동생 이름 곁에 제 이름을 새겨 단다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: ㉠의 끝 판에서 동생 대신 제 이름을 의뢰서에 쓰고 집안의 판을 청한다 — 말리기만 하던 누이가 처음 제 이름을 건다. 복선은 `data/commissions/story/circuit_prudenza.tres` 사연 끝의 "의뢰서 이름 칸에는 동생 이름을 썼습니다. 먼저 쓴 이름은 지웠고요"(101이 세움). 106이 `data/commissions/chains/letter_4.tres`에서 풀었다 — 의뢰인 이름 칸이 "자노비의 누이 프루덴차"에서 "프루덴차"로 바뀌고, 해냄 · 못 해냄 모두 "의뢰서엔 제 이름이 남았다"로 닫는다. 〔판〕
- 나오는 판: `data/commissions/story/circuit_prudenza.tres` · `data/commissions/chains/letter_1.tres` · `data/commissions/chains/letter_2.tres` · `data/commissions/chains/letter_3.tres` · `data/commissions/chains/letter_4.tres` · `data/story/chapter_08.tres`(증인 줄) · `data/story/chapter_11.tres`(증인 줄) · `data/commissions/chains/debt_1.tres` · `data/commissions/chains/debt_2.tres` · `data/commissions/chains/debt_3.tres` · `data/commissions/chains/debt_4.tres`(130) · `data/commissions/variants/prudenza_lesson.tres` · `data/commissions/variants/prudenza_lesson_kept.tres`(319일차 — 의뢰인)

## pasqua
- 이름: 파스콰 — 「여관 안주인 파스콰」 · 연계 의뢰인(㉡ 판관의 여관)
- 겉의 바람: 판관 이레네가 묵는 동안 여관을 흠 없이 꾸려 "판관이 묵은 집"으로 이름을 올리는 것 — 그 이름값을 해치는 손님들의 시비는 판으로 빨리 끝낸다. ㉡의 첫 판 `data/commissions/chains/inn_1.tres`가 칼 맡김 시비를 마당의 외투 한 줄로 끝내려 한다. 〔판〕
- 속의 필요: 여관에 든 손님이 누구든 제 발로 무사히 떠나는 것. 칼 찬 손님을 싫어해 문간에서 칼을 맡기라 하지만, 판관이 묵는 집에는 칼 든 손님이 더 꼬인다. `data/commissions/chains/inn_1.tres`의 문간 선반이 그것이다. `data/commissions/variants/pasqua_shelf.tres` 둘째 문단이 그 속을 판의 조건(첫 피 — 얼굴은 두고)으로 말한다. 〔판〕
- 장점이 곧 약점: 너그러움. 아끼지 않는 밥과 말이 손님을 다시 오게 하고, 같은 너그러움이 들은 말을 아끼지 못하게 한다 — "판관 이레네가 밤마다 칼을 닦는다"는 말을 처음 흘린 입이 그녀다. `data/commissions/chains/inn_3.tres`의 사연이 그 말이 제 입에서 나갔음을 인정한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 성문 곁 여관을 꾸려 왔고, 1막의 판들은 손님들이 옮기는 말로만 들었다. 첫 판 `data/commissions/chains/inn_1.tres`(88일차)가 그 여관에서 선다. 〔판〕
  - S1 막간: 1막에 서지 않는다 — 판관 이레네가 묵을 곳을 찾는다는 말에 2층 끝방을 고치고 문간에 칼 맡기는 선반을 들인다. 같은 `data/commissions/chains/inn_1.tres`의 선반이 그것이다. 〔판〕
  - S2 2막: (방향) 88일차부터 ㉡ — 여관에서 번지는 시비를 판으로 맡기고, 한 판에서는 딸의 혼례 손님을 이 여관에 묵게 했던 조반나가 식탁에서 첫 피에서 끝난 혼사를 이야기한다(판관 이레네는 그 말을 들었다는 말로만 선다). 106(끝)이 셋을 세웠다 — 88일차 `data/commissions/chains/inn_1.tres`(코르넬리아 · 몸통 스침도) · 100일차 `data/commissions/chains/inn_2.tres`(마르치아 · 첫 피 종 뒤) · 121일차 `data/commissions/chains/inn_3.tres`(로산나 · 무장 해제, 해냄 표시 `inn_kept`). 돌려보내면 ㉡이 닫히고 밤 이야기는 거리에 남는다. 〔판〕
  - S3 3막: (방향) 칙령의 날 광장으로 가는 구경꾼들의 칼을 여관 문간에 맡아 두고, 판이 끝난 뒤에야 돌려준다. 〔노트만 → 221〕
  - S4 엔딩 뒤: (방향) 판관이 떠난 뒤에도 2층 끝방을 비워 두고, 그 밤 이야기는 끝내 옮기지 않는다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 들은 말을 아끼지 않던 그녀가 제 돈으로 판을 맡겨, 밤 이야기를 듣고 "칼 닦는 판관"을 놀이로 올리겠다며 여관에 눌러앉은 가면 놀이패의 로산나의 칼을 떨구게 하고(`data/commissions/chains/inn_3.tres`, 사용자 결정 ② — 노트의 이름 없는 떠돌이 칼잡이를 있는 상대로 세움), 그 이야기를 다시는 하지 않겠다고 문간 선반에 적어 건다 — 제 입이 연 소문을 제 손으로 막는다. 복선은 ㉡ 첫 판 `data/commissions/chains/inn_1.tres` 사연에 둔 "말은 손님이 옮기지요, 저는 들은 대로 전할 뿐이에요"(제 입을 탓하지 않던 사람). 〔판〕
- 나오는 판: `data/commissions/chains/inn_1.tres` · `data/commissions/chains/inn_2.tres` · `data/commissions/chains/inn_3.tres` · `data/commissions/variants/pasqua_shelf.tres`

## modesto
- 이름: 모데스토 — 「인쇄공 모데스토」 · 연계 의뢰인(㉢ 인쇄소의 낱장)
- 겉의 바람: 칙령 초안과 결투 낱장을 남보다 먼저 찍어 거리에 내는 것 — 니노가 베낀 조문이 필경실을 나서기 무섭게 그의 판 위에 오른다. 첫 판 사연이 "필경실에서 나온 칙령 초안을 이 도시에서 맨 먼저 찍은 게 나요"로 말한다. 〔판〕
- 속의 필요: 찍은 글이 사람을 다치게 하지 않는 것. 젊어서 서둘러 찍은 낱장 하나가 두 집 사이에 결투를 불렀고, 그 뒤로 그는 낱장 끝에 제 이름을 넣지 않는다. 셋째 판 사연이 "젊어서도 서둘러 찍은 낱장 하나가 두 집에 칼을 뽑게 했소"로 드러낸다. 〔판〕
- 장점이 곧 약점: 빠름. 먼저 찍는 손이 "기록되는 판"을 거리에 가장 먼저 알리고, 같은 손이 틀린 낱장도 가장 먼저 퍼뜨린다 — 고칠 틈은 늘 찍은 뒤에야 온다. 셋째 판 사연 "고칠 틈은 늘 찍은 뒤에야 오는구려". 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 장부 · 계약서 같은 길드 일감만 찍으며 결투 낱장에는 손대지 않았다(첫 판 해냄 한마디가 "조례 고친 뒤로" 일감이 곱이라 해 그 전을 비친다). 〔판〕
  - S1 막간: 5장 조례 고침이 거리에 붙자 다시 결투 낱장을 찍기 시작하고, 칙령 소문에 일감이 곱으로 는다 — 첫 판 해냄 한마디 "조례 고친 뒤로 결투 낱장 일감이 곱이라". 〔판〕
  - S2 2막: 145일차부터 ㉢ — 그가 찍은 낱장이 산드로의 도제들을 칙령에 맞선 패로 잘못 적어 다툼이 서고(`data/commissions/chains/leaflet_1.tres`), 니노가 제 사본과 견주어 틀린 줄을 짚는다(`data/commissions/chains/leaflet_3.tres`). 돌려보내면 ㉢이 닫히고 틀린 낱장은 고쳐지지 않은 채 벽에 남는다. 118 끝 — 10장 증인 줄(`leaflet_kept`, ㉢ 끝 판을 해낸 손만 — "법정 문간에 서서 판이 끝날 때까지 낱장에 찍을 글을 골랐다") · 소식 `data/story/news/leaflet_posted.tres`(178일차 안팎). 〔판〕
  - S3 3막: 13장 열쇠 `data/commissions/story/signs_modesto.tres` 에서 떠돌이 키멘티의 '마지막 끝 판' 낱장을 맡았다가 미리 찍지 않고, 그 판을 이 가게에 맡겨 판이 끝난 것을 제 눈으로 본 뒤에야 활자를 짠다(207, 관중 앞에서 — 구경꾼이 모인 판, 끝 글은 `data/story/chapter_13.tres`). 〔판〕
  - S4 엔딩 뒤: (방향) 니노가 적는 판의 장부를 해마다 한 권으로 묶어 찍는다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 늘 이름 없이 찍던 그가 고친 낱장 끝에 처음 제 이름을 찍고, 산드로의 도제들이 지나는 길목마다 제 손으로 붙이고 다닌다 — 숨던 손이 틀린 것을 제 이름으로 진다(`data/commissions/chains/leaflet_4.tres`, 해냄 · 못 해냄 · 부분 모두 "길목마다 내 손으로 붙이고 오겠소"). 복선은 `data/commissions/chains/leaflet_1.tres` 사연의 "찍은 놈 이름은 어디에도 없소, 그게 장사요". 〔판〕
- 나오는 판: `data/commissions/chains/leaflet_1.tres` · `data/commissions/chains/leaflet_3.tres` · `data/commissions/chains/leaflet_4.tres` · `data/commissions/variants/modesto_playbill.tres` · 13장 열쇠 `data/commissions/story/signs_modesto.tres` · `data/story/chapter_13.tres`(끝 글 셋)

## concetta
- 이름: 콘체타 — 「광장 노점상 콘체타」 · 연계 의뢰인(㉣ 마른 장날)
- 겉의 바람: 결투 날이 곧 장날이던 광장에서, 칙령 소문에 말라 버린 장을 다시 세우는 것 — 베아트리체가 끝을 보지 않는 판을 광장에 팔기 시작하자 그 판 둘레에 누구보다 먼저 좌판을 편다 — 117 `data/commissions/variants/beatrice_show.tres` 첫 문단의 이름. 〔판〕
- 속의 필요: 장이 결투 없이도 서는 것. 칼 구경에 몰린 사람들이 좌판은 보지도 않고 지나가는 것을 여러 해 보아 왔다. 첫 판 사연 "사람들이 칼만 보고 좌판은 안 본다니까요". 〔판〕
- 장점이 곧 약점: 손님 끄는 솜씨. 구경거리로 사람을 모으는 너스레가 마른 장에 사람을 다시 부르고, 같은 솜씨가 그녀를 판을 부르는 쪽에 세운다 — 판이 서야 장이 서는 셈에 그녀도 묶여 있다. 셋째 판 사연 "남의 다툼 판값까지 대는 제가 우습지요. 판이 서야 장이 서니". 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 1막의 결투 날마다 광장 귀퉁이에서 구운 밤과 끈을 팔았고, 판에는 이름이 오르지 않았다 — 첫 판 사연 "광장 귀퉁이에서 군밤이랑 끈 파는 콘체타예요". 〔판〕
  - S1 막간: 5장 조례 고침 뒤 광장의 판이 줄자 장날이 비고, 좌판 자리를 내놓을지를 셈한다 — 첫 판 사연 "좌판 자리를 내놓을까 셈하던 참이에요". 〔판〕
  - S2 2막: 140일차부터 ㉣ — 외상을 판으로 갚자는 바르톨로를 세우고(`data/commissions/chains/marketday_1.tres`), 좌판 자리를 두고 실비오와 다투다 값으로 끝나지 않자 둘이 같은 판을 맞은편에서 지켜본다(`data/commissions/chains/marketday_2.tres` — 실비오의 사연 끝 "콘체타 씨는 맞은편에서, 저는 이쪽에서 같은 판을 보겠습니다"). 돌려보내면 ㉣이 닫히고 그 장날은 빈 채 지나간다. 118 끝 — 소식 `data/story/news/market_quiet.tres`(㉣을 해낸 손, 180일차 안팎 — 칼 구경 없는 장날의 좌판). 〔판〕
  - S3 3막: (방향) 연계 ㉭에서 낭독의 종이 울리는 날마다 좌판을 걷던 그녀가 종 전에 끝나는 판을 맡기고, 종이 울려도 좌판을 펴 둔 채 구경꾼보다 장꾼이 먼저 오는지 센다. 〔노트만 → 213〕
  - S4 엔딩 뒤: (방향) 결투 날이 아닌 장날이 광장 달력에 처음 적힌다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 구경꾼을 불러 장을 세우던 그녀가 ㉣의 끝 판을 "구경꾼 없는 새벽 판"으로 청하고, 그날 장이 판의 구경 없이도 서는지를 제 노점으로 잰다 — 제 솜씨를 스스로 내려놓는 쪽이라 뜻밖이고, 결투 없이도 서는 장이라는 속과는 맞는다. 복선은 `data/commissions/chains/marketday_1.tres`의 푸념 "사람들이 칼만 보고 좌판은 안 본다니까요". 판은 `data/commissions/chains/marketday_4.tres`(종 전 첫 피, 종 70초 — 해냄 · 못 해냄 모두 "종 치고 온 사람들이 … 여느 장날 반은 돼요"). 〔판〕
- 나오는 판: `data/commissions/chains/marketday_1.tres` · `data/commissions/chains/marketday_2.tres` · `data/commissions/chains/marketday_3.tres` · `data/commissions/chains/marketday_4.tres` · 이름으로만 `data/commissions/variants/beatrice_show.tres` · `data/commissions/variants/concetta_stall.tres`(197일차 — 의뢰인)

## nofri
- 이름: 노프리 — 「포도밭 소작인 노프리」 · 연계 의뢰인(㉤ 포도밭의 물길)
- 겉의 바람: 법정에 갈 돈 없이 윗밭과의 물길 다툼을 판으로 끝내는 것 — 칙령이 오면 소작인의 다툼은 갈 곳이 없다. 첫 판 사연이 "칙령 전에 판을 맡기려고 포도 두 해 값을 모았습니다"로 말한다. 〔판〕
- 속의 필요: 땅 주인 앞에서 제 몫을 제 입으로 말하는 것. 비가 세 번 와도 물꼬 앞에서 한마디 못 한 해가 여럿이다. 셋째 판 사연이 "이번엔 종이 울리면 제 몫도 말하겠습니다"로 다가서고, 끝 판 사연이 "제 몫을 제 입으로 말하겠습니다"로 드러낸다. 〔판〕
- 장점이 곧 약점: 참음. 가문 해를 버틴 끈기가 밭을 지켜 왔고, 같은 끈기가 말할 때를 넘겨 작은 물꼬 다툼을 이웃 밭 셋이 얽힌 다툼으로 키웠다. 첫 판 사연 "한마디 못 했더니 아랫밭 둘까지 얽혔습니다"가 약점으로, 셋째 판 "참는 거라면 제가 잘합니다"가 쓸모로 뒤집힌다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 성 밖 언덕 포도밭에서 땅 주인의 몫을 떼고 남은 물로 한 해씩 버텼다. 〔판〕
  - S1 막간: 1막에 서지 않는다 — 가문 여름에 윗밭이 물길을 막자, 칙령이 오기 전에 판을 맡길 돈을 포도 두 해 값으로 모은다(`data/commissions/chains/vineyard_1.tres`). 〔판〕
  - S2 2막: 152일차부터 ㉤ — 땅 주인 쪽이 산 칼(디아만테 · 람베르토)과 판을 서고(`data/commissions/chains/vineyard_1.tres` · `data/commissions/chains/vineyard_3.tres` · `data/commissions/chains/vineyard_4.tres`), 한 판에서는 라파엘레가 칼 없이 웅덩이를 파 강 다툼을 셈한 이야기와 빨래터와의 약조(아침 물은 빨래터가 먼저)를 그에게 들려준다(`data/commissions/chains/vineyard_2.tres`). 돌려보내면 ㉤이 닫히고 그는 그해도 물꼬 앞에서 참는다. 〔판〕
  - S3 3막: (방향) 칙령의 날 광장에 가지 않고 윗밭 사람과 함께 물꼬 둑을 쌓는다 — 판 대신 삽으로 끝나는 다툼. 〔노트만 → 221〕
  - S4 엔딩 뒤: (방향) 반으로 나눈 물길로 거둔 첫 포도주 한 통을 이 가게 문간에 두고 간다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 이긴 판 뒤 땅 주인 앞에서 처음 제 몫을 입 밖에 내는데, 그 몫이 물길의 반이다 — 물꼬를 다 열 수 있게 된 날 윗밭에 절반을 남긴다. 끝 판 `data/commissions/chains/vineyard_4.tres`의 해냄 · 못 해냄 한마디가 모두 이 몫을 말한다. 복선은 `data/commissions/chains/vineyard_1.tres` 사연의 "물은 위에서 내려와도 비는 두 밭에 다 옵니다"와 `data/commissions/chains/vineyard_2.tres`의 라파엘레 웅덩이 셈. 〔판〕
- 나오는 판: `data/commissions/chains/vineyard_1.tres` · `data/commissions/chains/vineyard_2.tres` · `data/commissions/chains/vineyard_3.tres` · `data/commissions/chains/vineyard_4.tres` · `data/commissions/variants/nofri_harvest.tres`(224일차 — 의뢰인)

## cataldo
- 이름: 카탈도 — 「뱃사공 카탈도」 · 연계 의뢰인(㉥ 나루의 셈)
- 겉의 바람: 나루 삯 다툼에서 이기는 것 — 큰 배 쪽이 빈첸차의 항구 의뢰소에 판을 맡겨 삯을 올리려 하자, 그는 이 가게에 판을 맡긴다. 첫 판 사연이 "큰 배 쪽이 항구 의뢰소에 판을 맡겨 나루 삯을 올리겠다 하오"로 말한다. 〔판〕
- 속의 필요: 나루를 건너는 사람은 누구든 같은 삯을 내는 것. 상인이든 순례자든 칼 찬 손님이든 삯 통 앞에서는 한 줄이다. 첫 판 사연이 "영주가 타든 순례자가 타든 삯은 같소"로, 끝 판 사연이 "오늘은 아무도 삯을 안 내오"로 드러낸다. 〔판〕
- 장점이 곧 약점: 공평. 같은 삯을 고집하는 공평함이 나루 사람들의 믿음을 사고, 같은 고집이 아무와도 반 걸음을 타협하지 못하게 해 다툼마다 판까지 간다. 둘째 판 `data/commissions/chains/ferry_2.tres`가 놀이패의 반 삯 앞에서 "반 삯 한 번이면 나루 삯이 무너지오"로 보인다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 강 아래 나루에서 삯 통 하나로 배를 몰며 성 안의 판들은 건너편 이야기로만 들었다. 〔판〕
  - S1 막간: 1막에 서지 않는다 — 5장 조례 고침이 항구에는 닿지 않아, 빈첸차의 의뢰소가 여전히 끝까지 가는 판을 받는 것을 나루에서 본다(`data/commissions/chains/ferry_1.tres`). 〔판〕
  - S2 2막: 155일차부터 ㉥ — 빈첸차의 의뢰소와 삯 다툼의 판을 서고(`data/commissions/chains/ferry_1.tres` · `data/commissions/chains/ferry_2.tres` · `data/commissions/chains/ferry_4.tres`), 끝 판 무렵 베네데토가 이끄는 순례 행렬이 칼을 맡긴 우고를 앞세워 나루에 닿는다(`data/commissions/chains/ferry_3.tres` 177일차 세관 앞 — 건넘은 187일차 끝 판). 돌려보내면 ㉥이 닫히고 삯은 큰 배 쪽 셈대로 오른다. 〔판〕
  - S3 3막: (방향) 칙령의 날 하루 내내 같은 삯으로 양쪽 강가 사람을 실어 나른다 — 판을 보러 가는 사람도, 판을 피해 가는 사람도. 〔노트만 → 221〕
  - S4 엔딩 뒤: (방향) 빈첸차의 간판과 마주 보는 자리에 새 삯표를 걸고, 순례철 줄을 하나 더 적는다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 순례 행렬을 삯 없이 건네고, 그날 하루는 상인에게도 큰 배 사람에게도 삯을 받지 않는다 — 같은 삯을 끝까지 지킨 셈이 "모두에게 없음"이었다. 끝 판 `data/commissions/chains/ferry_4.tres` 사연이 "오늘은 삯 통을 엎어 두었소"로 말한다. 복선은 `data/commissions/chains/ferry_1.tres` 사연의 "영주가 타든 순례자가 타든 삯은 같소". 〔판〕
- 나오는 판: `data/commissions/chains/ferry_1.tres` · `data/commissions/chains/ferry_2.tres` · `data/commissions/chains/ferry_3.tres` · `data/commissions/chains/ferry_4.tres` · `data/commissions/variants/cataldo_line.tres`(217일차 — 의뢰인)

## domenico
- 이름: 도메니코 — 「칼집 장인 도메니코」 · 연계 의뢰인(㉦ 마지막 칼집)
- 겉의 바람: 칙령이 오기 전에 공방의 마지막 칼집을 제값에 파는 것 — 칙령 뒤에는 칼집을 사러 올 손님이 없다고 셈한다. 첫 판 사연이 "칙령 소문에 주문이 끊겨, 마지막 하나를 걸작으로 짓는 중이오"로, 둘째 판 사연이 "칼집에 제값을 받으려면 끈 비단에 길드 표가 있어야 하오"로 말한다(`data/commissions/chains/lastsheath_1.tres` · `data/commissions/chains/lastsheath_2.tres`). 〔판〕
- 속의 필요: 칼집이 칼을 묶어 두는 물건으로 남는 것. 칼을 뽑기 전에 한 번 풀어야 하는 끈 매듭을 그는 칼집의 몸이라 부른다 — 이 가게의 칼집 끈과 맞물리는 실이다. 둘째 판 사연이 "매듭은 칼을 뽑기 전에 한 번 풀어야 하는 칼집의 몸이오. 이 가게 간판의 칼집 끈도 그렇게 매었더군"으로 드러낸다(`data/commissions/chains/lastsheath_2.tres`). 〔판〕
- 장점이 곧 약점: 고집. 칼집을 칼보다 귀하게 여기는 고집이 한 땀도 줄이지 않는 칼집을 짓고, 같은 고집이 그를 칙령 반대 쪽에 세운다 — 칼이 없으면 칼집도 없다는 셈에서 한 발도 나오지 않는다. 첫 판의 두 끝 한마디가 모두 "한 땀도 줄이지 않"는다고 말한다(끈으로 적혀도, 칼값 세를 물어도 — `data/commissions/chains/lastsheath_1.tres`). 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 성 안 공방에서 칼집만 지었고, 칼집마다 끈 매듭을 손님 손에 맞춰 따로 지었다. 첫 판 사연의 "성 안에서 칼집만 짓는 도메니코요"와 해냄 한마디의 "매듭을 세 번 고쳐 지었소"(`data/commissions/chains/lastsheath_1.tres`). 〔판〕
  - S1 막간: 1막에 서지 않는다 — 칙령 소문에 칼집 주문이 끊기자 마지막 하나를 걸작으로 짓기 시작한다(`data/commissions/chains/lastsheath_1.tres` 사연). 〔판〕
  - S2 2막: 190일차부터 ㉦ — 끈 비단을 "칼붙이"로 적은 세관(코르넬리아, 190일차 `data/commissions/chains/lastsheath_1.tres`), 길드 표를 두고 물음 여덟을 묻는 시험관(마르치아, 201일차 `data/commissions/chains/lastsheath_2.tres`), 칼과 한 벌로 사 가려는 큰 배 칼 장수가 판을 맡긴 항구 의뢰소(빈첸차, 208일차 `data/commissions/chains/lastsheath_3.tres` — 끝 판 `knot.lastsheath` · 해냄 `lastsheath_kept`)와 판을 선다. 돌려보내면 ㉦이 닫히고 마지막 칼집은 공방 벽에 걸린 채다(거절 한마디 "마지막 칼집은 공방 벽에 걸어 두겠소"). 〔판〕
  - S3 3막: (방향) 인물을 잇는 판 ㄹ — 넷째 판. 칙령을 앞두고 칼을 내려놓는 사람의 빈 칼집에 값 없이 끈을 매어 주는 판을 맡긴다 — 첫 문단이 ㉦ 끝 판 해냄 한마디를 받는다(`lastsheath_kept` 있음 / 없음 사본 둘, KNOWN_SHORT의 줄은 216이 지운다). 〔노트만 → 216〕
  - S4 엔딩 뒤: (방향) 이 가게의 칼집 끈을 새로 꼬아 카운터에 두고 간다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 마지막 칼집을 칼 없이, 끈을 매어 닫은 빈 칼집으로 판다 — 제값은 그대로 받고, 칼을 넣어 달라는 손님은 돌려보낸다. 칼보다 칼집을 귀하게 여기던 고집이 칼 없는 칼집에 값을 매긴다. 끝 판 `data/commissions/chains/lastsheath_3.tres`의 해냄 · 못 해냄 · 반쯤 한마디가 모두 빈 칼집을 제값에 판 것을 말한다. 복선은 `data/commissions/chains/lastsheath_1.tres` 사연의 "칼집은 칼을 넣으려고 짓는 게 아니오, 묶어 두려고 짓는 거요"와 끝 판 사연의 "칼을 뽑으려는 손은 끈부터 풀어야 하오". 〔판〕
- 나오는 판: `data/commissions/chains/lastsheath_1.tres` · `data/commissions/chains/lastsheath_2.tres` · `data/commissions/chains/lastsheath_3.tres`

## ricciarda
- 이름: 리차르다 — 「과부 리차르다」 · 연계 의뢰인(㉧ 과부의 첫 피)
- 겉의 바람: 칙령이 어서 오는 것. 남편을 끝을 본 판에 잃었으니 이 성에서 칼이 다툼을 가리는 날이 끝나기를 바란다 — 칙령 찬성 쪽의 옳음이 그녀의 입으로 선다. 첫 판 사연이 "칙령이 어서 붙었으면 해요"로 말하고, 끝 판의 해냄 한마디도 "칙령은 여전히 바라요"로 그대로 둔다(`data/commissions/chains/widow_1.tres` · `data/commissions/chains/widow_4.tres`). 〔판〕
- 속의 필요: 남편의 판을 누군가 끝까지 기억하는 것. 사람들은 그 판을 이긴 쪽의 이야기로만 옮기고, 남편이 왜 그 판에 섰는지는 아무도 묻지 않는다. 둘째 판의 해냄 한마디가 "남편 판이 왜 섰는지는 아무도 안 묻네요"로 비추고(`data/commissions/chains/widow_2.tres`), 끝 판 사연이 "남편 판은 첫 피에서 멈추지 못했어요"로 드러낸다(`data/commissions/chains/widow_4.tres`). 〔판〕
- 장점이 곧 약점: 단호함. 칼을 끊으려는 단호함이 남편의 통 공방과 도제를 홀로 지켜 왔고, 같은 단호함이 끝을 보지 않는 판까지 한데 막으려 한다 — 첫 피도 판이라며. 첫 판은 판 자체를 없애 달라는 청이고("피는 한 방울도 안 돼요" — `data/commissions/chains/widow_1.tres`), 둘째 판 사연이 "그래도 저는 붕대도 싫어요"로 약점을 말한다(`data/commissions/chains/widow_2.tres`). 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 1막 앞에 남편을 끝을 본 판에 잃었고, 그 뒤 통 공방을 제 이름으로 이어 왔다. 첫 판 사연의 "남편은 끝을 본 판에서 갔고"(`data/commissions/chains/widow_1.tres`). 〔판〕
  - S1 막간: 1막에 서지 않는다 — 공방 문에 "칼 든 손님 사절"을 걸어 둔 채 칙령이 붙을 날을 기다린다(`data/commissions/chains/widow_1.tres` 사연 "공방 문에 칼 든 손님 사절이라 써 붙였어요" — 5장 조례 고침 소식은 판의 글이 말하지 않는다). 〔판〕
  - S2 2막: 185일차부터 ㉧ — 첫 판에서는 학생들의 결투장을 받아 온 제 도제 대신 서서 상대(페루초)의 칼을 떨궈 판 자체를 없애 달라 맡기고(185일차 `data/commissions/chains/widow_1.tres`), 둘째 판에서는 도제를 넘기라는 통 길드와 피 없는 대련을 서며 타데오가 일찍 멈춘 판은 붕대 한 꾸러미로 끝난다고 판관 앞에서 말하고(198일차 `data/commissions/chains/widow_2.tres` — 상대는 가면 쓴 로산나), 셋째 판에서는 루치아가 제 이름을 건 과부의 도제 조항 청에 그녀 도제의 이름을 올린다(206일차 `data/commissions/chains/widow_3.tres` — 의뢰인은 루치아, 리차르다는 한마디로만). 끝 판은 211일차 `data/commissions/chains/widow_4.tres`(`knot.widow` · 해냄 `widow_kept`). 돌려보내면 ㉧이 닫히고 공방 문의 글은 그대로다(거절 한마디 "공방 문의 글은 그대로예요"). 11장 증인 후보(129가 고른다). 129 끝 — 11장 증인 줄(`widow_kept` 손: 맨 앞줄에서 칼이 멈추는 데까지 지켜보았다, `data/story/chapter_11.tres`). 〔판〕
  - S3 3막: (방향) 인물을 잇는 판 ㄹ에서 남편의 판이 섰던 자리에 도제를 데려가 그 판이 왜 섰는지를 처음부터 끝까지 들려주는 날, 그 자리의 다툼 하나를 이 가게에 맡긴다 — ㉧ 끝 표시(`widow_kept` 있음 / 없음) 사본 둘. 젬마(들으러 온 사람)와 거꾸로 닮은 손. 〔노트만 → 216〕
  - S4 엔딩 뒤: (방향) 통 공방 간판에 남편과 도제의 이름을 나란히 다시 건다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: 칙령을 바라는 그녀가 제 손으로 첫 피 의뢰를 청한다 — 남편의 판을 술자리 안줏거리로 삼는 젊은 칼잡이를 상대로, 끝을 보지 않고 멈추는 판을 제 눈으로 끝까지 지켜본다. 판을 막던 단호함이 판이 멈추는 자리를 보려는 쪽으로 돈다. 끝 판 `data/commissions/chains/widow_4.tres`(상대 자노비 — "이번엔 제 돈으로 판을 청할 거예요, 첫 피로요")의 해냄 · 못 해냄 · 반쯤 한마디가 모두 멈추는 판을 끝까지 본 것을 말한다. 복선은 `data/commissions/chains/widow_1.tres` 사연의 "첫 피는 판의 끝이 아니라 시작이었어요". 〔판〕
- 나오는 판: `data/commissions/chains/widow_1.tres` · `data/commissions/chains/widow_2.tres` · `data/commissions/chains/widow_3.tres`(의뢰인은 루치아) · `data/commissions/chains/widow_4.tres` · `data/story/chapter_11.tres`(증인 줄)

## gemma
- 이름: 젬마 — 상대 「젬마」(opponent_19) · 판관 이레네의 옛 판에서 진 쪽의 딸, 칙령 전에 그 판의 끝을 다시 청하러 온 결투사 · 말씨는 낮고 곧은 하오체, 묻는 말이 많고 어머니를 이름으로 부른다
- 겉의 바람: 칙령이 오기 전에 판관 이레네에게서 그 판의 끝을 받는 것 — 어머니가 끝을 본 판에서 진 그 자리를 제 칼로 다시 선다. 도전장을 숨기지 않고 붙은 칙령 곁 광장 벽에 붙이고, 그것을 베끼던 니노가 그녀를 처음 이 가게의 판에 세운다. 그녀의 옳음 — 끝을 본 판의 진 쪽은 기록에서 이름째 사라졌다. 〔판〕
- 속의 필요: 그 판이 왜 섰는지를 듣는 것. 끝을 청하는 것은 아무도 그 까닭을 말해 주지 않아서다 — 리차르다가 남편의 판을 도제에게 들려주려는 것과 거꾸로 닮은 손(들려줄 사람과 들으러 온 사람). 연계 ㉬에서 옛 판의 마지막 증인 울리바가 처음 말한다 — 두 결투사 모두 판을 산 두 집안의 대리였고, 판을 산 쪽은 그날 오지 않았다. 〔노트만 → 213〕
- 장점이 곧 약점: 곧음. 도전장을 숨기지 않고 붙이는 곧음이 광장과 니노의 믿음을 얻고, 같은 곧음이 둘러 묻지 못하고 칼로만 묻게 한다 — 물어도 대답이 없으면 끝을 청한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 어머니가 그 판에서 진 뒤 다른 도시의 외가에서 자랐다. 〔판〕 칼은 어머니의 옛 동무에게 배웠다(12장 뒤 소식 `data/story/news/gemma_teacher.tres` — 207). 〔판〕
  - S1 막간: 1막에 서지 않는다 — 칙령 초안이 도시마다 붙는다는 소문을 듣고, 판관의 순회가 어머니가 진 이 도시에 닿을 때를 기다려 외가의 도시를 떠나 온다. 되풀이 판 `data/commissions/variants/milliner_sleeve.tres`의 '먼 데서 온 칼잡이'가 비친다(칙령 · 판관은 연습 화면이 1막에도 열려 있어 말하지 않는다 — 202). 12장 열림 글의 "그날을 기다려"가 이 기다림을 적는다(`data/story/chapter_12.tres`, 3249). 〔판〕
  - S2 2막: 2막에 서지 않는다 — 어머니가 진 곳이 이 도시의 옛 결투장 터인 것은 알았으나, 사람을 보내 떼어 본 이 도시의 공증 장부에는 진 쪽의 줄이 지워져 있었다. 〔판〕
  - S3 3막: (방향) 12장 열쇠에서 니노의 의뢰로 이 가게와 처음 맞서고(끌어내기 — 첫 얼굴, 203), 14장 열쇠에서 판관이 맡긴 첫 피를 받고(211), 연계 ㉬에서 그 판이 왜 섰는지를 듣는다. 〔노트만 → 213〕
  - S4 엔딩 뒤: (방향) 외가의 도시로 돌아가기 전, 어머니가 대리로 섰던 이 도시의 첫 피 판 하나를 이 가게에 맡기는 되풀이 판(엔딩 뒤 꼬리의 자리). 〔노트만 → 222〕
- 한 번의 놀라움: ㉬의 끝 판에서 대답을 들은 그녀가, 끝을 청하던 도전장을 거두되 숨기지 않고 판관 이레네에게 제 손으로 돌려준다 — 칙령으로 막지 않은 판관에게, 칙령 없이 거둔 도전장으로 답한다. 복선은 12장 열쇠 `data/commissions/story/posted_nino.tres` 사연에서 니노가 전하는 한마디 "숨기지 않고 붙였으니 거둘 때도 그러겠대요". 〔노트만 → 213〕
- 칼과 사연: 곧은 칼(바랜 풀빛 — 옷의 한 색 바랜 산호빛과 따로). 예비 1.8로 늘 길고 같은 박에, 길은 둘이다 — 칼끝을 앞으로 내민 채 머물다 그대로 오는 내민 칼(쥐고만 막으면 열리지 않고 끝 칼을 새로 받아넘겨야 틈이 난다)과 빈 손을 펴 보이고 칼을 곧게 세워 한 줄을 위에서 아래로 내리긋는 세운 칼(막은 채 끝까지 따라가면 크게 열리고, 도중에 떼었다 누르면 뚫린다). 묻는 칼에는 대답을, 청하는 칼에는 끝까지 받아 줌을 — 곧음이 정직하게 돌려주되, 한 가지 손 버릇으로는 둘 다를 열지 못한다. 자노비의 거울이다(자노비는 크게 든 칼에 다시 올리고 이어 오는 칼을 끝까지 쥐지만, 젬마는 세워 든 칼을 끝까지 쥐고 내민 칼에 새로 누른다). 1단부터 내민 칼이 둘을 한 번 잇고 2단부터 길이 일곱, 4단부터 높이를 뽑고 5단부터 셋을 잇는다. 버릇 '붙어서 두 번 버티면 끝을 청한다 — 오른 허리에서 가운데 위로 곧게 두 번'은 마주 선 채 대답 없는 사람에게 둘러 묻지 않는 곧음이다. 1단은 12장(203)부터, 2단부터 276 · 302 · 328 · 354일차. 〔판〕
- 나오는 판: `data/opponents/opponent_19.tres`(상대 파일 — 연습 화면, 1단부터) · `data/story/chapter_12.tres`(12장 열림 · 끝 글) · 12장 열쇠 `data/commissions/story/posted_nino.tres` · `data/commissions/variants/milliner_sleeve.tres`(일정 밖 · 연습 화면) · `data/story/news/gemma_teacher.tres` · `data/story/chapter_13.tres`(갈래 둘)

## chimenti
- 이름: 키멘티 — 상대 「키멘티」(opponent_20) · 떠돌이 끝 칼잡이, 마지막 철의 끝 판을 사러 도시를 도는 사람 · 말씨는 구경꾼을 부르는 큰 말, 저를 남처럼 부른다("키멘티가 왔소")
- 겉의 바람: 끝 판의 마지막 수를 제 이름에 다는 것 — 칙령이 끝을 보는 판을 금하기 전 마지막 끝 판의 이긴 쪽으로 이름이 남는 것. 광장에 구경꾼을 모아 판값을 대고 상대를 사는 사람이지, 누구의 칼도 아니다. 13장 열쇠 `data/commissions/story/signs_modesto.tres` 에서 모데스토에게 "이름은 크게, 판은 작게" 찍은 낱장을 맡긴다. 〔판〕
- 속의 필요: 칼 말고 설 자리 — 칙령 뒤의 제 자리. 그의 옳음 — 칼로만 산 사람은 칙령 뒤 갈 곳이 없다. 16장 열쇠에서 자노비의 '첫 피까지'를 받은 뒤에야 처음 그 말을 한다. 〔노트만 → 218〕
- 장점이 곧 약점: 보여 주는 솜씨. 구경꾼을 모으는 칼이 그를 철마다 먹여 살렸고, 같은 솜씨가 그를 끝 판에만 묶는다 — 구경꾼은 끝을 보러 온다(13장 끝 글 `data/story/chapter_13.tres`). 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 다른 도시들의 끝 판을 사며 돌았고, 칙령 초안이 붙는 도시마다 한 철 먼저 떠났다(12장 뒤 소식 `data/story/news/chimenti_season.tres`). 〔판〕
  - S1 막간: 1막에 서지 않는다 — 이 도시의 조례 소식을 듣고도 오지 않았다(끝 판이 남은 도시만 돈다). 되풀이 판 `data/commissions/variants/ines_crowd.tres`의 '판이 큰 도시만 돈다던 사람'이 비친다(조례 · 판관은 연습 화면이 1막에도 열려 있어 말하지 않는다 — 206). 13장 열림 글 `data/story/chapter_13.tres` 의 '끝 판이 남은 도시만 돌던'이 판으로 올렸다(207). 〔판〕
  - S2 2막: 2막에 서지 않는다 — 항구 의뢰소가 간판의 '끝까지'를 지웠다는 말을 듣고 마지막 철을 이 도시로 잡는다(빈첸차 ㉥ 끝 판과 맞물림 — 13장 열림 글 `data/story/chapter_13.tres`). 〔판〕
  - S3 3막: (방향) 13장 열쇠에서 광장에 구경꾼을 모아 마지막 끝 판을 청하다 이 가게와 관중 앞에서 맞서고(첫 얼굴 — 13장 열쇠 `data/commissions/story/signs_modesto.tres`, 207 끝), 16장 열쇠에서 자노비의 '첫 피까지' 도전장에 다리를 내준다. 〔노트만 → 218〕
  - S4 엔딩 뒤: (방향) 첫 피 판을 구경꾼 앞에 세우는 흥행꾼으로 철마다 도시를 돌다, 이 가게에 그 판의 상대를 사러 오는 되풀이 판(엔딩 뒤 꼬리의 자리). 〔노트만 → 222〕
- 한 번의 놀라움: 16장 열쇠에서 다리에 첫 피를 받은 그가, '마지막 끝 판'으로 찍어 두었던 제 낱장을 모데스토에게 다시 찍게 한다 — 이번엔 판의 줄을 크게, 이름을 작게, 끝 대신 '첫 피까지'로. 복선은 13장 열쇠 `data/commissions/story/signs_modesto.tres` 사연의 "이름은 크게, 판은 작게"(207이 세움). 〔노트만 → 218〕
- 칼과 사연: 구경꾼 앞의 칼 「돌려 보이기」(짙은 공작 청록). 칼을 팔과 한 줄로 크게 돌려 보인 뒤에야 든다 — 길은 둘이다. 아래서 돌아 머리 위에 서는 다 보인 칼(내려치는 U — 막은 뒤 머리가 잠깐 열리고 받아넘기면 더 오래 열려 칼 든 손까지 칠 수 있으니 끝까지 보고 받는다)과 위에서 돌아 내려오며 찌르는 겨누는 칼(D — 내려오는 동안 가운데를 찌르면 맞받아 길이 끊긴다, 쥐고 막으면 짧은 틈에 찌르기가 닿는다). 돌림이 곧 예비라 읽는 눈이 있는 구경꾼에게는 그대로 보인다. 버릇 '한 바퀴 더 — 머리를 두 번 스치면 오른 아래에서 왼 위로 두 번 돌려 벤다'는 구경꾼이 다시 청하는 소리에 한 번 더 도는 보여 주는 솜씨다. 1단은 276일차부터, 2단부터 302 · 328 · 354 · 380일차. 몸은 로렌초의 것을 빌린다(206b가 제 몸으로 바꾼다). 〔판〕
- 나오는 판: `data/opponents/opponent_20.tres`(상대 파일 — 연습 화면, 1단부터) · 13장 열쇠 `data/commissions/story/signs_modesto.tres` · `data/story/chapter_13.tres`(열림 · 끝 글) · `data/story/news/chimenti_season.tres` · `data/commissions/variants/ines_crowd.tres`(일정 밖 · 연습 화면)

## bonaiuto
- 이름: 보나유토 — 「도전장 대서인 보나유토」(208이 세움) · 광장 서기 골목의 도전장 대서인, 연계 ㉪ 마지막 철의 도전장의 의뢰인 · 말씨는 또박또박한 서식의 말, 끝맺음마다 "이상"을 붙인다
- 예정: 208
- 겉의 바람: 마지막 철의 도전장을 남보다 많이, 한 자도 틀리지 않게 써서 대서 삯을 버는 것. 칙령에 날짜가 붙자 일이 몰린다. 그의 옳음 — 도전장은 골목의 칼을 판으로 모으는 글이다. 208(끝) — `data/commissions/chains/cartello_1.tres`. 〔판〕
- 속의 필요: 제가 쓴 도전장이 끝을 부르지 않는 것. 서식의 마지막 줄은 늘 "끝까지"였고, 그는 그 줄을 한 번도 제 손으로 고친 적이 없다. 208(끝) — `data/commissions/chains/cartello_1.tres` · `data/commissions/chains/cartello_2.tres`(끝 줄은 그대로) · `data/commissions/chains/cartello_4.tres`(처음 비움). 〔판〕
- 장점이 곧 약점: 서식. 한 자도 틀리지 않는 서식이 그를 믿게 하고, 같은 서식이 마지막 줄을 늘 그대로 베끼게 한다 — "서식은 내 것이 아니라 도시의 것이오". 208(끝) — `data/commissions/chains/cartello_1.tres`. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 광장 서기 골목에서 도전장 · 화해장을 대서해 왔다. 208(끝) — `data/commissions/chains/cartello_4.tres`(서기 골목). 〔판〕
  - S1 막간: 1막에 서지 않는다 — 5장의 조례 소식 뒤 화해장이 늘고 도전장이 줄었다. 208(끝) — `data/commissions/chains/cartello_1.tres`(조례 뒤로 끊겼던 도전장). 〔판〕
  - S2 2막: 2막에 서지 않는다 — 칙령 초안 소문에 "마지막 도전장"을 쓰러 오는 손님이 다시 늘었다. 208(끝) — `data/commissions/chains/cartello_1.tres`(칙령에 날짜가 붙자 다시 몰림). 〔판〕
  - S3 3막: (방향) 연계 ㉪에서 레안드로 · 실비오 · 피포가 받은 마지막 철의 도전장을 대신 써 준 사람으로 의뢰인에 선다 — 받은 쪽의 답장도 그가 쓴다. 208(끝) — `data/commissions/chains/cartello_1.tres` · `data/commissions/chains/cartello_2.tres` · `data/commissions/chains/cartello_3.tres` · `data/commissions/chains/cartello_4.tres`. 〔판〕
  - S4 엔딩 뒤: (방향) 첫 피 도전장의 서식을 새로 짜 서기 골목 벽에 붙인다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: ㉪의 끝 판에서, 마지막 줄을 늘 그대로 베끼던 그가 "끝까지"의 자리를 빈칸으로 둔 도전장을 처음 쓴다 — 받는 쪽이 채우게. 복선은 ㉪ 첫 판의 "서식은 내 것이 아니라 도시의 것이오"(208이 세움). 208(끝) — `data/commissions/chains/cartello_4.tres`(287일차 — 복선은 `data/commissions/chains/cartello_1.tres`). 〔판〕
- 나오는 판: `data/commissions/chains/cartello_1.tres` · `data/commissions/chains/cartello_2.tres` · `data/commissions/chains/cartello_3.tres` · `data/commissions/chains/cartello_4.tres`(의뢰인)

## tessa
- 이름: 테사 — 「칼 맡는 집 주인 테사」(208이 세움) · 칙령 앞에 칼을 내려놓는 사람들의 칼을 맡아 두는 집 주인, 연계 ㉫ 칼 맡기는 집의 의뢰인 · 말씨는 낮은 목소리, 맡은 칼마다 맡긴 날로 부른다("그 비 오던 날의 칼")
- 예정: 208
- 겉의 바람: 칙령 앞에 칼을 내려놓으려는 사람들의 칼을 맡아 삯을 받는 것 — 칼은 팔지 않고 칼집째 잠가 둔다. 그녀의 옳음 — 칼을 내려놓을 자리가 있어야 사람이 칼을 놓는다. 208(끝) — `data/commissions/chains/deposito_1.tres`. 〔판〕
- 속의 필요: 맡은 칼을 아무도 찾으러 오지 않는 것 — 찾으러 오는 칼은 다시 쓰일 칼이라고 믿는다. 208(끝) — `data/commissions/chains/deposito_2.tres`(해냄 한마디) · `data/commissions/variants/lorenzo_peg.tres`(해냄 한마디). 〔판〕
- 장점이 곧 약점: 약속. 맡긴 칼은 맡긴 사람에게만 돌려준다는 약속이 손님을 모으고, 같은 약속이 칼을 되찾으려는 빚쟁이 · 상속인과의 다툼을 부른다 — ㉫의 판들이 그 다툼이다. 208(끝) — `data/commissions/chains/deposito_2.tres`(빚쟁이의 판). 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 대장간 뒷방에서 수선 맡은 칼을 보관해 주던 대장장이의 딸이었다. 208(끝) — `data/commissions/chains/deposito_1.tres`(아버지 대장간 뒷방). 〔판〕
  - S1 막간: 1막에 서지 않는다 — 5장의 조례 소식 뒤 찾으러 오지 않는 수선 칼이 늘었다. 208(끝) — `data/commissions/chains/deposito_1.tres`(수선 칼을 찾는 사람이 끊김). 〔판〕
  - S2 2막: 2막에 서지 않는다 — 2막 막간, 칙령에 날짜가 붙는다는 말에 뒷방을 '칼 맡는 집'으로 바꾸어 문을 연다. 208(끝) — `data/commissions/chains/deposito_1.tres`(맡기러 오는 집). 〔판〕
  - S3 3막: (방향) 연계 ㉫에서 바르톨로 · 브루노 · 로렌초가 칼을 맡기러 오는 길의 다툼을 이 가게의 판으로 맡긴다. 208(끝) — `data/commissions/chains/deposito_1.tres` · `data/commissions/chains/deposito_2.tres` · `data/commissions/chains/deposito_3.tres` · `data/commissions/variants/lorenzo_peg.tres`. 〔판〕
  - S4 엔딩 뒤: (방향) 찾으러 오지 않은 칼들 곁에, 첫 피 판에 하루씩 빌려주는 선반 하나를 둔다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: ㉫의 끝 판에서, 맡은 칼은 다시 쓰이지 않게 잠가 두던 그녀가 칼을 맡긴 사람에게 그 칼을 하루 빌려준다 — 끝을 보지 않는 판 하나를 위해서라면. 복선은 ㉫ 첫 판의 "맡은 칼은 칼집째 잠가요 — 다시 쓰일 일이 없게"(208이 세움). 208(끝) — `data/commissions/chains/deposito_3.tres`(291일차 — 복선은 `data/commissions/chains/deposito_1.tres`). 〔판〕
- 나오는 판: `data/commissions/chains/deposito_1.tres` · `data/commissions/chains/deposito_2.tres` · `data/commissions/chains/deposito_3.tres` · `data/commissions/variants/lorenzo_peg.tres`(의뢰인)

## uliva
- 이름: 울리바 — 「물장수 울리바」(213이 세움) · 옛 결투장 터 아래 골목의 늙은 물장수, 판관 이레네의 옛 판을 본 마지막 증인, 연계 ㉬ 옛 판의 증인들의 의뢰인 · 말씨는 느린 옛 이야기투, 같은 말을 두 번 한다
- 예정: 213
- 겉의 바람: 옛 판의 증인 명부에서 제 이름을 빼는 것 — 끝을 본 판의 증인이라는 이름이 평생 따라다녔다. 그녀의 옳음 — 증인은 본 것을 말할 뿐, 판을 옳게 만들지 않는다. 〔노트만 → 213〕
- 속의 필요: 그날 본 것을 처음부터 끝까지 말하는 것 — 아무도 묻지 않았다. 젬마가 처음 묻는다. 〔노트만 → 213〕
- 장점이 곧 약점: 무거운 입. 수십 년 아무에게도 옮기지 않은 입이 그녀를 믿을 만한 증인으로 남겼고, 같은 입이 그 판의 까닭을 젬마에게서도 오래 막는다. 〔노트만 → 213〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 옛 결투장 터 아래 골목에서 물을 팔며 살았다. 람베르토의 터와 담 하나를 둔 이웃이다. 〔노트만 → 213〕
  - S1 막간: 1막에 서지 않는다 — 5장의 조례 소식에도 골목의 물값은 그대로였다. 〔노트만 → 213〕
  - S2 2막: 2막에 서지 않는다 — 자노비가 터에 드나들기 시작하자 담 너머로 옛 절차의 낭독을 다시 듣는다. 〔노트만 → 213〕
  - S3 3막: (방향) 연계 ㉬에서 젬마 · 람베르토 · 바스티아노 사이에 서서 그 판이 왜 섰는지를 판 하나씩 말한다 — 두 결투사 모두 판을 산 두 집안의 대리였다. 〔노트만 → 213〕
  - S4 엔딩 뒤: (방향) 이 가게의 첫 피 판 하나에 증인으로 이름을 빌려준다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: ㉬의 셋째 판에서, 증인 명부에서 이름을 빼 달라던 그녀가 그 판의 사연 아래 증인 칸에 제 이름을 다시 쓴다 — "두 결투사 모두 대리였다"는 줄 바로 아래에. 복선은 ㉬ 첫 판의 "증인은 이름을 빌려줄 뿐이오 — 그날 내 이름은 빌려준 것이오"(213이 세움). 〔노트만 → 213〕
- 나오는 판: 없음 — 213이 처음 세움

## jacopo
- 이름: 야코포 — 「종지기 야코포」(213이 세움) · 광장 종탑의 종지기(칙령 낭독의 종), 연계 ㉭ 칙령의 종의 의뢰인 · 말씨는 큰 목소리에 말끝을 흐린다(종 곁에서 귀가 어두워졌다)
- 예정: 213
- 겉의 바람: 칙령 낭독의 종을 제 손으로 치는 것 — 한 번도 늦은 적 없는 종지기의 자랑. 그의 옳음 — 종이 울리면 도시가 멈추고, 그 소리가 다툼을 끝낸다. 〔노트만 → 213〕
- 속의 필요: 종이 판의 끝이 아니라 시간을 알리는 소리로 들리는 것 — 옛날 광장의 종은 끝을 본 판마다 울렸다. 〔노트만 → 213〕
- 장점이 곧 약점: 정확한 박. 한 번도 늦지 않은 종이 그를 믿게 하고, 같은 정확함이 종 전에 끝나지 않은 판을 기다려 주지 않는다 — ㉭의 판이 종 전에 끝나야 하는 까닭. 〔노트만 → 213〕
- 바뀜의 궤적:
  - S0 1막: 1막에 서지 않는다 — 광장 종탑에서 장날 · 미사 · 판의 끝을 알려 왔다. 〔노트만 → 213〕
  - S1 막간: 1막에 서지 않는다 — 5장의 조례 소식(고쳐졌든 남았든)에도 판의 끝 종은 그대로 쳤다. 〔노트만 → 213〕
  - S2 2막: 2막에 서지 않는다 — 칙령 초안이 붙자 낭독의 종 줄을 새로 꼬았다. 〔노트만 → 213〕
  - S3 3막: (방향) 연계 ㉭에서 낭독의 종이 울리기 전에 끝나야 하는 판들을 맡긴다 — 마테오 · 콘체타 · 조반나가 종소리에 맞춰 선다. 〔노트만 → 213〕
  - S4 엔딩 뒤: (방향) 첫 피 판이 끝날 때 치는 짧은 종 하나를 정한다. 〔노트만 → 엔딩 뒤〕
- 한 번의 놀라움: ㉭의 끝 판에서, 한 번도 늦지 않던 그가 처음 종을 늦게 친다 — 이 가게의 판이 끝난 뒤에 울린 종이 '끝'이 아니라 '시간'이 되게. 복선은 ㉭ 첫 판의 "내 종은 기다려 주지 않소"(213이 세움). 〔노트만 → 213〕
- 나오는 판: 없음 — 213이 처음 세움
