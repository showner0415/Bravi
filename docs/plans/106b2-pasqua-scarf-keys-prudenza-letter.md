# 계획 106b2: 파스콰의 머릿수건 · 열쇠, 프루덴차 편지의 접힘선

- 계획 번호 106b2(106b의 덧계획) · **v1** · 2026-12-15
- 단계: 6단계 끝 뒤의 곁 갈래(그림) — 2막 의뢰인 그림 고침. 단계 넘김 없음.
- 작업 폴더 `C:\godot\bravi-arttools`, 가지 `art-106b2`(머리 `657aa90`). 모든 경로는 이 절대 경로로 쓴다. 작업용 폴더 `%TEMP%\bravi-106b2\`.
- 결정 번호 8152~8161(곁 구간), 새 테스트 ID 없음.

## 근거

- 결정 8145(사용자 2026-12-15, 판 106b의 답): ③ 프루덴차의 편지 접힘선과 파스콰의 열쇠를 고친다 — 사용자: "열쇠가 반대로 걸려있어 저렇게 걸린 열쇠는 문을 열 수 없어"(고리에 열쇠의 둥근 머리가 꿰이고 이가 아래로) ④ 머릿수건은 다시 그린다 → 106b2(남은 몫 2장). ① 파스콰의 색 · ② 프루덴차의 포도주색은 그대로.
- BACKLOG 106b-1(머릿수건이 비니 · 제빵사로 읽힘) · 106b-4(열쇠 꾸러미 아래 끝이 카운터 윗선 y 540에 묻힘) · 106b-5(편지 접힘선이 판 둘을 포갠 것처럼 읽힘) · 106b-2 · 3(판 S1b 자의 한계 — `no-prop-face` · `keys-waist`).
- 같은 사람의 새 그림은 체형 · 머리 · 옷을 그대로 두고 바꿀 것만 바꾼다(`docs/rules/art-and-folders.md`, 결정 7344). 그대로 둘 것: 파스콰 드레스 `#3E5947` · 리넨 `#ADC4A9` · 구리 손촛대, 프루덴차 `#6C4653`, 두 사람의 얼굴 · 체형 · 옷 · 자세.
- 앞 계획 `docs/plans/106b-prudenza-pasqua-portraits.md`의 판 S1b(표지 168행) · 감은 눈(8068) · 확인(8069) · 커밋(8071) · 기록(8072)의 꼴을 빌린다. 아래는 다른 것만 쓴다.
- 도구: `clientprops.ps1`(101b — 영역 안 칠 옮김 · 도형, 알파 그대로, `Paste`는 "아직 없음"이라 머리말에 적힘), `facetouch.ps1`(`Stamp`은 생성 장의 **선 획만** 얹는다 — 색 면을 옮기지 못함), `fitclient.ps1`(1024×1536 → 450×675 순수 축소, PArgb · HighQualityBicubic).
- 지금 그림: `assets/art/clients/pasqua.png` sha `f40a51c0…2af4`(MANIFEST 105행) · `prudenza.png` `8bf37d50…19ef`(104행), 감은 눈 `blink/pasqua.png` `a7204f09…6f38`(109행) · `blink/prudenza.png` `a50ca56a…fcf2`(108행). 눈 상자(T866 `tests/ambient_motion_tests.gd` `BLINK_BOXES`): 파스콰 `Rect2i(171, 232, 108, 20)` · 프루덴차 `Rect2i(160, 218, 88, 21)`.
- 카운터 윗선 y 540(화면) = 그림 y (540 − 120) × 1.5 = **630**(의뢰인 자리 (80, 120) 300×450, 그림 450×675).

## 목표와 범위

1. 파스콰의 머릿수건이 **머리털이 조금 보이고 매듭 · 주름이 있는 머릿수건**으로 읽힌다(비니 · 모자 · 제빵사로 읽히지 않음).
2. 파스콰의 열쇠마다 **둥근 머리가 고리에 꿰이고 이가 아래로** 늘어지며, 꾸러미 아래 끝이 그림 y 624 위(화면 536 — 카운터 윗선 4px 위)에 끝난다.
3. 프루덴차의 편지가 **한 장의 접은 편지**로 읽힌다(생성 0장).
4. 두 그림에서 위 세 영역 밖의 화소는 한 바이트도 바뀌지 않는다(얼굴 · 몸 · 옷 · 색 · 눈 상자 그대로) — 감은 눈 장은 같은 덮개로 다시 돌리고 `BLINK_BOXES`는 0줄.

범위 밖: 프루덴차의 갸름한 얼굴(106b-5 뒤 절반 — 사용자가 짚지 않음), 파스콰의 약한 윙크 느낌, 106b-6 · 7 · 8 · 9, 의뢰 파일(그림 경로가 같아 0줄), `scripts/` · 판정 · 일정 · 글 0줄.

## 설계 결정

8152. **몫**: 생성 **상한 2장, 파스콰만**(106b의 남은 몫). 첫 호출 1장, 둘째는 아래 8160 ②일 때만. 프루덴차는 0장. 막힌 호출은 세지 않는다(106b 8059).

8153. **길 — 생성 한 장 + 영역 붙이기**(메인 추천을 받음): 지금 그림을 기준 그림으로 넣어 "그대로 두고 두 곳만 바꿔" 그린 생성 장에서 **머릿수건 영역 · 열쇠 영역만** 지금 그림에 얹는다. 영역 밖은 바이트 사본이다.
- 까닭: 생성은 기준 그림을 줘도 얼굴 · 손 · 비례가 조금씩 바뀐다. 붙이기면 얼굴 · 눈이 그대로라 감은 눈 덮개(`blink-pasqua.psd1`)와 `BLINK_BOXES`가 그대로 맞고, 같은 사람 규칙(7344)을 화소로 지킨다.
- 버린 길: ① 생성 장 통째로 — 얼굴이 바뀌면 판 S1b 전부 · 감은 눈 · 같은 사람 판정을 다시 해야 하고, 사용자가 그대로 두라 한 얼굴을 걸게 된다. ② 손 그림만(`clientprops.ps1` 도형) — 매듭 · 주름 · 머리털이 납작한 도형이 되어 다른 칠 결과 어긋나고, 사용자는 "다시 그리기"를 골랐다. 손 그림은 **열쇠만의 대비 길**로 둔다(8160 ③ — 열쇠는 고리 · 둥근 머리 · 대 · 이의 단순한 도형이라 화풍을 덜 깬다).
- 되돌리기: 쉽다 — 그림 파일 넷 · MANIFEST 넷 줄 · 덮개 머리말 두 줄을 이 계획 전으로.

8154. **`clientprops.ps1`에 `Paste`를 더한다**(도구 — 구현자 Sonnet). 머리말이 비워 둔 자리다. 계약:
- 명세 키 `Paste` = 해시 하나 또는 배열 `@{ Src='<저장소 상대 또는 절대 png>'; Map='s,dx,dy'; Poly='x,y;..' }`. `Src`를 W×H 층에 `fitclient.ps1`과 같은 방식(32bppPArgb, `CompositingMode SourceCopy`, `HighQualityBicubic`, `PixelOffsetMode HighQuality`, `TileFlipXY`)으로 대상 사각형 `(dx, dy, s·GW, s·GH)`에 그린 뒤 곧은 ARGB 바이트로 바꾼다. `s = 450/1024`, `dx = dy = 0`이면 `fitclient.ps1` 출력과 같은 바이트다(작업 1의 확인).
- 쓰는 곳 = `Poly` ∩ Zone − Protect. 여기서는 **RGBA를 그대로 복사**한다(원본 알파가 0인 곳에도 쓰고, 층 알파 0도 그대로 써서 옛 실루엣을 지운다) — 붙이기만 알파를 바꿀 수 있다.
- 차례: Paste → Recolor → Shapes. Recolor · Shapes의 쓰는 곳은 Zone − Protect ∩ (붙인 뒤 알파 > 0).
- 보고 줄을 더한다: `paste_px=` · `alpha_changed_in_zone=`. `-Verify`에 `alpha_changed_outside_zone=`(Zone 밖 알파 차)을 더한다. 기존 키 · 줄 이름은 그대로.
- **`Paste`가 없는 명세는 지금과 한 바이트도 다르지 않다.** 머리말 9행을 새 계약으로, `docs/style/tools/README.md` 25행 끝 "`Paste`(생성 길)는 아직 없다"를 계약 한 줄로 고친다. ASCII만.

8155. **프롬프트 `docs/style/prompts/106b2-pasqua.txt`**(영어 · ASCII · 큰따옴표 0, F11 세 구절 그대로): `106b-pasqua.txt`를 복사해 아래만 바꾼다.
- 넣는 그림 in-1 = `docs/style/basis/client-pasqua.png`(106b 생성 원본 1024×1536). `Pose and layout`의 첫 항목을 026-A1d의 "base" 꼴로: `The attached image is our own finished picture of this same character and it is the base. Keep it: the same face and expression, the same eyes, eyebrows and mouth, the same body, shoulders and pose, the same hands, the same chamberstick, dress and apron, the same colors, framing, size and line weight. Redraw it the same, and change only what the Change: lines say.`
- 그 블록 뒤에 `Change:` 두 줄(작업 0의 눈 판정이 실제 걸림새를 다르게 말하면 둘째 줄의 낱말만 맞춘다):
  - 머릿수건: `Change: her kerchief. It is a soft square of the same pale sage linen laid over her head and tied at the back of her head on the viewer's right in a small knot with two short rounded ends showing. Its front edge is folded back once and sits a little behind her hairline, so a little of her hair shows across the top of her forehead and at her temples. Three or four soft fold lines run from the front edge toward the knot. The kerchief follows the round shape of her head and is not taller than her head.`
  - 열쇠: `Change: the keys. A plain iron ring hangs from her apron string at her waist on the viewer's right, and her hand keeps resting on the ring as now. Each key hangs straight down from the ring by the round loop at its top end; the long shaft and the small toothed end of every key point down. The keys are short and end at the height of her hips, well above the bottom edge of the picture.`
- `Subject:`의 수건 · 열쇠 문장을 위와 어긋나지 않게 고치고(수건 `covers all her hair` · `knot standing on the top of her head` · 접힘선 둘 문장을 뺌), `Colors`에 머리털 `hair 6A5B4D with shadow 5B4E42`(새 토큰 `--pq-hair`, 모데스토 `--mo-hair`와 같은 칠 — 한 줌이라 겹쳐도 됨. 선 색보다 밝고(Y ≥ 0.25) 마르치아 두건 `#9C6D5B` · 구리 `#A8683F`와 채널 차 > 24), `Fills`에 `Her hair is one flat color.`, `Do not add`에 `a cap` · `a bonnet`을 더한다.
- 없어야 할 말(106b 8064의 두 목록 그대로 — `cap` · `hat` · `band` · `grey` · `gray` · `brown` · `white` · `cream` 등은 `Change:` · `Subject:`에 쓰지 않는다. 머리털 색은 hex로만).
- 둘째 호출용 `106b2-pasqua-2.txt`는 8160 ②일 때만 쓰고 **그 호출 전에** C1b로 커밋한다.

8156. **프루덴차 편지 — 손 그림 손질**(0장, `clientprops.ps1`, `Paste` 안 씀): 명세 `docs/style/samples/106b2-client-prudenza-letter.psd1`. Zone = 편지 상자(작업 0의 눈 판정이 준 상자 + 2px), Protect = 얼굴 · 손가락 · 장부 윤곽(편지와 겹치지 않는 곳). Shapes: 겹친 판으로 읽히게 하는 접힘선(들)을 편지 칠(잰 값)의 `Poly` 채움으로 덮고, 접힘선 하나를 안쪽 선 굵기(지금 그림의 안쪽 선을 잰 값)로 `Line`. 알파 0 변화. 두 번 고쳐도 눈 판정이 통과 못 하면 그대로 두고 BACKLOG 106b2-n(생성으로 고치지 않음 — 몫은 파스콰 것).

8157. **판 S1b′의 자 — 작업 폴더 사본에서 고친다**(106b-2 · 3): `%TEMP%\bravi-106b\s1b\s1b-measure.ps1`과 딸린 파일을 `%TEMP%\bravi-106b2\`로 복사해 ① `no-prop-face`의 상자를 살 덩이 외접이 아니라 **눈썹 윗줄 아래**로 잰다 ② `keys-waist`는 `--ce-tin` 부류의 **열쇠 몸 덩이**만 보고 고리(선 색) · 손은 뺀다. 저장소 도구는 고치지 않는다(자를 저장소 도구로 두는 일은 111b-9에 남김). 표지(106b 168행)는 머릿수건 줄만 바꾼다: "머리털 부류 덩이가 이마 위에 0" → **"`--pq-hair` 부류(채널 차 ≤ 24) 덩이가 이마 위 · 관자놀이에 있고 합이 수건 덩이의 5~35%, 수건 아래 끝이 눈썹 윗줄보다 4px 이상 위"**. 열쇠 줄에 **"열쇠 몸 덩이 3~4, 아래 끝 y ≤ 624"**를 더한다. 나머지 줄(마르치아 두건 · 앞치마 부류 0, 굴리엘모 앞치마 부류 0, 구리 덩이, 불꽃 0)은 그대로.

8158. **감은 눈 장 — 같은 덮개로 다시 돌린다**(0장): 새 그림에 `facetouch.ps1 -Overlay docs/style/tools/blink-<이름>.psd1`. 덮개는 머리말(1행)의 src sha 열두 자만 바꾼다. 통과: `-Verify` 세 값 0, 보고의 `allow=`가 `BLINK_BOXES`와 같음, 그리고 **새 감은 눈 장의 눈 상자 안 화소 = 옛 감은 눈 장의 그것**(바이트 대조 — 눈 둘레가 그대로라 같아야 한다). 셋이 맞으면 눈 판정(W2)은 돌리지 않는다. 다르면 G10의 W2를 새 sonnet으로 한 번.

8159. **판과 확인**: 판의 장은 sonnet이 만들고 메인은 판정 줄만 받는다(메인은 그림을 Read하지 않는다). 판마다 새 sonnet.

| 판 | 언제 | 굳은 확인 | 눈 확인 |
|---|---|---|---|
| **E0** 지금 그림 읽기(0장) | 작업 0 | 상자의 좌표(450 공간): 파스콰 머릿수건 · 열쇠 꾸러미 · 열쇠 든 손 · 손촛대 · 얼굴(눈썹 윗줄 · 턱), 프루덴차 편지 · 장부 · 손가락 · 얼굴. 열쇠 덩이 아래 끝 y | 3배 확대 장으로: ⓐ 열쇠가 몇 개이고 **어느 끝(둥근 머리 / 이)이 고리에 걸렸는지**, 고리가 손에 쥐였는지 앞치마 끈에 걸렸는지 ⓑ 머릿수건이 무엇으로 읽히는지 · 매듭 · 주름의 자리 ⓒ 편지의 접힘선이 몇 줄 · 어디라 판 둘로 읽히는지, 한 장으로 읽히려면 어느 선을 지우고 어디에 하나를 그을지 |
| **P1** 프루덴차 편지 | 작업 2 | `clientprops.ps1 -Verify`: `outside_zone_changed=0` · `protect_changed=0` · `alpha_changed=0` · `rederive=same` | 편지가 한 장의 접은 편지 · 장부와 둘로 읽힘 · 손질 티(칠 얼룩 · 끊긴 선) 없음. 게임 크기 장 하나 · 3배 장 하나 |
| **S1b′** 파스콰 | 작업 5 | 위 `-Verify` 중 `outside_zone_changed=0` · `protect_changed=0` · `alpha_changed_outside_zone=0` · `rederive=same`. Protect ⊇ 눈 상자(171~278 × 232~251) · 눈썹 · 입 · 손촛대와 그 손. 맞춤: Map으로 옮긴 새 장의 두 눈 점 중심이 옛 그림과 1px 안(머릿수건 판), 손 덩이 외접 상자 중심이 2px 안(열쇠 판). **이음**: 영역 경계의 안팎 4-이웃 쌍 가운데 둘 다 불투명 · 같은 칠 부류(채널 차 ≤ 24)인데 채널 차 > 12인 쌍 0. 새 리넨 · 드레스 · 살 · 앞치마 칠의 중앙값이 영역 밖 같은 부류와 채널 차 ≤ 6. 8157의 표지 · 106b의 S1b 줄(틀 · 구멍 · d2 20화소 덩이 0 · 얼굴 상자 안 소품 0) | ① 머릿수건으로 읽힘(비니 · 모자 · 제빵사 · 두건 쓴 수녀 아님), 머리털이 조금, 매듭 · 주름 ② 열쇠마다 둥근 머리가 고리에, 이가 아래 ③ 이음 자국 없음(4배 장 — 머리 윤곽 · 손 윤곽이 경계에서 이어짐) ④ 같은 사람(얼굴 · 몸 · 옷 · 색이 그대로) ⑤ 마르치아 · 굴리엘모 · 오타비아와 한눈에 다름(106b S0 ③의 짝 줄) |
| **S5′** 게임(창) | 작업 7 — playtester | `RESULT: OK (CLIENT SHOTS OK 31, …)`, `portrait,` 31줄이 (80, 120) 300×450 ± 2 | `counter-pasqua` · `counter-prudenza`: 열쇠가 카운터 앞 띠에 묻히지 않음, 머릿수건 윗끝이 위 벽 줄 · 이름 글과 다투지 않음, 편지가 한 장 |
| **판 106b2** 띄움(막지 않음) | 작업 8 | — | 메인이 `start`. 물음: 머릿수건 · 열쇠 · 편지가 이제 맞나(기본 "받음"). 답에 따라: 반대하면 몫이 없으니 BACKLOG 한 줄과 다음 덧계획(파스콰는 손 그림, 편지는 손질 한 번 더) |

8160. **걸리면**:
- ① 이음 · 맞춤만 걸림 → Poly · Map을 고쳐 다시 붙인다(0장, 두 번까지).
- ② 생성 장의 머릿수건이 여전히 모자로 읽히거나 머리 크기 · 얼굴이 Map으로 맞출 수 없을 만큼 바뀜(두 눈 점 거리 비가 0.85~1.15 밖) → 둘째 호출(`106b2-pasqua-2.txt`, C1b 먼저 — `Change:` 머릿수건 줄을 E0 · S1b′의 눈 판정이 짚은 낱말로 세게). 열쇠는 첫 장에서 맞았으면 그것을 쓴다(두 장에서 영역마다 나은 것을 고름).
- ③ 열쇠가 두 장 모두 틀림 → 열쇠만 `clientprops.ps1` 도형으로 그린다(옛 열쇠 영역을 덮을 칠은 영역 밖 같은 부류의 잰 값, 고리 · 둥근 머리 · 대 · 이를 `--ce-tin` `#7F7B74` / `#67635D` 칠과 선 색 `#3B2A1E` 안쪽 굵기로). 같은 S1b′ 판.
- ④ 머릿수건이 두 장 모두 안 됨 → 머릿수건은 옛 그대로 두고(106b-1을 BACKLOG에 남김) 열쇠만 넣는다. 몫을 더 쓰지 않는다.
- 골든 · 테스트 FAIL은 그림 표 안에서 원인을 좁히고, 골든이 다르면 멈춘다(그림은 걷기에 닿지 않아야 한다).

8161. **기록**: `assets/MANIFEST.md` 104 · 105 · 108 · 109행의 출처 · sha256(파스콰: "106b 그림 + `clientprops.ps1 -Spec docs/style/samples/106b2-client-pasqua-paste.psd1`(생성 n장 — 머릿수건 · 열쇠 영역만 붙임, 영역 밖 바뀐 화소 0)", 프루덴차: "+ `-Spec …prudenza-letter.psd1`(0장)"). 생성 원본 `docs/style/basis/client-pasqua-106b2.png`과 붙이기 원천(배경 지우기 · 칠 맞춤을 한 1024×1536) `client-pasqua-106b2-cut.png` 두 장, `basis/README.md` 두 줄. `docs/style/GENERATION.md` "계획 106b2" 절(호출 · thread · Map · 칠 맞춤 값 · 배운 것). 명세 `docs/style/STYLE_SPEC.md` 팔레트에 `--pq-hair` 한 줄, 바이블 4절 파스콰 줄의 머릿수건 구절 하나.

## 작업 목록

차례대로. 그림 준비 · 판 합성 · 재기는 `sonnet`(판 하나마다 새로, 재기 출력은 `%TEMP%\bravi-106b2\measure-<판>.txt`로 돌려 판정 줄만). 메인은 장을 Read하지 않는다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기 · 판 E0**(고치지 않음). ① 가지 `art-106b2` · 머리 `657aa90` · `git status` 깨끗. ② 그림 넷의 sha256이 근거의 값과 같다. `~/.codex/config.toml` 해시를 적는다(106b-7). ③ `%TEMP%\bravi-106b\`의 `gen.ps1` · `s1b\` 자 · 지우기 걸음(`s1b\cut-log.txt`의 꼴) · `recolor-106b.ps1`을 `%TEMP%\bravi-106b2\`로 복사(없으면 106b 계획 116~118행대로 다시 만든다). `gen.ps1`은 Plan `106b2` · Name `pasqua`만 · `-First`로 basis 원본 · `-TimeoutSec 540`. ④ 판 E0(새 sonnet) ⑤ 다른 의뢰인 그림 · 감은 눈 장의 sha 목록을 `hashes-before.txt`로 | `%TEMP%\bravi-106b2\task0.md` | 다섯 답이 기록에 있다. E0의 좌표와 ⓐ~ⓒ 답. ⓐ가 "이가 고리에"가 아니면 메인이 8155의 열쇠 `Change:` 낱말을 그 답에 맞춘다(뜻 — 둥근 머리가 고리, 이가 아래 — 는 그대로) |
| 1 | **`clientprops.ps1` `Paste`**(구현자 Sonnet — Edit로만, 다시 읽지 않기, 세션 폴더 밖이라 고칠 범위를 한 번 Read, 새 이름 Grep). 8154의 계약 | `docs/style/tools/clientprops.ps1` · `docs/style/tools/README.md` 25행 | ⓐ 101b 명세(`docs/style/samples/101b-client-adele-notary.psd1`, MANIFEST 75행의 `-Src`)를 **도구를 고치기 전에** 지금 도구로 한 번 돌려 `final.png`의 sha를 `task0.md`에 적어 두고, 고친 도구로 돌린 sha와 같음(tech 1회차 제안 — 옛 도구를 `%TEMP%`로 꺼내면 `paths.ps1`이 안 풀린다) ⓑ 시험 명세(`Paste` 하나, `Src` = 106b 원본을 지운 1024 장, `Map='0.439453125,0,0'`, Poly = 그림 전체, Zone = 그림 전체)의 출력이 같은 원천(`%TEMP%\bravi-106b\s1b\pasqua-cut.png`)의 `fitclient.ps1` 출력과 바이트 같음(다르면 차의 최댓값과 까닭을 적고, 채널 차 ≤ 1 · 알파 0 경계만이면 받는다 — 곱한 알파의 반올림) ⓒ 같은 입력 두 번 → 같은 sha ⓓ ASCII. 메인이 diff를 본다 |
| 2 | **프루덴차 편지(판 P1)**. sonnet이 8156의 명세를 쓰고 돌려 P1(굳은 확인 · 눈 — 판정 에이전트는 따로 새로). 통과 장을 `assets/art/clients/prudenza.png`로, 감은 눈(8158) → `blink/prudenza.png`, `blink-prudenza.psd1` 머리말 sha, MANIFEST 104 · 108행 | 명세 `docs/style/samples/106b2-client-prudenza-letter.psd1`, 그림 둘, 덮개 머리말, MANIFEST | P1 판정 줄 통과, 8158의 셋. 저장소의 명세로 다시 돌린 `final.png` sha = 넣은 그림 sha |
| 3 | **파스콰 프롬프트 · 명세 칸**. 8155대로 프롬프트, `STYLE_SPEC.md`의 `--pq-hair` 줄 | `docs/style/prompts/106b2-pasqua.txt`, `docs/style/STYLE_SPEC.md` | ASCII · 큰따옴표 0 · 없어야 할 말 0(Grep) · `check027.ps1` 못 찾은 수 0. 바꾸지 않은 블록(Style · Colors 머리털 줄 밖 · Background)이 `106b-pasqua.txt`와 글자까지 같다(diff). `gen.ps1 -DryRun`: `gpt-6.2-sol` · `high` · `read-only`, `--image` 하나, F11 세 구절 True |
| 4 | **V1a → C1 커밋**. `check.ps1`(아래 "확인") → C1 = 작업 1~3의 파일 | — | `CHECK: OK`. 커밋 뒤 `git status` 깨끗 — 생성 전 조건 |
| 5 | **알림 → 생성 1장(상한 2) → 붙이기 → 판 S1b′**. 메인이 사용자에게 "파스콰 1장(상한 2), `gpt-6.2-sol` · `high`"를 알리고(묻지 않음) `gen-log.md`에 먼저 적은 뒤 `& gen.ps1 -Name pasqua -First C:\godot\bravi-arttools\docs\style\basis\client-pasqua.png`를 전경으로. 나온 장 → sonnet: 배경 지우기(106b와 같은 걸음) → 칠 맞춤(`recolor-106b.ps1` 사본 — 새 장의 리넨 · 드레스 · 살 칠을 옛 450 그림의 잰 값으로) → `-cut.png` → Map 둘을 재고(8159) → 명세 `106b2-client-pasqua-paste.psd1`(Paste 둘 — 머릿수건 · 열쇠, Zone · Protect는 E0 좌표로) → 판 S1b′(판정 에이전트는 새로). 걸리면 8160 | 로컬 `docs/style/generated/106b2-pasqua*.png`, 작업 폴더의 `-cut.png` · 명세 초안 · `measure-S1b2.txt` · `board-S1b2.png` · `gen-log.md` | S1b′ 판정 줄 통과(아니면 8160의 길과 그 기록). 호출 전후 `git status` 깨끗, 쓴 장 ≤ 2. 둘째 호출이면 그 전에 C1b |
| 6 | **파스콰를 게임에**. 통과 장 → `assets/art/clients/pasqua.png`, 감은 눈(8158) → `blink/pasqua.png`, `blink-pasqua.psd1` 머리말, 명세 → `docs/style/samples/`, 원본 · 원천 → `docs/style/basis/`, 8161의 기록 | 위 파일 | 저장소의 명세로 다시 돌린 `final.png` sha = 넣은 그림 sha(원천 경로는 저장소 basis). `git status --short assets/`가 그림 넷(+ 바뀌었으면 그 `.import`)뿐, `hashes-before.txt`의 다른 장 sha 같음 |
| 7 | **V1b → V2(판 S5′) → V3 `-Full` → C2 커밋** | — | 아래 "확인"의 기대 요약. C2의 트리가 V3가 OK를 낸 트리와 같다 |
| 8 | **판 106b2 띄움**. sonnet이 `%TEMP%\bravi-106b2\board-106b2.html` 한 장(사람마다 앞 · 뒤 나란히 — 450 장 · 바뀐 영역 3배 · 카운터 합성 게임 크기, 굳은 확인 요약, 쓴 장 수, 물음 셋 · 기본값)을 만들고 메인이 `start`. 기다리지 않는다 | HTML 한 장 | 띄웠다는 줄이 `gen-log.md`에 |
| 9 | **문서 → C3 커밋 → 멈춤**("커밋" 절) | 문서 | `check027.ps1` 못 찾은 수 0, 10장 형식 보고, `git status` 깨끗 |

## 확인

명령은 `C:\godot\bravi-arttools`에서, 앞에 `$env:BRAVI_CHECK_FG_SEC='480'`, 전경(timeout 600000), 요약만 읽고 `PARTIAL`이면 같은 명령을 다시.

- **V1a**(작업 4) · **V1b**(작업 7): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Budget 300` → `CHECK: OK`, 고른 테스트 ALL PASS(`counter_art_tests` · `ambient_motion_tests`(T866) 등 — 수는 그 실행의 고름 줄 그대로), UI SAME(이 둘은 UI 장에 서지 않는다 — 106b 8069), 테스트 파일 diff 0.
- **V2 = 판 S5′**(playtester): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 이름을 넘긴다. playtester는 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_client_shots.ps1 -Shots %TEMP%\bravi-106b2\shots`를 한 번 → 8159의 S5′. 끝나면(실패해도) 메인이 `-Release`.
- **V3**(C2 직전 — 다음 덧계획 111b2로 번호가 바뀌니 여기서 한 번): `… check.ps1 -Turn arttools -Full -Budget 300`을 OK까지 → 테스트 ALL PASS(수는 111b 끝의 `-Full`과 같음 — 새 ID 0) · 골든(`storygold` · `storygold100` · `storygold500`) SAME · 상대 · 패턴 · UI SAME · `CHECK: OK`. C3는 문서만이라 더 돌리지 않는다.
- 돌리지 않는 것: verifier · 봇 · 녹화.

## 커밋

- **C0** 계획(메인).
- **C1** `clientprops.ps1` `Paste` · tools README · 프루덴차 그림 · 감은 눈 장 · 덮개 머리말 · 명세 · MANIFEST 104 · 108행 · 프롬프트 · STYLE_SPEC `--pq-hair`(V1a OK 트리).
- **C1b** `106b2-pasqua-2.txt`(둘째 호출일 때만, 그 호출 전에).
- **C2** 파스콰 그림 · 감은 눈 장 · 덮개 머리말 · 명세 · 원본 · 원천 · basis README · MANIFEST 105 · 109행 · GENERATION.md · 바이블 4절 한 구절(V3 OK 트리).
- **C3** 문서: `docs/DECISIONS.md` 끝 "계획 106b2" 절 8152~8161(+ 실행 줄 — 쓴 장, Map, 걸린 길), 보고서 `docs/reports/106b2-pasqua-scarf-keys-prudenza-letter.md`(4번에 판 106b2의 물음 셋), `docs/BACKLOG.md` 106b-1 · 4 · 5 닫음(취소선 + "106b2") · 106b-2 · 3 닫음("106b2가 작업 폴더 자에서 고쳐 씀 — 저장소 자는 111b-9"), 남은 것은 106b2-n, `docs/HANDOFF_BOARDS.md` 판 106b 닫음 + 판 106b2 줄, `docs/PROGRESS.md` 끝, 이 폴더 `docs/HANDOFF.md`의 그림 곁 문단("106b2 끝 · 다음은 111b2" — 결정 8151의 차례).

## 위험

- 생성 장이 기준 그림의 크기 · 자리를 벗어나 Map으로 맞지 않음 → 8160 ②.
- 붙인 경계에서 머리 윤곽 · 손 윤곽이 1~2px 어긋나 보임 → 이음 굳은 확인 + 4배 눈 확인, 8160 ①.
- 새 머릿수건이 옛 것보다 크면 실루엣이 Zone 밖으로 잘림 → Zone을 새 실루엣 + 6px로 잡고, 위 틀(위 4줄 불투명 0)은 S1b′의 106b 줄이 본다.

## 사용자 결정 필요

- 없음(막는 것). 판 106b2는 띄우고 기다리지 않는다 — 머릿수건 · 열쇠 · 편지가 이제 맞는지 묻고, 반대면 몫이 남지 않으니 BACKLOG 한 줄과 손 그림 덧계획으로 간다.
