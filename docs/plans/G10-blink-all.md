# 계획 G10 — 깜빡임 넓히기 + 정산의 손님

- 고침 v1.1(메인, 2026-12-13 — tech 1회차 REVISE): **T1** 살빛 밖의 `Fill` · `Shade` 재는 법과 눈 덩이를 못 가르는 얼굴의 처리(7442 ③ 끝 · 7443 끝), W1 표의 "Fill의 출처" 칸. 권고: 흰자 있는 눈은 깜빡임 없음(7442), T875 ②의 "다시 띄움", W1의 재는 도구.
- 계획 G10 · **v1.1** (2026-12-13) · 그림 곁 갈래 G(4단계 아트의 다듬기 — 단계 넘김 없음) · 가지 `tools-art` · 작업 폴더 `C:\godot\bravi-arttools`(모든 경로는 이 폴더 기준)
- 바탕: G09 끝, `check.ps1 -Full` OK(트리 0eb6f6a — 메인 확인)
- 번호: 결정 **7440~7449**, 테스트 **T866을 넓혀 씀 + T875**(정산이라는 새 주인 — 로드맵 위험 절 "새 주인은 닫힘 단언을 더한다"), 판 **S-G10**, BACKLOG 머리 `G10-n`
- 생성: **0장이 기본**. 막히면 사람당 1장 · 합 상한 6(Codex CLI `gpt-6.2-sol` · `high`, 메인이 돌리기 전에 장 수를 알림)
- 검토: tech 하나(의뢰인 그림 · 도구 · 표시 코드, 판정 0줄)

## 근거

- 로드맵 `docs/plans/G07-animation-roadmap.md` G10 절(139~141행) · 표(110행) · 판 S-G10(165행) · 닿는 파일 `settlement.gd` 1줄(194행) · 위험 "깜빡임 획의 손"(208행).
- G08b(계획 · 보고 `G08b-blink-and-room-light.md`): 피포의 감은 눈은 덮개 `docs/style/tools/blink-pippo.psd1` + `facetouch.ps1`로 만들었고(생성 0) `-Verify` `outside_changed=0 · foreign_color=0 · allow_hits=other:0,protect:0`. 덮개의 꼴은 결정 7416(눈 점 지움 + 가운데가 1~2px 처진 거의 곧은 눈꺼풀 선, ∩ 금지), 깜빡임 코드는 7417(`blink/<원 파일 이름>.png`가 있으면 깜빡임, 씨 = 파일 이름).
- 판 S-G8 답(사용자 2026-12-13): 모두 기본값 — 숨 · 서기 · 까딱임 · 까딱임의 축 · 방의 빛 이대로, 피포의 깜빡임 "좋다 → 넓힘". **`data/ambient_motion.tres` 값 고침 0**. 판 S-G9는 답이 없음 — 기본값(모두 가)으로 이어 간다(7386 · 7435).
- 코드의 사실(이 나무에서 읽음, 2026-12-13):
  - `scripts/economy/settlement.gd` 106~112행: `Ui.make_client(...)` → `client.name = "Client"` · `position = Ui.CLIENT_POS` → **111행 `add_child(client)`** → 112행 `Ui.add_counter_front(self)`.
  - `scripts/ui/client_motion.gd`(204행): `attach(client, role)`의 `_partner = role == &"partner"`(46행). `_partner`가 두 일을 한다 — 숨 박자 반 주기 늦춤(193행)과 서기 · 까딱임 건너뜀(108 · 198행). 정산에서 `&"client"`로 붙이면 `_step_settle`이 `Client.position == CLIENT_POS`를 곧바로 만나 **화면이 열리자마자 4px 내려앉는다** → 정산에는 새 역할이 필요하다(7444).
  - `tests/ambient_motion_tests.gd`: `BLINK_BOXES`(21행, 피포 한 줄), `_check_blink_art`(473~501행 — 화소마다 `get_pixel` 두 번, 장 하나 30만 화소), `_check_blink_none`(576~588행 — **`PAIR_PATH`의 손님 · 짝이 안 깜빡인다고 단언**. 짝 손님은 `beatrice.png`, 짝은 `pair_baker.tres`의 그림 — G10 뒤에는 깜빡이니 깨진다).
  - `tests/run_motion_reel.ps1` 146~161행: phase는 `counter` PNG 5 · `counter-pair` 4, reel은 `counter-pair` blinks = 0을 기대 — 베아트리체가 깜빡이면 깨진다.
  - `facetouch.ps1`: 지움은 "같은 줄에서 상자 밖 가장 가까운 살빛 부류 화소를 복사"(93~101행), 살빛 부류 = 불투명 · 휘도 ≥ 130 · R ≥ G ≥ B · R−B ≥ 40(45행). **살빛 화소를 못 찾은 화소는 그대로 남는다**(100행 `continue`) — 어두운 살에서는 지움이 소리 없이 안 된다. `Stamp`는 생성 장을 **살빛 덩이(FaceBlob)로 맞추므로** 살빛 밖 얼굴에는 쓸 수 없다(61행 예외). 결정 7375의 덧칸은 `Stamp.Crop`뿐이고 `Skin` 칸은 넣지 않았다 → 로드맵의 "살빛 밖은 7375의 칸으로"는 길이 안 된다(7443이 바꿈).
  - 의뢰인 그림: `assets/art/clients/`의 맨 위 PNG 32장(450×675) — 피포 빼고 **서른하나**: adele · agostino · anselmo · bartolo · beatrice · benedetto · bruno · cecilia · clara · cornelia · emilio · ferruccio · gasparo · giovanna · guglielmo · ines · leandro · lorenzo · lucia · matteo · nella · nino · orsola · ottavia · raffaele · sandro · serafina · silvio · taddeo · tomaso · vittorio. 화면에서는 300×450(2/3배, `CLIENT_ART_RECT`).
  - 상대의 숨 값: `ambient_motion.tres` 38~42행 `opp_breath_period 3.6 · shoulder_dy 1.5 · head_deg 0.6 · sword_deg 0.5 · arm_deg 0.5`, 상대마다 `data/opponents/*_art.tres` 열넷에 `idle_breath_period` 한 줄씩(7430).

## 목표와 범위

**확인할 결과**
1. 피포 밖 서른하나 가운데 붙일 수 있는 사람마다 `assets/art/clients/blink/<이름>.png` — 원 그림과 크기 · 알파가 같고 바뀐 화소는 눈 상자 안뿐(`-Verify` 세 값 0, T866). 못 붙인 사람은 까닭과 함께 표에(깜빡임 없음 — 장이 없으면 안 깜빡일 뿐, 7393).
2. 정산 화면의 손님이 문이 열리면 숨 쉬고(장이 있으면 깜빡이고) 서기 · 까딱임은 없다. 잠김 · "움직임 멈춤"에서는 아무것도 안 붙는다(T875).
3. 테스트 PASS, UI 헤드리스 줄 same, 창 해시 `counter-` · 정산 쪽 SAME(잠긴 찍기는 깜빡이지 않는다).
4. 판 S-G10(견줌 HTML 한 장) — "빼거나 고칠 사람", 기본 없음.

**범위 밖**: 판 S-G9 ①의 "나"(G09b), 짝 화면(`counter-pair`)의 짝을 녹화가 세는 것, 폐점 화면의 손님(손님이 없다), 결투 쪽 · 무대(G11~). 뼈대 파일(날 목록 · 장 · 의뢰 데이터 · 골든) · `opponent_*.tres` · `counter.gd` · `day_ui.gd` · `facetouch.ps1` 0줄. 판정 0줄.

## 설계 결정

- **7440 범위와 나눔**: 커밋 C1 코드(정산 · 역할 · 테스트 · 녹화 판정) → C2 · C3 그림(묶음 B1~B3 / B4~B6) → (C4 판 S-G9 값 — 답이 왔을 때만) → C5 문서 · 판. 코드를 먼저 두는 까닭: T866 · 녹화 판정의 "베아트리체는 안 깜빡인다"를 데이터로 바꿔야 그림이 들어와도 안 깨진다. 고치는 기존 파일은 넷(`client_motion.gd` · `settlement.gd` 1줄 · `ambient_motion_tests.gd` · `run_motion_reel.ps1`) + 문서, 새 파일은 사람마다 덮개 · 감은 눈 장 · `.import`.
- **7441 이름 목록과 묶음**: 목록은 문서가 아니라 **파일로 센다** — `Get-ChildItem C:\godot\bravi-arttools\assets\art\clients -File -Filter *.png`(하위 폴더 안 봄)에서 `pippo.png`를 뺀 이름, 이름순. 수가 31이 아니면 그 수를 쓰고 보고에 적는다(다른 가지가 그림을 더했을 수 있음). 이름순으로 여섯씩 자른다: **B1** adele · agostino · anselmo · bartolo · beatrice · benedetto **B2** bruno · cecilia · clara · cornelia · emilio · ferruccio **B3** gasparo · giovanna · guglielmo · ines · leandro **B4** lorenzo · lucia · matteo · nella · nino **B5** orsola · ottavia · raffaele · sandro · serafina **B6** silvio · taddeo · tomaso · vittorio(31이면 6 · 6 · 5 · 5 · 5 · 4). 묶음마다 그림 준비 sonnet 에이전트 하나(새로), 눈 판정은 다른 sonnet 에이전트 하나(새로). 묶음끼리는 Godot가 없어 동시에 돌려도 되나 이 기계의 메모리로 둘까지(위임).
- **7442 눈 재기와 덮개의 꼴**(7416을 넓힘): 사람마다 ① **얼굴 창** — 전신을 1/3로 줄인 장을 보고 얼굴 상자(`FaceHint`, 450 좌표)를 잡는다. ② **살빛 비** — 얼굴 창 안 살빛 부류(위 45행의 식) 화소의 가장 큰 8-연결 덩이: 상자 · 가운데 색(= `Fill`) · 넓이. 덩이가 없거나 얼굴 창 넓이의 30% 아래면 "살빛 밖". ③ **눈 · 눈썹** — 덩이 상자의 위 60% 안에서 살빛이 아닌 어두운 화소(휘도 < 110)의 8-연결 덩이를 뽑아, 같은 높이의 작은 덩이 둘 = 눈, 그 위의 가로로 긴 덩이 둘 = 눈썹. 선 색(`LineColor`) = 눈썹 덩이 화소의 가운데 색, 획 굵기 = 눈썹 덩이 넓이 ÷ 가로 길이(반올림, 최소 2 — 2/3배에서 사라지지 않게). ④ **지움 근원 검사** — 눈 상자(+2px)의 줄마다 상자 밖 좌우 12px 안에 살빛 부류 화소가 있는가(없는 줄이 하나라도 있으면 그 눈은 "살빛 밖" 길). ⑤ `Shade` = 눈 상자 둘레 6px 띠의 살빛 화소 중 휘도 하위 5%의 색. ⑥ `-Protect` = 눈썹 상자 · 코 · 모자 챙 · 머리칼 선 가운데 눈 상자에서 8px 안의 것. 덮개 = `LineColor` · `EraseRects`(눈 상자 + 2px, 눈썹 상자와 겹치면 겹치는 쪽만 1px로) · `Arcs` 눈마다 하나(가운데 = 눈 덩이 가운데, 길이 = 눈 폭의 1.7배(1.5~2), 양 끝은 같은 높이, 제어점은 가운데에서 **아래로 +3px**(곡선 가운데가 1.5px 처짐 — 이차 곡선의 가운데는 제어점 차의 절반), 굵기 = ③). **눈의 종류**를 먼저 가른다: 점 눈 · 흰자 있는 눈(원래 흰자 화소가 `-Verify`의 `other`에 늘 걸린다 — **깜빡임 없음**, 살빛 안이면 Cg 후보로 표에 적음) · **이미 감은 눈**(위로 굽은 웃음기 선 — 자부 · 순박, 바이블 139 · 149행) · **가려진 눈**(모자 그늘 · 안경 · 베일 · 가면). 이미 감은 눈 · 가려진 눈은 **깜빡임 없음**(장을 안 만듦).
- **7443 살빛 밖의 길**(로드맵 G10의 "7375의 칸"을 바꿈 — 그 칸은 `Stamp.Crop`이라 지움에 안 닿고, `Stamp` 자체가 살빛 덩이로 맞춰 살빛 밖 얼굴에 못 쓴다): **덮어 칠하기 두 번 돌림** — 1회 덮개 `blink-<이름>-cover.psd1`(`LineColor` = 그 얼굴의 `Fill`, `Arcs` = 눈 덩이를 덮는 굵은 짧은 선 — 굵기 = 눈 높이 + 2, `EraseRects` 없음)로 `-Src` 원 그림 → `cover\final.png`, 2회 덮개 `blink-<이름>.psd1`(눈꺼풀 선만, `EraseRects` 없음)로 `-Src cover\final.png` → `final.png`. `-Verify -Base <원 그림>`의 `-Allow`는 두 report의 `allow=` 줄을 `;`로 이은 것. 도구 0줄. 판정이 "얼룩"이면 **깜빡임 없음**(생성은 이 사람에게 안 쓴다 — `Stamp`가 못 맞춤). 생성 1장은 **살빛 안**이면서 덮개를 한 번 고쳐도 판정에 걸린 사람에게만(7416의 생성 갈림과 같은 꼴 — 아래 Cg). **살빛 밖의 재는 법(T1)**: 살빛 덩이가 없으니 `Fill` = 눈 상자 둘레 6px 띠에서 눈 · 눈썹 덩이를 뺀 불투명 · 휘도 ≥ 110 화소의 가운데 색, `Shade` = 같은 화소 가운데 휘도 하위 5%의 색 — 이 둘을 1회 덮개의 `LineColor`와 `-Verify -Fill -Shade`에 그대로 쓴다(값을 지어내지 않는다). 얼굴 창의 가운데 휘도가 7442 ③의 눈 문턱(110) 아래라 눈 덩이를 못 가르면 **깜빡임 없음**. 되돌리기 쉬움: 장 · 덮개를 지우면 그 사람은 안 깜빡일 뿐.
- **7444 정산의 손님**: `settlement.gd` 111행 `add_child(client)` 바로 뒤 **한 줄** `ClientMotion.attach(client, &"breath_only")`. `client_motion.gd`에 역할 `&"breath_only"` — 칸 `_still`(= 역할이 `partner` 또는 `breath_only`)이 서기 · 까딱임 · `Portrait`의 자리 · 각을 건너뛰고(108 · 198행의 `_partner`를 `_still`로), `_partner`는 숨 늦춤(193행)에만 남는다. 깜빡임은 역할과 무관하게 그대로(장이 있으면). 정산에는 `ClientMotion.follow`를 걸지 않는다(로드맵 "숨만 — 정산은 말하기 흐름이 다르다"). 잠김이면 `attach`가 null(7389) — 정산 찍기 · 테스트는 그대로. 버린 길: `&"partner"`로 붙이기 — 숨이 반 주기 늦게 시작해 열리는 순간의 첫 숨이 늦을 뿐 해는 없지만, 역할 이름이 뜻과 어긋나 다음 계획이 헷갈린다.
- **7445 테스트**:
  - **T866 넓힘**(`ambient_motion_tests.gd`): ① `[그림]`을 빠르게 — 화소 고리 대신 두 장을 복사해 상자를 `fill_rect(box, Color(0,0,0,0))`로 둘 다 지운 뒤 `get_data()`가 같은지(상자 밖 같음 = 알파도 같음), 상자 안만 화소 고리로 알파 견줌. 장 32의 30만 화소 고리를 피한다(32 × 2 × 30만 `get_pixel`). ② `_check_blink_none`을 **데이터로** — `PAIR_PATH`의 `Client` · `Partner` 각각 `has_blink()`가 `ResourceLoader.exists(<그림 폴더>/blink/<파일 이름>)`와 같고, 장이 없으면 480걸음 동안 텍스처가 안 바뀜, 둘 다 장이 있으면 7.8초 동안의 감음 시작 목록이 서로 다름(씨 = 이름). ③ 새 **[없음]** — `Ui.make_client("없음", ImageTexture.create_from_image(Image.create(450, 675, false, Image.FORMAT_RGBA8)))`(경로 없는 텍스처)에 `attach(… &"client")` → `has_blink()` 거짓 · 텍스처 그대로. ④ 새 **[모두]** — `blink/`의 PNG마다 `Ui.make_client(이름, load(원 그림))` + `attach` → `has_blink()` 참. 덮지 않는 것: "맨 위 그림 모두에 장이 있다"는 단언은 넣지 않는다 — 다른 가지가 의뢰인 그림을 더하면 합칠 때 깨진다(7393 "장을 안 가져와도 안 깜빡일 뿐"). 덮였는지는 V2의 PowerShell 셈이 본다.
  - **T875**(같은 파일, 목록에 한 줄 — "정산의 손님: 잠김 · 멈춤에서 안 붙음 · 열린 문에서 숨 · 깜빡임만, 자리 · 각 그대로"): 정산 화면은 `audio_tests.gd`의 `_day_of`(1521행) · `_settled`(1559~1563행) 꼴로 `PIPPO_PATH` 의뢰를 맡아 끝내고 `Session.SETTLEMENT_PATH`를 띄운다. ① 잠김: `Client`에 `Motion` 없음 · `Portrait.material == null`. ② `force_unlocked` · `motion_on`을 켠 **뒤에 정산 화면을 다시 띄움**(`attach`는 `_build` 때 한 번만 돈다): `Motion`이 있고 `has_blink()` 참, `STEP`씩 한 숨 주기(4.2초) 동안 `Portrait.position` · `rotation`이 처음 값과 같고 `Client.position == Ui.CLIENT_POS`, 셰이더 `lift`가 0이 아닌 걸음이 있다. ③ `motion_on` 끔 → 텍스처 · 재질이 처음 값. 끝에 `force_unlocked` · `motion_on` 되돌림.
- **7446 판의 답 옮기기**: 판 S-G8 — 값 0줄, BACKLOG G08b-1(먼지가 안 보임 — ⑤ "가"로 그대로) · G08-4(까딱임의 축 — "가"로 그대로)를 닫는다. 판 S-G9 — 답이 없으면 0줄(G09-1은 열린 채). 답이 실행 중에 오면 **C4**(아래 "판 S-G9의 답이 오면").
- **7447 확인**: 커밋마다 `check.ps1`(메인). 창의 화소는 앞(C0 계획 커밋) · 뒤(C3, C4가 있으면 C4) 커밋을 **같은 때 이어 찍은** 창 해시(verifier — G08-1), `run_client_shots`는 안 씀(G08-2). 녹화 판정의 바뀜은 phase · reel 한 번씩(같은 차례). 눈 판정은 sonnet, 판은 사용자. playtester 없음(로드맵 — 깜빡임은 0.12초 장 바꿈이라 창에서만 보일 떨림이 없다). 계획 끝은 번호가 바뀌니(G10 → G11) **`-Full`을 C5 앞에**.
- 7448 · 7449: 실행 기록(사람마다 결과의 셈 · 생성 장 수 · 확인 결과) — C5가 쓴다.

## 작업 목록

구현자(Sonnet)는 아래 "읽을 범위"만 읽는다. 새 이름(`breath_only` · `_still` · `T875` · `t875_`)은 쓰기 전에 Grep으로 겹침 0을 본다. Edit로만 고치고 다시 읽지 않는다. 범위 밖에서 걸리는 것은 보고만. 커밋은 확인 OK 뒤 메인이. 차례: 0 → C1 → (W1~W3 묶음마다) → C2 → C3 → (Cg) → (C4) → V1 · V2 → `-Full` → C5 → 판.

### 작업 0 — 시작 전에(메인, Godot 없음)
| # | 무엇 | 완료 확인 |
|---|---|---|
| 0a | 번호 구간: 이 나무에서 Grep `^- 744\d\.`(`docs/DECISIONS.md`) · `T875`(`tests/`) · `S-G10`(`docs/`에서 계획 · 로드맵 밖) | 모두 0. 차 있으면 그 구간만 다음 빈 칸으로 |
| 0b | 이름 목록(7441의 명령) | 수와 이름을 계획의 묶음 표와 견줌 — 다르면 다시 잘라 보고에 |

### C1 — 코드(구현자 하나)
| # | 대상 · 읽을 범위 | 고칠 것 | 완료 확인 |
|---|---|---|---|
| 1 | `scripts/ui/client_motion.gd`(전부, 204행) | 7444: 칸 `var _still := false`(13행 곁), `attach`에 `motion._still = role == &"partner" or role == &"breath_only"`(46행 곁), 108행 `if not _partner:` → `if not _still:`, 198행 `if _partner:` → `if _still:`. 193행(숨 늦춤)은 그대로. 머리 주석은 안 고친다 | T864 그대로 PASS · T875 |
| 2 | `scripts/economy/settlement.gd`(106~112행만) | 111행 `add_child(client)` 뒤 한 줄 `ClientMotion.attach(client, &"breath_only")` | T875 |
| 3 | `tests/ambient_motion_tests.gd`(읽을 범위 1~40 · 183~210 · 445~595) + `tests/audio_tests.gd` 1521~1563(꼴만 읽음, 고치지 않음) | 7445의 T866 ①~④와 T875(목록 38행 뒤에 한 줄, 함수 `t875_settlement_client`). 37행 T866의 이름 끝 "짝은 안 깜빡임"을 "짝은 장이 있을 때만 · 장 없는 손님은 안 깜빡임"으로. `cleanup`에서 되돌리는 것은 T866과 같음 | `ALL PASS` |
| 4 | `tests/run_motion_reel.ps1`(읽을 범위 1~12 · 40~50 · 144~162) | 장면마다 손님의 원 그림 이름 표 `@{ 'counter' = 'pippo.png'; 'counter-pair' = 'beatrice.png' }`를 두고 `assets\art\clients\blink\<그 이름>`이 있으면 phase PNG 5 · reel blinks ≥ 2, 없으면 4 · 0(147 · 160 · 161행). 머리 주석 9 · 11행을 같은 뜻으로(ASCII) | V1 ③ |

**C1 확인**(메인): `$env:BRAVI_CHECK_FG_SEC = '480'; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Budget 300`(전경, `PARTIAL`이면 같은 명령을 다시). 기대 요약: 고른 테스트 ALL PASS(T862~T867 · T875 — 장이 아직 피포뿐이라 T866 ② 짝은 "장 없음" 갈래), `load:` 오류 0, UI 헤드리스 줄 전부 same(`settle*` 포함 — 잠김), `CHECK: OK`. 걸리면 `fail:` 줄을 들고 멈춘다.

### W — 묶음마다의 그림 일(B1~B6, Godot 없음)

**W1 만들기**(그림 준비 sonnet 에이전트, 묶음마다 새로). 메인이 옮겨 적을 지시:
- 입력: 묶음의 이름들, `assets/art/clients/<이름>.png`, 본보기 `docs/style/tools/blink-pippo.psd1`(꼴만), `docs/style/tools/facetouch.ps1` 머리 1~8행(인자). 저장소에 쓰지 않는다 — 모든 출력은 `%TEMP%\bravi-G10\<묶음>\`.
- 사람마다 7442 ①~⑥으로 재고 덮개를 `%TEMP%\bravi-G10\<묶음>\<이름>\blink-<이름>.psd1`(ASCII, 머리 주석 한 줄 `# G10 7442 - <이름>.png sha256 <앞 12자>`)에. 살빛 밖은 7443의 두 덮개.
- 돌림: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\docs\style\tools\facetouch.ps1 -Src <원 그림> -Overlay <덮개> -Out %TEMP%\bravi-G10\<묶음>\<이름>` → `-Verify -Base <원 그림> -Img <…>\final.png -Allow <report.txt의 allow= 줄> -Line <LineColor> -Fill <Fill> -Shade <Shade> -Protect <⑥>`.
- 견줌 장: `%TEMP%\bravi-G10\<묶음>\look\<이름>-face.png`(얼굴 창을 4배 — 뜬 눈 | 감은 눈 나란히), `<이름>-game.png`(전신 2/3배 — 뜬 눈 | 감은 눈).
- 돌려줄 표(사람마다 한 줄): 이름 · 눈의 종류 · 살빛 비 · FaceHint · 눈 상자 둘 · LineColor · 굵기 · Fill · Fill의 출처(살빛 덩이 / 눈 둘레 띠) · Shade · `-Verify` 세 값 · allow 상자의 합(x0,y0,x1,y1) · 길(지움 / 덮어 칠하기 / 깜빡임 없음 — 까닭). 눈 상자가 눈썹 상자와 1px 넘게 겹치면 그 사람만 멈추고 표에 적는다.
- 재는 도구: PowerShell + System.Drawing(`facetouch.ps1`의 형식을 dot-source해 `[BraviFaceTouch]::FaceBlob` · `IsSkin`을 다시 씀). python은 쓰지 않는다(이 기계의 Bash python은 아무것도 안 한다).
- 완료: `-Verify` `outside_changed=0 · foreign_color=0 · allow_hits=other:0,protect:0`이 아닌 사람은 장을 안 냄(표에 까닭).

**W2 눈 판정**(그림 준비 sonnet 에이전트, 새로 — W1과 다른 에이전트, 이름은 가리지 않음). 입력은 W1의 `look\` 장만. 사람마다 ⓐ 같은 사람의 선 굵기 · 색인가 ⓑ 지운 · 덮은 자리에 얼룩 · 테두리가 보이는가 ⓒ 웃음기 눈(∩)으로 읽히는가 ⓓ 번갈아 볼 때 눈 밖이 튀는가 ⓔ 게임 크기(`-game`)에서 "눈을 감았다"로 읽히는가. 판정 줄: `<이름>: 붙임 | 고침(무엇을 — 상자 · 길이 · 굵기 · 높이) | 뺌(까닭)`. 통과 = ⓐ 예 · ⓑ 아니오 · ⓒ 아니오 · ⓓ 아니오 · ⓔ 예.

**W3 한 번 고침**: "고침"인 사람만 새 W1 에이전트(그 사람들 + 판정 줄)로 덮개를 **한 번** 고쳐 W1 → W2. 두 번째도 걸리면 — 살빛 안이면 Cg(생성) 후보, 살빛 밖이면 깜빡임 없음. "뺌"은 바로 깜빡임 없음.

### C2 · C3 — 그림 넣기(구현자 하나씩, C2 = B1~B3 · C3 = B4~B6)
| # | 대상 | 고칠 것 | 완료 확인 |
|---|---|---|---|
| 5 | `docs/style/tools/blink-<이름>.psd1`(+ 살빛 밖은 `blink-<이름>-cover.psd1`) | W의 최종 덮개를 그대로 복사 | — |
| 6 | `assets/art/clients/blink/<이름>.png` | 저장소 경로의 덮개로 W1의 명령을 다시 돌려(`-Out`은 `%TEMP%\bravi-G10\repo\<이름>`) 그 `final.png`가 W1의 것과 sha256이 같은지 본 뒤 복사 | sha256 같음 · `-Verify` 세 값 0 |
| 7 | `tests/ambient_motion_tests.gd` 21행 `BLINK_BOXES` | 사람마다 `"<이름>.png": Rect2i(x0, y0, x1 − x0 + 1, y1 − y0 + 1)`(W1 표의 allow 합 — 포함 좌표), 이름순 | T866 [그림] |
| 8 | `assets/MANIFEST.md` | 그 사람의 `assets/art/clients/<이름>.png` 줄 바로 아래(Grep으로 자리) 한 줄 — 피포의 `blink/pippo.png` 줄과 같은 꼴(상태 `edited`, 출처 = 원 그림 + `facetouch.ps1` + 덮개(둘이면 둘), sha256, "눈 상자 밖 바뀐 화소 0 · 알파 같음 · 깜빡임 장(G10)") | — |
| 9 | `.import`(메인) | 확인 명령의 가져오기 뒤 PowerShell 한 줄로 `blink/<이름>.png.import`마다 `[params]` 절이 `<이름>.png.import`의 것과 같은지 견줌 — 다르면 구현자가 그 절을 같게 고치고 확인을 다시 | 다른 파일 0 |

**C2 · C3 확인**(메인): C1과 같은 명령. 기대: `import: OK`, ALL PASS(T866 [그림]이 새 장마다, [짝]이 B1의 베아트리체가 들어간 뒤 "둘 다 장" 또는 "하나만" 갈래), `counter_art_tests`(T167 · T176 — 하위 폴더를 안 훑음) 그대로, UI `counter-*` same, `CHECK: OK`. 커밋에 `.psd1` · `.png` · `.png.import` · 테스트 표 · MANIFEST.

### Cg — 생성(살빛 안 · W3에서 두 번 걸린 사람만, 사람당 1, 합 상한 6)
메인이 사용자에게 "생성 N장(기술 실패면 그 사람 1장 더, 합 6 안)"을 알린 뒤. 7416의 꼴 그대로 이름만 바꿈: 프롬프트 `docs/style/prompts/G10-<이름>-blink1.txt`(꼴은 `docs/style/prompts/G05-pippo-face1.txt`, 바꾸는 줄 "두 눈만 감김 — 처진 짧은 눈꺼풀 선, 웃음기 없음, 그 밖은 하나도 안 바뀜")를 **먼저 커밋**, 호출 `docs/style/tools/run-codex.ps1 -Plan G10 -G <이름> -Name blink1 -Images <원 그림의 절대 경로>`, 원본 `docs/style/basis/client-<이름>-blink.png` + `basis/README.md` 한 줄 + `docs/style/GENERATION.md` "### 계획 G10", 덮개 `Stamp @{ Src = 'docs/style/basis/client-<이름>-blink.png'; Rects = <눈 상자>; FaceHint = <W1의 FaceHint> }`(필요하면 `Crop`). 그 뒤 W1 → W2 → C2 · C3의 5~9와 같은 기준. 그래도 걸리면 깜빡임 없음.

### C4 — 판 S-G9의 답이 오면(답이 없으면 이 커밋 없음)
| 답 | 고칠 곳 | 값 |
|---|---|---|
| ② 나(작게) | `data/ambient_motion.tres` 39~42행 | 0.6배 — `opp_breath_shoulder_dy 0.9 · head_deg 0.36 · sword_deg 0.3 · arm_deg 0.3` |
| ② 다(크게) | 같음 | 1.3배 — `1.95 · 0.78 · 0.65 · 0.65`(절대 상한 2 · 1 · 1.5 · 1 안) |
| ③ 나(모두 같게) | `data/opponents/*_art.tres` 열넷 | `idle_breath_period = …` 줄을 지움(→ 공용 `opp_breath_period` 3.6) |
| ① 나 | — | 이 계획 밖(G09b) — 보고 4번에 |

확인: C1과 같은 명령 — `opponent_breath_tests`(T868~T870)가 돌아야 한다. **T869의 비 상한(7431)이 1.3배에서 걸리면 상한을 늦추지 않고 멈춰 보고**(그 상대만 `idle_breath_scale`로 줄일지는 사용자). 창 해시에 `duel-` 장을 더한다(V1).

### V — 확인(메인 · verifier)
| # | 무엇 | 어떻게 | 기대 |
|---|---|---|---|
| V1 | 창 해시 · 녹화 판정(verifier, Godot 차례 한 번) | 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 **백그라운드로** 걸어 "TURN"을 받고 verifier에 넘긴다(끝나면 실패해도 `-Release`). verifier(명령 하나씩, timeout 175000, 출력은 UTF-8 파일): ① C0 커밋의 작업 나무(`git worktree add` 스크래치)와 지금 나무에서 `tests\run_ui_shots.ps1 -Shots <각 폴더> -Filter counter-,settle,pair-,closing,result`를 **이어** 찍기 ② `-Baseline`으로 견줌 ③ `tests\run_motion_reel.ps1 -Mode phase -Scene all -Out %TEMP%\bravi-G10\reel` · `-Mode reel -Scene all` (C4가 있으면 ①에 `duel-` 더함) | ② DIFF 0(흔들림이면 앞을 한 번 더 찍어 가름) ③ `RESULT: OK` — `counter` 5/blinks ≥ 2, `counter-pair`는 베아트리체의 장이 있으면 5/≥ 2 |
| V2 | 덮인 셈(메인, PowerShell) | 맨 위 PNG 이름 − `blink/` 이름 = 깜빡임 없음 목록. 그 목록이 W 표의 "깜빡임 없음"과 같은지 | 같음(다르면 빠뜨린 사람 — W로 되돌림) |
| V3 | 판 S-G10 장(메인 — 이미지를 Read하지 않음) | 스크래치 PowerShell 한 장으로 `%TEMP%\bravi-G10\board\S-G10.html`: 사람마다 한 줄 — 이름 · 뜬 눈 얼굴(4배) · 감은 눈 얼굴(4배) · **번갈아**(게임 크기 전신 두 장을 겹쳐 CSS `@keyframes`로 3초마다 0.12초 감은 장) · W2 판정 줄 · 길. 깜빡임 없음인 사람은 뜬 눈 한 장 + 까닭. 위에 셈 한 줄(붙임 N · 없음 M · 생성 K) | `start`로 띄움 |
| V4 | 계획 끝 | `check.ps1 -Turn arttools -Full`(전경, `PARTIAL`이면 다시) | `CHECK: OK`(빠른 층 + 통계, 걸음 · 상대 · 패턴 · UI same) |

### C5 — 문서 · 판
- `docs/DECISIONS.md` 7440~7449(7448 · 7449 = 사람마다 결과의 셈 · 생성 장 수 · V1~V4 결과), `docs/BACKLOG.md` — G08b-1 · G08-4 닫음(판 S-G8 "가"), 새 `G10-n`(깜빡임 없음인 사람들과 까닭 — 다시 볼 거리, 정산 화면의 방 층 · 숨을 창에서 못 본 것 등), `docs/PROGRESS.md` 끝, `docs/HANDOFF.md` G 문단(다음은 G11), `docs/HANDOFF_BOARDS.md`(S-G8 닫힘 · 답 · S-G10 열림 · S-G9 그대로), 보고서 `docs/reports/G10-blink-all.md`.
- **판 S-G10**: V3의 HTML을 `start`로 띄우고 선택창 — "빼거나 고칠 사람"(여럿 고름), **기본 없음**. 뺌 → 그 장 · 덮개 · `BLINK_BOXES` 줄 · MANIFEST 줄을 지우는 작은 고침(메인, 계획 없이), 고침 → G10b.

## 위험

- **지움이 소리 없이 안 됨**: 살빛을 못 찾은 화소는 그대로 남아 뜬 눈 위에 눈꺼풀 선이 얹힌다 — 7442 ④의 줄마다 검사가 미리 가르고, W2 ⓑ가 다시 본다.
- **2/3배에서 사라지는 선**: 굵기 최소 2 · W2 ⓔ(게임 크기)로 막는다.
- **T866이 느려짐**: 7445 ①의 `fill_rect` + `get_data()` 견줌으로 장 32에서도 상자 안 고리만 남는다.
- **다른 가지의 새 의뢰인 그림**: 장이 없으면 안 깜빡일 뿐(T866에 "모두 덮임" 단언 없음 — 7445). 합칠 때 V2의 셈만 다시.
- **흔들리는 창 찍기**: 이어 찍기로만 견준다(G08-1). `counter-` 장에 서는 손님은 잠김이라 깜빡이지 않는다.
