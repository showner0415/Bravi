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
- 길이: 인물당 1~1.5KB, 칸마다 한두 문장. 깊이는 판의 글을 늘려서가 아니라 판의 수로 쌓는다.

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
- 예정 머리: pippo · ottavia · ferruccio · sandro · marzia · lucia · giovanna · ugo · benedetto · taddeo
- 다음 묶음은 제 id를 여기 더하고, 노트를 "예정" 머리 앞에 넣는다.

## bartolo
- 이름: 바르톨로 — 상대 「바르톨로」(opponent_01) · 되풀이 상대
- 겉의 바람: 이겨서 체면을 세우는 것. 걸핏하면 결투장을 내고, 아버지 칼을 찾자 들떠서 아무에게나 또 낸다. 〔판〕
- 속의 필요: 아버지의 빚과 이름을 제 손으로 갚고 칼을 내려놓아도 되는 자리. 결투로 번 돈이 다 아버지 빚으로 가서 남의 삯을 떼먹는다는 것은 누이의 한 줄로만 비친다. 〔비침〕
- 장점이 곧 약점: 놓지 않는 손. 막혀도 다시 휘두르고 떨어진 칼을 고쳐 쥐는 끈기가 아버지 칼을 되찾게 했고, 같은 손이 결투질과 빚을 놓지 못하게 묶는다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 품삯 · 빨래 삯 · 모자값을 떼먹은 상대로 선다(`data/commissions/variants/first_blood_poor.tres` → `tomaso_helped`, `washer_done` 뒤의 `data/commissions/variants/washer_hand.tres`). 아버지 칼 연계에서 칼을 되찾고(`chain.fathers_sword.3`), 끝 판 `data/commissions/variants/sister_sword.tres`를 정산하면 결과와 상관없이 `knot.fathers_sword`가 선다. 끝 판을 거절하면 남는 데이터 플래그가 없다. 〔판〕
  - S1 막간: 늦은 단 하나가 `knot.fathers_sword`의 날(37일차~) 뒤에 선다. 단은 결과로 갈리지 않으니, 아버지 칼의 무게로 이어 베기의 박이 바뀌는 짝 하나다(빠르게가 아니라 결이 다르게, T113 그대로). 갈리는 것은 단 뒤 첫 판(그가 상대인 꼬리 판의 사본) 사연의 첫 문단이다. 해냄(sister_sword의 해냄 플래그 — 094가 더함)이면 "칼을 세 번 떨군 뒤로 오라버니가 끊어 베고 다시 쥐어요", 못 해냄 · 거절(해냄 플래그 없음)이면 "아버지 칼이 무거워 베기가 길어졌어요"로 같은 짝을 설명한다. 남는 것: 버릇 "막히면 큰 베기", 외상 · 품삯 판의 상대 자리. 〔노트만 → 094〕
  - S2 2막: (방향) 칙령이 사적인 결투를 막으려 하자 결투로 빚을 갚던 그가 루도비코의 "옛 끝을 보는 판" 쪽에 기운다. 누이가 그를 붙든다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날, 아버지 칼을 찬 채 구경꾼 줄에서 끝내 뽑지 않는다. 놓지 않던 손이 처음으로 칼자루를 놓고 버틴다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 떼먹었던 삯을 갚으러 토마소 · 넬라를 찾는 의뢰인으로 카운터에 선다. 〔노트만 → 3막〕
- 한 번의 놀라움: 체면 때문에 싸우던 사람이 진 판에 웃는다 — `data/commissions/chains/fathers_sword_3.tres` 정산 "지고도 웃더군". 복선은 `data/commissions/throw_match.tres` "한 번만 이기면 … 그만둘 거예요"(그를 채우는 것은 이긴 판이 아니라 아버지 칼로 끝까지 낸 판이었다). 〔판〕
- 칼과 사연: 이어 베기(청록). 한 번 들면 멈추지 않는 베기가 놓지 않는 성미와 같다. 버릇 "막히면 큰 베기"는 누이 · 토마소 · 넬라 · 클라라가 사연마다 "성질을 못 이기고"로 귀띔한다. 단은 4~11일차에 다 오르고 머문다. 〔판〕
- 나오는 판: `data/commissions/variants/first_blood_poor.tres` · `data/commissions/variants/washer_hand.tres` · `data/commissions/chains/fathers_sword_3.tres` · `data/commissions/variants/sister_sword.tres` · 꼬리에서 상대로만: throw_match · feather_cut · first_blood · throw_bet

## ines
- 이름: 이네스 — 「바르톨로의 누이 이네스」 · 되풀이 의뢰인
- 겉의 바람: 오라버니가 결투질을 그만두는 것. 져 주기 · 모자 떨구기 · 칼 떨구기로 그 길을 하나씩 막는다. 〔판〕
- 속의 필요: 오라버니의 뒷수습에서 놓여나 제 이름으로 사는 것. 사연마다 "제가"(제가 판을 잡았어요 · 제가 숨겨 볼게요)가 이어지지만 저를 위한 청은 아직 한 번도 없다. 〔비침〕
- 장점이 곧 약점: 몰래 지키는 손. 오라버니가 모르게 판을 짜는 꼼꼼함이 그를 다치지 않게 하고, 같은 비밀이 그를 아이로 두고 그녀를 묶는다("오라버니는 아무것도 몰라요"). 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 꼬리의 `data/commissions/throw_match.tres` · `data/commissions/variants/sister_hat.tres`로 되풀이하고, 아버지 칼 연계를 연다(`data/commissions/chains/fathers_sword_1.tres` → `chain.fathers_sword.1`). 끝 판 `data/commissions/variants/sister_sword.tres`(`chain.fathers_sword.3` 뒤)를 정산하면 `knot.fathers_sword`. 꼬리 판을 거절하면 남는 플래그가 없고, 끝 판을 거절하면 매듭도 서지 않는다. 〔판〕
  - S1 막간: 꼬리 판(throw_match · sister_hat)의 사본으로 갈린다. 갈림: 해냄 = sister_sword의 해냄 플래그(094가 더함) / 못 해냄 = `knot.fathers_sword` 있음 · 해냄 플래그 없음 / 거절 = 둘 다 없음(S0 판이 그대로 돈다). 해냄이면 빈 칼집의 오라버니와 처음 터놓고, "이번엔 오라버니도 알아요"라며 숨기지 않은 판(져 주기 대신 받아 주기 · 대련)을 청한다. 못 해냄이면 칼은 허리에 남고, 숨기려다 들킨 뒤 "마지막으로" 한 번 더 져 달라 한다 — 뒷수습이 깊어진다. 남는 것: 피를 보지 말라는 조건, 첫 문단의 오라버니 버릇 귀띔, 그녀의 "제가". 〔노트만 → 094〕
  - S2 2막: (방향) 칙령이 오면 법정에 갈 돈이 없는 집의 다툼은 갈 곳을 잃는다(2166 ③). 칼을 싫어하던 그녀가 끝을 보지 않는 판을 지키는 쪽의 말을 한다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 앞에서 처음으로 저를 위한 의뢰를 든다. 오라버니가 아니라 제 다툼이다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 의뢰서의 이름에서 "바르톨로의 누이"가 빠지고, 오라버니와 나란히 빚 장부를 들고 온다. 〔노트만 → 3막〕
- 한 번의 놀라움: 결투질을 막으려던 사람이 제 손으로 결투를 산다 — `data/commissions/chains/fathers_sword_1.tres` "그 전에 제가 판을 잡았어요". 복선은 `data/commissions/throw_match.tres`(봐준 티 없이 지게 해 달라 — 결과를 몰래 짜는 사람). 〔판〕
- 나오는 판: `data/commissions/throw_match.tres` · `data/commissions/variants/sister_hat.tres` · `data/commissions/chains/fathers_sword_1.tres` · `data/commissions/variants/sister_sword.tres`

## clara
- 이름: 클라라 — 「모자 장인 클라라」 · 되풀이 의뢰인
- 겉의 바람: 모자값과 손님. 깃털 · 소매 · 가면처럼 남의 것 하나만 떨궈 제 가게 앞을 되찾는 것. 〔판〕
- 속의 필요: 대리인 뒤가 아니라 제 이름으로 서는 것. 조합 법도대로라면 칼도 제가 들어야 한다는 걸 안다. 〔비침〕
- 장점이 곧 약점: 조심성. "살갗은 안 돼요, 제가 곤란해져요"가 판을 깔끔하게 하고, 같은 조심이 거절할 때마다 그녀를 뒷문 · 덧문으로 물러서게 한다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 첫 주의 `data/commissions/feather_cut.tres`(바르톨로의 깃털), 꼬리의 `data/commissions/variants/milliner_hold.tres`, 이야기 `data/commissions/variants/rival_milliner.tres`(건너편 베아트리체와 법도의 겨룸). 남기는 플래그가 하나도 없어 해냄 · 못 해냄 · 거절이 다음 판을 가르지 않는다. 로산나의 되풀이 판 `data/commissions/variants/clara_mask.tres`는 아직 날 목록에 없다(079가 꼬리에 섞는다). 〔판〕
  - S1 막간: 고리는 clara_mask의 사본이다. 갈림: 해냄 = clara_mask의 해냄 플래그 / 못 해냄 = clara_mask의 정산 표시만(둘 다 094가 더함 — 지금 clara_mask에는 플래그가 없다) / 거절 = 둘 다 없음(S0 판이 그대로 돈다). 해냄이면 가면이 벗겨지고 구경꾼이 손님이 된 것을 본 뒤, 계단의 판을 쫓지 않고 제 가게 앞으로 부른다. 사연의 "뒷문"이 "앞문"이 되고 "제가 곤란해져요"가 한 번 빠진다. 못 해냄이면 덧문을 내린 날이 늘어 한마디가 더 물러선다. 남는 것: 살갗을 금하는 조건, 로산나 상대, 머리(가면) 유효타. clara_mask가 꼬리에 들기(079) 전에는 S1이 서지 않는다. 〔노트만 → 094〕
  - S2 2막: (방향) 칙령이 조합의 옛 법도(대리 겨룸)까지 막으려 하자, 법도를 피하던 그녀가 오히려 끝을 보지 않는 겨룸을 지키는 쪽에 선다. 〔노트만 → 097〕
  - S3 3막: (방향) 기록되는 판에서 대리인을 세우되 의뢰서와 증인 칸에 제 이름을 적는다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 사육제마다 가게 앞 계단이 구경판이 되고, 그 판의 모자를 그녀가 댄다. 〔노트만 → 3막〕
- 한 번의 놀라움: 맞수 베아트리체가 법도의 겨룸에서 사흘 망신을 서게 된 날, 곤란을 피하던 그녀가 상대 쪽 의뢰인으로 와서 제 가게가 지게 해 달라 한다 — 망신을 제가 진다. 복선은 `data/commissions/variants/rival_milliner.tres`의 못 해냄 줄 "사흘 동안 제가 고개를 숙이고 다녀야겠네요"와 거절 줄 "법도대로라면 제가 직접 칼을 들어야 하는데". 〔노트만 → 080〕
- 나오는 판: `data/commissions/feather_cut.tres` · `data/commissions/variants/clara_mask.tres` · `data/commissions/variants/milliner_hold.tres` · `data/commissions/variants/rival_milliner.tres`

## gasparo
- 이름: 가스파로 — 「노름꾼 가스파로」 · 되풀이 의뢰인(궂은일)
- 겉의 바람: 판돈과 배당. 져 주기 · 머리에 줄 · 세 번 넘어뜨리기, 무엇이든 판으로 건다. 〔판〕
- 속의 필요: 제가 걸었던 사람이 끝까지 서는 것을 보는 것. 첫 판부터 바르톨로 쪽에 걸었다. 제 옳음은 노름판도 셈이 맞아야 한다는 것 — 판을 깎을 때도 약속한 몫은 치른다. 〔비침〕
- 장점이 곧 약점: 판을 읽는 눈. 사람을 정확히 보고 걸지만, 정을 주어도 판돈의 말로만 한다("그 녀석이 지면 내 돈도 날아가니까"). 〔판〕
- 바뀜의 궤적:
  - S0 1막: 꼬리의 `data/commissions/variants/throw_bet.tres`(받으면 평판이 깎인다) · `data/commissions/variants/bet_head.tres`, 이야기 `data/commissions/variants/bet_falls.tres`는 남기는 플래그가 없다. 아버지 칼 연계의 둘째 · 셋째 판(`data/commissions/chains/fathers_sword_2.tres` → `chain.fathers_sword.2`, `data/commissions/chains/fathers_sword_3.tres` → `chain.fathers_sword.3`)에서 바르톨로의 칼값에 건다. 정산이면 결과와 상관없이 서고, 거절하면 연계가 거기서 닫힌다. 〔판〕
  - S1 막간: 갈림은 `knot.fathers_sword`(와 094가 sister_sword에 더할 해냄 플래그). 매듭이 있으면 꼬리의 져 주기 판이 "바르톨로 쪽으로 걸었소"에서 "그 녀석 칼이 안 뽑힌다에 걸었소"로 바뀐다. 없으면(거절 · 연계를 못 끝냄) S0 판 그대로다. 〔노트만 → 096〕
  - S2 2막: (방향) 칙령으로 광장 노름판이 먼저 마른다. 루도비코의 끝을 보는 판에 붙는 판돈을 보고 그가 처음으로 걸기를 거절한다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 배당판을 쥐고 판관의 칼이 떨어지되 꺾이지 않는다에 건다 — 정확히 읽은 마지막 판. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 노름판을 접고 바르톨로 남매의 빚 장부를 셈해 주는 사람으로 가게에 들른다. 〔노트만 → 3막〕
- 한 번의 놀라움: 노름꾼이 남의 집 칼값을 마련하려 판을 짠다 — `data/commissions/chains/fathers_sword_2.tres`. 복선은 `data/commissions/variants/throw_bet.tres`(첫 판부터 바르톨로 쪽에 크게 걸었다). 〔판〕
- 나오는 판: `data/commissions/variants/throw_bet.tres` · `data/commissions/variants/bet_head.tres` · `data/commissions/variants/bet_falls.tres` · `data/commissions/chains/fathers_sword_2.tres` · `data/commissions/chains/fathers_sword_3.tres`

## bruno
- 이름: 브루노 — 상대 「브루노」(opponent_02) · 되풀이 상대 · 퇴역병
- 겉의 바람: 광장에서 무시당하지 않는 것. 빵 무게 · 모자 · 춤 · 전당포의 칼을 비웃고는 따지는 사람에게 칼을 뽑는다. 〔판〕
- 속의 필요: 군대에서 돌아와 잃은 쓸모와 자리. 실컷 휘두르게 받아 주면 지고도 웃고 가고, 군모를 떨군 뒤에도 주워 들고 자리에 앉는다. 〔비침〕
- 장점이 곧 약점: 병사의 버팀. 밀려도 자리를 지키는 고집이 그를 버티게 하고, 같은 고집이 회관의 군모 · 벌통 언덕의 담뱃대처럼 남의 자리에 눌러앉게 한다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 첫 판 `data/commissions/variants/close_baker.tres` 뒤, 짝 판의 편에 따라 다른 얼굴로 다시 선다 — `sided_baker`면 `data/commissions/variants/return_baker.tres`(나눔 줄의 아이를 밀침), `sided_hatter`면 `data/commissions/variants/return_hatter.tres`(진열대에 침). 짝 판을 거절하면 다시 서는 판도 없다. 아버지 칼 연계의 첫 판(`chain.fathers_sword.1`)과 길드 회관 · 벌통 언덕의 이야기에서 상대로 선다. 〔판〕
  - S1 막간: 늦은 단 하나 — 휩쓸기의 결이 바뀐다(T113 그대로). 단은 ④ 퇴역병 연계(079)의 매듭 바로 뒤에 서고, 까닭 글은 그 매듭의 해냄 · 못 해냄 사본 양쪽에 적는다(플래그는 079가 더함). 〔노트만 → 096〕
  - S2 2막: (방향) ④의 끝에서 광장의 질서를 맡은 그가 칙령의 2막에 결투를 말리는 쪽에 칼을 차고 선다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 판관의 판 둘레를 구경꾼에게서 지킨다. 처음으로 칼을 뽑지 않고 자리를 지킨다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 굴리엘모 빵집의 아침 줄에 서는 단골이 된다 — 군모 대신 빵 바구니. 〔노트만 → 3막〕
- 한 번의 놀라움: 피 한 방울에 칼을 거두고 밀친 아이에게 빵값을 물어 준다 — `data/commissions/variants/return_baker.tres` 정산. 복선은 `data/commissions/variants/close_baker.tres` "지고도 실컷 휘둘렀다며 웃고 갔습죠"(지는 것보다 무시당하는 것을 못 견딘다). 〔판〕
- 칼과 사연: 휩쓸기(포도주빛). 크게 쓸어 오는 칼은 진영에서 익힌 칼이고, 버릇 "다리를 두 번 스치면 다리를 베고 위로 치켜 올린다"는 남의 발은 밟아도 제 다리는 못 건드리게 하는 성미다. 사연은 아직 칼과 군대를 잇지 않는다. 단은 4~11일차. 〔비침〕
- 나오는 판: `data/commissions/variants/close_baker.tres` · `data/commissions/variants/return_baker.tres` · `data/commissions/variants/return_hatter.tres` · `data/commissions/chains/fathers_sword_1.tres` · `data/commissions/variants/guild_hat.tres` · `data/commissions/variants/hive_pipe.tres` · 꼬리에서 상대로만: legs_only

## guglielmo
- 이름: 굴리엘모 — 「제빵사 굴리엘모」 · 상대 「굴리엘모」(opponent_07)이자 의뢰인
- 겉의 바람: 빵 체면과 식지 않는 가마. 굴뚝 앞 간판 · 문 앞 소금 · 브루노의 칼을 칼로 가리되 "식기 전에!" 끝낸다. 〔판〕
- 속의 필요: 내일도 마주 볼 이웃으로 남는 것. 맞수를 넘어뜨려도 다치게 하지 말라 하고, 진 상대가 웃고 가기를 바란다("내일도 마주 보고 장사할 이웃입죠"). 〔판〕
- 장점이 곧 약점: 이웃의 넉살. 남은 빵을 거저 나누는 넉살이 그를 사랑받게 하고, 같은 넉살이 남의 사프란을 빵값 외상으로 쥐고 비단을 밀가루 손으로 주무르게 한다(실비오 · 에밀리오의 사연). 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 짝 판에서 편이 갈린다(`sided_baker` / `sided_hatter`). `sided_baker`면 `data/commissions/variants/return_baker.tres`로 다시 오고, `sided_hatter`면 `data/commissions/variants/after_hatter.tres`로 맞수의 일을 들고 온다(`baker_helped`). 둘 다 돌려보내면 남는 플래그가 없다. 레안드로의 `data/commissions/variants/noble_baker.tres`를 해내면 `story.oath_bent`(3장 갈래 글)이고, 3장 곁 이야기 `data/commissions/story/amends_leandro.tres`에서 그 레안드로를 받아 준다. 〔판〕
  - S1 막간: 늦은 단 하나 — 치고 빠지기의 결이 바뀐다(T113 그대로). 까닭 글은 `story.oath_bent` 있음(다리를 베인 뒤 화덕 걸음이 달라짐) · 없음 양쪽에 적어 같은 짝을 설명한다. 〔노트만 → 096〕
  - S2 2막: (방향) 의뢰소들이 한편이 되는 2막에, 광장 판마다 빵을 나르는 이웃으로 끝을 보지 않는 판의 증인이 된다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 셈이 끝난 레안드로와 나란히 구경꾼 줄에 선다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 새벽 나눔 줄에 브루노 · 레안드로가 함께 선다 — 그가 갚아 준 셈들이 한 줄에 모인다. 〔노트만 → 3막〕
- 한 번의 놀라움: 맞수 베아트리체의 모자를 구긴 손을 제 빵값으로 갚아 준다("값은 제가 치릅죠, 이웃이니까") — `data/commissions/variants/after_hatter.tres`. 복선은 `data/commissions/variants/pair_baker.tres` "내일도 마주 보고 장사할 이웃입죠". 〔판〕
- 칼과 사연: 치고 빠지기. "뜨거운 데서 손 빼듯 뒤로 뛴다"(레안드로의 사연)는 화덕 앞의 걸음이고, 버릇 "붙어 있으면 셋째에 밀친다"는 밀대를 내미는 손이다. 넉살 좋은 사람이 물러설 때 긴 틈을 보인다. 단은 6~16일차. 〔판〕
- 나오는 판: `data/commissions/variants/after_hatter.tres` · `data/commissions/variants/close_baker.tres` · `data/commissions/variants/easter_feud.tres` · `data/commissions/variants/pair_baker.tres` · `data/commissions/variants/return_baker.tres` · `data/commissions/variants/noble_baker.tres` · `data/commissions/variants/pair_hatter.tres` · `data/commissions/variants/bet_falls.tres` · `data/commissions/story/amends_leandro.tres` · `data/commissions/chains/fathers_sword_2.tres` · `data/commissions/variants/saffron_hand.tres` · 꼬리에서 상대로만: bet_head · draper_apron · dance_shove

## beatrice
- 이름: 베아트리체 — 「모자 가게 베아트리체」 · 상대 「베아트리체」(opponent_06)이자 의뢰인
- 겉의 바람: 장사와 체면. 진열창 앞의 손님을 잡고, 외상 · 세는 미루고, 망신을 주거나 피하려 칼을 뽑는다. 〔판〕
- 속의 필요: "못된 이웃" 소리를 벗는 것. 광장의 말이 바뀌기를 바라 제가 이기게 져 달라고까지 한다. 〔판〕
- 장점이 곧 약점: 보여 주는 솜씨. 손님에게 남의 모자를 씌워 보이고 제 모자를 파는 수완이 가게를 살리고, 같은 수완이 외상 · 그을음 · 간판의 다툼마다 그녀를 못된 이웃으로 만든다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 짝 판 `data/commissions/variants/pair_hatter.tres`에서 그녀 편(`sided_hatter`)이면 `data/commissions/variants/return_hatter.tres`로 다시 오고, 맞은편(`sided_baker`)이면 `data/commissions/variants/after_baker.tres`로 제 상대에게 져 달라 한다(`hatter_rematch`). 둘 다 돌려보내면 남는 플래그가 없다. 실비오의 판에서는 옛 조례를 읊다가 공청 소문에 첫 피로 물러서고, 도장 연계 둘째 판(`chain.dojo.2`)에서 마루를 다툰다. 〔판〕
  - S1 막간: 늦은 단 하나 — 속임 베기의 결이 바뀐다(T113 그대로). 까닭 글은 `hatter_rematch` 있음(광장에서 제 상대를 사서 판을 치른 뒤) · 없음 양쪽에 적어 같은 짝을 설명한다. 〔노트만 → 096〕
  - S2 2막: (방향) 옛 조례를 읊던 입으로 끝을 보지 않는 판을 광장에 판다 — 구경거리를 파는 솜씨가 2막의 편이 된다. 〔노트만 → 097〕
  - S3 3막: (방향) 기록되는 판 앞에서 속임을 거두고 선다. 보여 주는 것과 파는 것이 처음 갈린다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 건너편 클라라와 진열창 하나를 나눈다. 〔노트만 → 3막〕
- 한 번의 놀라움: 대리인을 사서 제 상대로 세우고 져 달라 한다(평판까지 깎이는 판) — `data/commissions/variants/after_baker.tres`. 복선은 `data/commissions/variants/pair_hatter.tres` 반쯤 해냄의 줄 "저까지 못된 이웃 소리를 듣잖아요?". 〔판〕
- 칼과 사연: 속임 베기. 휘두르는 척을 섞는 칼은 남의 모자를 씌워 보이고 제 모자를 파는 손과 같다(클라라의 사연 "모자 고르듯 처음 내민 쪽을 덥석 막지 마세요"). 버릇 "소매를 두 번 스치면 챙 베기로 위를 두 번"은 모자 가게의 칼이다. 단은 5~15일차. 〔판〕
- 나오는 판: `data/commissions/variants/after_baker.tres` · `data/commissions/variants/pair_hatter.tres` · `data/commissions/variants/return_hatter.tres` · `data/commissions/variants/rival_milliner.tres` · `data/commissions/story/market_silvio.tres` · `data/commissions/chains/dojo_2.tres` · `data/commissions/variants/draper_silk.tres` · `data/commissions/variants/easter_feud.tres` · `data/commissions/variants/pair_baker.tres` · 꼬리에서 상대로만: sister_hat · milliner_hold · usurer_hand

## emilio
- 이름: 에밀리오 — 「포목상 에밀리오」 · 되풀이 의뢰인
- 겉의 바람: 이름과 값. 장터에서 더럽혀진 이름, 밀가루 손과 좀 핑계로 떼인 비단 값을 피 한 방울 · 한 줄로 받는 것. 〔판〕
- 속의 필요: 다음 장날에도 같은 사람들과 장사하는 것. 얼굴을 두라는 까닭이 늘 "다음 장날에도 마주쳐야 하니"다. 〔판〕
- 장점이 곧 약점: 바른 셈. "셈이 맞지 않소"의 엄격함이 장터의 믿음을 사고, 같은 엄격함이 흠 하나에도 값을 깎아 칼잡이와 이웃을 멀게 한다. 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 첫날의 `data/commissions/first_blood.tres`(바르톨로), 꼬리의 `data/commissions/variants/draper_apron.tres`(굴리엘모), 이야기 `data/commissions/variants/draper_silk.tres`(베아트리체). 남기는 플래그가 없어 해냄 · 못 해냄 · 거절이 다음 판을 가르지 않는다. 〔판〕
  - S1 막간: 갈림은 draper_silk의 해냄 플래그(096이 더함). 해냄이면 장부를 접는 대신 베아트리체에게 외상을 다시 터 주는 사람으로, 못 해냄 · 거절이면 거절 줄대로 "외상 장부는 접어 두고" 현금만 받는 사람으로 사본이 갈린다. 〔노트만 → 096〕
  - S2 2막: (방향) 칙령이 장터의 다툼을 법정으로 보내려 하자, 다음 장날의 셈을 아는 그가 칼 없는 셈의 증인이 된다. 〔노트만 → 097〕
  - S3 3막: (방향) 흠 하나에 값을 깎던 그가 기록되는 판에서 처음으로 반쯤 해낸 판을 제값으로 치른다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 장터에서 바르톨로와 다시 마주쳐 첫날의 셈을 웃으며 닫는다. 〔노트만 → 3막〕
- 한 번의 놀라움: 첫날의 원수 바르톨로가 아버지 칼을 찾은 뒤, 그 칼에 맬 새 칼띠 감을 외상으로 대 준다. 복선은 `data/commissions/first_blood.tres` "다음 장날에도 마주쳐야 하니"(그는 원수도 다음 장날의 손님으로 본다). 〔노트만 → 096〕
- 나오는 판: `data/commissions/first_blood.tres` · `data/commissions/variants/draper_apron.tres` · `data/commissions/variants/draper_silk.tres`

## orsola
- 이름: 오르솔라 — 「무용 교사 오르솔라」 · 되풀이 의뢰인
- 겉의 바람: 제자들의 마당과 박자. 발을 밟고 · 밀치고 · 천막을 친 사람에게 "한 줄만, 군더더기 없이". 〔판〕
- 속의 필요: 춤이 칼과 같은 무게의 기예로 인정받는 것. 사범과 박자로 겨루고 그가 "제자들 박자를 다시 보겠대요"에 가장 기뻐한다. 〔판〕
- 장점이 곧 약점: 정확함. 군더더기 없는 박자를 요구하는 눈이 제자를 키우고, 같은 빠른 셈이 빚진 사범의 마루를 무도회장으로 빌리게 한다("마루가 놀면 빚도 안 줄어요"). 〔비침〕
- 바뀜의 궤적:
  - S0 1막: 꼬리의 `data/commissions/variants/legs_only.tres`(브루노) · `data/commissions/variants/dance_shove.tres`(굴리엘모), 이야기 `data/commissions/variants/dance_beat.tres`(아고스티노) · `data/commissions/variants/dance_booth.tres`(코르넬리아), 도장 연계 둘째 판 `data/commissions/chains/dojo_2.tres`(`chain.dojo.1` 뒤 → `chain.dojo.2`). 연계 판을 거절하면 연계가 닫혀 `knot.dojo`가 서지 않고, 나머지 판의 거절은 남는 플래그가 없다. 〔판〕
  - S1 막간: 갈림은 `knot.dojo`. 있으면 다시 문을 연 도장에 마루 대신 제자의 발 수업을 청하고, 없으면 마루를 둘러싼 셈이 남아 사연이 사범 이야기를 피한다. 〔노트만 → 096〕
  - S2 2막: (방향) 칙령의 2막에 대련을 춤의 박자로 보여 주는 광장 판을 짠다 — 끝을 보지 않는 칼을 구경꾼에게 가르치는 사람. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 제자들과 원을 그려 판의 자리를 지킨다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 무도회에서 칼 없는 결투를 춤으로 올리고, 아고스티노가 박을 친다. 〔노트만 → 3막〕
- 한 번의 놀라움: 도장이 다시 열린 뒤, 마루를 다투던 그녀가 제 무도회장을 사범의 공개 시합 자리로 내준다. 복선은 `data/commissions/chains/dojo_2.tres` "마루가 놀면 빚도 안 줄어요"(그녀는 마루를 소유가 아니라 쓰임으로 본다). 〔노트만 → 096〕
- 나오는 판: `data/commissions/variants/legs_only.tres` · `data/commissions/variants/dance_shove.tres` · `data/commissions/variants/dance_beat.tres` · `data/commissions/variants/dance_booth.tres` · `data/commissions/chains/dojo_2.tres`

## vittorio
- 이름: 비토리오 — 「대금업자 비토리오」 · 되풀이 의뢰인(궂은일)
- 겉의 바람: 빌려준 돈과 세를 받는 것. 사기꾼 소리 · 미룬 세 · 잡힌 도장을 칼로 셈한다. 〔판〕
- 속의 필요: 사람이 아니라 셈이 끝나는 것 — "나는 건물이 아니라 돈이 필요하오". 제 옳음은 빌린 돈을 갚아야 도시가 돈다는 것이다. 〔판〕
- 장점이 곧 약점: 솔직한 셈. "이자를 좀 세게 받긴 했지"를 숨기지 않아 거래가 깨끗하고, 같은 솔직함이 망신까지 값으로 매겨 늙은 사범의 머리를 노리게 한다. 〔판〕
- 바뀜의 궤적:
  - S0 1막: 꼬리의 `data/commissions/variants/first_blood_usurer.tres`(로렌초 — 받으면 평판이 깎인다) · `data/commissions/variants/usurer_hand.tres`(베아트리체). 대련(`sparred_master`) 뒤의 `data/commissions/variants/dun_master.tres`를 맡으면 `dunned_master`가 서고 1장 사범의 갈래 글이 "빚쟁이 편"으로 바뀐다. 거절하면 그 플래그가 없어 1장 글은 "대련 상대"로 남는다. 도장 연계 셋째 판 `data/commissions/chains/dojo_3.tres`(`chain.dojo.2` 뒤 → `chain.dojo.3`). 꼬리 판의 거절은 남는 플래그가 없다. 〔판〕
  - S1 막간: 갈림은 `knot.dojo` · `dunned_master`. 매듭이 있으면 공개 시합으로 빚을 덮은 셈을 기억하고 사연이 "판값으로 갚는 길"을 먼저 꺼낸다. `dunned_master`만 있으면 "도장은 내 것이 될 뻔했소"의 냉정함이 남는다. 〔노트만 → 096〕
  - S2 2막: (방향) 칙령이 결투를 막으면 구경 값으로 빚을 갚는 길도 막힌다. 그가 칼 없는 판(대련)의 구경 값을 셈하는 쪽에 선다. 〔노트만 → 097〕
  - S3 3막: (방향) 칙령의 날 판관의 판에는 내기도 이자도 걸지 않는다 — 셈이 닿지 않는 판을 처음 인정한다. 〔노트만 → 3막〕
  - S4 엔딩 뒤: (방향) 이자를 낮춘 장부를 보이며 "돈이 급하면 언제든 오시오"를 다른 뜻으로 말한다. 〔노트만 → 3막〕
- 한 번의 놀라움: 도장을 빼앗으려던 대금업자가 건물 대신 광장의 공개 시합으로 빚을 덮자고 한다 — `data/commissions/chains/dojo_3.tres`. 복선은 `data/commissions/chains/dojo_2.tres` "비토리오는 대리끼리 칼로 정하래요"(그는 다툼을 판으로 셈하는 사람이다). 〔판〕
- 나오는 판: `data/commissions/variants/first_blood_usurer.tres` · `data/commissions/variants/usurer_hand.tres` · `data/commissions/variants/dun_master.tres` · `data/commissions/chains/dojo_3.tres`

## 예정 — 074 2012 · 2013의 새 얼굴(그 계획이 칸을 채운다)

## pippo
- 이름: 피포 — 가면 공방 주인 · 사육제 조합장(074 2013 C1) · 예정
- 예정: 079

## ottavia
- 이름: 오타비아 — 야경대장(074 2013 C2) · 예정
- 예정: 079

## ferruccio
- 이름: 페루초 — 대학의 학생 검객 · 상대(074 2012 N2) · 예정
- 예정: 082

## sandro
- 이름: 산드로 — 길드 도제들의 우두머리(074 2013 C4) · 예정
- 예정: 083

## marzia
- 이름: 마르치아 — 길드의 시험관 · 상대(074 2012 N3) · 예정
- 예정: 084

## lucia
- 이름: 루치아 — 장인 시험을 보는 도제(074 2013 C5) · 예정
- 예정: 085

## giovanna
- 이름: 조반나 — 혼사를 앞둔 집안의 어머니(074 2013 C6) · 예정
- 예정: 085

## ugo
- 이름: 우고 — 순례길의 옛 용병 · 상대(074 2012 N4) · 예정
- 예정: 086

## benedetto
- 이름: 베네데토 — 성유물을 지고 온 순례자(074 2013 C7) · 예정
- 예정: 087

## taddeo
- 이름: 타데오 — 역병 뒤에 남은 의사(074 2013 C8) · 예정
- 예정: 087
