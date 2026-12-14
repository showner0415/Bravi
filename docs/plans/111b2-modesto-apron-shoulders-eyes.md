# 계획 111b2: 모데스토의 앞치마 분홍 · 굽은 어깨 · 눈 자리(뜬 눈 · 감은 눈)

- 계획 번호 111b2(111b의 덧계획) · **v1.2** · 2026-12-15
- 고침 v1.2(메인 — 검토 2회차 tech REVISE T1 하나, 통과 조건 그대로 반영 · 셋째 검토 없음): 완료 기준 2와 8165의 통과 띠에 "d = 12 고정 · `E′ = 264 ± 0.5`" 덧줄.
- 고침 v1.1(메인, 실행 중 — 작업 0의 재기와 사용자 답): 8165에 d = 12(사용자 "12px까지만") · 길 ㄴ `Move` · Poly 넷으로 쪼갬 덧줄, 8168의 `NH`를 "턱 아래 보이는 목 살의 줄 수"로(v1의 식은 부호가 거꾸로), 8164의 후보 a는 그림자가 오르솔라 대표 면에 걸려 판 P1에서 뺀다(b · c 둘 + 8164의 `#C4939C`).
- 단계: 6단계 끝 뒤의 곁 갈래(그림) — 2막 의뢰인 그림 고침. 단계 넘김 없음.
- 작업 폴더 `C:\godot\bravi-arttools`, 가지 `art-111b2`(`art-106b2` c3d1a6b에서 냄). 모든 경로는 이 절대 경로로 쓴다. 작업용 폴더 `%TEMP%\bravi-111b2\`.
- 결정 번호 **8162~8172**(곁 구간, 실행 줄은 `8172a` 꼴로 덧붙임), 새 테스트 ID 없음(T866 `BLINK_BOXES`의 한 항목 값만 바뀐다).

## 근거

- 결정 8147(사용자 2026-12-15, 판 111b의 답 — 바꾸지 못함): ① 모데스토의 앞치마는 **더 바랜 분홍**(칠 옮김 0장) ③ · ⑥ **굽은 어깨**와 **감은 눈**을 고친다, 사용자 원문 "눈의 위치를 조금만 올려줘 코 중간 정도는 되야해"(**뜬 눈 · 감은 눈 모두**). **그대로**: 입(손질 m3) · 잉크 공 · 콘체타 전부. 생성 남은 몫 **2장**(111b 상한 4 가운데 2 씀).
- 흠의 출처: 굽은 어깨가 약함(BACKLOG 111b-5 · 결정 8138의 눈 덧말 — 111b 프롬프트 5 · 9행이 "rounded, a little hunched"를 이미 적었는데도 약하게 나왔다). 감은 눈은 "눈 점이 얼굴 아래쪽이라 게임 크기에서 **감은 선이 입 위의 줄처럼** 보이는 순간"(8140 · BACKLOG 111b-7 · 판 111b ③) — 자리(낮음)와 꼴(지금 `Arcs`의 조절점이 현의 가운데보다 3px 아래뿐이라 거의 곧은 선)이 둘 다 원인이다.
- 지금 그림(450×675): `assets/art/clients/modesto.png` sha256 `05aad513…2134ff`(MANIFEST 107행 — 생성 원본 `docs/style/basis/client-modesto.png`을 `fitclient.ps1` → 칠 옮김 → 입 손질한 장. 입 손질은 작업 폴더 스크립트라 **저장소에서 다시 만들 수 없다**), 감은 눈 `blink/modesto.png` `514a0cb4…69649`(111행), 덮개 `docs/style/tools/blink-modesto.psd1`(`EraseRects '161,272,178,289;223,263,240,280'` · `Arcs '159,283,169.5,284.5,180,280,6;221,274,231.5,275.5,242,271,6'` · `#2F1E12`), T866 `tests/ambient_motion_tests.gd` 37행 `"modesto.png": Rect2i(152, 263, 98, 29)`(T866은 감은 장과 뜬 장이 상자 밖 바이트 같음 · 상자 안 알파 같음을 본다 — 눈이 움직이면 이 값이 따라 바뀐다).
- 지킬 영역: 입 상자 (221, 296, 40, 16)(8139 — x 221~260 · y 296~311), 잉크 공과 그것을 쥔 손, 낱장과 그것을 쥔 손, 얼굴의 나머지(코 · 귀 · 턱 · 머리털).
- 칠의 규칙(111b 8122): 서른다섯 + 두 의뢰인의 대표 면 · 점유 10% 이상 면과 **색조 차 ≥ 20° 또는 Y 차 ≥ 0.08**, S ≤ 40%, Y ≥ 0.30, 신호 구역(S ≥ 55% · V ≥ 85%) 밖. 지금 `--mo-apron` `#AC767E`(시안) · 칠 옮긴 실제 `#AA747C` / 그림자 `#93646B`(351° · S 32 · Y 0.50). 111b 101행의 "대안 창"은 색조 345~352° · Y 0.60~0.66(시안 `#C4939C`). 101b의 교훈(8076a): **원 칠과 밝기가 먼 옅은 칠은 "판"처럼 뜬다**.
- 같은 사람 규칙(`docs/rules/art-and-folders.md` 32행, 결정 7344): 몸 · 머리 · 옷은 그대로, 바꿀 것만 바꾼다.
- 도구: `clientprops.ps1`(Zone − Protect에만 씀, `Recolor` · `Shapes` · **`Paste`**(106b2 8154 — Src를 `s,dx,dy`로 그려 Poly 안만 RGBA 복사, 차례 Paste → Recolor → Shapes, `-Verify`의 `outside_zone_changed` · `protect_changed` · `alpha_changed_outside_zone` · `rederive`)), `facetouch.ps1`(EraseRects · Dots · Arcs, allow 상자 밖 0), `fitclient.ps1`, `clientmeasure.ps1`. 본보기: 106b2의 붙이기 명세 `docs/style/samples/106b2-client-pasqua-paste.psd1`(Src는 저장소 basis의 원천, 돌릴 때 `-Src`는 앞 커밋의 그림).
- 카운터 윗선: 화면 y 540 = 그림 y 630(106b2 근거와 같음). 잉크 공 가운데 y 614(111b-3 — 사용자가 "그대로"라 고치지 않는다).

## 목표와 범위

1. 모데스토의 앞치마가 **지금보다 바랜 분홍**으로 읽힌다(회색 · 보라 · 살빛으로 읽히지 않고 판처럼 뜨지 않음) — 칠 옮김 0장, 칠 규칙 안.
2. 두 눈(과 눈썹 — 8165)이 **코 중간 높이**에 온다: 두 눈 가운데 y의 평균이 코 획의 위 · 아래 끝 가운데(N_mid) 이하 · N_mid − 3 이상(8165의 식). 감은 눈 장도 같은 높이. **(v1.2 — T1: 사용자가 d = 12를 골라 이 띠 대신 `E′ = 264 ± 0.5`가 완료 기준이다 — 뜬 눈 · 감은 눈 장 모두. 코 중간 259보다 5px 아래에 남는 것은 사용자의 고름이다.)**
3. 감은 눈의 선이 **눈꺼풀로** 읽히고 입 위의 둘째 줄로 읽히지 않는다.
4. 어깨가 **둥글게 굽어** 읽힌다(목이 짧아 보이고 어깨 위 선이 둥글게 솟음) — 몸 폭 · 팔 · 손 · 소품은 그대로.
5. 고친 영역(눈 이동 Poly · 어깨 Poly · 앞치마 칠) 밖의 화소는 한 바이트도 바뀌지 않는다. 입 상자 · 잉크 공 상자 · 낱장 상자 바뀐 화소 **0**.

범위 밖: 입(m3) · 잉크 공(111b-3 · 4 — 사용자 그대로), 콘체타, 의뢰 `.tres`, `scripts/` · 판정 · 일정 · 글 0줄. 테스트는 T866 `BLINK_BOXES`의 `"modesto.png"` 값 한 줄만(눈이 움직이면). 저장소 자 도구화(111b-9)는 하지 않는다.

## 설계 결정

모두 **메인이 대신 고름 · 임시**(묶음 규칙). 실행 중에 정한 값(d · 칠 · Map · 쓴 장)은 덧줄로 DECISIONS에.

8162. **몫과 차례**: 생성 **상한 2장, 어깨만을 위해**(8147의 남은 몫). 첫 호출 1장, 둘째는 8170 ②일 때만. 앞치마 · 눈 · 감은 눈은 0장. 막힌 호출은 세지 않는다(106b 8059). 차례는 **0장 먼저**(앞치마 · 눈 · 감은 눈 → C1) → 생성 · 어깨 붙이기(→ C2). 생성이 실패해도 0장 몫은 들어간다. 되돌리기: 쉽다 — 그림 둘 · MANIFEST 두 줄 · 덮개 · `BLINK_BOXES` 한 줄 · 팔레트 두 줄을 111b의 값으로.

8163. **한 명세로 다시 만든다**: 최종 그림 = `clientprops.ps1 -Src docs/style/basis/client-modesto-111b-450.png -Spec docs/style/samples/111b2-client-modesto.psd1`. 입력 장은 지금 게임 그림(`05aad513…`)의 바이트 사본을 basis에 새로 둔다(입 손질이 저장소에서 다시 안 만들어지므로 — 8171). 명세 안의 차례: `Paste`(눈 · 눈썹 옮김 둘 + 어깨 하나) → `Recolor`(앞치마) — `Shapes` 없음. C1의 명세는 눈 둘 + 칠, C2가 어깨 `Paste` 하나를 더한다. 각 커밋의 게임 그림 sha = 그 커밋의 명세로 다시 돌린 `final.png` sha.

8164. **앞치마 — 칠 옮김, 후보 셋에서 메인이 고름**: `Recolor @{ Poly=<앞치마 다각형>; From='AA747C,93646B'; To='<칠>,<그림자>' }`(Thr · Thr2는 111b `recolor-111b.ps1`의 값). 더 바램 = **S를 32 → 22~25로 내리고** 밝기는 가까이(101b 교훈). 색조는 350°(세라피나 328.3°와 21.7° · 체칠리아 12.2°와 22.2° — 349°이면 세라피나 쪽이 20.7°로 얇다):

| 후보 | 칠 / 그림자 | 색조 · S · Y(칠) | 지금과 Y 차 |
|---|---|---|---|
| **a** | `#A68187` / `#8F6F74` | 350° · 22 · 0.54 | +0.03 |
| **b** | `#B3888F` / `#9A757B` | 350° · 24 · 0.57 | +0.06 |
| **c** | `#BE8E96` / `#A37A81` | 350° · 25 · 0.60 | +0.09(111b 대안 창의 아래 끝) |

- 값은 계획자의 어림이다. 작업 0의 재기가 hex에서 색조 · S · V · Y를 다시 셈하고, 서른일곱 의뢰인 표(111b 8122의 잰 hex — 오르솔라 · 넬라 둘째 면 · 세라피나 · 체칠리아 · 비토리오 · 프루덴차 · 레안드로 · 안셀모 + 표의 나머지)와 규칙을 다시 잰다. 걸리는 후보는 판에서 빼고, a · b가 모두 걸리면 111b의 대안 창(Y 0.60~0.66)에서 c와 `#C4939C` 둘만 낸다.
- 그림자 비는 지금 칠의 비(그림자 ≈ 칠 × 0.86)를 지킨다. 잉크 자국(`--mo-ink`) · 선 · 살 · 셔츠는 건드리지 않는다(From과 채널 차가 커서 Recolor가 안 닿는다 — 굳은 확인이 잰다).
- 판 P1(8169)에서 새 sonnet이 후보 셋의 450 장 · 게임 크기 카운터 합성을 보고 고르는 기준: **"분홍으로 읽히고(회색 · 보라 · 살빛 아님) 판처럼 뜨지 않는 것 가운데 S가 가장 낮은 것"**. 메인이 그 답을 기본값으로 넣고 나머지 둘은 판 111b2의 대안(0장 바꿈).
- 명세 · 바이블 팔레트의 `--mo-apron` 줄(`docs/style/STYLE_SPEC.md` 228행 · `docs/STYLE_BIBLE.md` 391행)을 고른 값으로, 괄호에 "111b2 결정 8164 — 사용자 판 111b ① 더 바랜 분홍, 옛 `#AC767E`"를 더한다.

8165. **눈 올리기 — 자리의 식과 길(0장)**:
- **잰 것**(작업 0, 450 공간): 눈 단위(눈 점 + 그 둘레의 눈꺼풀 · 눈자리 획 — 판 E0의 눈 판정이 무엇이 한 단위인지 정함)의 어두운 화소 가운데 `e_L` · `e_R`과 외접 상자, 눈썹 둘의 외접 상자, **코 획**의 위 끝 `N_top`과 아래 끝 `N_bot`(코 획 = 눈 판정이 코라 짚은 선 색 부류 화소. 콧대 선이 없고 코끝 갈고리만 있으면 `N_top` = 코 x에서 두 눈썹 안쪽 끝의 아래 y 평균 — 미간), 머리털 아래 끝(이마 선), 입 상자.
- **(v1.2 — T1: 아래 식의 통과 띠 `N_mid − 3 ≤ E′ ≤ N_mid`는 쓰지 않는다. d = 12 고정, 통과 띠 `E′ = 264 ± 0.5`(감은 눈 장도), "정확히 (0, −d) 옮김"의 d는 12. 눈 Poly의 아래쪽은 옛 눈 획이 남지 않게 아래 살 화소로 덮이는 높이까지 — 재검토 제안.)**
- **식**: `E = (e_L.y + e_R.y) / 2`, `N_mid = (N_top + N_bot) / 2`, `d = ceil(E − N_mid) + 1`. **d를 4~12px로 쓴다**: d < 4이면 4(사용자가 낮다고 본 것을 따름 — 게임 크기 2.7px, 덧줄에 "자로는 이미 코 중간"을 적는다), d > 12이면 **멈추고 사용자에게**("조금만"과 어긋남 — 아래 "사용자 결정 필요"). 통과 띠: 옮긴 뒤 `N_mid − 3 ≤ E′ ≤ N_mid`(d가 4로 올려졌으면 `E′ ≤ N_mid`만), 두 눈 모두 정확히 `(0, −d)` 옮김(어두운 덩이 가운데 차 ≤ 0.5px · 화소 수 차 ≤ 2%) — 머리 기울기(두 눈 높이 차 약 9px)는 그대로.
- **눈썹도 같은 d로 함께 옮긴다**(기본): 표정 "살핌"의 "눈에서 높이 든 막대"(바이블 160행)는 눈과 눈썹의 사이가 지는 것이라, 눈만 올리면 사이가 좁아져 표정이 바뀐다. 눈썹 위 끝 − d가 이마 선(머리털 아래 끝)과 4px 안으로 붙으면 그때만 **눈만** 옮긴다(덧줄).
- **v1.1 — 작업 0의 답**: 잰 값 `E` 276 · `N_mid` 259(콧대 선 있음 238~280) · 식의 d 18. 12를 넘어 사용자에게 물었고 **사용자(2026-12-15)가 "12px까지만"을 골랐다 → d = 12**, `E′` 264(코 중간보다 5px 아래 — 통과 띠는 `E′` = 264 ± 0.5로 바꾼다). 길 ㄱ은 떨어졌다(`Paste`가 s=1에서도 보간 — 알파 255 화소 38,124개 다름) → **길 ㄴ `Move`**. Poly는 쪽마다 하나가 아니라 **눈썹 상자와 눈 상자를 따로 넷**으로 쪼개고(한 직사각형이면 오른쪽이 코 x 189~213을 품는다), 왼 눈썹 · 왼 눈의 왼쪽 여백은 얼굴 윤곽선에 닿지 않게 줄인다(겹침 0을 재기가 낸다).
- **Poly**(v1 — 위 덧줄이 앞선다): 쪽마다 하나 — 눈썹 · 눈 단위의 외접 상자에서 가로 ±3px, 세로는 `눈썹 위 끝 − d − 3` ~ `눈 아래 끝 + 1`. Poly의 **원천 띠**(Poly를 아래로 d 옮긴 것)가 입 상자 · 코 획과 겹치지 않고, Poly 자체가 코 획 ±2px · 귀 · 얼굴 윤곽선 · 머리털에 닿지 않는다(재기가 0을 낸다). 오른쪽 눈(x 223~240)은 입 상자(x 221~260, y ≥ 296)와 가로가 겹쳐 `눈 아래 끝 + 1 + d < 296`이어야 한다 — 지금 값(아래 끝 280)이면 d ≤ 14라 위 상한 12 안.
- **길 ㄱ — `Paste`의 자기 옮김(도구 0줄)**: `@{ Src='docs/style/basis/client-modesto-111b-450.png'; Map='1,0,-d'; Poly=<위> }` — 450 장을 그대로 d만큼 올려 그린 층에서 Poly만 복사한다. 눈 아래 비는 자리는 원천 띠의 살빛(눈 아래 볼)이 자연히 메운다. 쓰기 전 확인(작업 1): `Map='1,0,0'` · Poly = 그림 전체의 출력이 입력과 **알파 255 화소에서 채널 차 0**, `Map='1,0,-5'`의 출력이 순수 바이트 옮김(스크립트로 만든 기대 장)과 Poly 안 알파 255 화소에서 같음.
- **길 ㄴ — 확인이 다르면 `clientprops.ps1`에 `Move` 키를 더한다**(구현자 Sonnet): `Move = @{ Poly='x,y;..'; Dx=0; Dy=-d }`(하나 또는 배열) — 쓰는 곳 = Poly ∩ Zone − Protect, 값 = 원천 그림의 `(x − Dx, y − Dy)` 화소 RGBA 바이트 그대로(보간 없음, 원천 밖이면 쓰지 않음). 차례 Move → Paste → Recolor → Shapes. 보고 줄 `move_px=`. **`Move`가 없는 명세는 한 바이트도 다르지 않다**(101b 명세 · 106b2 붙이기 명세의 sha 대조). 머리말 한 줄 · `docs/style/tools/README.md` 한 줄. ASCII.
- **길 ㄷ(대비)** — 눈 판정(E1)이 이음 · 얼룩으로 두 번 걸리면: `facetouch.ps1`로 옛 눈 · 눈썹을 `EraseRects`로 지우고 `Dots`(눈 점 — 잰 반지름 · 선 색) · `Arcs`(눈썹 — 잰 굵기)로 새 자리에 그린다(0장, G10 덮개와 같은 도구). 이 길이면 명세가 둘(`facetouch` 덮개 → `clientprops`)이 되고 MANIFEST 출처 줄이 그 차례를 적는다.
- **길 ㄹ(마지막)** — ㄷ도 걸리면 8167의 생성 장에서 눈 영역만 `Paste`(같은 장의 `Change:` 눈 줄 — 그 장의 눈이 위 통과 띠 안일 때만). 몫을 더 쓰지 않는다.

8166. **감은 눈 — 같은 덮개를 옮기고 꼴을 고친다(0장)**: 새 뜬 눈 장에 `facetouch.ps1 -Overlay docs/style/tools/blink-modesto.psd1`.
- 자리: `EraseRects`와 `Arcs`의 모든 y를 **−d**(눈썹만 옮겼다면 눈의 d 그대로). 
- 꼴: 두 `Arcs`의 조절점을 현의 가운데보다 **6~8px 아래**로(지금 3px — 실제 처짐 1.5px가 곧은 선으로 읽혔다), 굵기 6 그대로(5~8 안), 선 색은 가장 어두운 쪽 `#2F1E12` 그대로(G10-6 · 111b-7). 양 끝은 지금 위치에서 −d. 끝이 눈 단위 바깥으로 나가지 않게 현의 길이는 그대로.
- 통과: `-Verify` `outside_changed=0 · foreign_color=0 · allow_hits=other:0,protect:0`(Protect = 눈썹 둘 · 입 상자), 보고의 `allow=` 합 → `BLINK_BOXES["modesto.png"]` 값(기대 대략 `Rect2i(152, 263 − d, 98, 29~32)` — 실제는 보고 그대로). 눈 판정 W2(G10 W2의 ⓐ~ⓔ, ⓓ에 "**입 위의 둘째 줄 · 둘째 입으로 읽히지 않는가**, 졸음이 아니라 깜빡임인가"를 더함).
- 덮개 머리말(1행)의 src sha 열두 자와 "(111b2 8166 — raised d px, deeper lid curve)"를 고친다. C2에서 어깨만 붙였다면 눈 상자 안 화소가 C1의 감은 장과 바이트 같아야 한다(106b2 8158의 지름길 — 같으면 W2를 다시 돌리지 않는다).

8167. **굽은 어깨 — 생성 1장 + 어깨 영역 붙이기**(106b2 8153의 길):
- **프롬프트** `docs/style/prompts/111b2-modesto.txt`: `111b-modesto.txt`를 복사해 바꾼다. in-1 = `docs/style/basis/client-modesto.png`(111b 생성 원본 1024×1536). `Pose and layout` 첫 항목을 106b2 8155의 base 꼴로(`The attached image is our own finished picture of this same character and it is the base. Keep it: the same face and expression, ... Redraw it the same, and change only what the Change: lines say.` — 소품 낱말만 모데스토의 것: `the same sheet of paper and ink ball, the same apron and shirt`). 그 뒤 `Change:` 두 줄:
  - 어깨: `Change: his shoulders and upper back. Both shoulders are clearly rounded: they rise and roll forward around his neck, so only a short piece of his neck shows below his chin, and the line from his neck out to each shoulder is one high soft curve that drops at the outer end. Behind his neck the top of his rounded upper back shows as a soft hump above the shoulder line. He keeps the same thin build and the same shoulder width. His head, face, hair, both hands, the sheet and the ink ball stay exactly where they are.`
  - 눈(8165 길 ㄹ에만 쓰는 대비): `Change: his eyes and eyebrows sit a little higher in his face, so his eyes are level with the middle of his nose; their shape and the gap between them stay the same.`
  - `Subject:` 5행의 어깨 문장 · `Pose and layout` 9행 끝의 어깨 문장을 위 어깨 줄과 어긋나지 않게 "clearly rounded"로 맞춘다. 앞치마 칠 줄(17 · 22행)은 그대로(붙이는 영역의 앞치마는 칠 맞춤 뒤 명세의 `Recolor`가 새 칠로 옮긴다).
  - **없어야 할 말**: 111b 계획 123~126행의 모데스토 목록 + 공통(`blade` · `red` · `stain` · `bat` · `hat` 등 — 낱말 앞머리로). 그래서 "shoulder blades"를 쓰지 않는다(`blade`), "hunched"는 바꾸는 줄에 쓰지 않고 `rounded` · `rise and roll forward` · `hump`로 쓴다. 영어 · ASCII · 큰따옴표 0, F11의 세 구절 그대로, 게임 · 작가 · 다른 작품 이름 없음, `Subject:`에 사연 없음.
  - 둘째 호출용 `111b2-modesto-2.txt`는 8170 ②일 때만, 그 호출 **전에** C1b로 커밋. 어깨 줄에 판 S1′의 눈 판정이 짚은 낱말을 더해 세게(예: `his upper back is visibly curved forward like a man bent over a table`).
- **원천 만들기**(sonnet): 생성 장 → 배경 지우기(111b와 같은 걸음) → 칠 맞춤(`recolor-111b.ps1` 사본 — 새 장의 셔츠 · 앞치마 · 살 · 머리털 · 선을 **111b 450 입력의 잰 값**(앞치마 `AA747C` / `93646B`, 셔츠 `BCC5D0` 부류 등)으로) → `docs/style/basis/client-modesto-111b2-cut.png`(1024×1536).
- **Map**: `s,dx,dy`(s ≈ 450/1024 근처를 잰다). 맞추는 표지는 **붙이지 않는 쪽**이다 — 턱 아래 끝 · 두 손의 외접 상자 가운데 · 붙이는 경계선(위팔을 자르는 줄)에서 팔 바깥 · 안쪽 윤곽의 x. 잔차 ≤ 2px. 손과 턱을 함께 2px 안에 못 맞추면(생성이 머리를 내리거나 팔을 옮김) 8170 ②.
- **Poly(어깨)**: 목 좌우 · 어깨 윗선 · 위팔을 덮는 띠 — 위는 지금 어깨 윗선보다 24px 위(새 혹이 솟을 자리 — 배경 알파 0 자리도 포함, `Paste`만 알파를 바꾼다), 아래는 위팔을 가로로 자르는 줄(낱장 윗끝 · 낱장 쥔 손보다 위). 빼는 것: 얼굴 · 귀 · 머리털 · 턱 윤곽 + 2px, 눈 Poly, 낱장과 그 손, 잉크 공과 그 손, 입 상자. Zone = 이 Poly ∪ 눈 Poly 둘 ∪ 앞치마 칠 다각형의 직사각형 묶음(본보기 106b2 명세 3행의 꼴) — **입 상자 · 잉크 공 상자 · 낱장 상자는 Zone에 넣지 않는다**(Zone · Protect 겹침은 오류라 Protect는 Zone과 겹치지 않는 코 획 상자 · 귀에만 둔다).

8168. **어깨의 자**(판 S1′ 굳은 확인 — 450 공간, 작업 0이 지금 값을 먼저 잰다. 111b S1b의 "어깨 선 기울기 · 목의 앞 나옴 INFO"가 남아 있으면 그 값과 대조):
- `NH`(보이는 목 높이) = **턱 아래 끝에서 깃 선까지 보이는 목 살의 줄 수**, x 225 · 232 · 240 세 자리의 평균(v1.1 — 작업 0의 재기: 목 · 어깨 만남점이 턱보다 위(왼 (175,328) · 오른 (265,324), 턱 아래 끝 342)라 v1의 "턱과 만남점의 차"는 어깨가 솟을수록 커져 부호가 거꾸로였다. 지금 값 15 · 18 · 18 → `NH₀` = 17). **통과: `NH′ ≤ 0.7 × NH₀`**(≤ 11.9).
- `H`(어깨 위 선의 솟음) = 쪽마다 목 · 어깨 만남점과 어깨 바깥 끝(윤곽이 팔로 내려가는 점)을 이은 현에서 그 사이 실루엣 윗선까지의 최대 수직 거리(현 위가 +), 두 쪽 평균. **통과: `H′ ≥ max(H₀ + 4, 8)` px**.
- `W`(어깨 폭 — 마른 몸) = 두 어깨 바깥 끝 사이. **통과: `W′ / W₀` 0.92~1.08**. 가슴 폭(낱장 윗끝 y에서 몸 실루엣 폭) 차 ≤ 4px.
- 106b2 S1b′의 이음 줄: 경계 안팎 4-이웃 쌍 가운데 둘 다 불투명 · 같은 칠 부류(채널 차 ≤ 24)인데 채널 차 > 12인 쌍 **0**, 새 셔츠 · 앞치마 · 살 칠의 중앙값이 영역 밖 같은 부류와 채널 차 ≤ 6. 틀(위 4줄 불투명 0) · 구멍 · d2 20화소 덩이 0.
- 눈 판정이 "굽은 어깨로 읽힌다"이고 위 셋 가운데 `NH` · `H` 하나만 문턱에 2px 안으로 못 미치면 메인이 받고 덧줄(111b의 걸린 채 받음 꼴). 둘 다 못 미치면 8170 ②.

8169. **판과 확인**: 판의 장 · 재기는 sonnet(판 하나마다 새로, 재기 출력은 `%TEMP%\bravi-111b2\measure-<판>.txt`), 판정 에이전트는 준비 에이전트와 따로 새로. 메인은 그림을 Read하지 않고 판정 줄만 받는다. 그림 준비 에이전트는 저장소 문서를 고치지 않고(고칠 때는 Edit로만), 저장소 밖에만 쓴다.

| 판 | 언제 | 굳은 확인 | 눈 확인 |
|---|---|---|---|
| **E0** 지금 그림 읽기(0장) | 작업 0 | 8165의 잰 것 · 8168의 `NH₀` · `H₀` · `W₀` · 가슴 폭, 앞치마 다각형과 부류 화소 수 · 잰 칠 hex, 잉크 공 · 낱장 · 두 손 · 얼굴 · 귀 상자, 8164 후보 셋의 규칙 재셈. d의 셈 | 3배 확대 장: ⓐ 눈 하나를 이루는 획이 무엇인가(점만 / 점 + 눈꺼풀 선 / 눈자리 꼴) ⓑ 코 획이 어디서 시작해 어디서 끝나나(콧대 선의 유무) ⓒ 눈썹과 이마 선의 사이 ⓓ 어깨가 어디서 곧게 · 넓게 읽히나 ⓔ 눈 둘레 살이 한 칠인가(그림자 경계가 눈 Poly를 가로지르나 — 이음의 위험) |
| **P1** 앞치마 후보(0장) | 작업 2 | 후보마다 `clientprops.ps1 -Verify` `outside_zone_changed=0 · protect_changed=0 · alpha_changed=0 · rederive=same`, 옛 칠(`AA747C` · `93646B`의 Thr 안) 화소가 앞치마 다각형에 0, 잉크 자국 부류 화소 수 같음, 잰 칠 중앙값이 후보 hex와 채널 차 ≤ 3 | 8164의 고르는 기준. 후보 셋 나란히(450 · 게임 크기 카운터 합성 · 곁에 오르솔라 · 세라피나 · 체칠리아 · 넬라) |
| **E1** 눈 올림(0장) | 작업 2 | 위 `-Verify` 넷 + 8165의 통과 띠 · `(0, −d)` 옮김 · 옛 눈 자리(옛 눈 단위 상자 − 새 상자)의 선 색 부류 화소 0 · 이음 쌍 0(8168의 이음 줄을 눈 Poly 경계에) · 입 상자 · 코 획 상자 바뀐 화소 0 · 눈썹 들림(`brow-lift`) 값이 옛 값과 ±0.002 Fh | ① 눈이 코 중간 높이로 보이나(4배 · 게임 크기) ② 표정이 "살핌"(내려다봄) 그대로인가 — 놀람 · 멍함이 아닌가 ③ 옮긴 자국(살 얼룩 · 끊긴 윤곽) 없음 ④ 같은 사람 |
| **W1 · W2** 감은 눈(0장) | 작업 3 | 8166의 `-Verify` 셋, `allow=` | 8166의 ⓐ~ⓔ(+ 둘째 입이 아님) |
| **S1′** 어깨(생성 뒤) | 작업 6 | `-Verify` 넷(`alpha_changed_outside_zone=0` 포함) · 8168 · 입 · 잉크 공 · 낱장 · 두 손 상자 바뀐 화소 0 · 맞춤 잔차 ≤ 2px | ① 굽은 어깨(등이 둥글게 솟고 목이 짧아 머리가 앞으로 나온 사람)로 읽힘 ② 마른 몸 그대로 · 같은 사람(얼굴 · 팔 · 손 · 소품 · 색) ③ 이음 자국 없음(4배 — 목 · 위팔 윤곽이 경계에서 이어짐) ④ 니노 · 산드로 · 페루초 · 마테오 · 타데오와 한눈에 다름(111b의 짝 줄) |
| **S5′** 게임(창) | 작업 8 — playtester | `RESULT: OK (CLIENT SHOTS OK 31, …)`, `portrait,` 31줄이 (80, 120) 300×450 ± 2 | `counter-modesto`: 눈이 코 중간 높이 · 어깨가 굽어 보임 · 앞치마가 바랜 분홍 · 이름 글 · 말풍선과 다투지 않음 · 어깨의 새 혹이 위 벽 줄에 닿지 않음 |
| **판 111b2** 띄움(막지 않음) | 작업 9 | — | 8172 |

8170. **걸리면**:
- ① 이음 · 맞춤만 걸림 → Poly · Map을 고쳐 다시(0장, 판마다 두 번까지).
- ② 생성 장의 어깨가 여전히 곧게 읽히거나(눈 판정 ① 아니오 또는 `NH` · `H` 둘 다 못 미침), Map으로 손 · 턱을 함께 못 맞춤 → **둘째 호출**(C1b 먼저, 8167의 세게 쓴 어깨 줄). 두 장 가운데 S1′을 더 잘 넘는 장 하나를 쓴다(영역을 섞지 않는다 — 어깨 띠는 하나).
- ③ 두 장 모두 안 됨 → 어깨는 옛 그대로 두고(BACKLOG 111b-5를 "111b2에서 생성 2장으로도 안 됨"으로 남김) 0장 몫만 C2 없이 C1으로 끝낸다. 몫을 더 쓰지 않는다. 판 111b2에 물음으로.
- ④ 눈 길 ㄱ · ㄴ이 E1에 두 번 걸림 → 길 ㄷ(facetouch), 그것도 걸리면 C1에서 눈을 빼고 생성 뒤 길 ㄹ(같은 장의 눈 영역 — 통과 띠 안일 때만). 다 안 되면 눈은 옛 그대로 · BACKLOG 한 줄 · 판 111b2 물음.
- ⑤ 앞치마 후보 셋이 모두 "판처럼 뜸" 또는 "회색 · 보라"로 읽힘 → S를 2 올린(24 · 26 · 27) 같은 Y의 셋을 한 번 더 판 P1(0장). 또 걸리면 가장 나은 하나를 메인이 넣고 판 111b2에 물음.
- 골든 · 테스트 FAIL은 그림 표 안에서 원인을 좁히고, 골든이 다르면 멈춘다(그림은 걷기에 닿지 않는다).

8171. **기록**:
- `docs/style/basis/`: `client-modesto-111b-450.png`(입력 — 지금 게임 그림의 바이트 사본, sha `05aad513…`), 생성이 있으면 `client-modesto-111b2.png`(원본 1024×1536) · `client-modesto-111b2-cut.png`(원천). `basis/README.md`에 그 줄들(셋 또는 하나).
- `assets/MANIFEST.md` 107행(모데스토): 출처를 "`docs/style/basis/client-modesto-111b-450.png`(111b 그림) + `clientprops.ps1 -Spec docs/style/samples/111b2-client-modesto.psd1`(생성 n장 — 눈 · 눈썹 d px 올림 · 앞치마 칠 옮김 · 어깨 영역 붙임, 영역 밖 바뀐 화소 0)"로, sha256 새 값. 111행(감은 눈): 덮개의 새 꼴 · sha256.
- `docs/style/GENERATION.md` 끝에 "계획 111b2" 절(호출 · thread · 쓴 장 · Map · 칠 맞춤 값 · d · 고른 앞치마 · 배운 것). `%TEMP%\bravi-111b2\gen-log.md`에서 C2 때 옮긴다.
- 팔레트 두 줄(8164). 바이블 4절 · 8절의 모데스토 구절은 "굽은 어깨"가 이미 적혀 있어 0줄(눈 자리 · 앞치마 칠 이름이 글로 적힌 곳이 있으면 작업 2의 Grep이 찾아 한 구절만).

8172. **판 111b2**(띄움 · 막지 않음 — 답이 없으면 기본값): `%TEMP%\bravi-111b2\board-111b2.html` 한 장 — 앞(111b) · 뒤 나란히(450 장 · 바뀐 영역 3배 · 카운터 합성 게임 크기), 감은 눈 앞뒤, 굳은 확인 요약, 쓴 장 수, 물음 넷. ① **앞치마의 분홍**(기본값 = 판 P1이 고른 후보, 대안 = 나머지 둘 — 0장 바꿈) ② **눈 자리**(기본값 받음, 대안 = 2~4px 더 / 덜 — 0장) ③ **굽은 어깨**(기본값 받음, 대안 = 남은 몫이 있으면 다시 그리기 · 없으면 BACKLOG) ④ **감은 눈**(기본값 받음, 대안 = 선을 더 휘게 / 짧게 — 0장). HANDOFF_BOARDS에 판 111b를 닫고(머리에 "**닫힘**: 사용자 2026-12-15 결정 8147 → 덧계획 111b2") 판 111b2 절을 106b2 절(778행) 꼴로 연다.

## 작업 목록

차례대로. 그림 준비 · 판 합성 · 재기는 `sonnet`(판 하나마다 새로). 메인은 그림을 Read하지 않는다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기 · 판 E0**(고치지 않음). ① 가지 `art-111b2` · 머리 c3d1a6b(+ C0) · `git status` 깨끗 ② `modesto.png` · `blink/modesto.png` sha가 근거의 값과 같음, `~/.codex/config.toml` 해시를 적음 ③ `%TEMP%\bravi-111b\`의 `gen.ps1` · `s1b\` 자 · 배경 지우기 걸음 · `recolor-111b.ps1`과 `%TEMP%\bravi-106b2\`의 붙이기 걸음을 `%TEMP%\bravi-111b2\`로 복사(없으면 111b 계획 · 106b2 계획대로 다시 — `gen.ps1`은 Plan `111b2` · Name `modesto` · `-First`로 basis 원본 · `-TimeoutSec 540`) ④ 판 E0(재기 sonnet + 판정 sonnet 따로) ⑤ 다른 의뢰인 그림 · 감은 눈 장의 sha 목록 `hashes-before.txt` | `%TEMP%\bravi-111b2\task0.md` | 다섯 답이 기록에. E0의 좌표 · `E` · `N_top` · `N_bot` · `d` · `NH₀` · `H₀` · `W₀` · 후보 셋의 규칙 재셈과 ⓐ~ⓔ. **d > 12이면 여기서 멈추고 메인이 사용자에게 묻는다** |
| 1 | **눈 옮김 도구 확인**. ① basis에 `client-modesto-111b-450.png`(지금 그림의 바이트 사본 — sha 대조) ② 8165 길 ㄱ의 두 시험(`Map='1,0,0'` 같음 · `Map='1,0,-5'` 순수 옮김과 같음) → 통과면 도구 0줄. ③ 안 되면 구현자 Sonnet이 `Move` 키(8165 길 ㄴ — Edit로만, 다시 읽지 않기, 세션 폴더 밖이라 고칠 범위를 한 번 Read, 새 이름 Grep) | basis 한 장, (길 ㄴ이면) `docs/style/tools/clientprops.ps1` · `docs/style/tools/README.md` | ② 두 시험의 결과 줄이 `task0.md`에. 길 ㄴ이면: 101b 명세(`docs/style/samples/101b-client-adele-notary.psd1`) · 106b2 붙이기 명세의 출력 sha가 고치기 전 · 뒤 같음(고치기 **전에** 지금 도구로 돌려 sha를 적어 둔다), `Move` 시험 출력이 기대 장과 바이트 같음, 같은 입력 두 번 같은 sha, ASCII. 메인이 diff를 본다 |
| 2 | **앞치마 · 눈(판 P1 · E1)**. sonnet이 8163 · 8164 · 8165의 명세 초안(눈 둘 + 칠 후보 a)과 후보 b · c 변형 둘을 돌려 P1 → 메인이 판정 줄로 고름 → 고른 칠로 E1. 통과 명세를 `docs/style/samples/111b2-client-modesto.psd1`(머리말: 계획 · 결정 · `-Src`의 basis 경로 · d · 고른 칠)로, 출력 → `assets/art/clients/modesto.png`. 팔레트 두 줄(8164) · 바이블 · 명세에서 "꼭두서니"/`AC767E` Grep | 명세 · 그림 · `STYLE_SPEC.md` 228행 · `STYLE_BIBLE.md` 391행 | P1 · E1 판정 줄 통과(아니면 8170 ④ · ⑤와 그 기록). 저장소 명세로 다시 돌린 `final.png` sha = 넣은 그림 sha. 입 상자 · 잉크 공 상자 · 낱장 상자 바뀐 화소 0 |
| 3 | **감은 눈(W1 · W2)**. 8166의 덮개 → `blink/modesto.png`, 덮개 머리말, `tests/ambient_motion_tests.gd` 37행 `"modesto.png": Rect2i(…)`를 보고의 `allow=` 합으로(한 줄만), MANIFEST 107 · 111행 | 덮개 · 감은 장 · 테스트 한 줄 · MANIFEST | W1 `-Verify` 셋 0, W2 판정 "붙임". 저장소 덮개로 다시 돌린 감은 장 sha = 넣은 장 sha. `git diff tests/`가 37행 한 줄 |
| 4 | **어깨 프롬프트**. 8167대로 `docs/style/prompts/111b2-modesto.txt` | 프롬프트 | ASCII · 큰따옴표 0 · 없어야 할 말 0(Grep — 바꾼 줄에서, 낱말 앞머리) · `docs/style/tools/check027.ps1` 못 찾은 수가 HEAD와 같음(111b-8). 바꾸지 않은 블록(Style · Colors · Background)이 `111b-modesto.txt`와 글자까지 같음(diff). `gen.ps1 -DryRun`의 명령 줄에 `-m gpt-6.2-sol` · `model_reasoning_effort=high` · `-s read-only`, `--image` 하나, F11 세 구절 True(설정 기본값이 `gpt-6.2-astra` · `medium`이라 명령 줄에서 덮는지를 여기서 본다) |
| 5 | **V1a → C1 커밋**(아래 "확인") — 작업 1~4의 파일 | — | `CHECK: OK`. 커밋 뒤 `git status` 깨끗 — 생성 전 조건 |
| 6 | **알림 → 생성 1장(상한 2) → 원천 → 붙이기 → 판 S1′**. 메인이 사용자에게 "모데스토 어깨 1장(상한 2), `gpt-6.2-sol` · `high`"를 알리고(묻지 않음) `gen-log.md`에 먼저 적은 뒤 `& "%TEMP%\bravi-111b2\gen.ps1" -Name modesto -First C:\godot\bravi-arttools\docs\style\basis\client-modesto.png -TimeoutSec 540`을 전경으로(감싸개가 `docs/style/tools/run-codex.ps1`을 `&`로 부르고 호출 전후 `git-before.txt` · `git-after.txt` · 설정 해시를 남긴다). 나온 장 → sonnet: 원천(8167) → Map · Poly → 명세에 어깨 `Paste` 하나를 더한 초안 → S1′(판정 에이전트는 새로). 걸리면 8170 | 로컬 `docs/style/generated/111b2-modesto*.png`, 작업 폴더의 `-cut.png` · 명세 초안 · `measure-S1.txt` · `gen-log.md` | S1′ 판정 줄 통과(아니면 8170의 길과 기록). 호출 전후 `git status` 깨끗 · 설정 해시 같음, 쓴 장 ≤ 2, 둘째 호출이면 그 전에 C1b |
| 7 | **어깨를 게임에**. 명세(어깨 `Paste` 더함) → `samples/`, 원본 · 원천 → `basis/`, 출력 → `modesto.png`, 감은 장을 같은 덮개로 다시(8166 끝 — 눈 상자 안 바이트가 C1의 감은 장과 같으면 W2 없음), 덮개 머리말 sha, MANIFEST 107 · 111행, basis README, GENERATION.md | 위 파일 | 다시 돌린 `final.png` · 감은 장 sha = 넣은 장 sha. `git status --short assets/`가 그림 둘뿐, `hashes-before.txt`의 다른 장 sha 같음. `BLINK_BOXES` 줄이 C1과 같음(다르면 그 한 줄을 고치고 까닭을 덧줄로) |
| 8 | **V1b → V2(판 S5′) → V3 `-Full` → C2 커밋** | — | 아래 "확인"의 기대 요약. C2의 트리가 V3가 OK를 낸 트리와 같다 |
| 9 | **판 111b2 띄움**(8172). sonnet이 HTML 한 장을 만들고 메인이 `start`. 기다리지 않는다 | HTML 한 장 | 띄웠다는 줄이 `gen-log.md`에 |
| 10 | **문서 → C3 커밋 → 멈춤**("커밋" 절) | 문서 | 10장 형식 보고, `git status` 깨끗 |

## 확인

명령은 `C:\godot\bravi-arttools`에서, 앞에 `$env:BRAVI_CHECK_FG_SEC='480';`, 전경(timeout 600000), 요약만 읽고 `PARTIAL`이면 같은 명령을 다시(111b 8142 — `-Budget 450`은 전경 한도를 넘는다, 300으로). 믿는 바탕 k1-f5faac8(106b2 V3).

- **V1a**(작업 5) · **V1b**(작업 8): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Budget 300` → `CHECK: OK`, 고른 테스트 ALL PASS(`ambient_motion_tests`(T866) · `counter_art_tests` 등 — 수는 그 실행의 고름 줄), UI SAME(모데스토는 UI 장에 서지 않는다 — 111b 8129), 테스트 파일 diff는 `ambient_motion_tests.gd` 37행 하나.
- **V2 = 판 S5′**(playtester): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 이름을 넘긴다. playtester는 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_client_shots.ps1 -Shots %TEMP%\bravi-111b2\shots`를 한 번 → 8169의 S5′(기대 `CLIENT SHOTS OK 31`). 끝나면(실패해도) 메인이 `-Release`. 8170 ③으로 C2가 없으면 V2는 C1 트리에서 한 번.
- **V3**(C2 직전 — 다음 덧계획 101b2로 번호가 바뀌니 여기서 한 번): `… check.ps1 -Turn arttools -Full -Budget 300`을 OK까지 → 테스트 ALL PASS(수는 106b2 `-Full`과 같음 — fast 457 + stats 9, 새 ID 0) · 골든(`storygold` · `storygold100` · `storygold500`) SAME · 카운터 · 상대 · 패턴 · UI SAME · `CHECK: OK`. C3는 문서만이라 더 돌리지 않는다.
- 돌리지 않는 것: verifier · 봇 · 녹화 · `-Long`.

## 커밋

- **C0** 계획(메인).
- **C1** basis 입력 한 장 · (길 ㄴ이면) `clientprops.ps1` `Move` · tools README · 명세(눈 + 칠) · 모데스토 그림 · 감은 장 · 덮개 · `ambient_motion_tests.gd` 37행 · MANIFEST 107 · 111행 · 팔레트 두 줄 · 프롬프트(V1a OK 트리).
- **C1b** `111b2-modesto-2.txt`(둘째 호출일 때만, 그 호출 전에).
- **C2** 명세(어깨 더함) · 그림 · 감은 장 · 덮개 머리말 · (바뀌면) 37행 · 원본 · 원천 · basis README · MANIFEST 107 · 111행 · GENERATION.md(V3 OK 트리).
- **C3** 문서: `docs/DECISIONS.md` 끝 "계획 111b2" 절 8162~8172(+ 실행 줄 — d · 고른 칠 · 길 ㄱ/ㄴ/ㄷ · 쓴 장 · Map · 걸린 길), 보고서 `docs/reports/111b2-modesto-apron-shoulders-eyes.md`(4번에 판 111b2의 물음 넷), `docs/BACKLOG.md`(111b-2 · 3 · 4 닫음 "사용자 판 111b 답 8147 — 그대로"(취소선), 111b-5 닫음 "111b2 — 굽은 어깨 · 잉크 공은 사용자가 그대로"(8170 ③이면 남김), 111b-7은 덧말로 남김, 새 것은 111b2-n), `docs/HANDOFF_BOARDS.md`(판 111b 닫음 + 판 111b2 절 — 8172), `docs/PROGRESS.md` 끝, 이 폴더 `docs/HANDOFF.md`의 그림 곁 문단("111b2 끝 · 다음은 101b2" — 결정 8151의 차례). 그 뒤 계획 번호가 바뀌므로 멈추고 `/clear`를 청한다.

## 위험

- **눈 Poly가 그림자 경계를 가로지름**(오른쪽 얼굴의 그림자 칠): 옮긴 띠의 그림자 경계가 d만큼 올라가 계단이 생긴다 → E0 ⓔ가 먼저 보고, 이음 굳은 확인이 잡으면 Poly를 그림자 경계 안쪽으로 줄이거나 8165 길 ㄷ.
- **원천 띠가 코 · 입을 끌어올림**: 8165의 Poly 조건(원천 띠 ∩ 입 상자 · 코 획 = 0)을 재기가 0으로 낸 뒤에만 돌린다.
- **생성이 머리를 내리거나 팔을 옮겨 Map이 안 맞음**: 어깨 줄이 "head, hands … stay exactly where they are"를 못 박고, 맞춤 잔차 > 2px면 8170 ②.
- **새 혹이 Zone 밖으로 잘림**: Poly 위 끝을 지금 어깨 윗선 + 24px로 잡고, 잘림(Zone 경계 위 실루엣의 끊김)은 이음 굳은 확인이 본다. 위 틀(위 4줄 불투명 0)은 S1′의 106b 줄.
- **앞치마 후보가 모두 회색으로 읽힘**(S 22~25는 지금 32보다 크게 낮다): 8170 ⑤.

## 사용자 결정 필요

- 없음(막는 것). 판 111b2는 띄우고 기다리지 않는다(8172).
- **조건부 하나**: 작업 0에서 `d`가 12px를 넘으면(사용자의 "조금만"과 어긋남 — 지금 눈이 코 중간보다 크게 아래) 메인이 멈추고 묻는다: "자로는 n px를 올려야 코 중간입니다 — 그만큼 / 12px까지만". 답에 따라 달라지는 것: 명세의 `Map='1,0,-d'` 값 하나와 감은 눈 덮개의 y, `BLINK_BOXES` 한 줄.
