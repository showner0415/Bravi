# 인물 노트

## 쓰임

이름 있는 인물마다 겉과 속, 장점이 곧 약점인 성질, 막을 거치며 바뀌는 길, 한 번의 놀라움을 적는 작가 · 검토자용 노트다. 게임에는 실리지 않는다(2167). 판의 글(사연 · 한마디 · 흥정 · 정산 줄 · 소식 · 장 글)이 정본이다. 노트는 그 글이 지금 무엇을 보이고 무엇을 아직 안 보이는지, 다음 어느 판이 그것을 보일지를 적는다. 기준은 docs/story/expansion-2026-12-05.md "입체적 인물"의 넷이고, 꼴은 계획 093 결정 2192다. 새 인물을 세우는 계획은 노트를 먼저 쓴다.

파일이 30KB를 넘는다. 한 사람만 볼 때는 ^## <id>를 Grep해 그 머리부터 다음 머리 앞까지만 읽는다.

## 꼴

- 머리: 사람마다 하나, id는 아스키 소문자와 밑줄만. 다른 머리는 한글로 쓴다.
- 칸의 차례: 이름 · 겉의 바람 · 속의 필요 · 장점이 곧 약점 · 바뀜의 궤적 · 한 번의 놀라움 · (상대만) 칼과 사연 · 나오는 판. 콜론 뒤를 비우지 않는다. 궤적은 아래 줄 다섯(S0 1막 · S1 막간 · S2 2막 · S3 3막 · S4 엔딩 뒤)이 다 있고 비지 않는다.
- 보임 표시(줄 끝, 거북등 괄호 안): 판 = 지금 판의 글에서 읽힌다 / 비침 = 한 줄 암시뿐 / 노트만 → 계획 = 아직 판에 없고 그 계획(번호, 또는 097 · 3막)이 보인다. 겉 · 속 · 장점이 곧 약점 · 놀라움 · 칼과 사연 · S0~S4 줄에 붙는다. 계획별로 모으면 배정이 된다(T424).
- 백틱: 궤적 · 놀라움 · 나오는 판 줄의 백틱에는 데이터에 있는 플래그와 판 경로만 둔다. 아직 없는 플래그 · 판은 백틱 없이 "094가 더함"처럼 쓴다. 코드가 남기는 표시(놓침 · 미룸 · 닫힘 · 서장 · 부상)와 장의 열림 · 끝남 표시는 쓰지 않는다.
- 되풀이 의뢰인의 S1~S4 줄에는 판 경로를 백틱으로 쓰지 않는다. 그 줄의 경로가 단계 수다(2194). 새 사본을 만든 계획이 그때 경로를 백틱으로 적는다.
- 거절: 되풀이 판(날 목록 · 꼬리의 의뢰)이나 플래그 없는 이야기를 돌려보내면 남는 데이터 플래그가 없다. 연계 판을 돌려보내면 그 연계가 닫힌다(코드의 표시뿐). 궤적 줄은 거절한 손이 어느 길로 가는지를 적는다.
- S2~S4는 "(방향)"으로 시작하는 한 줄이다. 097(2막 로드맵) · 3막 로드맵이 고칠 수 있다. 1막의 사실(지금 데이터)과 어긋나는 방향은 쓰지 않는다.
- 예정 머리: 이름 줄과 예정 줄 둘. 그 계획이 다른 칸을 채우고 갈래를 바꾼다.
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
- 다음 묶음은 제 id를 여기 더하고, 노트를 이 파일의 끝에 넣는다.

## bartolo
- 이름: 바르톨로 — 상대 「바르톨로」(opponent_01) · 되풀이 상대
- 겉의 바람: 이겨서 체면을 세우는 것. 걸핏하면 결투장을 내고, 아버지 칼을 찾자 들떠서 아무에게나 또 낸다. 〔판〕
- 속의 필요: 아버지의 빚과 이름을 제 손으로 갚고 칼을 내려놓아도 되는 자리. 결투로 번 돈이 다 아버지 빚으로 가서 남의 삯을 떼먹는다는 것은 누이의 한 줄로만 비친다. 〔비침〕
- 장점이 곧 약점: 놓지 않는 손. 막혀도 다시 휘두르고 떨어진 칼을 고쳐 쥐는 끈기가 아버지 칼을 되찾게 했고, 같은 손이 결투질과 빚을 놓지 못하게 묶는다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 염색장 웅덩이 둑(`data/commissions/variants/raffaele_pond.tres` — 제 결투장)과 벌통 곁 포도밭(`data/commissions/variants/hive_hireling.tres` — 포도밭 주인의 삯을 받고 나섬)에서 상대로 선다. 품삯 · 빨래 삯 · 모자값을 떼먹은 상대로 선다(`data/commissions/variants/first_blood_poor.tres` → `tomaso_helped`, `washer_done` 뒤의 `data/commissions/variants/washer_hand.tres`). 아버지 칼 연계에서 칼을 되찾고(`chain.fathers_sword.3`), 끝 판 `data/commissions/variants/sister_sword.tres`를 정산하면 결과와 상관없이 `knot.fathers_sword`가 선다. 끝 판을 거절하면 남는 데이터 플래그가 없다. 〔판〕
  - S1 막간: 늦은 단 하나가 날로 선다 — 8단 "끊어 베기"(opponent_01의 tier_8, 38일차 — 매듭 이야기 37일차 바로 뒤, 플래그와 무관해 모든 손에 온다). 이어 베기 셋 뒤에 칼을 고쳐 쥐는 긴 박(1.0초)이 끼고 마지막 베기가 아래까지 온다(빠르게가 아니라 결이 다르게, T113 그대로). 꼬리에서는 바르톨로 판이 이네스 사본보다 먼저 오므로 까닭의 첫 귀띔은 단 하루 전, 매듭 `data/commissions/variants/sister_sword.tres`의 정산 한마디에 있다 — 해냄(`sister_sword_kept`)이면 "밤엔 마당에서 베다가 끊고 칼을 다시 쥐네요" / 부분 · 못 해냄(`knot.fathers_sword`만)이면 "아버지 칼이 무거워 베기가 길어진대요". 이네스의 throw_match 사본 첫 문단이 같은 짝을 이어 말한다. 꼬리의 나머지 셋(feather_cut · first_blood · throw_bet)은 첫 문단을 바꾸지 않는다. 셋째 갈래(`chain.fathers_sword.3` 없음 — 연계를 돌려보내 칼을 못 찾은 손 — "결투장을 하도 내고 다니더니 막혀도 한 박을 더 이어요")와 매듭을 거절했거나 38일차까지 못 만난 손(`knot.fathers_sword` 없음)의 까닭은 79일차부터 막간 꼬리(tail_b1~7)의 이네스 자리에서 S0 대신 서는 같은 판 사본 `data/commissions/variants/throw_match_s1_late.tres`의 첫 문단이 싣는다(096c — 판 · 조건은 S0과 같고 사연만 다르다). 38~78일차에는 그 손들이 여전히 S0만 본다 — 의뢰에 날 칸이 없어 남은 틈(BACKLOG 096c-1, 판 S-L-1 ④). 그 손들도 카운터의 "이어 베기 8단"으로 단이 오른 것은 본다. 87일차, `knot.fathers_sword` 손에서 포목상 에밀리오의 한 번뿐인 판 상대로 선다 — 아버지 칼에 맬 칼띠 감을 외상으로 받는다(`data/commissions/variants/draper_belt.tres`). 남는 것: 버릇 "막히면 큰 베기", 외상 · 품삯 판의 상대 자리. 〔판〕
  - S2 2막: (방향) 칙령이 사적인 결투를 막으려 하자 결투로 빚을 갚던 그가 루도비코의 "옛 끝을 보는 판" 쪽에 기운다. 누이가 그를 붙든다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 아버지 칼을 찬 채 구경꾼 줄에서 끝내 뽑지 않는다. 놓지 않던 손이 처음으로 칼자루를 놓고 버틴다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 떼먹었던 삯을 갚으러 토마소 · 넬라를 찾는 의뢰인으로 카운터에 선다. 〔노트만 → 3막〕
- 한 번의 놀라움: 체면 때문에 싸우던 사람이 진 판에 웃는다 — `data/commissions/chains/fathers_sword_3.tres` 정산 "지고도 웃더군". 복선은 `data/commissions/throw_match.tres` "한 번만 이기면 … 그만둘 거예요"(그를 채우는 것은 이긴 판이 아니라 아버지 칼로 끝까지 낸 판이었다). 〔판〕
- 칼과 사연: 이어 베기(청록). 한 번 들면 멈추지 않는 베기가 놓지 않는 성미와 같다. 버릇 "막히면 큰 베기"는 누이 · 토마소 · 넬라 · 클라라가 사연마다 "성질을 못 이기고"로 귀띔한다. 단은 4~11일차에 다 오르고 머물다가, 38일차에 늦은 단 하나(8단 끊어 베기 — 아버지 칼을 되찾은 뒤의 박)가 선다. 〔판〕
- 나오는 판: `data/commissions/variants/first_blood_poor.tres` · `data/commissions/variants/washer_hand.tres` · `data/commissions/chains/fathers_sword_3.tres` · `data/commissions/variants/sister_sword.tres` · `data/commissions/variants/throw_match_s1_kept.tres` · `data/commissions/variants/throw_match_s1_failed.tres` · `data/commissions/variants/raffaele_pond.tres` · `data/commissions/variants/hive_hireling.tres` · `data/commissions/variants/draper_belt.tres` · 꼬리에서 상대로만: throw_match · feather_cut · first_blood · throw_bet · `data/story/chapter_05.tres` · `data/commissions/variants/redirect_serafina_kept.tres` · `data/commissions/variants/redirect_serafina_failed.tres` · `data/commissions/variants/redirect_serafina_declined.tres`

## ines
- 이름: 이네스 — 「바르톨로의 누이 이네스」 · 되풀이 의뢰인
- 겉의 바람: 오라버니가 결투질을 그만두는 것. 져 주기 · 모자 떨구기 · 칼 떨구기로 그 길을 하나씩 막는다. 〔판〕
- 속의 필요: 오라버니의 뒷수습에서 놓여나 제 이름으로 사는 것. 사연마다 "제가"(제가 판을 잡았어요 · 제가 숨겨 볼게요)가 이어지지만 저를 위한 청은 아직 한 번도 없다. 〔비침〕
- 장점이 곧 약점: 몰래 지키는 손. 오라버니가 모르게 판을 짜는 꼼꼼함이 그를 다치지 않게 하고, 같은 비밀이 그를 아이로 두고 그녀를 묶는다("오라버니는 아무것도 몰라요"). 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 꼬리의 `data/commissions/throw_match.tres` · `data/commissions/variants/sister_hat.tres`로 되풀이하고, 아버지 칼 연계를 연다(`data/commissions/chains/fathers_sword_1.tres` → `chain.fathers_sword.1`). 끝 판 `data/commissions/variants/sister_sword.tres`(`chain.fathers_sword.3` 뒤)를 정산하면 `knot.fathers_sword`. 꼬리 판을 거절하면 남는 플래그가 없고, 끝 판을 거절하면 매듭도 서지 않는다. 〔판〕
  - S1 막간: 꼬리 판(throw_match · sister_hat)의 사본으로 갈린다(꼬리에서 S0 바로 뒤에 선다). 갈림: 해냄 = `sister_sword_kept`(sister_sword의 해냄 — 충족도 70 넘음) → `data/commissions/variants/throw_match_s1_kept.tres` · `data/commissions/variants/sister_hat_s1_kept.tres` / 못 해냄 = `knot.fathers_sword` 있음 · `sister_sword_kept` 없음 → `data/commissions/variants/throw_match_s1_failed.tres` · `data/commissions/variants/sister_hat_s1_failed.tres` / 거절 = 둘 다 없음 → S0 판이 그대로 돈다("제가 숨겨 볼게요" 뒤에도 같은 부탁이 온다 — 거절을 가를 데이터 플래그는 두지 않았다). 79일차부터 막간 꼬리에서는 그 자리에 `data/commissions/variants/throw_match_s1_late.tres`가 선다 — 같은 부탁에 오라버니의 "막혀도 한 박을 더"를 귀띔하고 "한 번만 이기면 그만둘 거라고 저는 아직 믿어요"로 잇는다(096c). 거절의 S2는 097. 부분(칼은 떨궜는데 피를 봄 — "또 이를 갈아요")은 엔진의 해냄 문턱 아래라 못 해냄 쪽에 든다 — 못 해냄 사본은 칼이 어디 있는지 단정하지 않고 "그날 뒤로 … 이를 갈며"로 잇는다. 해냄이면 빈 칼집의 오라버니와 처음 터놓고, "이번엔 오라버니도 알아요"라며 져 주기 대신 대련을 청한다(몰래 짜던 판의 반대는 양쪽이 다 아는 판이다). 못 해냄이면 결투장을 더 내는 그를 위해 "마지막으로" 한 번 더 져 달라 한다 — 뒷수습이 깊어진다. 두 사본의 첫 문단이 오라버니의 바뀐 박(바르톨로 8단)을 귀띔한다. 남는 것: 피를 보지 말라는 조건, 첫 문단의 오라버니 버릇 귀띔, 그녀의 "제가". 〔판〕
  - S2 2막: (방향) 칙령이 오면 법정에 갈 돈이 없는 집의 다툼은 갈 곳을 잃는다(2166 ③). 칼을 싫어하던 그녀가 끝을 보지 않는 판을 지키는 쪽의 말을 한다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 앞에서 처음으로 저를 위한 의뢰를 든다. 오라버니가 아니라 제 다툼이다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 의뢰서의 이름에서 "바르톨로의 누이"가 빠지고, 오라버니와 나란히 빚 장부를 들고 온다. 〔노트만 → 3막〕
- 한 번의 놀라움: 결투질을 막으려던 사람이 제 손으로 결투를 산다 — `data/commissions/chains/fathers_sword_1.tres` "그 전에 제가 판을 잡았어요". 복선은 `data/commissions/throw_match.tres`(봐준 티 없이 지게 해 달라 — 결과를 몰래 짜는 사람). 〔판〕
- 나오는 판: `data/commissions/throw_match.tres` · `data/commissions/variants/sister_hat.tres` · `data/commissions/chains/fathers_sword_1.tres` · `data/commissions/variants/sister_sword.tres` · `data/commissions/variants/throw_match_s1_kept.tres` · `data/commissions/variants/throw_match_s1_failed.tres` · `data/commissions/variants/sister_hat_s1_kept.tres` · `data/commissions/variants/sister_hat_s1_failed.tres` · `data/commissions/variants/throw_match_s1_late.tres` · `data/story/chapter_05.tres`

## clara
- 이름: 클라라 — 「모자 장인 클라라」 · 되풀이 의뢰인
- 겉의 바람: 모자값과 손님. 깃털 · 소매 · 가면처럼 남의 것 하나만 떨궈 제 가게 앞을 되찾는 것. 〔판〕
- 속의 필요: 대리인 뒤가 아니라 제 이름으로 서는 것. 조합 법도대로라면 칼도 제가 들어야 한다는 걸 안다. `data/commissions/chains/lace_2.tres` 해냄 한마디 '칼은 제가 들었어야 해요'. 〔판〕
- 장점이 곧 약점: 조심성. "살갗은 안 돼요, 제가 곤란해져요"가 판을 깔끔하게 하고, 같은 조심이 거절할 때마다 그녀를 뒷문 · 덧문으로 물러서게 한다. lace_2의 '당번만 아니었으면 모른 척했을 거예요'. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 첫 주의 `data/commissions/feather_cut.tres`(바르톨로의 깃털), 꼬리의 `data/commissions/variants/milliner_hold.tres`, 이야기 `data/commissions/variants/rival_milliner.tres`(건너편 베아트리체와 법도의 겨룸). 되풀이 판은 남기는 플래그가 없어 해냄 · 못 해냄 · 거절이 다음 판을 가르지 않는다. 로산나의 되풀이 판 `data/commissions/variants/clara_mask.tres`는 꼬리 6 · 7의 문 자리에서 34일차부터 선다 — 문은 사육제 끝 판의 표시 `knot.carnival`이고, 문이 안 선 손에게는 같은 자리에 milliner_hold의 사본 `data/commissions/variants/milliner_hold_pre_mask.tres`가 선다(079b 2271). 레이스 연계 둘째 판(`chain.lace.2`)에서 조합 당번으로 베아트리체를 같은 법도로 따진다 — 해냄(이김을 물림) · 못 해냄(진 쪽) · 반쯤(법도를 어김) 모두 그녀가 사흘을 선다. 〔판〕
  - S1 막간: 고리는 clara_mask의 사본이다. 갈림: 해냄 = `clara_mask_kept` → `data/commissions/variants/clara_mask_s1_kept.tres` / 못 해냄 = `clara_mask_done`(정산 표시)만 → `data/commissions/variants/clara_mask_s1_failed.tres` / 거절 = 둘 다 없음(S0 판이 그대로 돈다). 못 해냄 사본을 다시 해내면 `clara_mask_kept`가 서서 다음부터 해냄 사본이 선다(되찾음). 해냄이면 구경꾼 몇이 제 가게 모자를 써 보고 산 뒤, 계단의 판을 쫓지 않고 제 가게 앞으로 부른다. 사연의 "뒷문"이 "앞문"이 되고 "제가 곤란해져요"가 한 번 빠진다(맨얼굴 · 가면이 벗겨진 순간에 대한 구경꾼의 반응은 로산나의 놀라움 — 사육제 끝 판의 몫이라 말하지 않는다). 못 해냄이면 덧문을 내린 날이 늘어 한마디가 더 물러선다. 남는 것: 살갗을 금하는 조건, 로산나 상대, 머리(가면) 유효타. clara_mask 묶음 셋은 꼬리 6 · 7의 문 자리에 서고 문은 `knot.carnival`이다(079b 2271 — 34일차부터). 〔판〕
  - S2 2막: (방향) 칙령이 조합의 옛 법도(대리 겨룸)까지 막으려 하자, 법도를 피하던 그녀가 오히려 끝을 보지 않는 겨룸을 지키는 쪽에 선다. 〔노트만 → 097〕
  - S3 3막: (방향) 기록되는 판에서 대리인을 세우되 의뢰서와 증인 칸에 제 이름을 적는다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 사육제마다 가게 앞 계단이 구경판이 되고, 그 판의 모자를 그녀가 댄다. 〔노트만 → 3막〕
- 한 번의 놀라움: 법도의 겨룸을 대리로 이겨 맞수 베아트리체가 사흘 망신을 서게 된 날, 곤란을 피하던 그녀가 "법도대로면 제가 칼을 들었어야 했어요"라며 대리로 얻은 이김을 물리고 사흘을 제가 선다 — 처음 제 이름으로 선다. 법도의 겨룸을 대리로 이긴 날 곤란을 피하던 그녀가 '법도대로면 칼은 제가 들었어야 해요'라며 이김을 물리고 사흘을 제가 선다 — `data/commissions/chains/lace_2.tres` 해냄 한마디(080 2277 — rival_milliner에 표시를 더하지 않고 같은 법도의 겨룸인 이 판에 둠). 복선은 `data/commissions/variants/rival_milliner.tres`의 거절 줄 "법도대로라면 제가 직접 칼을 들어야 하는데"(그녀는 처음부터 대리가 법도에 어긋남을 안다)와 못 해냄 줄 "사흘 동안 제가 고개를 숙이고 다녀야겠네요"(그 사흘의 무게를 안다). 〔판〕
- 나오는 판: `data/commissions/feather_cut.tres` · `data/commissions/variants/clara_mask.tres` · `data/commissions/variants/clara_mask_s1_kept.tres` · `data/commissions/variants/clara_mask_s1_failed.tres` · `data/commissions/variants/milliner_hold.tres` · `data/commissions/variants/milliner_hold_pre_mask.tres` · `data/commissions/variants/milliner_hold_s1_done.tres` · `data/commissions/variants/rival_milliner.tres` · `data/commissions/chains/lace_2.tres`

## gasparo
- 이름: 가스파로 — 「노름꾼 가스파로」 · 되풀이 의뢰인(궂은일)
- 겉의 바람: 판돈과 배당. 져 주기 · 머리에 줄 · 세 번 넘어뜨리기, 무엇이든 판으로 건다. 〔판〕
- 속의 필요: 제가 걸었던 사람이 끝까지 서는 것을 보는 것. 첫 판부터 바르톨로 쪽에 걸었다. 제 옳음은 노름판도 셈이 맞아야 한다는 것 — 판을 깎을 때도 약속한 몫은 치른다. `data/commissions/variants/bet_falls.tres` 못 해냄 '섰다면야 거기 건 놈들이 옳았소' — 제 판돈을 잃은 판에서도, 그 양반이 섰다면 선 쪽을 셈해 준다. 〔판〕
- 장점이 곧 약점: 판을 읽는 눈. 사람을 정확히 보고 걸지만, 정을 주어도 판돈의 말로만 한다("그 녀석이 지면 내 돈도 날아가니까"). `data/commissions/variants/customs_dice.tres` 부분 한마디 "셈이 깔끔하지 않소". 〔판〕
- 바뀜의 궤적:
  - S0 1막: 꼬리의 `data/commissions/variants/throw_bet.tres`(받으면 평판이 깎인다) · `data/commissions/variants/bet_head.tres`, 이야기 `data/commissions/variants/bet_falls.tres`는 남기는 플래그가 없다. 아버지 칼 연계의 둘째 · 셋째 판(`data/commissions/chains/fathers_sword_2.tres` → `chain.fathers_sword.2`, `data/commissions/chains/fathers_sword_3.tres` → `chain.fathers_sword.3`)에서 바르톨로의 칼값에 건다. 정산이면 결과와 상관없이 서고, 거절하면 연계가 거기서 닫힌다. 되풀이 판 `data/commissions/variants/bet_hand.tres`(우고 — 79일차부터 `knot.relic`이 선 손의 막간 꼬리 tail_b2 · b5에서 굴리엘모 판 자리, 문 없는 손은 같은 판 사본 `data/commissions/variants/bet_head_pre_hand.tres` — 096c)는 남기는 플래그가 없어 거절은 다음 판을 가르지 않는다. 한 번뿐인 판 `data/commissions/variants/customs_dice.tres`(72일차 — 순례철 성문 밖 판의 주사위 자루, 플래그 없음). 〔판〕
  - S1 막간: 갈림은 `knot.fathers_sword` · `sister_sword_kept`. 꼬리의 져 주기 판이 "바르톨로 쪽으로 걸었소"에서, 해냄(`data/commissions/variants/throw_bet_s1_kept.tres`)이면 "판이 또 떨군다에 몰렸을 때 그 녀석이 칼을 끝까지 쥐고 이긴다에 걸었소", 못 해냄(`data/commissions/variants/throw_bet_s1_failed.tres`)이면 "또 그 녀석이 이긴다에 걸었소"로 바뀐다(내기가 바르톨로의 승리를 품어 져 주기의 채점과 맞는다). 37일차부터. 거절 · 못 만난 손은 S0 판 그대로다. 〔판〕
  - S2 2막: (방향) 칙령으로 광장 노름판이 먼저 마른다. 루도비코의 끝을 보는 판에 붙는 판돈을 보고 그가 처음으로 걸기를 거절한다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 배당판을 쥐고 판관의 칼이 떨어지되 꺾이지 않는다에 건다 — 정확히 읽은 마지막 판. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 노름판을 접고 바르톨로 남매의 빚 장부를 셈해 주는 사람으로 가게에 들른다. 〔노트만 → 3막〕
- 한 번의 놀라움: 노름꾼이 남의 집 칼값을 마련하려 판을 짠다 — `data/commissions/chains/fathers_sword_2.tres`. 복선은 `data/commissions/variants/throw_bet.tres`(첫 판부터 바르톨로 쪽에 크게 걸었다). 〔판〕
- 나오는 판: `data/commissions/variants/throw_bet.tres` · `data/commissions/variants/bet_head.tres` · `data/commissions/variants/bet_falls.tres` · `data/commissions/chains/fathers_sword_2.tres` · `data/commissions/chains/fathers_sword_3.tres` · `data/commissions/variants/bet_hand.tres` · `data/commissions/variants/customs_dice.tres` · `data/commissions/variants/throw_bet_s1_kept.tres` · `data/commissions/variants/throw_bet_s1_failed.tres` · `data/commissions/variants/bet_head_pre_hand.tres`

## bruno
- 이름: 브루노 — 상대 「브루노」(opponent_02) · 되풀이 상대 · 퇴역병 · ④에서 의뢰인
- 겉의 바람: 광장에서 무시당하지 않는 것. 빵 무게 · 모자 · 춤 · 전당포의 칼을 비웃고는 따지는 사람에게 칼을 뽑는다. 〔판〕
- 속의 필요: 군대에서 돌아와 잃은 쓸모와 자리. 실컷 휘두르게 받아 주면 지고도 웃고 가고, 군모를 떨군 뒤에도 주워 들고 자리에 앉는다. 〔비침〕
- 장점이 곧 약점: 병사의 버팀. 밀려도 자리를 지키는 고집이 그를 버티게 하고, 같은 고집이 회관의 군모 · 벌통 언덕의 담뱃대처럼 남의 자리에 눌러앉게 한다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 첫 판 `data/commissions/variants/close_baker.tres` 뒤, 짝 판의 편에 따라 다른 얼굴로 다시 선다 — `sided_baker`면 `data/commissions/variants/return_baker.tres`(나눔 줄의 아이를 밀침), `sided_hatter`면 `data/commissions/variants/return_hatter.tres`(진열대에 침). 짝 판을 거절하면 다시 서는 판도 없다. 아버지 칼 연계의 첫 판(`chain.fathers_sword.1`)과 길드 회관 · 벌통 언덕의 이야기에서 상대로 선다. ④ 퇴역병 연계에서는 의뢰인이 되어 첫째 판(`data/commissions/chains/veteran_1.tres` — `chain.veteran.1`)과 셋째 판(`data/commissions/chains/veteran_3.tres` — `chain.veteran.3`)을 맡고, 연계의 끝은 `knot.veteran`(해냄이면 `veteran_kept`)이다. 〔판〕
  - S1 막간: 53일차에 늦은 단 하나(8단 둘레 휩쓸기 — 휩쓸던 칼이 한 바퀴를 돌아 처음 줄로). 까닭의 첫 귀띔은 52일차 매듭 `data/commissions/chains/veteran_4.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 '판 둘레를 돈 걸음대로 칼도 둥글게'), 오르솔라의 `data/commissions/variants/legs_only_s1_kept.tres`(`veteran_kept`) · `data/commissions/variants/legs_only_s1_failed.tres`(`knot.veteran`만)의 첫 문단이 잇는다. 매듭을 거절했거나 못 만난 손은 S0 그대로. 〔판〕
  - S2 2막: (방향) ④의 끝에서 광장의 질서를 맡은 그가 칙령의 2막에 결투를 말리는 쪽에 칼을 차고 선다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 판관의 판 둘레를 구경꾼에게서 지킨다. 처음으로 칼을 뽑지 않고 자리를 지킨다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 굴리엘모 빵집의 아침 줄에 서는 단골이 된다 — 군모 대신 빵 바구니. 〔노트만 → 3막〕
- 한 번의 놀라움: 피 한 방울에 칼을 거두고 밀친 아이에게 빵값을 물어 준다 — `data/commissions/variants/return_baker.tres` 정산. 복선은 `data/commissions/variants/close_baker.tres` "지고도 실컷 휘둘렀다며 웃고 갔습죠"(지는 것보다 무시당하는 것을 못 견딘다). 그 놀라움이 `data/commissions/chains/veteran_1.tres`의 골목 법("피 한 방울이면 시비를 거두는")으로 되받아 돌아온다 — 이번엔 그가 칼을 뽑지 못해 대리를 산다. 〔판〕
- 칼과 사연: 휩쓸기(포도주빛). 크게 쓸어 오는 칼은 진영에서 익힌 칼이고, 버릇 "다리를 두 번 스치면 다리를 베고 위로 치켜 올린다"는 남의 발은 밟아도 제 다리는 못 건드리게 하는 성미다. 사연은 `data/commissions/chains/veteran_3.tres`가 해산된 연대와 군적 문서로 칼과 군대를 처음 잇는다. 단은 4~11일차이고 53일차에 늦은 단 하나. 〔판〕
- 나오는 판: `data/commissions/variants/close_baker.tres` · `data/commissions/variants/return_baker.tres` · `data/commissions/variants/return_hatter.tres` · `data/commissions/chains/fathers_sword_1.tres` · `data/commissions/variants/guild_hat.tres` · `data/commissions/variants/hive_pipe.tres` · `data/commissions/chains/veteran_1.tres` · `data/commissions/chains/veteran_3.tres` · `data/commissions/chains/veteran_2.tres`(의뢰인은 오타비아 — 그녀의 판에 서는 사람) · 꼬리에서 상대로만: legs_only · `data/commissions/variants/legs_only_s1_kept.tres` · `data/commissions/variants/legs_only_s1_failed.tres` · `data/story/chapter_05.tres`

## guglielmo
- 이름: 굴리엘모 — 「제빵사 굴리엘모」 · 상대 「굴리엘모」(opponent_07)이자 의뢰인
- 겉의 바람: 빵 체면과 식지 않는 가마. 굴뚝 앞 간판 · 문 앞 소금 · 브루노의 칼을 칼로 가리되 "식기 전에!" 끝낸다. 〔판〕
- 속의 필요: 내일도 마주 볼 이웃으로 남는 것. 맞수를 넘어뜨려도 다치게 하지 말라 하고, 진 상대가 웃고 가기를 바란다("내일도 마주 보고 장사할 이웃입죠"). 〔판〕
- 장점이 곧 약점: 이웃의 넉살. 남은 빵을 거저 나누는 넉살이 그를 사랑받게 하고, 같은 넉살이 남의 사프란을 빵값 외상으로 쥐고 비단을 밀가루 손으로 주무르게 한다(실비오 · 에밀리오의 사연). 제 판에서도 `data/commissions/variants/close_baker.tres` 흥정 '모자라면 방앗간 외상에 얹습죠'. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 짝 판에서 편이 갈린다(`sided_baker` / `sided_hatter`). `sided_baker`면 `data/commissions/variants/return_baker.tres`로 다시 오고, `sided_hatter`면 `data/commissions/variants/after_hatter.tres`로 맞수의 일을 들고 온다(`baker_helped`). 둘 다 돌려보내면 남는 플래그가 없다. 레안드로의 `data/commissions/variants/noble_baker.tres`를 해내면 `story.oath_bent`(3장 갈래 글)이고, 3장 곁 이야기 `data/commissions/story/amends_leandro.tres`에서 그 레안드로를 받아 준다. ⑩ 끝 판(`knot.wedding`)에서 맏이의 혼례 아침, 문 앞 겨루기의 신랑 아버지 — 해냄이든 못 해냄이든 문을 연다(`data/commissions/chains/wedding_3.tres`). 신랑 큰아버지는 그의 형이다(이름 없음). 〔판〕
  - S1 막간: 67일차에 늦은 단 하나(7단 선 채 찍기 — 세 번 · 네 번 찍고도 물러서지 않는다, 꺾쇠가 없다). 까닭의 첫 귀띔은 66일차 매듭 `data/commissions/chains/wedding_3.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 '문 앞에선 치고도 선 채 버티겠답니다'). 이어 주는 사본은 아직 없다 — 그의 되풀이 판 `data/commissions/variants/bet_head.tres` · `data/commissions/variants/dance_shove.tres`가 규칙 갈래 R08f의 몫이라 그 뒤로(BACKLOG 096d2-1). 레안드로 판의 `story.oath_bent` 갈림은 이 단의 까닭으로 쓰지 않는다(096d2 2597). 〔판〕
  - S2 2막: (방향) 의뢰소들이 한편이 되는 2막에, 광장 판마다 빵을 나르는 이웃으로 끝을 보지 않는 판의 증인이 된다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 셈이 끝난 레안드로와 나란히 구경꾼 줄에 선다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 새벽 나눔 줄에 브루노 · 레안드로가 함께 선다 — 그가 갚아 준 셈들이 한 줄에 모인다. 〔노트만 → 3막〕
- 한 번의 놀라움: 맞수 베아트리체의 모자를 구긴 손을 제 빵값으로 갚아 준다("값은 제가 치릅죠, 이웃이니까") — `data/commissions/variants/after_hatter.tres`. 복선은 `data/commissions/variants/pair_baker.tres` "내일도 마주 보고 장사할 이웃입죠". 〔판〕
- 칼과 사연: 치고 빠지기. "뜨거운 데서 손 빼듯 뒤로 뛴다"(레안드로의 사연)는 화덕 앞의 걸음이고, 버릇 "붙어 있으면 셋째에 밀친다"는 밀대를 내미는 손이다. 넉살 좋은 사람이 물러설 때 긴 틈을 보인다. 단은 6~16일차이고 67일차에 늦은 단 하나. 〔판〕
- 나오는 판: `data/commissions/variants/after_hatter.tres` · `data/commissions/variants/close_baker.tres` · `data/commissions/variants/easter_feud.tres` · `data/commissions/variants/pair_baker.tres` · `data/commissions/variants/return_baker.tres` · `data/commissions/variants/noble_baker.tres` · `data/commissions/variants/pair_hatter.tres` · `data/commissions/variants/bet_falls.tres` · `data/commissions/story/amends_leandro.tres` · `data/commissions/chains/fathers_sword_2.tres` · `data/commissions/variants/saffron_hand.tres` · `data/commissions/chains/veteran_1.tres` · `data/commissions/chains/veteran_4.tres` · `data/commissions/chains/wedding_3.tres` · 꼬리에서 상대로만: bet_head · draper_apron · dance_shove

## beatrice
- 이름: 베아트리체 — 「모자 가게 베아트리체」 · 상대 「베아트리체」(opponent_06)이자 의뢰인
- 겉의 바람: 장사와 체면. 진열창 앞의 손님을 잡고, 외상 · 세는 미루고, 망신을 주거나 피하려 칼을 뽑는다. 〔판〕
- 속의 필요: "못된 이웃" 소리를 벗는 것. 광장의 말이 바뀌기를 바라 제가 이기게 져 달라고까지 한다. 〔판〕
- 장점이 곧 약점: 보여 주는 솜씨. 손님에게 남의 모자를 씌워 보이고 제 모자를 파는 수완이 가게를 살리고, 같은 수완이 외상 · 그을음 · 간판의 다툼마다 그녀를 못된 이웃으로 만든다. `data/commissions/chains/lace_4.tres` '창에 건 건 제 솜씨를 자랑하고 싶어서였어요' — 보여 주는 솜씨가 남의 레이스를 진열창에 걸어 잡혔다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 짝 판 `data/commissions/variants/pair_hatter.tres`에서 그녀 편(`sided_hatter`)이면 `data/commissions/variants/return_hatter.tres`로 다시 오고, 맞은편(`sided_baker`)이면 `data/commissions/variants/after_baker.tres`로 제 상대에게 져 달라 한다(`hatter_rematch`). 둘 다 돌려보내면 남는 플래그가 없다. 실비오의 판에서는 옛 조례를 읊다가 공청 소문에 첫 피로 물러서고, 도장 연계 둘째 판(`chain.dojo.2`)에서 마루를 다툰다. 레이스 연계에서 클라라의 겨룸 상대(`chain.lace.2`)로, 끝 판에서 의뢰인(`knot.lace`)으로 — 저택 집사의 주문이었음을 제 입으로 말한다. 〔판〕
  - S1 막간: 57일차에 늦은 단 하나(7단 내민 베기 — 늘 빈 고리로 내밀던 왼 위 첫 칸이 진짜로 온다). 까닭의 첫 귀띔은 56일차 매듭 `data/commissions/chains/lace_4.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 '처음 내민 칼에도 진짜를 섞겠다' — 남의 레이스를 진열창에 건 것이 제 솜씨 자랑이었다고 털어놓은 판), 클라라의 `data/commissions/variants/milliner_hold_s1_done.tres`(`knot.lace`)의 첫 문단이 잇는다. 매듭을 거절했거나 못 만난 손은 S0 그대로. 1막의 `hatter_rematch` 갈림은 이 단의 까닭으로 쓰지 않는다(096d2 2597). 〔판〕
  - S2 2막: (방향) 옛 조례를 읊던 입으로 끝을 보지 않는 판을 광장에 판다 — 구경거리를 파는 솜씨가 2막의 편이 된다. 〔노트만 → 097〕
  - S3 3막: (방향) 기록되는 판 앞에서 속임을 거두고 선다. 보여 주는 것과 파는 것이 처음 갈린다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 건너편 클라라와 진열창 하나를 나눈다. 〔노트만 → 3막〕
- 한 번의 놀라움: 대리인을 사서 제 상대로 세우고 져 달라 한다(평판까지 깎이는 판) — `data/commissions/variants/after_baker.tres`. 복선은 `data/commissions/variants/pair_hatter.tres` 반쯤 해냄의 줄 "저까지 못된 이웃 소리를 듣잖아요?". 〔판〕
- 칼과 사연: 속임 베기. 휘두르는 척을 섞는 칼은 남의 모자를 씌워 보이고 제 모자를 파는 손과 같다(클라라의 사연 "모자 고르듯 처음 내민 쪽을 덥석 막지 마세요"). 버릇 "소매를 두 번 스치면 챙 베기로 위를 두 번"은 모자 가게의 칼이다. 단은 5~15일차이고 57일차에 늦은 단 하나. 〔판〕
- 나오는 판: `data/commissions/variants/after_baker.tres` · `data/commissions/variants/pair_hatter.tres` · `data/commissions/variants/return_hatter.tres` · `data/commissions/variants/rival_milliner.tres` · `data/commissions/story/market_silvio.tres` · `data/commissions/chains/dojo_2.tres` · `data/commissions/chains/lace_2.tres` · `data/commissions/chains/lace_4.tres`(의뢰인) · `data/commissions/variants/draper_silk.tres` · `data/commissions/variants/easter_feud.tres` · `data/commissions/variants/pair_baker.tres` · `data/commissions/variants/silvio_band.tres` · 꼬리에서 상대로만: sister_hat · milliner_hold · `data/commissions/variants/milliner_hold_s1_done.tres` · usurer_hand · `data/story/chapter_02.tres`

## emilio
- 이름: 에밀리오 — 「포목상 에밀리오」 · 되풀이 의뢰인
- 겉의 바람: 이름과 값. 장터에서 더럽혀진 이름, 밀가루 손과 좀 핑계로 떼인 비단 값을 피 한 방울 · 한 줄로 받는 것. 〔판〕
- 속의 필요: 다음 장날에도 같은 사람들과 장사하는 것. 얼굴을 두라는 까닭이 늘 "다음 장날에도 마주쳐야 하니"다. 〔판〕
- 장점이 곧 약점: 바른 셈. "셈이 맞지 않소"의 엄격함이 장터의 믿음을 사고, 같은 엄격함이 흠 하나에도 값을 깎아 칼잡이와 이웃을 멀게 한다. `data/commissions/variants/draper_awning.tres`의 부분 한마디 "셈이 맞지 않소. 깎겠소". 〔판〕
- 바뀜의 궤적:
  - S0 1막: 첫날의 `data/commissions/first_blood.tres`(바르톨로), 꼬리의 `data/commissions/variants/draper_apron.tres`(굴리엘모), 이야기 `data/commissions/variants/draper_silk.tres`(베아트리체). 남기는 플래그가 없어 해냄 · 못 해냄 · 거절이 다음 판을 가르지 않는다. 되풀이 판 `data/commissions/variants/draper_gown.tres`(페루초 — 79일차부터 `knot.town_gown`이 선 손의 막간 꼬리 tail_b1 · b6에서 첫날 판 자리, 문 없는 손은 같은 판 사본 `data/commissions/variants/first_blood_pre_gown.tres` — 096c). 한 번뿐인 판 `data/commissions/variants/draper_awning.tres`(로산나 — 63일차, 플래그 없음). 〔판〕
  - S1 막간: 갈림은 `data/commissions/variants/draper_silk.tres`의 정산 표시 `draper_silk_done`과 해냄 표시 `draper_silk_kept`(096이 더함, 19일차부터). 해냄이면 `data/commissions/variants/draper_apron_s1_kept.tres`(장부를 접는 대신 베아트리체에게 외상을 다시 터 준 사람 — 세관이 영수증 없는 비단을 압류하고 세라피나가 맞은편 대리로 선다), 못 해냄이면 `data/commissions/variants/draper_apron_s1_failed.tres`(외상 장부를 접고 현금만 받는 사람)로 사본이 갈린다. 상대는 둘 다 04 세라피나. **거절한 손은 S0 그대로**(거절은 데이터 플래그를 남기지 못한다 — 결정 2243 · 2536). 79일차 뒤 한 번뿐인 판 `data/commissions/variants/draper_belt.tres`(87일차 — 놀라움). 〔판〕
  - S2 2막: (방향) 칙령이 장터의 다툼을 법정으로 보내려 하자, 다음 장날의 셈을 아는 그가 칼 없는 셈의 증인이 된다. 〔노트만 → 097〕
  - S3 3막: (방향) 흠 하나에 값을 깎던 그가 기록되는 판에서 처음으로 반쯤 해낸 판을 제값으로 치른다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 장터에서 바르톨로와 다시 마주쳐 첫날의 셈을 웃으며 닫는다. 〔노트만 → 3막〕
- 한 번의 놀라움: 장터에서 제 이름을 더럽혔던 바르톨로가 아버지 칼을 찾고 그에게 결투장을 내밀자, 칼집을 맨 낡은 띠를 보고 새 칼띠 감을 외상으로 대 준다 — 판의 결과와 상관없이(해냄 · 못 해냄 · 돌려보냄 모두). `data/commissions/variants/draper_belt.tres`(87일차, `knot.fathers_sword`가 있는 손에서만 — 칼을 되찾고 누이의 끝 판까지 치른 손, sister_sword의 결과는 묻지 않는다. 끝 판을 거절했거나 못 만난 손에는 서지 않는다 — 096c2 2569). 복선은 `data/commissions/first_blood.tres` "다음 장날에도 마주쳐야 하니"(그는 원수도 다음 장날의 손님으로 본다). 〔판〕
- 나오는 판: `data/commissions/first_blood.tres` · `data/commissions/variants/draper_apron.tres` · `data/commissions/variants/draper_silk.tres` · `data/commissions/variants/draper_gown.tres` · `data/commissions/variants/draper_awning.tres` · `data/commissions/variants/draper_apron_s1_kept.tres` · `data/commissions/variants/draper_apron_s1_failed.tres` · `data/commissions/variants/first_blood_pre_gown.tres` · `data/commissions/variants/draper_belt.tres`

## orsola
- 이름: 오르솔라 — 「무용 교사 오르솔라」 · 되풀이 의뢰인
- 겉의 바람: 제자들의 마당과 박자. 발을 밟고 · 밀치고 · 천막을 친 사람에게 "한 줄만, 군더더기 없이". 〔판〕
- 속의 필요: 춤이 칼과 같은 무게의 기예로 인정받는 것. 사범과 박자로 겨루고 그가 "제자들 박자를 다시 보겠대요"에 가장 기뻐한다. 〔판〕
- 장점이 곧 약점: 정확함. 군더더기 없는 박자를 요구하는 눈이 제자를 키우고, 같은 빠른 셈이 빚진 사범의 마루를 무도회장으로 빌리게 한다("마루가 놀면 빚도 안 줄어요"). `data/commissions/variants/dance_hall.tres`에서 같은 셈이 '마루가 놀면 빚도 안 줄잖아요'로 사범의 빚을 돕는다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 꼬리의 `data/commissions/variants/legs_only.tres`(브루노) · `data/commissions/variants/dance_shove.tres`(굴리엘모), 이야기 `data/commissions/variants/dance_beat.tres`(아고스티노) · `data/commissions/variants/dance_booth.tres`(코르넬리아), 도장 연계 둘째 판 `data/commissions/chains/dojo_2.tres`(`chain.dojo.1` 뒤 → `chain.dojo.2`). 연계 판을 거절하면 연계가 닫혀 `knot.dojo`가 서지 않고, 나머지 판의 거절은 남는 플래그가 없다. 〔판〕
  - S1 막간: 갈림은 `knot.dojo`(한 갈래 — 32일차부터). 있으면 `data/commissions/variants/dance_shove_s1_done.tres`(다시 문을 연 도장에 마루 대신 제자의 발 수업을 청하고, 사범 아고스티노의 칼 든 팔에 한 줄 — 상대 05), 없으면(도장 연계를 돌려보내 닫힌 손) S0 `data/commissions/variants/dance_shove.tres`가 그대로 돈다 — S0의 사연이 굴리엘모의 빵 수레 이야기라 사범 이야기를 이미 피한다. 79일차 뒤 한 번뿐인 판 `data/commissions/variants/dance_hall.tres`(90일차 — 놀라움). 〔판〕
  - S2 2막: (방향) 칙령의 2막에 대련을 춤의 박자로 보여 주는 광장 판을 짠다 — 끝을 보지 않는 칼을 구경꾼에게 가르치는 사람. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 제자들과 원을 그려 판의 자리를 지킨다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 무도회에서 칼 없는 결투를 춤으로 올리고, 아고스티노가 박을 친다. 〔노트만 → 3막〕
- 한 번의 놀라움: 도장이 다시 열린 뒤, 사범의 도장 마루를 빌리겠다고 다투던 그녀가 제 무도회장 마루를 사범의 공개 시합 자리로 내주고 제자들의 북으로 박을 맞춘다 — `data/commissions/variants/dance_hall.tres`(90일차, `knot.dojo`가 있는 손에서만, 해냄 · 못 해냄 모두 마루는 계속 내준다). 복선은 `data/commissions/chains/dojo_2.tres` '마루가 놀면 빚도 안 줄어요'(그녀는 마루를 소유가 아니라 쓰임으로 본다 — 이번엔 제 마루로 그 말을 되받는다). 〔판〕
- 나오는 판: `data/commissions/variants/legs_only.tres` · `data/commissions/variants/dance_shove.tres` · `data/commissions/variants/dance_beat.tres` · `data/commissions/variants/dance_booth.tres` · `data/commissions/chains/dojo_2.tres` · `data/commissions/variants/dance_shove_s1_done.tres` · `data/commissions/variants/dance_hall.tres` · `data/commissions/variants/legs_only_s1_kept.tres` · `data/commissions/variants/legs_only_s1_failed.tres`

## vittorio
- 이름: 비토리오 — 「대금업자 비토리오」 · 되풀이 의뢰인(궂은일)
- 겉의 바람: 빌려준 돈과 세를 받는 것. 사기꾼 소리 · 미룬 세 · 잡힌 도장을 칼로 셈한다. 〔판〕
- 속의 필요: 사람이 아니라 셈이 끝나는 것 — "나는 건물이 아니라 돈이 필요하오". 제 옳음은 빌린 돈을 갚아야 도시가 돈다는 것이다. 〔판〕
- 장점이 곧 약점: 솔직한 셈. "이자를 좀 세게 받긴 했지"를 숨기지 않아 거래가 깨끗하고, 같은 솔직함이 망신까지 값으로 매겨 늙은 사범의 머리를 노리게 한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 꼬리의 `data/commissions/variants/first_blood_usurer.tres`(로렌초 — 받으면 평판이 깎인다) · `data/commissions/variants/usurer_hand.tres`(베아트리체). 대련(`sparred_master`) 뒤의 `data/commissions/variants/dun_master.tres`를 맡으면 `dunned_master`가 서고 1장 사범의 갈래 글이 "빚쟁이 편"으로 바뀐다. 거절하면 그 플래그가 없어 1장 글은 "대련 상대"로 남는다. 도장 연계 셋째 판 `data/commissions/chains/dojo_3.tres`(`chain.dojo.2` 뒤 → `chain.dojo.3`). 꼬리 판의 거절은 남는 플래그가 없다. 되풀이 판 `data/commissions/variants/usurer_exam.tres`(마르치아 — 79일차부터 `knot.masterpiece`가 선 손의 막간 꼬리 tail_b3 · b7에서 로렌초 판 자리, 문 없는 손은 같은 판 사본 `data/commissions/variants/first_blood_usurer_pre_exam.tres` — 096c). 남기는 플래그가 없어 거절은 다음 판을 가르지 않는다. 〔판〕
  - S1 막간: 갈림은 `knot.dojo` 하나(한 갈래). 매듭이 있으면 공개 시합으로 빚을 덮은 셈을 기억하고, 꼬리의 `data/commissions/variants/usurer_hand_s1_done.tres`(베아트리체, 32일차부터)가 "판값으로 갚는 길"을 먼저 꺼내 구경 값을 세에서 빼 준다. `dunned_master`만 있는 손과 둘 다 없는 손(dun_master를 거절하거나 대련이 없어 못 만났고, 도장 연계도 닫힘)은 S0이 그대로 돈다 — S0의 "냉정한 셈"이 그 손에도 어긋나지 않는다(셋째 사본은 한 줄에 사본 둘까지의 꼴을 넘는다). 거절 = 플래그 없음, S0 그대로. 〔판〕
  - S2 2막: (방향) 칙령이 결투를 막으면 구경 값으로 빚을 갚는 길도 막힌다. 그가 칼 없는 판(대련)의 구경 값을 셈하는 쪽에 선다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 판관의 판에는 내기도 이자도 걸지 않는다 — 셈이 닿지 않는 판을 처음 인정한다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 이자를 낮춘 장부를 보이며 "돈이 급하면 언제든 오시오"를 다른 뜻으로 말한다. 〔노트만 → 3막〕
- 한 번의 놀라움: 도장을 빼앗으려던 대금업자가 건물 대신 광장의 공개 시합으로 빚을 덮자고 한다 — `data/commissions/chains/dojo_3.tres`. 복선은 `data/commissions/chains/dojo_2.tres` "비토리오는 대리끼리 칼로 정하래요"(그는 다툼을 판으로 셈하는 사람이다). 〔판〕
- 나오는 판: `data/commissions/variants/first_blood_usurer.tres` · `data/commissions/variants/usurer_hand.tres` · `data/commissions/variants/dun_master.tres` · `data/commissions/chains/dojo_3.tres` · `data/commissions/variants/usurer_exam.tres` · `data/commissions/variants/usurer_hand_s1_done.tres` · `data/commissions/variants/first_blood_usurer_pre_exam.tres` · `data/commissions/variants/first_blood_usurer_s1_kept.tres` · `data/commissions/variants/first_blood_usurer_s1_failed.tres`

## lorenzo
- 이름: 로렌초 — 상대 「로렌초」(opponent_03) · 되풀이 상대(빌려 쓰이는 칼) · ⑥에서 의뢰인
- 겉의 바람: 보이는 것. 남의 모자를 촌스럽다며 구기고, 굽 높은 장화로 부두를 드나들고, 다리 위에서 시비를 건다. 〔판〕
- 속의 필요: 빌려 쓰이는 칼이 아니라 제 칼로 배워 서는 자리. 건너편 의뢰소가 판마다 빌린 값을 셈한다는 줄과 "제대로 배우고 싶다나"로만 비친다. `data/commissions/chains/lace_1.tres`에서 처음 의뢰인으로 서서 '이번엔 내 돈으로 대리를 사겠소', `data/commissions/chains/lace_3.tres`에서 빌려 쓰이지 않은 제 칼로 한 판을 서고, 이기면 '오늘 칼은 제 것이었다'며 이름을 댄다. 〔판〕
- 장점이 곧 약점: 멋. 몸을 뺐다가 뛰어드는 대담함이 그를 팔리는 칼로 만들고, 같은 멋이 긁히면 못 참아 성나 뛰어들게 한다. 손님 이름을 입에 올리지 않는 멋(lace_1)과 한 판을 서고 나서야 말하는 멋(lace_3)이 같은 성질이다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 굴리엘모 · 넬라 · 코르넬리아의 판에서 상대로 서고, 꼬리에서는 비토리오를 사기꾼이라 부른 입으로 선다. 도장 연계에서 쫓겨났다가(`chain.dojo.1`) 끝 판의 입문 시험으로 `knot.dojo`가 선다. 염색장에는 건너편 의뢰소가 빌려 세운다(`chain.dyers.1` · `chain.dyers.2`). 도장 첫 판을 거절하면 연계가 닫혀 입문도 없다. 레이스 연계에서 의뢰인(`chain.lace.1`)으로, 다음엔 상대(`chain.lace.3`)로 선다 — 모자장이가 제 이름으로 사흘을 섰다는 말에 손님 이름을 대기로 한다. 첫 판을 거절하면 연계가 닫혀 그의 이름은 게시판에 걸린 채다. ⑧ 둘째 판(`chain.town_gown.2`)에서 도제들이 돈을 모아 건너편에서 빌려 세운 칼. ⑩ 둘째 판(`chain.wedding.2`)에서 신랑 큰아버지가 건너편에서 산 칼 — 문간에서 혼례를 물리라 하고, 첫 피에서 칼을 거둔다. 〔판〕
  - S1 막간: 33일차에 늦은 단 하나(7단 거두어 찌르기 — 뛰어들기를 막히면 칼을 가슴께로 거두었다가 한 박 뒤에 찌른다). 까닭의 첫 귀띔은 32일차 입문 시험 `data/commissions/chains/dojo_4.tres`의 정산 한마디(해냄 '칼 거두는 법부터 가르치마' / 부분 · 못 해냄 '혼자 익히겠다더군' — 해냄 표시 `dojo_kept`), 비토리오의 `data/commissions/variants/first_blood_usurer_s1_kept.tres`('사범한테 참는 법을 배웠다') · `data/commissions/variants/first_blood_usurer_s1_failed.tres`('거울 앞에서 혼자 고친 칼')의 첫 문단이 잇는다. 거절한 손은 `knot.dojo`가 없어 S0 그대로(096d 2585). 〔판〕
  - S2 2막: (방향) 칙령으로 빌려 쓰일 판이 줄자 루도비코의 옛 끝을 보는 판이 그를 부른다. `knot.dojo`가 있는 손에서는 거절하고, 없는 손에서는 루도비코 쪽 상대로 선다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 판관 앞 끝을 보지 않는 판의 상대를 자청하고 모자를 떨군 날처럼 웃으며 진다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 아고스티노 도장의 사범 대리로 입문자들의 모자를 떨군다. 〔노트만 → 3막〕
- 한 번의 놀라움: 쫓겨난 마루의 첫 입문자가 된다 — `data/commissions/chains/dojo_4.tres` "그 멋쟁이가 웃더군". 복선은 `data/commissions/chains/dojo_1.tres` "칼집을 챙겨 나갔다"(성나 뛰어들지 않고 물러난 판)와 `data/commissions/variants/first_blood_usurer.tres`(비토리오를 사기꾼이라 부른 바른 입). 〔판〕
- 칼과 사연: 뛰어드는 찌르기(자홍). 몸을 뒤로 뺐다가 뛰어드는 과시가 멋의 칼이고, 버릇 "칼이 세 번 스치면 성나서 뛰어든다"는 멋이 긁히면 못 참는 성미다. 단은 7~15일차에 오르고 머문다 — 33일차에 늦은 단 하나. 〔판〕
- 나오는 판: `data/commissions/variants/after_hatter.tres` · `data/commissions/variants/washer_ledger.tres` · `data/commissions/variants/customs_boots.tres` · `data/commissions/chains/dojo_1.tres` · `data/commissions/chains/dojo_4.tres` · `data/commissions/chains/dyers_1.tres` · `data/commissions/chains/dyers_2.tres` · `data/commissions/chains/lace_1.tres`(의뢰인) · `data/commissions/chains/lace_3.tres` · `data/commissions/chains/town_gown_2.tres` · `data/commissions/chains/wedding_2.tres` · 꼬리에서 상대로만: first_blood_usurer · `data/commissions/variants/first_blood_usurer_s1_kept.tres` · `data/commissions/variants/first_blood_usurer_s1_failed.tres`

## agostino
- 이름: 아고스티노 — 「검술 사범 아고스티노」 · 의뢰인이자 상대(opponent_05)
- 겉의 바람: 봐주지 않는 칼 상대와 제 마루. 제자들은 늙은 스승을 봐주고, 빚에 잡힌 마루는 남에게 세 들었다. 〔판〕
- 속의 필요: 끝까지 가르치는 사람으로 남는 것. 진 판에도 "박자는 나쁘지 않았다"를 붙이고, 끝을 보는 판에 몰려서도 "끝을 보고 싶은 얼굴은 아니었어요"(1장). 〔판〕
- 장점이 곧 약점: 법도. 대련과 싸움을 가르는 엄격함이 그를 스승으로 세우고, 같은 체면("빚쟁이와 칼싸움한 늙은이가 된다")이 제 칼로 서지 못하게 해 대리를 사게 한다. 같은 법도가 `data/commissions/chains/physician_3.tres`에서 그를 서른 해 무릎을 봐 준 원로 편에 세운다 — 역병 때 제자들을 본 것은 맞은편의 의사인데도. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 대련(`sparred_master`) 뒤 비토리오가 그 머리를 노리는 판(`dunned_master`)이 선다. 1장 `data/story/chapter_01.tres`의 첫 문단이 그 둘로 갈린다(머리를 노린 칼 / 대련을 서 준 칼 / 빚에 몰린 사람). 도장 연계에서 의뢰인 · 상대로 서고 `knot.dojo`로 문을 다시 연다. 대련을 거절하면 두 플래그가 없어 1장은 "빚에 몰린 사람"으로 연다. 사 간 후추를 다시 달아 보고 광장에서 결투장을 낸 상대(`data/commissions/variants/silvio_scale.tres` — 칼만 떨구는 판)로도 선다 — 도장의 갈림(`knot.dojo`)과 상관없는 판. ⑧ 끝 판(`knot.town_gown`)에서 대학이 부른 학칙 판의 시험관 — 이것도 도장의 갈림과 상관없는 판. ⑫ 끝 판(`knot.physician`)에서 원로가 세운 회관 앞의 칼. 〔판〕
  - S1 막간: 072가 1막의 끝에 니노를 견습으로 받게 한다(① → 072). 75일차에 늦은 단 하나(7단 늘인 엇박 — 긴 박에 한 셈을 더 센 아주 긴 박이 든 세 박 길 둘, 박자 막대가 그만큼 길다). 까닭의 첫 귀띔은 74일차 매듭 `data/commissions/chains/physician_3.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 '박 하나를 더 길게 세겠다 하오' — 법도대로 원로 편에 섰다가 역병 때 제자들을 본 의사와 칼을 맞댄 판), 90일차 `data/commissions/variants/dance_hall.tres`(문 `knot.dojo`) 첫 문단이 잇는다. 노트가 갈림으로 두었던 `knot.dojo`는 쓰지 않는다 — 단은 결과로 갈리지 않고 75일차 뒤 그가 서는 일정의 판이 모두 그 문 뒤다(096e2 2622). `data/commissions/variants/dance_shove_s1_done.tres` 첫 문단의 귀띔은 R08f 뒤다. 〔판〕
  - S2 2막: (방향) 칙령이 칼을 막자 도장을 칼 없는 박자 수업으로 남길 길을 찾고, 끝을 보는 판에 몰렸던 사람으로 판관 앞에 선다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, "무너진 사람을 치는 건 싸움"이라는 제 법도로 루도비코의 판을 말린다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 도장을 제자에게 넘기고, 다시 봐주지 않는 대련 상대를 사러 온다. 〔노트만 → 3막〕
- 한 번의 놀라움: 끝을 보는 판에 선 그가 첫 피에 칼을 내리고 고개를 숙인다 — `data/commissions/story/sheath_adele.tres` 정산. 복선은 `data/commissions/spar.tres` "무너진 늙은이를 치는 건 대련이 아니라 싸움이지". 〔판〕
- 칼과 사연: 엇박 찌르기(물빛). 박자를 입으로 세며 한 줄로 찌르는 칼이 가르치는 손이고, 버릇 "막기만 하면 꾸짖듯 찌른다"는 싸움 중에도 고쳐 주려는 스승이다. 패리 뒤 내내 머리가 닿는 예외가 비토리오의 "반들반들한 머리" 판과 맞물린다. 늦은 단(75일차 7단 늘인 엇박)은 긴 박을 한 셈 더 센다 — 가르치는 박자가 길어진 스승이다. 〔판〕
- 나오는 판: 의뢰인 `data/commissions/spar.tres` · `data/commissions/chains/dojo_1.tres` · `data/commissions/chains/dojo_4.tres` / 상대 `data/commissions/variants/dun_master.tres` · `data/commissions/variants/dance_beat.tres` · `data/commissions/story/sheath_adele.tres` · `data/commissions/chains/dojo_3.tres` · `data/commissions/variants/silvio_scale.tres` · `data/commissions/chains/town_gown_4.tres` · `data/commissions/chains/physician_3.tres` · `data/commissions/variants/dance_shove_s1_done.tres` · `data/commissions/variants/dance_hall.tres` · `data/commissions/variants/notary_adele_kept.tres` · `data/commissions/variants/notary_adele_failed.tres` · `data/commissions/variants/notary_adele_declined.tres` · `data/story/chapter_05.tres`

## cornelia
- 이름: 코르넬리아 — 「세관 검사관 코르넬리아」 · 상대(opponent_08)이자 의뢰인
- 겉의 바람: 규정대로. "신고할 것 없소?" 하고 향신료 자루에서 백작의 마차까지 송곳을 넣는다. 〔판〕
- 속의 필요: 법이 백작에게도 품팔이에게도 같은 글자로 서는 것. 문장 찍힌 마차를 세우고, 저를 묶는 항구 법("먼저 칼을 들 수 없소")도 지켜 대리인을 산다. 2막의 칙령이 이 믿음을 시험한다. lace_4에서 언덕 위 저택 창고와 모자 가게 진열창에 같은 글자의 봉인을 붙이러 간다(해냄 · 못 해냄 모두 저택에 봉인). 〔판〕
- 장점이 곧 약점: 글자 그대로. 장화 밑창의 레이스를 잡아내는 철저함이 같은 손으로 남의 자루를 뚫고 벌을 봉한다. `data/commissions/chains/lace_4.tres`가 양날을 한 판에 둔다 — 같은 글자가 저택을 봉인하고 작은 가게의 진열창도 봉인한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 한 번뿐인 판 · 이야기에서 상대로 서고 장화 판에서 의뢰인이 된다. 2장 열쇠 hearing_anselmo에서 조례 편에 서고, 4장 곁 guild_matteo에서 조례에 적힌 그대로 마테오에게 결투를 청한다. 그녀가 남기는 플래그는 레이스 연계의 끝 표시뿐이고, 그녀의 말은 2장의 해낸 끝(kept)에만 있다. 2장 판을 거절하면 조례가 그대로 읽힌다. 한 번뿐인 판 `data/commissions/variants/customs_dice.tres`(72일차 — 가스파로의 주사위 자루, 플래그 없음). 레이스 연계에서 상대(`chain.lace.1` · `knot.lace`)와 의뢰인(`chain.lace.3` — '검사관은 먼저 칼을 들 수 없소')으로 선다. 〔판〕
  - S1 막간: 51일차에 늦은 단 하나(7단 봉인 가림 — 세 번 두드림 둘과 같은 길에서 가림의 짝만 바꿔, 검사를 마친 두 줄을 송곳으로 가리고 마지막에 짚은 줄만 비운다. 표지는 예비 시작에 다 보인다). 까닭의 첫 귀띔은 50일차 `data/commissions/chains/lace_3.tres`의 정산 한마디(그녀 자신 — 해냄 · 부분 · 못 해냄 모두 '검사한 줄은 봉하겠소', 증인이 댄 이름이 언덕 위 저택으로 이어진 판)이고, 56일차 `data/commissions/chains/lace_4.tres`와 72일차 `data/commissions/variants/customs_dice.tres`의 첫 문단이 잇는다. 단은 결과로 갈리지 않는다(091 2171) — 2장 끝의 소문 둘은 쓰지 않고 S2의 갈림이 맡는다(096e3 2634). 〔판〕
  - S2 2막: (방향) 칙령도 글자 그대로 지키려 하나, 2장을 해낸 손에서는 "글자는 고칠 수 있다"던 사람으로 판관 앞의 기록되는 판을 적고, 그렇지 않은 손에서는 칙령 쪽 증인으로 선다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 판관의 칼이 떨어진 판에 "끝 없음"이라 검사필을 긋는다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 항구의 이의를 대리인 판으로 가리는 규정을 제 손으로 써서 의뢰하러 온다. 〔노트만 → 3막〕
- 한 번의 놀라움: 조례 편의 검사관이 떨어진 모자를 손수 주워 쓰며 "글자는 고칠 수 있겠지만"이라 한다 — `data/story/chapter_02.tres` 해낸 끝. 복선은 `data/commissions/variants/customs_boots.tres` "검사관은 혐의자에게 먼저 칼을 들 수 없소. 그래서 대리인을 사러 왔소"(글자 안에서 길을 찾는 사람). 〔판〕
- 칼과 사연: 송곳 가림(녹청). 열린 빈틈도 가린 줄로 치면 송곳에 걸려 닫힌다 — 틈이 있어도 절차로 막는 검사관이다. 버릇 "몸통(제복)을 세 번 스치면 검사필 빗금을 긋는다"는 제복에 닿은 것을 직무로 되받는 손이다. 단은 11~21일차이고, 51일차에 늦은 단 하나(봉인 가림 — 검사를 마친 줄을 봉하고 마지막 줄을 비운다. 백작에게도 품팔이에게도 같은 글자다). 〔판〕
- 나오는 판: 의뢰인 `data/commissions/variants/customs_boots.tres` / 상대 `data/commissions/variants/spice_armband.tres` · `data/commissions/chains/veteran_3.tres` · `data/commissions/variants/swarm_customs.tres` · `data/commissions/story/hearing_anselmo.tres` · `data/commissions/story/guild_matteo.tres` · `data/commissions/variants/count_toll.tres` · `data/commissions/variants/dance_booth.tres` · `data/commissions/chains/lace_1.tres` · `data/commissions/chains/lace_4.tres` · `data/commissions/variants/customs_dice.tres` / 의뢰인 `data/commissions/chains/lace_3.tres`

## rosanna
- 이름: 로산나 — 상대 「로산나」(opponent_11) · 사육제의 가면 결투사(연계 ③ · ④ · ⑪의 상대)
- 겉의 바람: 사육제 내내 지지 않는 가면. 남의 가게 계단에서도 내기 판을 벌여 구경꾼과 판돈을 모은다. `data/commissions/chains/carnival_1.tres` · `data/commissions/chains/carnival_2.tres`에서 피포가 놀이 판의 체면과 행렬의 길을 놓고 그녀를 부른다. 〔판〕
- 속의 필요: 피포 공방 뒷방에서 십 년 남의 가면에 색만 칠하던 도제 — 반전이 아니라 피포가 둘째 판(`data/commissions/chains/carnival_2.tres`)에서 그냥 말한다. 맨얼굴로 서도 사람들이 보러 오는 것이 그녀의 필요고, 가면 밑은 숨긴 정체가 아니라 아무도 눈여겨보지 않던 평범한 얼굴이다. 〔판〕
- 장점이 곧 약점: 놀이. 같은 예비 동작에서 두 길을 고르는 장난기가 구경꾼을 모으고, 같은 놀이가 남의 문을 막고 사육제의 끝(③의 끝 판 — 모두 가면을 벗는 날 혼자 벗지 않는다)을 받아들이지 못하게 한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: carnival 셋(`data/commissions/chains/carnival_1.tres` 18일차 · `data/commissions/chains/carnival_2.tres` 25일차 · `data/commissions/chains/carnival_3.tres` 30일차)과 `data/commissions/chains/veteran_2.tres`(41일차)에서 상대로 서고, ⑪ 셋째 판 `data/commissions/chains/relic_3.tres`(73일차 — 놀이패의 성인 놀이, 가면을 쓴 채)에서 다시 선다. 되풀이 판 `data/commissions/variants/clara_mask.tres`는 꼬리 6 · 7의 문 자리에서 34일차부터 선다(079b 2271). 문이 사육제 끝 판의 표시 `knot.carnival`이라 끝 판까지 치르지 않은 손에게는 클라라의 계단 판도 서지 않는다. ③의 결과 표시는 `carnival_kept`. 어느 판이든 거절하면 연계가 닫히고 사육제는 가면을 쓴 채 저문다. 맨얼굴은 사육제 끝 판의 절 한 번뿐이다. 한 번뿐인 판 `data/commissions/variants/draper_awning.tres`(63일차 — 에밀리오의 가게 앞 판, 가면을 쓴 채). `carnival_kept` 뒤에도 판에서는 가면을 쓴다 — 가면은 그녀의 무대다(결투 화면의 머리 셋도 모두 가면, 2270). 뒤 계획(096 늦은 단 · 087 ⑪)의 글은 그녀가 판에서 맨얼굴로 선다고 쓰지 않는다. 〔판〕
  - S1 막간: 1막에는 늦은 단을 두지 않는다(096e3 2635). 매듭 `data/commissions/chains/carnival_3.tres`(30일차)가 사다리 끝(34일차)보다 앞이고, 그 뒤 그녀가 서는 이야기는 `data/commissions/chains/veteran_2.tres` · `data/commissions/chains/relic_3.tres`(남의 연계)뿐이다. 되풀이 판 `data/commissions/variants/clara_mask.tres` 묶음은 34일차부터 같은 글이라 단의 까닭을 실을 첫 문단이 없다. 2막의 첫 늦은 단은 097이 정하고, 까닭 후보는 소문 둘 — 해냄 손에는 '맨얼굴로 칼을 고쳐 잡더래요', 못 해냄 · 거절 손에는 '가면을 새로 맞췄대요'(결과로 갈리지 않게 한 줄로 묶는 일까지 097이 한다). 맨얼굴을 판에 세운다는 뜻이 아니다. 〔노트만 → 097〕
  - S2 2막: (방향) 칙령 앞에서 가면 결투가 "놀이냐 결투냐"는 물음이 된다. 끝을 보지 않는 판의 가장 오랜 꼴로 판관 앞 본보기 하나에 선다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 맨얼굴로 구경꾼 줄을 이끌어, 끝을 보라는 함성을 웃음으로 돌린다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 사육제마다 가면 없는 놀이 결투판을 열고 우리 가게에 심판을 의뢰한다. 〔노트만 → 3막〕
- 한 번의 놀라움: 사육제 끝 판에서 가면이 벗겨진 뒤 고쳐 쓰지 않고 맨얼굴로 구경꾼에게 절한다 — `data/commissions/chains/carnival_3.tres` 해냄 한마디. 스치기만 해도 가면부터 고쳐 쓰던 버릇을 거스르는 단 한 번. 복선은 `data/commissions/chains/carnival_2.tres` "십 년을 내 뒷방에서 남의 가면에 색만 칠하던 도제"(가면은 그녀가 숨은 곳이 아니라 처음 맡은 자리였다)와 `data/commissions/variants/clara_mask.tres` "맨얼굴이 드러나면 구경꾼도 흩어질 거예요"(계단 구경꾼에 대한 클라라의 바람 — 맨얼굴은 그 판보다 앞선 끝 판에서 처음 나온다). 〔판〕
- 칼과 사연: 가면 놀이(라일락빛). 같은 예비 · 같은 첫 칸에서 휩쓸기와 이어 베기가 갈리는 칼이 고르는 사람의 놀이이고, 버릇 "가면(머리)을 스치면 고쳐 쓰고 가운데를 위아래로 찌른다"는 얼굴이 드러날 뻔하면 그것부터 지키는 손이다. 1단은 첫 판 18일차부터이고, 단 다섯(2단부터 25 · 28 · 31 · 34일차)은 사육제 창 뒤에 선다. 1막에 늦은 단은 없다(096e3 2635). 〔판〕
- 나오는 판: `data/commissions/chains/carnival_1.tres` · `data/commissions/chains/carnival_2.tres` · `data/commissions/chains/carnival_3.tres` · `data/commissions/chains/veteran_2.tres` · 되풀이 판 `data/commissions/variants/clara_mask.tres`(꼬리 6 · 7의 문 자리, 34일차부터 — 079b) · `data/commissions/variants/draper_awning.tres` · ⑪ `data/commissions/chains/relic_3.tres`

## boar
- 이름: 멧돼지 — 상대 「멧돼지」(opponent_09) · 칸은 마테오와의 사이로 쓴다(2169)
- 겉의 바람: (몰이 의뢰가 말하는 짐승) 축제 마지막 날 광장에 풀려 앞발을 들고 달려드는 시험거리. 정수리 리본을 끊는 사람이 그해의 몰이꾼이다. 〔판〕
- 속의 필요: (마테오가 그 짐승에게서 보는 것) 아버지가 저를 세우는 자리. 장부 넘기는 손뿐인 그에게 짐승은 비키지 않고 맞서야 멈추는 것 — 아버지의 기대 그 자체다. `data/commissions/variants/boar_ledger.tres` '장부를 들고 서 있던 제 앞에서 멈춰 섰어요. 비키지 않았을 뿐인데요' — 그 기대는 칼이 아니라 비키지 않은 몸 앞에서 멈춘다. 〔판〕
- 장점이 곧 약점: 곧음. 곧게 달려드는 돌진이 광장을 떨게 하고, 같은 곧음이 가슴께를 먼저 찌르는 칼에 멈춰 선다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 몰이 판이 12~14일차에만 선다. 플래그는 없다. 해내면 "아버지가 저를 몰이꾼이라 부릅니다", 거절하면 "그럼 제가 직접 광장에 서야 합니까?"로 끝나고 남는 데이터가 없다. ⑪ 둘째 판 `data/commissions/chains/relic_2.tres`(67일차 — 순례 구호소 텃밭에 내려오는 숲의 짐승, 축제의 그 짐승인지는 말하지 않는다, 먼저 칼을 대지 않는 받아 주기)에서 다시 선다. 〔판〕
  - S1 막간: 길드가 축일에 광장 몰이를 한 번 더 열고 지난 축제의 그 짐승이 다시 풀린다 — 마테오가 이번 리본은 제 손으로 풀겠다며, 장부를 든 채 비키지 않을 테니 가슴께를 먼저 찔러 세워 달라 청한다(`data/commissions/variants/boar_ledger.tres`, 76일차 — 4단). 앞서 3장 첫날 + 9일(늘 해냄 손 42일차) 폐점에 소식 `data/story/news/boar_feast.tres`. 문 없음 · 한 글(095 2707) — boar_drive의 결과(리본을 누가 끊었는지)를 말하지 않는다. 이 판의 거절 = 플래그 없음, 마테오 S1과 같은 판이다. 〔판〕
  - S2 2막: (방향) 칙령이 결투를 막아도 축제의 몰이는 결투가 아니다 — 길드가 칼 없이 리본만 끊는 몰이를 놀이로 지킨다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 광장 축제가 열리고, 칼을 차지 않은 마테오가 그 앞에 선다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 마테오가 길드장이 된 해, 몰이는 리본만 끊는 축제가 된다. 〔노트만 → 3막〕
- 한 번의 놀라움: 이듬해 광장에서 짐승이 장부를 든 마테오 앞에 멈춰 선다 — 칼이 아니라 비키지 않은 몸 앞에서. 복선은 `data/commissions/variants/boar_drive.tres` "비키지 말고 가슴께를 먼저 찌르면 멈춰 선다더군요"와 "돼지는 멀쩡하고요". 판은 `data/commissions/variants/boar_ledger.tres` 첫 문단(엊그제 우리에서 풀린 짐승이 장부를 든 마테오 앞에 멈춤). 〔판〕
- 칼과 사연: 돌진(밝힌 먹빛). 예비 동작 안에 가운데 중단을 맞받아 찌르면 그 길이 끊기는 칼이 "비키지 말고 가슴께를 먼저"라는 몰이의 말 그대로다. 조준 표(aim_table)는 윗줄 머리 · 가운데 몸통 · 아랫줄 다리뿐이라 칼 든 팔도 손도 없다 — 무장 해제도 손 의뢰도 걸 수 없는 짐승이고, 의뢰가 씌우면 정수리 리본이 몰이의 표다. 버릇 "연속 3회 막히면 크게 휘두른다"는 엄니다. 단(15~21일차)은 몰이 창 뒤라 몰이 판은 1단, ⑪ 둘째 판(67일차)과 축일 몰이 판(76일차, 몸통 — 가운데 중단을 맞받아 찌르는 바로 그 길)은 4단이다. 〔판〕
- 나오는 판: `data/commissions/variants/boar_drive.tres` · `data/commissions/chains/relic_2.tres` · `data/commissions/variants/boar_ledger.tres` · 소식 `data/story/news/boar_feast.tres`

## tomaso
- 이름: 토마소 — 「품팔이 토마소」 · 의뢰인
- 겉의 바람: 떼인 품삯. 바르톨로에게는 "피 한 방울만", 다리 위 시비꾼 로렌초에게는 머리에 한 줄. 〔판〕
- 속의 필요: 도둑이 아니라는 이름. 삯보다 "저를 도둑이라 불렀습니다"가 먼저 나오고, 못 해낸 판의 말도 "또 저를 도둑이라 하겠지요"다. 〔판〕
- 장점이 곧 약점: 낮춤. 고개 숙이고 곁에서 오래 본 눈이 나리의 허우적임을 알아채고 넬라를 이 가게로 데려왔지만, 같은 낮춤("제 주제에")이 제 몫 앞에서 늘 먼저 물러서게 한다. `data/commissions/variants/first_blood_poor.tres` 해냄 '떼인 삯은 이제 됐습니다. 도둑 소리만 거둬지면요' — 이긴 판에서도 제 몫을 먼저 접는다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 첫 판을 거절하면 사흘 뒤 한 번 더 서고, 정산하면 `tomaso_helped`가 서서 넬라의 장부 판이 온다. 2장 곁에서는 염색장의 통을 나르며 로렌초의 머리를 청한다(`chain.dyers.2`). 두 번 거절하면 넬라의 빨래터 판도 오지 않는다. 〔판〕
  - S1 막간: 도둑 소리를 듣던 품팔이가 처음 제 입으로 값을 부른다 — 순례철 끝물 성문 밖 짐꾼 삯을 '짐 하나에 두 닢'으로 부르고, 값을 정하던 길잡이 우고의 칼 든 팔에 한 줄을 청한다(`data/commissions/variants/porter_price.tres`, 80일차). 문은 `knot.dyers` 하나 — dyers_3을 정산한 손(결과와 상관없이)이고, 그 손은 dyers_2에서 토마소를 만났다(첫 판을 두 번 거절한 손도 매듭이 서면 받는다 — 095b 2711). 첫 판의 결과에 기대지 않고 그 사연의 사실(석 달 치 삯 · 도둑 소리)만 되받는다. 해냄 · 못 해냄 · 돌려보냄 모두 값을 부른 것은 선다. 매듭이 없는 손의 토마소는 S0 그대로. 이 판의 거절 = 플래그 없음. 〔판〕
  - S2 2막: (방향) 칙령이 대리 결투를 막으면 법정에 갈 돈 없는 품삯 다툼이 갈 곳을 잃는다(2166 ③) — 품팔이들의 다툼을 모아 판관 앞에 가져온다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 품팔이들의 증인으로 선다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 바르톨로가 밀린 삯을 들고 오면 "도둑" 소리를 거두게 하는 것으로 셈을 끝낸다(바르톨로 S4와 짝). 〔노트만 → 3막〕
- 한 번의 놀라움: 얼굴은 건드리지 말라던 사람이 "나리" 머리에 한 줄을 청한다 — `data/commissions/chains/dyers_2.tres` "한철은 거울 앞에서 나오지 않으실 겁니다". 복선은 `data/commissions/variants/first_blood_poor.tres` "나리는 베고 나면 한참 허우적댑니다"(곁에서 오래 본 눈). 〔판〕
- 나오는 판: `data/commissions/variants/first_blood_poor.tres` · `data/commissions/chains/dyers_2.tres` · `data/story/chapter_02.tres` · `data/commissions/variants/porter_price.tres`

## nella
- 이름: 넬라 — 「세탁부 넬라」 · 의뢰인
- 겉의 바람: 빨래터의 몫 — 얼룩 없는 천과 밀린 빨래 삯. 〔판〕
- 속의 필요: 아낙들의 목소리로 서는 것. 판값은 늘 "빨래 삯을 모은 돈"이고 흥정에는 "아낙들한테 더 걷어 볼게요"라 한다 — 그녀의 다툼은 혼자의 것이 아니다. 〔판〕
- 장점이 곧 약점: 따지는 입. 바르톨로에게 따지다 손등을 칼등으로 맞았고, 같은 입이 아낙들을 모아 삯을 걷고 토마소의 한마디에 이 가게를 찾게 했다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: `tomaso_helped` 뒤 장부 판(받아 주기 × 로렌초 → `washer_done`), 그 뒤 손등 판(× 바르톨로). 2장 곁 첫 판으로 염색장 연계를 연다(`chain.dyers.1`). 장부 판을 거절하면 `washer_done`이 없어 손등 판이 오지 않는다. 〔판〕
  - S1 막간: 웅덩이 뒤 윗물로 돌아온 빨래터 — 라파엘레와 아침 물을 먼저 쓰기로 약조하고(소식 `data/story/news/dyers_pact.tres`, 3장 첫날 + 10일(늘 해냄 손 43일차)), 85일차 견직 길드가 그 자리를 명부에 올리며 시험관 마르치아를 세우자 아낙들의 말도 셈에 넣으라며 피 한 방울을 청한다(`data/commissions/variants/washer_bank.tres`). 문은 `knot.dyers` 하나(dyers_3을 정산한 손 — 결과와 상관없이, 두 갈래 사본을 버림 — 095b 2711). 염색장 연계를 돌려보냈거나 못 마친 손에는 판 대신 같은 날 소식 `data/story/news/washer_downstream.tres`(물 다툼이 끝나지 않은 빨래터)가 선다. 돌려보내도 아낙들과 길드 회관 앞에 선다. 이 판의 거절 = 플래그 없음. 〔판〕
  - S2 2막: (방향) 칙령 뒤 법정에 갈 돈 없는 빨래터의 다툼(2166 ③) — 아낙들의 삯을 모아 판관 앞에 끝을 보지 않는 판을 청하는 쪽에 선다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 구경꾼 줄에 아낙들과 함께 선다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 바르톨로가 삯을 갚으러 오는 판에서 그의 셔츠를 꿰매 준다(바르톨로 S4와 짝). 〔노트만 → 3막〕
- 한 번의 놀라움: 손등을 맞은 사람이 상대의 셔츠는 털끝도 베지 말라 한다 — `data/commissions/variants/washer_hand.tres` "그 셔츠 꿰매는 것도 결국 우리 빨래터 일이거든요". 복선은 `data/commissions/variants/washer_ledger.tres` "실컷 받아 준 다음에 이기면 돼요"(이기되 먼저 상하게 하지 않는 셈). 〔판〕
- 나오는 판: `data/commissions/chains/dyers_1.tres` · `data/commissions/variants/washer_hand.tres` · `data/commissions/variants/washer_ledger.tres` · `data/commissions/variants/washer_bank.tres` · 소식 `data/story/news/dyers_pact.tres` · 소식 `data/story/news/washer_downstream.tres`

## raffaele
- 이름: 라파엘레 — 「염색 장인 라파엘레」 · 의뢰인
- 겉의 바람: 빌린 칼 값의 계약을 끝내는 것. 세라피나의 다리에 한 줄이면 길드가 계약을 끝으로 쳐 준다. 〔판〕
- 속의 필요: 강을 제 손으로 맑히는 장인의 이름. 찌꺼기는 웅덩이를 파 가라앉히기로 했고, 정산 줄은 "강물은 이제 내 손으로 맑히겠소"다. 〔판〕
- 장점이 곧 약점: 장인의 자존. 제 염색장을 스스로 지키려 건너편 의뢰소의 칼을 빌렸고, 같은 자존이 그 빌린 칼 값의 장부에 한철을 묶였다. `data/commissions/variants/raffaele_pond.tres`에서 '예전 같으면 칼을 빌려 그자를 강가에서 쫓았을 거요' — 칼을 빌리던 자존이 둑을 제 손으로 쌓는 자존으로 돌아선다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 2장 곁 끝 판(× 세라피나 다리)은 `chain.dyers.2` 뒤에 서고, 정산하면 결과와 상관없이 `knot.dyers`가 서서 3장의 문이 찬다. 거절하면 연계가 닫혀 3장은 늦은 날(50일차)까지 기다린다. 〔판〕
  - S1 막간: 080c의 판(`data/commissions/variants/raffaele_pond.tres`, 44일차) — 웅덩이 둑에 걸려 넘어진 바르톨로의 결투장을 대신 받게 하고, 팔에 한 줄이면 사흘 동안 둑을 제 손으로 다시 쌓겠다 한다. `knot.dyers`가 있는 손에서만 서고(못 해냄 손은 dyers_3 다음 날부터), 없는 손에는 서지 않는다. 거절 = 플래그 없음, 그 판만 지나간다. 3장 첫날 + 10일(늘 해냄 손 43일차), `knot.dyers` 손의 폐점에 넬라와의 약조가 소식으로 선다(`data/story/news/dyers_pact.tres` — 아침 물은 빨래터가 먼저). 85일차 넬라의 `data/commissions/variants/washer_bank.tres`가 그 약조를 길드 명부 앞에 세운다(095b). 그림은 080b가 그렸다. 〔판〕
  - S2 2막: (방향) 칙령이 대리 결투를 막으면 길드는 강 다툼을 가릴 길을 잃는다 — 칼 없이 웅덩이로 셈을 끝낸 그가 빨래터와의 약조를 본보기로 내민다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 강 위 사람들의 증인으로 넬라와 같은 줄에 선다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 빨래터 아낙들의 천을 값 없이 물들이는 날을 정한다. 〔노트만 → 3막〕
- 한 번의 놀라움: 빨래터와 다투던 염색장 쪽 사람이 "빨래터 사람들이 찾던 가게"라며 우리를 찾고, 장부 든 손은 베지 말라 한다 — `data/commissions/chains/dyers_3.tres`. 복선은 `data/commissions/chains/dyers_1.tres` "염색장이 찌꺼기 통을 덮었어요"(먼저 물러선 쪽이 염색장이었다). 〔판〕
- 나오는 판: `data/commissions/chains/dyers_3.tres` · `data/commissions/variants/raffaele_pond.tres` · 소식 `data/story/news/dyers_pact.tres`

## cecilia
- 이름: 체칠리아 — 「양봉가 체칠리아」 · 의뢰인
- 겉의 바람: 벌을 지키는 것 — 언덕은 법정에서, 분봉한 무리는 세관 봉인에서, 벌통은 밤의 담배 연기에서. 〔판〕
- 속의 필요: 이웃 사이에서 벌치기로 받아들여지는 자리. 벌이 쏘면 "벌보다 제가 먼저 욕을 먹습니다" — 그녀가 지키는 것은 벌과 이웃 사이다. `data/commissions/variants/hive_hireling.tres` '벌치기가 이 동네에 남으려면 이웃과 등지면 안 됩니다' — 이겨도 덮개를 하나 더 친다. 〔판〕
- 장점이 곧 약점: 참는 손. 피 냄새 하나 없이 판을 바라는 조심성이 벌을 살리고, 같은 조심성이 거절의 말마다 "덮개를 하나 더", "연기 깡통"으로 제가 먼저 물러서게 한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 법정 결투(× 세라피나, 평판 ±4), 세관 봉인(× 코르넬리아, 피 없이 세 번), 한 번뿐인 판(× 브루노 손등), 포도밭 판(39일차, × 바르톨로). 플래그는 없고 거절해도 남는 것이 없다. 〔판〕
  - S1 막간: ⑦ 벌통 언덕 항소(3장 곁 — `chain.appeal.1` · `knot.appeal`): 항소 앞 봉인에 '다 받아 주시고'(`data/commissions/chains/appeal_1.tres`), 끝 판에서 백작 댁 정원 담에 쪽문을 먼저 청한다. 결과 표시는 두지 않았다(083 2364 — 097이 S2를 쓸 때 `data/commissions/chains/appeal_2.tres`에). 〔판〕
  - S2 2막: (방향) 칙령이 대리 결투를 막으면 다시 법정만 남는다 — 법정 결투로 언덕을 지켰던(또는 잃었던) 그녀가 판관 앞에서 그 판의 값을 말한다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 피 냄새 없는 판이 끝나기를 벌통 곁에서 지킨다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 언덕의 꿀을 판의 사례로 내는 의뢰인으로 온다. 〔노트만 → 3막〕
- 한 번의 놀라움: 항소가 끝나는 판에서 백작 댁 정원 담에 쪽문을 내 달라고 먼저 청한다 — 벌에게는 봄 꽃이 필요하니까(`data/commissions/chains/appeal_3.tres` 사연 — 해냄 · 못 해냄 모두 '제가 먼저 청했다'). 복선은 `data/commissions/variants/court_beehive.tres` "언덕을 정원으로 삼겠다며"와 "벌들이 겨울을 나야 합니다"(바란 것은 땅이 아니라 벌의 겨울). 〔판〕
- 나오는 판: `data/commissions/variants/court_beehive.tres` · `data/commissions/variants/swarm_customs.tres` · `data/commissions/variants/hive_pipe.tres` · `data/commissions/variants/hive_hireling.tres` · `data/commissions/chains/appeal_1.tres` · `data/commissions/chains/appeal_3.tres` · `data/story/chapter_05.tres`

## serafina
- 이름: 세라피나 — 상대 「세라피나」(opponent_04) · 건너편 의뢰소 · 3장 열쇠의 의뢰인이자 상대
- 겉의 바람: 맞는 장부. "우리 장부가 맞지 않지요"(도전장) · "우리 장부엔 빈칸뿐"(3장)이라며 제 칼로 셈하러 온다. 〔판〕
- 속의 필요: 제가 적어 온 끝을 보는 판들이 바른 셈이었는지 아는 것. "지면 그만인 판인지 제 칼로 보겠어요"와, 진 판에도 "정정하겠습니다"를 적는 손에서 비친다. 첫 판 `data/commissions/variants/proxy_challenge.tres` '끝을 본 판만 적어 온 장부라, 첫 피에서 멈추는 셈도 맞는지'. 〔판〕
- 장점이 곧 약점: 기록. 적는 손이 법정의 믿음을 사고 빵 장수 일을 거절하게 하지만, 같은 장부가 백작의 이름을 거리에 돌려 제 칼 든 손을 노리게 한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 법정 대리 · 도전장 · 궂은일의 과녁(해내면 `story.oath_bent` — 3장 첫 문단 "장부끼리의 셈") · 염색장 끝 판(`knot.dyers` — 3장의 문). 3장 대련에 니노의 그날 쪽을 걸고, 해내면 찢어 두고 못 해내면 한 줄을 읽어 주며 거절해도 그 이름은 건너온다(`story.end.ledger.*`). ⑦ 항소에서 백작 댁 대리로 두 번(`chain.appeal.1` · `knot.appeal`) — 벌통을 적는 장부, 쪽문의 판. 〔판〕
  - S1 막간: 088b — 3장 끝 뒤 간판 소식 둘(`story.oath_bent`로 가름 — '첫 피까지도 받음'을 새기고, 갈래면 '펜 쥔 손은 베지 않음'을 덧붙임) · 1막 끝 뒤 「건너편 의뢰소 세라피나」의 판(끝을 보는 판을 사러 온 손님을 이리로 보내고 바르톨로 × 대련으로 고쳐 적음, 해내면 '정정하겠습니다'). 〔판〕
  - S2 2막: (방향) 칙령 앞에서 처음 이 가게와 한편이 되고, 건너편 장부가 판관 앞에 "끝을 보지 않은 판"의 기록으로 놓인다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 판관의 칼이 떨어지는 판을 제 장부에 적는 증인. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 맞수로 남는다 — 건너편 간판도 첫 피까지가 되고, 두 가게가 같은 손님을 두고 다툰다. 〔노트만 → 3막〕
- 한 번의 놀라움: 끝을 보는 판을 청하러 온 손님을 이쪽 가게로 돌려보낸다 — 서장 간판 "그 너머는 건너편 가게로"의 거꾸로. 복선은 `data/story/news/cross_notice.tres`(붙었다 떨어진 쪽지)와 `data/commissions/variants/proxy_challenge.tres` "…정정하겠습니다". 드러남은 `data/commissions/variants/redirect_serafina_kept.tres`, 복선에 간판 소식 둘. 〔판〕
- 칼과 사연: 층층 찌르기(장밋빛). 한 기둥에서 높이만 바꾸는 칼은 "숨길 것도 없지요" — 한 줄에 칸만 바꿔 적는 장부의 칼. 버릇 "물러서면 파고든다"는 "한 번만 봐 드립니다", 두 번째에는 셈을 받는다. 단은 7~15일차에 오르고 머문다. 〔판〕
- 나오는 판: `data/commissions/story/ledger_serafina.tres` · `data/commissions/variants/proxy_challenge.tres` · `data/commissions/variants/court_beehive.tres` · `data/commissions/variants/noble_ledger.tres` · `data/commissions/chains/dyers_3.tres` · `data/commissions/chains/appeal_1.tres` · `data/commissions/chains/appeal_3.tres` · `data/commissions/variants/draper_apron_s1_kept.tres` · `data/commissions/variants/draper_apron_s1_failed.tres` / 이름만 `data/commissions/variants/noble_baker.tres` · `data/commissions/variants/washer_ledger.tres`, 088b: `data/story/news/serafina_sign_bent.tres` · `data/story/news/serafina_sign_plain.tres` · `data/commissions/variants/redirect_serafina_kept.tres` · `data/commissions/variants/redirect_serafina_failed.tres` · `data/commissions/variants/redirect_serafina_declined.tres`

## bastiano
- 이름: 바스티아노 — 상대 「바스티아노」(opponent_10) · 4 · 5장의 맞수(신념형 — 074 2016)
- 겉의 바람: 조례가 서 있는 것. 옛 조례대로 끝을 보는 결투를 제 이름으로 청하고, 막혀도 도전장을 다시 써 보낸다. 〔판〕
- 속의 필요: 조례 말고도 칼을 묶는 끈이 있다고 받아들이는 것. 칼이 떨어진 뒤 "제 빈손을 오래 보다가" 칼집에 넣는 줄에만 비친다. 〔비침〕
- 장점이 곧 약점: 절차에 대한 믿음. 증인과 공증이 끝을 확인하는 조례가 그날 그의 손을 지켰고, 같은 믿음이 니노의 그날을 "조례대로 세웠을 뿐"인 판으로 여기게 한다. 그의 옳음 — 조례가 없으면 칼은 골목에서 절차 없이 끝을 본다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 3장 끝 줄이 그 이름을 니노에게 닿게 하고, 4장 첫 문단이 `story.end.ledger.kept`로 갈린다. 4장에서 손등에 줄을 받고(거절이면 "칼을 무서워한다"고 떠든다 — `story.end.scar.*`), 5장에서 도전장을 낸다. 바뀌기의 거부는 다시 쓴 도전장 둘과 거절의 끝 "끝을 보는 칼을 피했다"에, 칼집에 넣는 손은 해낸 끝에만 있다(`story.end.edict.*`). 〔판〕
  - S1 막간: 072 — 1막 끝 뒤 제 이름으로 첫 피의 결투장을 내고 이 가게와 선다(상대 — 의뢰인은 안셀모, 사본 셋). 못 해냄 · 거절의 손에서는 막간 판에서 광장 건너 가게 문을 보고(`data/story/chapter_05.tres`의 막간 줄), 해낸 손의 판은 C3. 088c — 4장 끝 뒤 소식 하나(끝마다: 손등의 줄을 공증인에게 보이고 증서를 받음 / 멀쩡한 손을 들어 조례를 말하나 잔은 들지 않음 / 니노가 다시 오지 않았다는 말에 술집에서 일찍 일어남 — `data/story/news/bastiano_after_kept.tres` · `data/story/news/bastiano_after_failed.tres` · `data/story/news/bastiano_after_declined.tres`). 〔판〕
  - S2 2막: (방향) 칙령이 조례째 칼을 막으려 하자 처음 위의 법과 맞선다 — 조례가 고쳐진 손에서는 고친 조례의 증인으로, 남은 손에서는 옛 판의 절차를 아는 사람으로 루도비코 곁에. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 판관이 칼을 드는 판의 증인으로 "끝"을 확인하지 않는 공증을 지킨다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 제 칼집에도 끈을 감고, 이 가게의 판에 증인으로 온다. 〔노트만 → 3막〕
- 한 번의 놀라움: 칼이 떨어지자 도전장을 다시 쓰지 않고 제 손으로 칼을 주워 칼집에 넣는다 — `data/story/chapter_05.tres` 해낸 끝. 복선은 `data/story/news/bastiano_tavern.tres`(그가 지키려던 것은 조례가 아니라 손)와 `data/story/chapter_04.tres` 해낸 끝의 "가는 줄 하나". 〔판〕
- 칼과 사연: 빌린 손(쪽빛). 이 도시 칼잡이들의 고유 검술을 판정 값째 옮긴 사본 — 조례의 판을 곁에서 보며 모은 칼이라 제 결이 없고, 버릇도 바르톨로의 "세 번 막히면 큰 베기"다. 단(17 · 23일차)은 첫 판(46일차~)에 다 올라 있다. 〔판〕
- 나오는 판: `data/commissions/story/scar_nino.tres` · `data/commissions/story/edict_anselmo.tres` · `data/story/chapter_04.tres` · `data/story/chapter_05.tres` · `data/story/news/bastiano_tavern.tres` · `data/story/news/bastiano_after_kept.tres` · `data/story/news/bastiano_after_failed.tres` · `data/story/news/bastiano_after_declined.tres` · `data/commissions/variants/anselmo_bastiano_kept.tres` · `data/commissions/variants/anselmo_bastiano_failed.tres` · `data/commissions/variants/anselmo_bastiano_declined.tres` / 이름만 `data/story/chapter_03.tres`

## adele
- 이름: 아델레 — 「니노의 누이 아델레」 · 1장 열쇠 의뢰인
- 겉의 바람: 동생이 받은 끝을 보는 결투장을 첫 피로 끝내 줄 대리인. "칼집을 묶은 대리인이 있다길래요." 〔판〕
- 속의 필요: 동생의 손을 가져간 칼이 정말 묶였는지 제 눈으로 보는 것. 간판의 "첫 피까지"를 두 번 읽고 갔다가, 판이 끝난 뒤에야 "그날 그 칼, 당신이었죠"라 한다. 〔판〕
- 장점이 곧 약점: 적힌 것을 보는 눈. 판을 늘 "적혔어요"로 세는 셈이 그날의 칼에게 동생의 판을 맡길 만큼 그녀를 차분하게 하고, 같은 셈이 그날을 놓지 못하게 한다 — 해낸 끝에도 그녀는 용서가 아니라 확인을 말한다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 1장 열쇠(받아 주기 × 아고스티노). 첫 문단은 `dunned_master` / `sparred_master` / 없음으로 갈린다. 해내면 "이번엔 끝을 안 봤네요"와 이 판이 길드로 들어가 2장에 잇고, 못 해내면 확인만 남고, 거절하면 건너편 문을 두드려 그 판의 끝은 말해지지 않는다(`story.end.sheath.*`). 〔판〕
  - S1 막간: 088b — 1장 끝 뒤 서류 꾸러미를 안고 공증인 사무소 앞에 줄을 섰다는 소식(`data/story/news/adele_copyist.tres`) · 5장 해낸 끝 글의 '받아 적는 견습' · 1막 끝 뒤 「공증인 견습 아델레」의 판(아고스티노 × 다리 — 제 기록은 고치지 않는다, `story.end.edict.*`의 사본 셋). 〔판〕 / 088의 남은 몫 — 1장 첫날 뒤 니노의 소식과 가벼운 부탁, 4장 첫날 뒤 공증인 견습이 된 소식과 부탁, 5장 사건 글(조례 개정을 받아 적음, `story.end.sheath.*`로 가름). 〔노트만 → 088〕
  - S2 2막: (방향) 공증인 견습으로 칙령을 받아 적으며(2166 "1막의 실"), 끝을 보지 않은 판의 기록을 판관 앞에 낸다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 판관의 칼이 떨어진 판에 공증의 펜을 든다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 공증인이 되어, 벽의 칼집 끈을 풀거나 묶은 채 두는 날(072의 끝 모습)의 증인을 자청한다. 〔노트만 → 3막〕
- 한 번의 놀라움: 동생의 판을 대리인에게 맡겼던 사람이 판을 받아 적는 쪽 — 공증인 견습 — 이 되어 다시 온다. 복선은 `data/commissions/story/sheath_adele.tres`의 정산 줄("판은 우리가 진 걸로 적혔어요" · "먼저 찔렀다고 한 줄 적혔어요")과 `data/story/chapter_01.tres` 해낸 끝 "길드에도 이 판 이야기가 들어갔다". 드러남은 `data/story/chapter_05.tres` 해낸 끝과 `data/commissions/variants/notary_adele_kept.tres`, 복선에 `data/story/news/adele_copyist.tres`. 〔판〕
- 나오는 판: `data/commissions/story/sheath_adele.tres` · `data/story/chapter_01.tres` · `data/story/chapter_05.tres` · `data/story/news/adele_copyist.tres` · `data/commissions/variants/notary_adele_kept.tres` · `data/commissions/variants/notary_adele_failed.tres` · `data/commissions/variants/notary_adele_declined.tres`

## anselmo
- 이름: 안셀모 — 「길드장 안셀모」(모직 길드 — 결정 2362) · 2 · 5장 열쇠 의뢰인
- 겉의 바람: 조례를 고치는 것. 공청에 첫 피에서 멈춘 판 하나를 본보기로 세우고(2장), 피 없이 끝난 판을 시 공증인 앞에 세워 조례를 고칠 자리를 얻는다(5장). 〔판〕
- 속의 필요: 떨리는 손이 펜을 놓기 전에, 아들에게 넘길 길드를 칼이 끝을 보지 않아도 서는 곳으로 남기는 것. 획 끝마다 떨리는 쪽지 글씨와 아들의 "아버지가 오랜만에 웃으시더군요"에서만 비친다. 〔비침〕
- 장점이 곧 약점: 절차를 아는 신중함. 공청 · 공증 · 본보기로 조례 편이 물고 늘어질 틈을 막아 판을 피 없이 끝내게 하고, 같은 신중함이 칼 앞에는 늘 남 — 이 가게와 몰이꾼으로 내보낸 아들 — 을 세운다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 2장 모자 판 — 해내면 코르넬리아가 모자를 주워 쓰고, 못 해내면 공청을 미루고, 거절하면 조례가 그대로 읽힌다(`story.end.hearing.*`). 니노를 필경사로 들이고 한 표가 모자라 공증에 맡긴다(소식 둘). 5장 무장 해제 판의 첫 문단은 `story.end.scar.kept`면 니노의 "자기도 놓겠다"이고, 거절하면 조례가 남는다(`story.end.edict.*`). 〔판〕
  - S1 막간: 072 — 막간의 폐점 형편 줄(고친 조례의 사본 / 옛 조례를 그대로 읽음)과 1막 끝 뒤 판 하나: 바스티아노의 첫 피 결투장을 이 가게에 맡긴다 — 해낸 손은 고친 조례의 첫 판, 못 해냄 · 거절 손은 '다음 안에 한 표가 모자라지 않게'(`data/commissions/variants/anselmo_bastiano_kept.tres` · `data/commissions/variants/anselmo_bastiano_failed.tres` · `data/commissions/variants/anselmo_bastiano_declined.tres`). 〔판〕
  - S2 2막: (방향) 칙령 앞에서 고친 조례를 판관에게 본보기로 내밀거나(고친 손), 조례째 칼을 빼앗길 처지에서 이 가게를 다시 찾는다(남은 손). 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 아들을 내보내지 않고 제가 광장의 증인석에 선다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 길드장 자리를 마테오에게 넘기고, 길드 장부의 끝을 본 판 쪽을 덮는다. 〔노트만 → 3막〕
- 한 번의 놀라움: 조례를 고칠 안의 표결에서 제 표를 넣지 않고 공증의 판에 맡긴다 — 길드장이 제 안에 표를 던지면 조례를 업신여긴 셈이라며. 복선은 `data/story/news/guild_vote.tres` "한 표가 모자라"와 `data/commissions/story/guild_matteo.tres` "먼저 칼을 대면 길드가 조례를 업신여긴 셈". 드러남은 `data/story/news/anselmo_abstain.tres`(4장 뒤 — `guild_vote` 이틀 뒤). 〔판〕
- 나오는 판: `data/commissions/story/hearing_anselmo.tres` · `data/commissions/story/edict_anselmo.tres` · `data/story/chapter_02.tres` · `data/story/chapter_05.tres` · `data/story/news/guild_vote.tres` · `data/story/news/anselmo_abstain.tres` · `data/commissions/variants/anselmo_bastiano_kept.tres` · `data/commissions/variants/anselmo_bastiano_failed.tres` · `data/commissions/variants/anselmo_bastiano_declined.tres` / 이름만 `data/commissions/story/guild_matteo.tres` · `data/commissions/variants/boar_drive.tres`

## nino
- 이름: 니노 — 「옛 결투사 니노」 · 4장 열쇠 의뢰인 · 서장 "그 칼의 마지막 판"의 상대
- 겉의 바람: 그날의 판을 꾸민 바스티아노의 칼 든 손등, 그날 당신 칼이 지나간 그 자리에 "가져가지 않는 줄" 하나. 〔판〕
- 속의 필요: 끝을 보지 않고도 사람이 꺾이는지 제 눈으로 보고 그날을 놓는 것 — 해낸 끝에서 그는 오히려 주인공을 놓아 준다("이 가게를 저 때문에 열었다면 이제 놓아도 돼요"). 〔판〕
- 장점이 곧 약점: 쥐는 힘. 망가진 손을 펜까지 다시 쥐게 한 끈기가, 같은 손으로 바스티아노의 이름을 놓지 못하게 한다 — 거절의 줄 "그 이름은 제가 조금 더 쥐고 있을게요". 〔판〕
- 바뀜의 궤적:
  - S0 1막: 1장에는 누이의 사연 속 "동생"뿐, 2장 뒤 길드 필경사가 되고(소식) 3장 끝 줄로 그 이름을 듣는다. 4장 첫 문단은 `story.end.ledger.kept`로 갈린다. 해내면 주인공을 놓아 주고 장부에 "첫 피까지"를 적으며 5장 첫 문단에서 "자기도 놓겠다"고 하고, 못 해내면 말없이 돌아가고, 거절하면 다시 오지 않는다(`story.end.scar.*`). 〔판〕
  - S1 막간: 072 — 1막 끝 다음 날 막간 판의 줄(4장 · 5장을 해낸 가게): 펜을 쥐겠다, 카운터 곁에서 사연을 받아 적겠다(`data/story/chapter_05.tres`의 막간 줄). 칼 쓰는 견습은 090의 이름 없는 젊은 검사 — 도장 연계를 맺은 가게에는 사범이 보낸다는 쪽지 줄. 못 해냄 · 거절의 손에서는 "묶인 채로"의 엔딩이 그의 빈자리를 받는다. 088c — 3장 끝 뒤 그 이름이 닿은 날 필경실에서 한 줄도 베끼지 못했다는 소식(`data/story/news/nino_hears_name.tres`). 〔판〕
  - S2 2막: (방향) 펜을 쥔 손으로 칙령의 조문을 베끼고 기록되는 판의 장부를 적는다 — 칼 든 손을 잃은 사람이 칼 없는 법을 가장 먼저 읽는다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 이긴 판의 상대에게서 놓여나지 못한 판관 이레네 앞에, 진 쪽에서 먼저 놓아 본 사람으로 선다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 그날의 칼이 연 가게의 카운터에서 사연을 받아 적는다. 〔노트만 → 3막〕
- 한 번의 놀라움: 줄을 청한 그가, 그 줄을 본 뒤 주인공을 놓아 준다 — `data/story/chapter_04.tres` 해낸 끝. 복선은 `data/commissions/story/scar_nino.tres` "끝을 보지 않고도 그가 꺾이는지 제 눈으로 볼 거예요"(바란 것은 벌이 아니라 증거). 〔판〕
- 나오는 판: `data/commissions/story/scar_nino.tres` · `data/story/chapter_04.tres` · `data/story/chapter_05.tres` · `data/story/news/nino_scribe.tres` · `data/story/news/nino_ledger.tres` · `data/story/news/nino_hears_name.tres` / 이름만 `data/commissions/story/sheath_adele.tres` · `data/commissions/story/guild_matteo.tres` · `data/story/news/bastiano_after_declined.tres`

## matteo
- 이름: 마테오 — 「길드장의 아들 마테오」 · 이야기 의뢰인(몰이 · 군모 · 4장 곁)
- 겉의 바람: 아버지의 체면. 몰이꾼의 자리, 회관의 법, 조례를 고칠 아버지의 안이 웃음거리가 되지 않는 것. 〔판〕
- 속의 필요: 장부 넘기는 손이 아니라 제 이름으로 서는 것. 거절의 줄이 "제가 직접 광장에 서야 합니까?"에서 "그럼 제가 서야겠죠. 장부 넘기는 손으로요."로 바뀌는 데서만 비친다. `data/commissions/variants/boar_ledger.tres` '이번 리본은 제 손으로 풀겠다고 아버지께 말씀드렸어요' · 거절 '그럼 이번엔 제가 서 볼게요'. 〔판〕
- 장점이 곧 약점: 반듯함. 장부대로 값을 맞추고 "깊은 칼자국은 하나도 안 됩니다" · "군모 말고 다른 데를 베면"으로 선을 긋는 반듯함이 판을 깨끗이 끝내게 하고, 같은 반듯함이 "장부가 허락하지 않아요"로 늘 대리인을 사게 한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 몰이(12~14일차, × 멧돼지 리본) · 회관의 군모(22일차~, × 브루노) · 4장 곁 받아 주기(× 코르넬리아 — 니노가 이 가게를 일러 준다). 플래그는 없고 셋 다 거절해도 남는 데이터가 없다 — 거절의 줄만 그가 직접 서는 쪽으로 기운다. 〔판〕
  - S1 막간: 095c의 축일 몰이 판(`data/commissions/variants/boar_ledger.tres`, 76일차 — 멧돼지 S1과 같은 판, 문 없음 · 한 글)을 두고. 088c가 1막 끝 뒤 판 하나를 더한다 — 5장 끝 표시의 사본 셋(`data/commissions/variants/matteo_signature_kept.tres` · `data/commissions/variants/matteo_signature_failed.tres` · `data/commissions/variants/matteo_signature_declined.tres`): 해냄 손은 고쳐진 조례의 장부에 증인으로 적은 제 이름, 못 해냄 · 거절 손은 아버지가 다시 낼 안의 첫 서명 때문에 조례 편 원로들이 페루초를 대리로 세웠고, 그는 값을 길드 장부가 아니라 제 주머니에서 낸다(× 페루초 · 무장 해제). 거절 = 플래그 없음. 〔판〕 095의 이듬해 몰이 판은 〔노트만 → 095〕.
  - S2 2막: (방향) 칙령이 결투를 막아도 축제의 몰이는 결투가 아니라며, 칼 없이 리본만 끊는 몰이를 길드의 놀이로 지킨다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 광장 축제에, 칼을 차지 않고 장부를 든 채 선다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 길드장이 된 해, 대리인을 사지 않는 길드장으로 몰이를 리본만 끊는 축제로 만든다. 〔노트만 → 3막〕
- 한 번의 놀라움: 회관의 법을 지키려던 그가, 연회 자리의 브루노 군모만은 쓴 채 두자고 아버지에게 청한다 — 법을 고치는 아버지의 아들이 처음 예외를 청한다. 복선은 `data/commissions/variants/guild_hat.tres`의 "아저씨가 주워 들고 자리에 앉았어요"와 거절의 줄 "아버지께 다른 길을 여쭤 볼게요". 드러남은 `data/commissions/variants/matteo_signature_kept.tres`의 둘째 문단(사본 셋 모두). 〔판〕
- 나오는 판: `data/commissions/variants/boar_drive.tres` · `data/commissions/variants/guild_hat.tres` · `data/commissions/story/guild_matteo.tres` · `data/commissions/variants/matteo_signature_kept.tres` · `data/commissions/variants/matteo_signature_failed.tres` · `data/commissions/variants/matteo_signature_declined.tres` · `data/commissions/variants/boar_ledger.tres`

## leandro
- 이름: 레안드로 — 「젊은 백작 레안드로」 · 궂은일 의뢰인 → 3장 곁 의뢰인
- 겉의 바람: 이름에 걸린 모욕을 칼로 갚는 것 — 창으로 드는 빵 냄새, 거리에 돌려진 제 이름, 송곳이 박힌 문장의 마차. "돈은 얼마든 주지." 〔판〕
- 속의 필요: 거리에서 셈이 끝난 이름으로 서는 것. "내 이름이 온 거리에 오르내릴 테니" 첫 피로 칼을 줄이고, 빵 한 덩이를 "셈이 끝났다는 뜻"으로 받는 줄에서 드러난다. 〔판〕
- 장점이 곧 약점: 넉넉함. "얼마든 주지"의 돈이 다리와 손을 사는 궂은일을 부르고, 같은 넉넉함이 "빚은 넉넉히 갚는 법이지"로 제가 다 맞아 주는 판의 값을 낸다. 그의 옳음 — 마차의 송곳과 거리에 돌린 장부는 실제 모욕이었다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 법정 판의 원고(이름만) → 궂은일 둘(굴리엘모의 다리 · 세라피나의 손 — 해내면 `story.oath_bent`, 3장 첫 문단 "백작 댁 일") → 첫 피면 족한 세관 판 → 3장 곁에서 굴리엘모의 결투를 다 받아 주는 판. 궂은일을 돌려보내면 "칼은 또 있네"로 끝나고 남는 플래그가 없다. 〔판〕
  - S1 막간: `data/commissions/chains/appeal_2.tres` — 집사가 세운 학생 검객에 맞서 양봉가 쪽 대리 값을 제가 치른다('내 이름으로 남의 겨울을 빼앗았다는 말은 듣지 않겠소'). 갈림은 `story.oath_bent`로 가른 소식 둘(`data/story/news/appeal_count_bent.tres` · `data/story/news/appeal_count_plain.tres`). 〔판〕
  - S2 2막: (방향) 끝을 보는 판을 되살리려는 루도비코를 같은 젊은 귀족으로 알아보고, 다리를 사려던 제 옛 판을 들어 제 입으로 말린다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 판의 값을 백작 가의 돈이 아니라 제 이름으로 증언한다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 저택 앞 새벽 빵 줄을 그대로 두고, 체칠리아의 언덕과 이은 정원을 연다. 〔노트만 → 3막〕
- 한 번의 놀라움: 다리를 사려던 제빵사가 결투를 청하자 피하지도 되갚지도 않고 다 받아 준 뒤 가볍게 끝내 달라 한다 — "그 값이면 차라리 내가 맞겠네"(`data/commissions/story/amends_leandro.tres`). 복선은 `data/commissions/variants/count_toll.tres` "관리를 크게 다치게 하면 내 이름이 온 거리에 오르내릴 테니"(돈이 덮지 못하는 소문을 배운 손). 〔판〕
- 나오는 판: `data/commissions/story/amends_leandro.tres` · `data/commissions/variants/noble_baker.tres` · `data/commissions/variants/noble_ledger.tres` · `data/commissions/variants/count_toll.tres` · `data/commissions/chains/appeal_2.tres` · 소식 `data/story/news/appeal_count_bent.tres` · `data/story/news/appeal_count_plain.tres` / 이름만 `data/commissions/variants/court_beehive.tres`

## silvio
- 이름: 실비오 — 「향신료 상인 실비오」 · 이야기 의뢰인(2장 곁 포함)
- 겉의 바람: 손해를 셈해 받는 것 — 부두에 쏟아진 후추, 쥐어 간 사프란 한 줌, 장터 한복판의 시비. 〔판〕
- 속의 필요: 바다 건너 짐을 들여오는 장사꾼이 이 장터에서 쫓겨나지 않고 셈이 바른 사람으로 남는 것. "저까지 시장에서 쫓겨납니다" · "제가 잡혀간단 말입니다"에 비치고, `data/commissions/variants/silvio_scale.tres` '바다 건너 짐을 들이는 장사꾼이 칼까지 들면 이 장터에서 쫓겨납니다' · '제 저울이 바르다는 걸 장터가 보기만 하면 됩니다'. 〔판〕
- 장점이 곧 약점: 조심스러운 셈. "얼굴은 두시고요" · "깊게는 마십시오" · "완장만"으로 칼을 덜 쓰게 하는 셈이 판을 가볍게 하고, 같은 셈이 제 몸은 늘 판 밖에 두고 모든 다툼을 값으로만 돌린다("물감 값보다 비싸면 곤란합니다"). 〔판〕
- 바뀜의 궤적:
  - S0 1막: 세관 완장(8일차, × 코르넬리아) · 2장 곁 첫 피(× 베아트리체 — 옛 조례를 읊다 공청 소문에 첫 피로 물러선 맞수) · 사프란 손(31일차, × 굴리엘모) · 저울 판(40일차, × 아고스티노). 플래그는 없고, 거절하면 손해를 제 몫으로 지고("자물쇠 달린 상자") 남는 데이터가 없다. 〔판〕
  - S1 막간: 베아트리체가 사프란 물감에 바랬다던 모자 띠를 제 돈으로 다시 물들이고, 거저 받는 모양은 못 하겠다는 그녀의 칼만 장터가 보는 앞에서 떨궈 달라 청한다(`data/commissions/variants/silvio_band.tres`, 83일차 — 베아트리체 7단). 문 없음 · 한 글(095 2707) — market_silvio의 결과를 말하지 않고 그 사연의 다툼(띠가 바랬다며 읊은 조례)만 되받는다. 못 해냄에도 띠를 제 가판에 걸고, 돌려보내도 이름 없이 그 가게 문 앞에 둔다. 이 판의 거절 = 플래그 없음. 〔판〕
  - S2 2막: (방향) 칙령이 대리 결투를 막으면 장터의 다툼은 다시 값과 법정으로만 간다 — 셈을 믿던 그가 값으로 끝나지 않는 다툼을 처음 들고 온다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 늘 판 밖에 있던 그가 제 이름으로 장터의 증인석에 선다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 굴리엘모 · 베아트리체와 한 장터의 이웃으로, 빵의 사프란과 띠의 물감을 댄다. 〔노트만 → 3막〕
- 한 번의 놀라움: 바랜 띠를 제 값으로 다시 물들여 베아트리체에게 보낸다 — 셈하던 사람이 셈 밖의 값을 낸다. 복선은 `data/commissions/story/market_silvio.tres` "얼굴은 두시고요"(내일도 같은 장터에 설 상대)와 `data/commissions/variants/saffron_hand.tres` "반죽할 손이니 깊게는 마십시오". 판은 `data/commissions/variants/silvio_band.tres` 사연 '그 띠들을 제 돈으로 다시 물들였습니다. 셈에는 없는 값입니다', 복선의 되받음은 둘째 문단 '띠를 꿰맬 손이니 깊게는 마십시오' · 흥정 받음 '대신 깊게는 베지 마십시오'(saffron_hand '반죽할 손이니 깊게는 마십시오'). 〔판〕
- 나오는 판: `data/commissions/variants/spice_armband.tres` · `data/commissions/story/market_silvio.tres` · `data/commissions/variants/saffron_hand.tres` · `data/commissions/variants/silvio_scale.tres` · `data/commissions/variants/silvio_band.tres`

## pippo
- 이름: 피포 — 「가면 공방 주인 피포」 · 연계 의뢰인(③ 사육제의 가면)
- 겉의 바람: 사육제의 놀이 결투가 놀이로 끝나는 것. 조합장으로서 한 판도 안 지는 가면 결투사를 한 번은 무너뜨려 아이들이 다시 가면을 사러 오게 한다. 〔판〕
- 속의 필요: 제 공방 뒷방에서 십 년 남의 가면에 색만 칠하던 도제를 그 자리에 둔 일을 바로잡는 것. 그는 처음부터 그 가면이 제 공방 것임을 안다. 〔판〕
- 장점이 곧 약점: 장인의 눈. 가면만 보고도 누구 솜씨인지 아는 눈이 가면 뒤의 얼굴은 한 번도 보지 않았다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: `data/commissions/chains/carnival_1.tres` → `chain.carnival.1`, `data/commissions/chains/carnival_2.tres` → `chain.carnival.2`, `data/commissions/chains/carnival_3.tres` → `knot.carnival`(해냄이면 `carnival_kept`). 판은 사육제의 날(18 · 25 · 30)에 머리로 서고 마감은 없다. 어느 판이든 거절하면 그 자리에서 연계가 닫히고 사육제는 가면을 쓴 채 저문다. 〔판〕
  - S1 막간: `carnival_kept`면 공방 간판 아래 로산나의 자리를 다시 낸다는 소식, 없으면 공방 문에 도제를 구한다는 쪽지. 〔노트만 → 097〕
  - S2 2막: (방향) 칙령이 가면 결투를 놀이냐 결투냐 물을 때 사육제 판의 법(세 번 · 피 없음)을 판관 앞에 증거로 낸다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 구경꾼 줄에 공방 가면을 나눠 주며 끝을 보라는 함성을 놀이로 돌린다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 공방 간판에 로산나의 이름을 나란히 건다. 〔노트만 → 3막〕
- 한 번의 놀라움: 맨얼굴로 절하는 옛 도제 앞에서 "내가 졌네" — `data/commissions/chains/carnival_3.tres` 해냄 한마디. 복선은 `data/commissions/chains/carnival_2.tres`의 "십 년을 내 뒷방에서"(그는 늘 그녀를 뒤에 두었다). 〔판〕
- 나오는 판: `data/commissions/chains/carnival_1.tres` · `data/commissions/chains/carnival_2.tres` · `data/commissions/chains/carnival_3.tres` · 소식 `data/story/news/carnival_face.tres` · `data/story/news/carnival_mask.tres` · `data/story/chapter_05.tres`

## ottavia
- 이름: 오타비아 — 「야경대장 오타비아」 · 연계 의뢰인(④ 퇴역병 브루노)
- 겉의 바람: 광장의 질서. 야경대는 시민에게 먼저 칼을 들 수 없으니 판은 대리인에게 맡기고 줄은 사람으로 지킨다. 〔판〕
- 속의 필요: 칼을 뽑지 않고도 서 있을 수 있는 사람을 곁에 두는 것. 그녀가 브루노에게서 보는 것은 칼 솜씨가 아니라 칼집에서 떨어진 손이다. 〔판〕
- 장점이 곧 약점: 규정에 대한 충실. 먼저 칼을 들지 않는 규정이 야경대를 믿게 하고, 같은 규정 때문에 광장의 일마다 남의 칼을 사야 한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: `data/commissions/chains/veteran_2.tres` → `chain.veteran.2`, `data/commissions/chains/veteran_4.tres` → `knot.veteran`(해냄이면 `veteran_kept`). 둘째 판을 거절하면 연계가 닫히고 브루노의 시험은 판에 서지 않는다. 70일차 `data/commissions/variants/watch_gown.tres`(문 `knot.veteran` — 먼저 칼을 들지 않는 규정대로 학생의 칼을 다 받아 내는 판) 〔판〕
  - S1 막간: 칙령의 소문에 야경대가 결투를 말리라는 명을 받고, 대리인 판을 시민의 일로 적어 둔다. 〔노트만 → 097〕
  - S2 2막: (방향) 규정과 칙령 사이에서 브루노의 줄을 판을 막는 줄이 아니라 판을 지키는 줄로 적는다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 판 둘레를 야경대로 두르고 판관의 칼이 떨어지는 것을 기록한다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 야경대 규정에 대리인 판의 둘레를 지킨다는 줄을 한 줄 더 쓴다. 〔노트만 → 3막〕
- 한 번의 놀라움: 규정의 사람이 "문서가 어찌 되든" 브루노를 광장 조에 세운다 — `data/commissions/chains/veteran_4.tres` 사연. 복선은 `data/commissions/chains/veteran_2.tres` "칼집에 손이 가면 시험은 끝이에요"(그녀가 본 것은 문서가 아니라 손이었다). 〔판〕
- 나오는 판: `data/commissions/chains/veteran_2.tres` · `data/commissions/chains/veteran_4.tres` · 소식 `data/story/news/veteran_sergeant.tres` · `data/story/news/veteran_line.tres` · `data/commissions/variants/watch_gown.tres`

## ferruccio
- 이름: 페루초 — 상대 「페루초」(opponent_12) · 대학의 학생 검객(연계 ⑧ · ⑦ · ⑫의 상대, ⑧의 한 판은 의뢰인)
- 겉의 바람: 교본대로 이기는 것. 학칙과 검술 교본에 적힌 대로 하면 늘 옳다는 것을 장터 앞에서 보이려 하고, 외상도 학칙대로 학위 받는 날에 갚겠다고 한다(`data/commissions/variants/draper_gown.tres`). 〔판〕
- 속의 필요: 책 밖에서도 설 자리가 있다는 것. 방앗간 집 장학생이라 교본은 그가 가진 유일한 자격이고, 한 번 틀리면 대학에서 밀려난다고 믿는다. ⑧에서 학생들의 칼로 나서는 까닭이 그것이다. `data/commissions/chains/town_gown_2.tres`에서 학장의 경고 뒤 학칙의 대리 조항으로 제 장학금에서 대리를 산다 — '책 말고는 가진 게 없습니다'. 〔판〕
- 장점이 곧 약점: 정확함. 박자가 한 번도 어긋나지 않는 칼이 그를 대학의 대표로 세우고, 같은 박자가 그를 읽히게 한다 — 마지막에 친 줄을 늘 닫으니 다른 줄은 늘 열려 있다. 판 밖에서도 학칙을 지키는 손이 남의 셈을 미룬다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 되풀이 판 `data/commissions/variants/draper_gown.tres`(에밀리오의 가운 값 — 지금은 연습 화면에만). ⑧에서 학생 쪽 칼(`chain.town_gown.1` — 38일차 첫 얼굴 · `chain.town_gown.3`)과 의뢰인(`chain.town_gown.2`), ⑦에서 백작 댁 집사가 세운 법학부 대리(`chain.appeal.2`). 꼬리 판 draper_gown의 문은 `knot.town_gown`(⑧을 끝까지 맡은 손만 — 어느 판이든 돌려보내면 서지 않는다), 꼬리 자리는 79일차부터의 막간 꼬리 tail_b1 · b6(096c — 그 손의 되풀이 상대가 된다). ⑫ 첫 판 `data/commissions/chains/physician_1.tres`(64일차 — 의사 조합 원로가 제 돈으로 산 대리, 조항을 쥔 칼). 〔판〕
  - S1 막간: 55일차에 늦은 단 하나(6단 교본에 없는 박 — 한 줄을 차례로 세 번 치되 셋째 앞에서 한 박을 더 쉰다. 마지막 줄은 그대로 가린다. 이름과 세는 말 '하나, 둘 — 셋'이 예비 시작에 보인다). 까닭의 첫 귀띔은 54일차 매듭 `data/commissions/chains/town_gown_4.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 '교본에 없는 한 박을 넣겠답니다' — 시험관 아고스티노의 엇박을 본 판), 64일차 `data/commissions/chains/physician_1.tres` 첫 문단이 잇는다. 단은 결과로 갈리지 않는다(091 2171 — 해냄 표시 `town_gown_kept`는 놀라움의 자리로 남긴다). 되풀이 판 `data/commissions/variants/draper_gown.tres` 첫 문단의 귀띔은 규칙 갈래 R08f 뒤다(096e2 2622). 70일차 야경대 판 `data/commissions/variants/watch_gown.tres`의 상대(받아 주기 × 6단). 〔판〕
  - S2 2막: (방향) 칙령 앞에서 법을 배우는 학생으로 판관의 법정 편에 섰다가, 판이 다툼을 피 없이 닫는 것을 제 눈으로 본 증인이 된다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 교본이 아니라 제 손으로 적은 판의 절차를 판관 앞에 낸다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 대학에서 판의 교본을 새로 쓰고, 그 첫 장에 우리 가게를 적는다. 〔노트만 → 3막〕
- 한 번의 놀라움: 학위 날을 기다리지 않고 에밀리오의 남은 가운 값을 제 발로 치른다 — 학칙보다 셈을 먼저 지키는 단 한 번. 복선은 `data/commissions/variants/draper_gown.tres` 해냄 한마디 "나머지는 학위 날이라나"(그는 떼먹는 사람이 아니라 적힌 날을 지키는 사람이다)와 버릇 "교본 첫 장"(틀리면 처음부터 다시 한다). 〔노트만 → 096〕 096e2가 R08f 뒤로 미뤘다(`draper_gown`이 R08f 목록 — 096e2 2623).
- 칼과 사연: 교본대로(올리브빛). 한 줄에서 높이를 차례로 치고 마지막에 친 줄을 닫는다. 고유 길과 버릇은 모든 단에서 박자가 한 박이고 예비가 두 박이다. 5단의 넘김은 세 층 뒤 이웃 줄로 한 장을 넘긴다. 버릇 "칼 든 손을 두 번 스치면 교본 첫 장으로 돌아가 허리께를 왼쪽 오른쪽으로 벤다"는 흐트러지면 처음부터 다시 하는 학생의 손이다. 1단은 첫 판 `town_gown_1`(38일차)부터이고, 단 다섯은 2단부터 41 · 44 · 47 · 50일차이고 55일차에 늦은 단 하나(교본에 없는 박 — 셋째 앞에서 한 박을 쉰다). 〔판〕
- 나오는 판: 되풀이 판 `data/commissions/variants/draper_gown.tres`(79일차부터 막간 꼬리 tail_b1 · b6, 문 knot.town_gown — 096c) · ⑧ `data/commissions/chains/town_gown_1.tres` · `data/commissions/chains/town_gown_2.tres`(의뢰인) · `data/commissions/chains/town_gown_3.tres` · ⑦ `data/commissions/chains/appeal_2.tres` · ⑫ `data/commissions/chains/physician_1.tres` · `data/story/chapter_05.tres` · 1막 끝 뒤 `data/commissions/variants/matteo_signature_kept.tres` · `data/commissions/variants/matteo_signature_failed.tres` · `data/commissions/variants/matteo_signature_declined.tres` · 70일차 `data/commissions/variants/watch_gown.tres`(오타비아 의뢰, 문 knot.veteran)

## sandro
- 이름: 산드로 — 「도제 우두머리 산드로」 · 연계 의뢰인(⑧ 학생 대 장인)
- 겉의 바람: 도제들이 대학 앞 길에서 비키지 않는 것 — 수레가 지나가게 한다. 〔판〕
- 속의 필요: 제가 못 간 길을 간 사람이 그 길에서 밀려나지 않는 것. 같은 방앗간 마을에서 장학 시험을 같이 보고 떨어져 길드에 들었다(`data/commissions/chains/town_gown_4.tres`). 〔판〕
- 장점이 곧 약점: 앞장서는 의리. "우리 애들" 몫을 제가 지는 고집이 도제를 묶고, 같은 고집이 다툼을 판마다 키운다(칼을 못 차 대리를 산다). 〔판〕
- 바뀜의 궤적:
  - S0 1막: `data/commissions/chains/town_gown_1.tres` → `chain.town_gown.1`, `data/commissions/chains/town_gown_3.tres` → `chain.town_gown.3`, `data/commissions/chains/town_gown_4.tres` → `knot.town_gown`(해냄이면 `town_gown_kept`). 어느 판이든 돌려보내면 연계가 닫혀 도제들은 길을 돌아간다. 〔판〕
  - S1 막간: (방향) 도제와 학생이 다툼을 적는 장부(길드의 장부가 아니다 — 2362에 맞춤)의 첫 서명인이 된다. 〔노트만 → 097〕
  - S2 2막: (방향) 칙령 앞에서 도제들의 판 값을 길드가 아니라 제 이름으로 낸다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 도제와 학생을 한 줄에 세워 구경꾼 줄이 판으로 번지지 않게 한다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 방앗간 마을의 길을 도제와 학생이 함께 닦는 의뢰인으로 온다. 〔노트만 → 3막〕
- 한 번의 놀라움: 학생의 장학 자리를 제 돈으로, 녀석 몰래 지킨다 — `data/commissions/chains/town_gown_4.tres` 사연. 복선은 `data/commissions/chains/town_gown_1.tres` "어릴 적부터 책에 적힌 대로만"과 `data/commissions/chains/town_gown_3.tres` "방앗간 마을에 못 돌아갑니다". 〔판〕
- 나오는 판: `data/commissions/chains/town_gown_1.tres` · `data/commissions/chains/town_gown_3.tres` · `data/commissions/chains/town_gown_4.tres` · 소식 `data/story/news/town_gown_table.tres` · `data/story/chapter_05.tres`

## marzia
- 이름: 마르치아 — 상대 「마르치아」(opponent_13) · 견직 길드의 시험관(연계 ⑨ 셋 · ⑩ 첫 판의 상대)
- 겉의 바람: 시험은 적힌 잣대대로 치르는 것. 도제의 걸작이든 대금업자가 잡아 둔 비단이든 같은 규칙으로 재고, 규칙 밖의 사정은 듣지 않는다(`data/commissions/variants/usurer_exam.tres`). 〔판〕
- 속의 필요: 제가 치른 시험이 옳았다는 것. 그녀는 여자라는 까닭으로 장인 시험을 두 해 미뤄 받았고, 잣대를 한 치도 굽히지 않아야 그때 받은 자격도 굽지 않는다고 믿는다. `data/commissions/chains/masterpiece_2.tres`에서 루치아가 들은 말로 선다("시험관도 과부의 도제였대요 … 그래서 더 굽히지 않는대요"). 〔판〕
- 장점이 곧 약점: 공정함. 누구에게나 같은 물음을 내는 손이 도제들의 믿음을 사고, 같은 손이 낡은 규칙까지 그대로 지켜 사정을 보지 않는다. 칼에서도 물음은 늘 가운데 줄에서 오고 틀이 서면 답을 받는다 — 공정해서 읽힌다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 되풀이 판 `data/commissions/variants/usurer_exam.tres`(비토리오의 저당 잡힌 비단 — 79일차부터 막간 꼬리 tail_b3 · b7, 문은 `knot.masterpiece` — 096c). ⑨에서 루치아의 시험관(`chain.masterpiece.1` — 46일차 첫 얼굴 · `chain.masterpiece.2` · `knot.masterpiece`), ⑩ 첫 판(`chain.wedding.1`)에서 길드 밖 혼수 비단에 표를 찍지 않는 시험관. ⑨의 어느 판이든 돌려보낸 손에게는 `knot.masterpiece`가 서지 않아 비토리오의 시험 판도 서지 않는다(096c가 문 자리를 넣음). 〔판〕
  - S1 막간: ⑨의 결과를 겪은 뒤 물음 하나를 바꾼다 — 늦은 단 하나(2171의 꼴). 59일차에 늦은 단 하나(6단 열어 둔 물음 — 허리로 묻는 맞받을 길 가운데 둘이, 답하지 않고 채점까지 받은 응시자에게도 짧은 틈을 남긴다. 과녁 틀은 그대로라 답하는 손은 지금과 같다). 까닭의 첫 귀띔은 58일차 매듭 `data/commissions/chains/masterpiece_3.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 "대답 못 해도 틈을 남기는 물음을 섞겠대요" — 제 잣대가 틀렸을지 모른다고 처음 인정한 판), 비토리오의 `data/commissions/variants/usurer_exam.tres`(문 `knot.masterpiece` — 79일차부터의 꼬리) 첫 문단이 잇는다. 매듭을 거절했거나 못 만난 손에게는 그 판이 서지 않는다(096e 2610). 〔판〕
  - S2 2막: (방향) 칙령이 시험장 밖의 다툼까지 법정으로 보내려 하자, 물음과 채점이 정해진 판을 판관에게 본보기로 보인다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 판의 채점관 자리에 서서, 이긴 쪽이 아니라 약속을 지킨 쪽을 적는다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 시험관의 잣대를 루치아에게 넘기고 제 베틀로 돌아간다. 〔노트만 → 3막〕
- 한 번의 놀라움: 제가 낙제를 준 걸작을 제 이름으로 길드에 다시 재 달라고 청한다 — 제 채점이 틀렸을 수 있다고 처음 인정하는 단 한 번. 복선은 `data/commissions/variants/usurer_exam.tres` 해냄 한마디 "비단 한 필은 재 보겠다더군"(그녀는 규칙보다 잣대를 믿는다)과 버릇 "되묻기"(맞힌 답도 한 번 더 의심한다). `data/commissions/chains/masterpiece_3.tres` 사연(해냄 · 못 해냄 모두 "청은 거두지 않았다"). 〔판〕
- 칼과 사연: 문답(오디빛). 물음은 늘 가운데 줄에서 오고, 허리로 묻고 과녁 틀이 서면 찔러 답하고 위 · 아래로 묻거나 틀 없이 되물으면(4단부터) 막고 채점까지 받은 뒤 친다. 답하지 않은 물음에는 틈이 없다. 버릇 "허리를 두 번 스치면 되묻는다"는 맞힌 응시자를 한 번 더 시험하는 손이다. 1단은 첫 판 `data/commissions/chains/masterpiece_1.tres`(46일차)부터이고, 단 다섯은 2단부터 49 · 52 · 55 · 58일차이고 59일차에 늦은 단 하나. 〔판〕
- 나오는 판: 상대 파일 `data/opponents/opponent_13.tres`(연습 화면 — 1단부터) · 되풀이 판 `data/commissions/variants/usurer_exam.tres`(79일차부터 막간 꼬리 tail_b3 · b7, 문 knot.masterpiece — 096c) · `data/commissions/chains/masterpiece_1.tres` · `data/commissions/chains/masterpiece_2.tres` · `data/commissions/chains/masterpiece_3.tres` · `data/commissions/chains/wedding_1.tres` · `data/commissions/variants/washer_bank.tres`(85일차, 문 knot.dyers — 095b)

## lucia
- 이름: 루치아 — 「견직 길드 도제 루치아」 · 연계 의뢰인(⑨ 장인 시험)
- 겉의 바람: 장인 시험 명부에 제 이름 한 줄 — 과부 마님의 도제도 시험을 본다는 것(`data/commissions/chains/masterpiece_1.tres`). 〔판〕
- 속의 필요: 마님의 베틀에서 배운 손이 제대로 배운 손이었다는 것. 조항은 마님을 스승 없는 사람으로 친다. "제 스승이 베틀집 과부 마님인데"로만 비친다. 〔비침〕
- 장점이 곧 약점: 끈기. 옛 장부를 뒤져 다른 조항을 찾아내는 끈기가 길을 열고(`data/commissions/chains/masterpiece_2.tres`), 같은 끈기가 낙제 뒤에도 시험관 앞에 한 판을 더 세운다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: `chain.masterpiece.1`(`data/commissions/chains/masterpiece_1.tres` 46일차) · `chain.masterpiece.2`(`data/commissions/chains/masterpiece_2.tres` 51일차) · `knot.masterpiece`(`data/commissions/chains/masterpiece_3.tres` 58일차). 어느 판이든 돌려보내면 연계가 닫혀 걸작은 마님 베틀에 걸린 채다. 〔판〕
  - S1 막간: (방향) 다시 잰 날 뒤 — 장인이 되든 한 해를 더 짜든 마님의 베틀을 제 이름으로 잇는다(097이 끝 판에 결과 표시를 더함). 〔노트만 → 097〕
  - S2 2막: (방향) 칙령이 길드 조항까지 다시 적을 때 과부의 도제 조항을 고치는 청의 증인으로 선다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 시험장의 물음과 채점을 판관 앞에 옮겨 적는다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 마르치아의 잣대를 물려받는다(마르치아 S4와 짝). 〔노트만 → 3막〕
- 한 번의 놀라움: 다시 재는 날, 제 걸작의 흠을 먼저 짚는다 — 이긴 시험보다 맞는 잣대를 바란다(마르치아의 놀라움과 짝). 〔노트만 → 097〕
- 나오는 판: `data/commissions/chains/masterpiece_1.tres` · `data/commissions/chains/masterpiece_2.tres` · `data/commissions/chains/masterpiece_3.tres` · 소식 `data/story/news/masterpiece_clause.tres`

## giovanna
- 이름: 조반나 — 「신부 어머니 조반나」 · 연계 의뢰인(⑩ 혼사의 명예)
- 겉의 바람: 딸의 혼례를 흠 없이 — 혼수에 피 묻은 이야기도, 문간의 칼도 없이(`data/commissions/chains/wedding_1.tres` · `data/commissions/chains/wedding_2.tres`). 〔판〕
- 속의 필요: 집 베틀로 짠 비단의 집이 길드 표 없이도 사돈과 마주 서는 것 — 큰아버지의 "가난한 집 딸"에 맞선다. 〔비침〕
- 장점이 곧 약점: 옛말. 옛 풍습과 법도를 아는 것이 혼삿길을 지키고(첫 피면 끝난다는 법도 · 문 앞 겨루기), 같은 옛말이 혼삿길에 칼을 세 번 부른다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: `chain.wedding.1`(`data/commissions/chains/wedding_1.tres` 55일차) · `chain.wedding.2`(`data/commissions/chains/wedding_2.tres` 61일차) · `knot.wedding`(`data/commissions/chains/wedding_3.tres` 66일차). 어느 판이든 돌려보내면 연계가 닫힌다(혼례는 글 밖에서 치러진다). 〔판〕
  - S1 막간: (방향) 사돈이 된 굴리엘모네 새벽 빵 줄에 딸의 비단을 내건다. 〔노트만 → 097〕
  - S2 2막: (방향) 칙령이 혼사의 시비까지 법정으로 보내려 할 때, 첫 피에서 끝난 혼사를 증언한다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 구경꾼 줄에서 혼례 빵을 나누며 끝을 보지 않은 혼사의 본보기로 선다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 딸의 집 베틀에서 짠 비단이 길드 표 없이 장터 좌판에 걸린다. 〔노트만 → 3막〕
- 한 번의 놀라움: 칼을 산 신랑 큰아버지를 첫 피 뒤 혼례 빵 자리에 먼저 부르겠다 한다 — `data/commissions/chains/wedding_2.tres` 사연. 복선 `data/commissions/chains/wedding_1.tres` "옛말에 혼삿길엔 칼집을 닫아 두랬지요". 〔판〕
- 나오는 판: `data/commissions/chains/wedding_1.tres` · `data/commissions/chains/wedding_2.tres` · `data/commissions/chains/wedding_3.tres` · 소식 `data/story/news/wedding_talk.tres`

## ugo
- 이름: 우고 — 상대 「우고」(opponent_14) · 순례길의 옛 용병(연계 ⑪ 첫 판 · 끝 판 · ⑫ 둘째 판의 상대)
- 겉의 바람: 값을 받고 길을 지키는 것. 정한 값이면 누구의 짐이든 성문까지 데려다주고, 값 밖의 싸움에는 칼을 빼지 않는다 — 노름판에 이름이 걸려도 판돈은 남의 일이다(`data/commissions/variants/bet_hand.tres`). 〔판〕
- 속의 필요: 제 칼이 한 번은 값 없이 쓰였다는 것. 젊어서 품삯이 끊긴 밤에 용병대와 함께 순례 행렬을 두고 물러섰고, 그 밤에 칼 팔에 화살을 맞았다. 그 뒤 길을 떠나지 못한다. `data/commissions/chains/relic_4.tres`에서 구호소 사람들의 말로 선다 — 그 고개, 품삯이 끊긴 밤, 칼 팔의 화살. `data/commissions/chains/physician_2.tres`의 '오래된 화살 자국'이 앞서 비춘다. 〔판〕
- 장점이 곧 약점: 물러설 때를 아는 것. 질 싸움에서 빠지는 손이 그를 늙도록 살렸고, 같은 손이 지켜야 할 자리에서도 먼저 물러서게 한다. 칼에서도 붙으면 밀어내고 치고 나면 물러선다 — 제 간격을 지켜서 읽힌다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 되풀이 판 `data/commissions/variants/bet_hand.tres`(가스파로의 여관 골목 내기 — 79일차부터 막간 꼬리 tail_b2 · b5, 문은 `knot.relic` — 096c). ⑪ 첫 판(`chain.relic.1` — 62일차 첫 얼굴, 여관 주인들의 값으로 선 길목) · 끝 판(`knot.relic` — 78일차, 옛 용병의 법), ⑫ 둘째 판(`chain.physician.2` — 69일차, 같은 여관 주인들의 값). ⑪의 어느 판이든 돌려보낸 손에게는 `knot.relic`이 서지 않아 가스파로의 골목 판도 서지 않는다(096c가 문 자리를 넣음). 〔판〕
  - S1 막간: ⑪의 결과를 겪은 뒤 한 번 물러서지 않는다 — 늦은 단 하나(2171의 꼴). 79일차에 늦은 단 하나(6단 버텨 서기 — 세 걸음 빠지기 둘에 꺾쇠 없는 짝이 더해져, 치고도 그 자리에 선다. 따라붙은 손은 밀착에서 그의 밀치기를 부른다). 까닭의 첫 귀띔은 78일차 매듭 `data/commissions/chains/relic_4.tres`의 정산 한마디(해냄 · 부분 · 못 해냄 모두 "치고도 물러서지 않는 칼을 섞겠답니다"), 가스파로의 `data/commissions/variants/bet_hand.tres`(문 `knot.relic` — 79일차부터의 꼬리) 첫 문단이 잇는다. 빠지는 길을 바꾸지 않고 짝을 더한 것은 T113의 읽을 양 때문이다(096e 2609). 〔판〕
  - S2 2막: (방향) 칙령이 사사로운 호위를 막자 칼을 맡기고 순례 행렬을 법정 서기 앞까지 맨손으로 데려간다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 판에서 물러설 자리가 있어도 끝까지 길목에 선다 — 값 없이. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 순례길 첫 여관의 문지기로 칼을 벽에 걸어 둔다. 〔노트만 → 3막〕
- 한 번의 놀라움: 값을 받지 않고 순례자의 성유물을 제 등에 지고 간다 — 품삯으로만 칼을 쓰던 사람이 처음 공짜로 짐을 지는 단 한 번. 복선은 `data/commissions/variants/bet_hand.tres` 해냄 한마디 "셈도 안 하고 성문 쪽 순례자들한테 가더군"과 버릇 "발목 베기"(옛 상처를 건드리면 처음으로 버틴다). ⑪ 끝 판 `data/commissions/chains/relic_4.tres`의 해냄 · 못 해냄 한마디(칼이 떨어지든 아니든 함을 제 등에 지고 값을 받지 않는다). 〔판〕
- 칼과 사연: 길목 지키기(밤길빛). 같은 예비 동작에서 숙여 밀치는 길과 치고 물러나는 길(꺾쇠)이 갈리고, 밀착에 선 손은 밀치기에 한 칸 빠져야, 교전에 선 손은 빠지기에 따라붙어야 틈을 얻는다. 1~3단은 가운데 줄이 밀치기 · 옆 줄이 빠지기이고 4단부터 옆 줄에서도 민다. 버릇 "칼 팔을 세 번 스치면 옛 상처를 감싸고 발목을 벤다"는 물러서던 칼이 처음 버티는 손이다. 1단은 첫 판 `relic_1`(62일차)부터이고, 단 다섯은 2단부터 65 · 68 · 71 · 74일차이고 79일차에 늦은 단 하나. 〔판〕
- 나오는 판: 상대 파일 `data/opponents/opponent_14.tres`(연습 화면 — 1단부터) · 되풀이 판 `data/commissions/variants/bet_hand.tres`(79일차부터 막간 꼬리 tail_b2 · b5, 문 knot.relic — 096c) · `data/commissions/variants/porter_price.tres`(80일차, 문 knot.dyers — 095b) · ⑪ `data/commissions/chains/relic_1.tres` · `data/commissions/chains/relic_4.tres` · ⑫ `data/commissions/chains/physician_2.tres` · 소식 `data/story/news/pilgrim_road.tres`

## benedetto
- 이름: 베네데토 — 「순례자 베네데토」 · 연계 의뢰인(⑪ 순례자와 성유물)
- 겉의 바람: 산골 마을 성당의 함을 큰 성지까지 지고 가 축복받아 마을로 돌아가는 것 — 길목의 값도 숲의 짐승도 놀이패도 함을 비켜 가게 한다(`data/commissions/chains/relic_1.tres` · `data/commissions/chains/relic_2.tres` · `data/commissions/chains/relic_3.tres`). 〔판〕
- 속의 필요: 함 속이 정말 성인의 것인지 그도 모른다. 그가 지키는 것은 뼈가 아니라 마을 사람들이 함에 맡긴 기도다 — `data/commissions/chains/relic_3.tres` 사연. 〔판〕
- 장점이 곧 약점: 우직한 걸음. 둘러 가지 않는 걸음이 산골에서 이 성까지 그를 데려왔고, 같은 걸음이 값을 치르지도 둘러 가지도 않아 길목마다 칼을 부른다(`data/commissions/chains/relic_1.tres` · `data/commissions/chains/relic_4.tres`). 〔판〕
- 바뀜의 궤적:
  - S0 1막: `chain.relic.1`(`data/commissions/chains/relic_1.tres` 62일차) · `chain.relic.2`(`data/commissions/chains/relic_2.tres` 67일차) · `chain.relic.3`(`data/commissions/chains/relic_3.tres` 73일차) · `knot.relic`(`data/commissions/chains/relic_4.tres` 78일차). 어느 판이든 돌려보내면 연계가 닫히고 그는 함을 지고 혼자 다른 길을 찾는다. 〔판〕
  - S1 막간: (방향) 큰 성지에서 돌아오는 길에 축복받은 함을 지고 이 성을 다시 지난다 — 우고가 앞장서 온다(우고 S1과 짝). 〔노트만 → 097〕
  - S2 2막: (방향) 칙령이 사사로운 호위를 막자 순례길 길목 다툼의 증인으로 판관 앞에 선다(우고 S2와 짝). 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 순례자 줄을 이끌고 광장에 선다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 엔딩 뒤에도 순례철마다 함을 지고 이 성을 지난다 — 막과 상관없이 서는 길의 이야기(074). 〔노트만 → 3막〕
- 한 번의 놀라움: 순례 행렬을 두고 물러섰던 칼이라는 말을 듣고도 그 사람 등에 함을 맡기고 싶다 한다 — `data/commissions/chains/relic_4.tres` 사연. 복선 `data/commissions/chains/relic_1.tres` 해냄 "길을 비키며 함을 한참 보더군요". 〔판〕
- 나오는 판: `data/commissions/chains/relic_1.tres` · `data/commissions/chains/relic_2.tres` · `data/commissions/chains/relic_3.tres` · `data/commissions/chains/relic_4.tres`

## taddeo
- 이름: 타데오 — 「의사 타데오」 · 연계 의뢰인(⑫ 역병 뒤의 의사)
- 겉의 바람: 의사로 일할 자리 — 회관의 조항에도 약방을 열고(`data/commissions/chains/physician_1.tres`), 성문 밖에 천막을 쳐 들어오는 순례자를 보는 것(`data/commissions/chains/physician_2.tres`). 〔판〕
- 속의 필요: 역병 때 남은 것이 용기가 아니었다고 말하는 것 — 갈 별장이 없어 남았을 뿐이다. 사람들이 부르는 "남은 의사"가 그에게는 짐이다(`data/commissions/chains/physician_3.tres` 사연). 〔판〕
- 장점이 곧 약점: 남는 고집. 떠나지 않는 고집이 역병 한 해를 버티게 했고, 같은 고집이 조항 앞에서도 길가에서도 물러서지 않아 칼을 부른다(못 해냄 "약은 계속 짓겠소" · "순례자 낯빛만 보겠소"). 〔판〕
- 바뀜의 궤적:
  - S0 1막: `chain.physician.1`(`data/commissions/chains/physician_1.tres` 64일차) · `chain.physician.2`(`data/commissions/chains/physician_2.tres` 69일차) · `knot.physician`(`data/commissions/chains/physician_3.tres` 74일차). 어느 판이든 돌려보내면 연계가 닫히고 그는 혼자 약방 문에 선다. 〔판〕
  - S1 막간: 072 — 막간 판의 줄(`knot.physician`): 들러 붕대 한 꾸러미를 선반에 얹는다. 〔판〕
  - S2 2막: (방향) 칙령이 결투를 막을 때, 판이 피를 덜 흘리게 한다는 것을 상처를 꿰맨 의사로 증언한다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 판 곁에 붕대를 들고 서 있다가, 끝을 보는 판이 오면 먼저 막아선다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 성문 밖 천막이 순례철마다 서는 자리가 된다(베네데토 · 우고의 길과 겹침). 〔노트만 → 3막〕
- 한 번의 놀라움: 역병 때 떠난 원로에게 다음 역병엔 둘이 남자고 청한다 — 남은 사람이 떠난 사람을 탓하지 않는 단 한 번. `data/commissions/chains/physician_3.tres` 사연(해냄 "원로가 등불을" · 못 해냄 "청은 했소"). 복선 `data/commissions/chains/physician_1.tres` "역병 한 해에 볼 피는 다 봤소". 〔판〕
- 나오는 판: `data/commissions/chains/physician_1.tres` · `data/commissions/chains/physician_2.tres` · `data/commissions/chains/physician_3.tres` · `data/story/chapter_05.tres` · 소식 `data/story/news/physician_queue.tres`
