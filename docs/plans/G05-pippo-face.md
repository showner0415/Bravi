# 계획 G05: 피포의 얼굴만 손질(BACKLOG 080b-4) + 080b-2 · 083b-4 닫음

- 버전: v1.1 (2026-12-12)
- 고침(v1 → v1.1, 메인): T1 — 7362에 "쓰는 화소는 도구가 셈한 허용 상자 안뿐 · LockBits 바이트 합성 · `allow=` 줄", 7364 ⓐ의 `-Allow`는 그 줄, 자가 확인 셋째(점 하나). T2 — 지우기 규칙을 "행의 가장 가까운 살빛 화소를 그대로 복사" 하나로, `foreign_color`를 그 규칙에 맞게, 작업 0 ④에 문턱 8의 비율 재기. 비차단 제안(Stamp 알파 하한 0.35 · `Stamp.Src` 저장소 상대 경로)도 받음.
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리의 곁 세션(그림 곁 갈래 G, 결정 7300 · 7308, 메모 "뼈대 하나 + 곁 세션"). 단계를 넘지 않는다. 판정 · 규칙 · 의뢰 · 일정 · 게임 코드(`scripts/`) 0줄. 바뀌는 애셋은 `assets/art/clients/pippo.png` 한 장(판의 답이 "지금 그대로"면 0장).
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `tools-art`(머리 712b275 — G04 끝). 차례표 이름 `arttools`. 믿는 바탕 트리 `ec0d012`. 작업 폴더 `%TEMP%\bravi-G05\`(저장소 밖).
- 번호: 결정 **7360~7369**(G 몫 7300~7399). 새 테스트 ID 없음. 판 ID **S-F**.
- 이미지 생성: **상한 3장**(처음 2장 + 기술적 실패의 다시 1장 — 7363). 메인이 Codex CLI로, 돌리기 전에 장 수를 사용자에게 알린다.
- 검토: tech-reviewer 하나(그림 · 도구 · 테스트 확인만 — 판정 · 규칙 · 조건 · 일정 0).

## 근거

- **사용자 결정(2026-12-12 선택창, 받음)**: 080b-4 = "얼굴만 손질" — 몸 · 옷 · 모자는 그대로, 눈 · 눈썹 · 입만 고쳐 뜻한 "시치미"로 읽히게. 지금 장을 바탕으로 한 고침 생성 2장 안팎 → 판에서 사용자가 고름, "지금 그대로"도 선택지. 080b-2(넷이 아델레보다 큼) · 083b-4(페루초 가운 채도) = **그대로 둠 — 닫음**(그림 · 코드 0).
- 080b-4(BACKLOG 799행): 판 S5의 눈 판정이 "뜻한 시치미보다 가벼운 놀람". 시치미의 줄은 바이블 4절 표 137행 = 눈썹 "조금 든 얕은 호 둘" · 눈 "눈 자리의 위쪽 가장자리에 붙고 한쪽으로 비낀 점 둘(딴청 — 위를 보는 눈)" · 입 "오므린 작은 동그라미(선 색으로 채움)", 159행은 대기 · 하소연 · 떠보기와 눈으로 가른다. 결정 2308a(DECISIONS 3817행)가 눈을 "위 가장자리의 점"으로 고쳤다. 080b 생성 프롬프트(`docs/style/prompts/080b-pippo-b.txt` 14행)는 이미 이 줄을 말로 넣었는데 놀람으로 나왔다 — **같은 말로 다시 생성하면 같은 탓을 되풀이할 수 있다**(7361 · 7363이 말을 바꾼다).
- 겹치면 안 되는 이웃 줄(바이블 표): 떠보기 125행(한쪽으로 몰린 점 + 비대칭 눈썹 + 다문 호), 당황 117행(높이 든 눈썹 + 흰자 원 + 작은 타원 — 놀람 쪽), 가늠 132 · 질색 129 · 담담함 134 · 고단함 150행(눈꺼풀 선이 점을 덮음). 그래서 눈꺼풀 선은 쓰지 않고 눈썹은 대칭으로 둔다.
- **같은 사람의 새 그림은 체형 · 머리 · 옷 그대로**(결정 7344, `docs/rules/art-and-folders.md` — G02 판 S-P에서 생성 후보끼리 몸이 달랐다). 그래서 생성한 장을 통째로 쓰지 않는다.
- 지금 장: `assets/art/clients/pippo.png` 450×675, 원본 `docs/style/basis/client-pippo.png` 1024×1536(`basis/README.md` 59행, 프롬프트 `080b-pippo-b.txt`). 얼굴 자: `clientmeasure.ps1 -Hint 'top=215;chin=380'` → `Fh_j` 166 · `rise_j` 0.404(결정 7306 — 모자 선 때문에 힌트가 든다, BACKLOG G01-1).
- 손질 전례: G02 `partsclient.ps1`의 오버레이(결정 7334 — 옛 눈썹 · 입을 같은 행의 가장 가까운 살빛으로 지우고 새 선을 그림, 허용 상자 밖 바뀐 화소 0을 7336 ⓐ가 잼). 그 `Erase` · `Draw-Curve`는 파츠 합성에 묶여 있어 그대로 못 부른다 — 셈을 옮겨 새 도구로(7362).
- 테스트에서 읽은 사실(고치지 않음): `tests/impact.psd1` 38행 규칙 `clients` — `assets/art/clients/*` → UI `counter-`(테스트 · 걸음 없음), 역색인이 `res://assets/art/clients/`를 읽는 `tests/counter_art_tests.gd`를 고른다(37행 `carnival_1~3` → `pippo.png`, 55행 `NEW_THREE`에 `pippo.png` → T167 ③ 틀 확인, T176 d2 덩이는 폴더의 PNG 모두). **피포가 서는 UI 찍기 장은 없다**: `tests/ui_shots.gd`에서 `pippo|carnival`은 2051행 `KNOT_CARNIVAL` 상수 하나뿐이고 18 · 25 · 30일차를 짓는 장이 없다. 피포가 서는 장은 의뢰인 찍기 `tests/client_shots.gd` 26행 `counter-pippo` 하나이고 `client_shots.*` · `run_client_shots.ps1`은 Ignore(11행)라 check.ps1이 돌리지 않는다.

## 목표와 범위

1. 판 S-F에서 사용자가 **지금 그대로 / 손질 후보 / 생성에서 얼굴만 얹은 후보** 가운데 하나를 고른다.
2. 고른 것이 후보면 `assets/art/clients/pippo.png`가 지금 장과 **허용 상자(눈 · 눈썹 · 입 둘레, 얼굴 살 안) 밖에서 화소 하나도 다르지 않고**, 눈 판정에서 "시치미(딴청)"로 읽히며 "놀람"으로 읽히지 않는다. 그 장을 다시 만드는 길(도구 + 손질 데이터 + 필요하면 생성 원본)이 저장소에 있다.
3. "지금 그대로"면 그림 0장으로 닫는다(080b-4 닫음 줄만 다르다).
4. 080b-2 · 083b-4는 BACKLOG 닫음 줄과 결정 한 줄씩.

범위 밖: 다른 의뢰인 그림, 바이블 시치미 줄의 큰 고침(입의 자리 한 마디만 — 7366), 얼굴 자(G01-1), 의뢰인 찍기 줄 · 뼈대 파일.

## 설계 결정

- **7360 길 — 얼굴 구역만 바꾼다**: 모든 후보 = 지금 `pippo.png` + **허용 상자 안 화소만 바꿈**. 허용 상자는 옛 · 새 눈 · 눈썹 · 입의 상자 합에 4화소 여유이고, 얼굴 살 상자(`Fh_j` 상자, 힌트 그대로) 안에 들며 **코 덩이 · 얼굴 윤곽선 · 모자 · 머리털 · 귀 · 붓과 겹치지 않는다**(작업 0이 그 상자들을 적는다). 생성 장은 통째로 쓰지 않고 그 장에서 **선 색 획만** 떼어 얹는다(살빛은 늘 지금 장의 것 — 생성의 살빛 차가 이음매를 못 낸다). 작업은 450×675 게임 장 위에서 하고 새 획은 4배로 그려 줄여 얹는다(안티에일리어스가 기존 선과 맞게). 버린 길: 1024 원본을 고쳐 `fitclient`로 다시 줄이기 — 지금 장이 원본에서 바이트 그대로 다시 나오는지 모르고(지우기 · 손질 차례), 다시 나와도 얼굴 밖 차 0을 구성으로 보장하지 못한다. 되돌리기 쉽다(파일 한 장).
- **7361 후보**(판 S-F에 서는 것, 서로 다른 지렛대):
  - **지금** — 지금 장 그대로(대조이자 "지금 그대로" 선택지).
  - **T1 손질(0장)** — 눈 점 둘을 눈 자리의 위 가장자리에 붙이고 같은 쪽으로 비낌(점 지름은 그대로), 입 동그라미를 점 지름 이하로 줄임(자리 그대로), 눈썹 그대로. 바이블 줄을 더 또렷하게 따른 것.
  - **T2 손질(0장)** — T1 + 눈썹 둘을 눈 쪽으로 내림(지금 눈썹-눈 틈의 30~40%, 호의 꼴 · 굵기 · 대칭 그대로) + 입을 시선 쪽으로 점 지름 0.5~1개만큼 비낌. 놀람의 몫(높은 눈썹 + 가운데 동그라미 입)을 둘 다 덜어낸 것.
  - **G1 · G2 생성 얹기** — 7363의 두 장에서 선 색 획만 얹은 것(7362 `-Stamp`).
  - 비끼는 쪽: 지금 점이 비낀 쪽을 따른다(작업 0이 잼). 지금 점이 가운데면 보는 쪽 오른쪽. 눈꺼풀 선 · 비대칭 눈썹은 쓰지 않는다(근거의 이웃 줄).
- **7362 도구 `docs/style/tools/facetouch.ps1`**(새, 구현자 Sonnet, ASCII, `paths.ps1`을 씀, 형 이름 `BraviFaceTouch` — README 45행의 형 이름 겹침을 피함). 출력은 작업 폴더에만(`-Out`이 저장소 안이면 멈춤).
  - `-Src <450×675 png> -Overlay <psd1> -Out <dir>` → `final.png` · `report.txt`. 오버레이 칸: `EraseRects` · `EraseCircles`(안의 화소마다 **같은 행에서 영역 밖 가장 가까운 살빛 부류 화소의 색을 섞지 않고 그대로 복사**한다 — 왼 · 오른 거리가 같으면 왼쪽. `partsclient.ps1` `Erase`의 세로 보간은 쓰지 않는다: 칠↔그림자 사이 색이 생겨 `foreign_color`에 걸린다. 칠 · 그림자 한 단계를 지킴), `Dots`(cx, cy, r — 선 색으로 채운 원), `Arcs`(이차 베지어 a, c, b, 굵기), `LineColor`(작업 0이 잰 값), `Stamp`(아래). 새 획은 4배 투명 판에 그려 미리 곱한 알파로 줄여 얹는다. 좌표는 450×675 화소. **`final`은 Src 바이트의 복사(32bppArgb LockBits — 그림 전체를 PArgb로 바꿨다 되돌리지 않는다, `partsclient.ps1` 30 · 31행의 `ToP`/`ToArgb` 꼴 금지)이고, 쓰는 화소는 도구가 오버레이에서 셈한 허용 상자(Erase 상자 ∪ 획 상자에 4화소 여유, Stamp면 `Rects`) 안뿐이며 그 안의 합성도 LockBits 바이트로 한다.** 도구는 그 상자를 `report.txt`에 `allow=x0,y0,x1,y1;…` 한 줄로 낸다(7360의 상자 셈은 도구가 한다 — 손으로 셈하지 않는다).
  - `Stamp = @{ Src = <생성 1024×1536 png>; Rects = 'x0,y0,x1,y1;…' }`: 생성 장을 지금 장에 맞춘다 — 얼굴 살빛 부류 덩이의 상자를 양쪽에서 재어 배율(가로 · 세로 비의 평균) · 옮김을 정하고 HighQualityBicubic으로 450 공간에 놓는다. `Rects` 안(=EraseRects로도 씀)에서 각 화소의 알파 = 생성 쪽 살빛 → 선 색 축 위의 투영(0.35 아래는 0, 그 위를 0~1로 다시 펼침 — 볼 그림자가 옅은 얼룩으로 얹히지 않게), 지금 장의 지운 살 위에 선 색을 그 알파로 얹는다. 배율이 1 ± 0.15 밖이거나 살 상자의 가로세로 비 차가 8% 넘으면 `report`에 `ALIGN=WARN`.
  - `-Verify -Base <png> -Img <png> -Allow 'x0,y0,x1,y1;…'` → `outside_changed=<n>` · `inside_changed=<n>` · `foreign_color=<n>`(바뀐 화소 가운데 두 선분 — 선 색↔칠, 선 색↔그림자 — 어느 쪽에서도 채널 거리 8 넘게 떨어진 것. 지우기가 살빛을 섞지 않고 복사하니 맞는 결과물은 늘 이 두 선분 위다. 세 색은 `-Line` · `-Fill` · `-Shade`로 받는다 — 작업 0이 잰 값) · `allow_hits=<부류:n>`(허용 상자 안 **지금 장** 화소 가운데 살빛 · 선 색 아닌 것과, 작업 0의 코 상자 · 윤곽선과 겹친 화소 수).
  - 자가 확인: 빈 오버레이(`@{}`)로 돌리면 `final.png`의 화소가 입력과 모두 같고 `-Verify`가 `inside_changed=0 outside_changed=0`. 같은 입력 두 번 → 같은 해시. 점 하나짜리 오버레이(`Dots` 하나) → `report`의 `allow=`로 `-Verify`를 돌려 `outside_changed=0` · `inside_changed>0`(그리기 길이 상자 밖 바이트를 안 건드리는지).
  - 되돌리기 쉽다(새 파일 하나). "지금 그대로"로 닫혀도 남긴다 — 다음 의뢰인 표정 손질에 쓴다(되돌리기는 파일 삭제 + README 한 줄).
- **7363 생성 — 2장, 상한 3**: 넣는 그림 하나(`docs/style/basis/client-pippo.png`), 호출 `run-codex.ps1 -Plan G05 -G pippo -Name face1|face2 -Images <절대 경로>`(모델 `gpt-6.2-sol` · 추론 `high`는 스크립트가 호출마다 박는다 — 1행 · 30행). 프롬프트 `docs/style/prompts/G05-pippo-face1.txt` · `G05-pippo-face2.txt`는 `080b-pippo-b.txt`의 꼴(1행 `Task:` 그대로, `Style` · `Colors` · `Background` · `Do not add` 그대로)에 **바꾸는 줄**만:
  - `Image:` 다음 첫 항목 — "Edit the attached image. Keep the whole picture exactly as it is: the same framing, size and position, the same body, jacket, apron, hands, hat, hair, ears, nose, face shape, brush, colors, line weight and background. Redraw only the eyebrows, the eyes and the mouth."
  - face1의 표정 — "His eyebrows are two thin shallow arcs at their normal height, not raised high. His eyes are two small solid dark dots pressed against the top edge of the eye places and pushed toward the <쪽> side, so he is looking up and away to the <쪽>, pretending not to notice. His mouth is a tiny pursed round dot, smaller than an eye, filled with the line color. He looks innocent on purpose, not surprised, not shocked and not afraid."
  - face2 — face1에서 눈썹을 "slightly lowered toward the eyes, calm", 입을 "a tiny pursed round dot pushed a little toward the <쪽> side, as if he were about to whistle innocently".
  - 둘 다 `Do not add`에 "wide-open eyes, white eye rings, eyelid lines, raised eyebrows, an open mouth" 더함.
  - 다시 1장은 **기술적 실패에만**(이미지 없음 · 막는 장치 걸림 · 얼굴이 가려지거나 잘림 · `ALIGN=WARN`). "여전히 놀람"은 다시의 까닭이 아니다 — 손질 후보가 판에 있다. 쓰지 않은 몫은 버린다(다른 계획에 넘기지 않음).
- **7364 굳은 확인**(후보마다, sonnet 그림 준비가 작업 폴더에서 — 판정 줄만 메인에):
  - ⓐ `facetouch.ps1 -Verify -Base assets/art/clients/pippo.png -Img <후보> -Allow <그 후보 `report.txt`의 `allow=` 줄 그대로> -Line … -Fill … -Shade …` → `outside_changed=0` · `foreign_color=0` · `allow_hits` 0(살빛 · 선 색 밖 0, 코 · 윤곽 0). 하나라도 어기면 그 후보를 판에 올리지 않는다(T는 오버레이를 고쳐 다시 — 0장).
  - ⓑ `clientmeasure.ps1 -Img <후보> -Hint 'top=215;chin=380'` → `Fh_j` · `Ft_j` · `Fb_j`가 지금 장과 ±1, `rise_j` ±0.005(얼굴 꼴이 그대로).
  - ⓒ `brow_lift` 두 값이 −0.02 ~ +0.03 Fh(V자 아님 — 시치미는 대칭의 얕은 호, G02 ⓔ와 같은 창). T1은 지금 장의 값과 같아야 한다(눈썹 안 건드림).
  - ⓓ d2 20화소 이상 덩이 0(clientmeasure의 d2 — T176과 같은 정의).
  - ⓔ(INFO — 판에 적음) 눈 점 둘의 중심이 지금 점보다 위로 · 같은 쪽으로 옮긴 양(점 지름 단위), 입 지름 ÷ 점 지름, 눈썹-눈 틈 ÷ 점 지름. G의 `ALIGN` 배율.
- **7365 눈 판정**(새 sonnet 하나, 판 앞에 한 번): 후보 모두와 지금 장을 **이름을 가린 채**(무작위 글자 붙임) 300×450(게임 표시 크기)과 얼굴 3배 잘라 본 것을 받는다. 물음:
  1. 각 장의 표정을 한 낱말로: "시치미(모르는 척 딴청)" · "가벼운 놀람" · "그 밖(적어라)". 시치미로 읽히는 차례로 늘어놓아라.
  2. 각 장이 기준 장(지금 장을 이때만 밝혀 줌)과 **다른 곳을 모두 적어라** — 머리 모양 · 모자 · 머리털 · 얼굴 꼴 · 코 · 귀 · 볼 · 붓 · 몸 · 옷 · 손 · 색 · 그 밖. 통과 = 눈썹 · 눈 · 입뿐.
  3. 붙인 티가 나는가 — 획 굵기 · 번짐 · 색이 코 · 윤곽선과 다름, 살에 얼룩 · 이음매.
  4. 적의 · 슬픔 · 웃음 · 곁눈 떠보기(비대칭 눈썹) · 졸린 눈으로 읽히지 않는가.
  - 1에서 "가벼운 놀람" 또는 2 · 3에서 걸린 후보도 판에 올리되 그 줄을 붙인다(사용자가 본다). 지금 장이 1에서 시치미로 읽히면 판에 그 사실을 맨 위에 적는다.
- **7366 판 S-F**(막는 판): `%TEMP%\bravi-G05\board-SF.html` 한 장을 `start`로 띄운다(메인은 장을 Read하지 않는다). 열 = 지금 · T1 · T2 · G1 · G2(7364 ⓐ를 넘은 것만), 각 열에 300×450 장 · 얼굴 3배 잘라 본 것(가장 가까운 이웃) · 7364 요약(PASS / 걸린 줄 · ⓔ 값) · 7365의 판정 줄 · 메인 추천과 까닭 한 줄. 맨 아래에 080b의 시치미 줄과 지금 장의 S5 판정 원문. 물음은 선택창 하나: **지금 그대로 / T1 / T2 / G1 / G2 / 다시(한 줄 까닭)**. "다시"는 한 번 — T를 고친 오버레이(0장)나 남은 생성 몫 안에서, 같은 꼴의 작은 판 S-F2로 다시 묻는다. 입을 비낀 후보(T2 · G2 · 그 고침)를 고르면 바이블 137행 입 칸 끝에 "(보는 쪽 <쪽>으로 조금 비낌)", 159행의 시치미 괄호에 "비낀 입"을 더한다(작업 7). 다른 후보면 바이블 0줄.
- **7367 080b-2 그대로 닫음**: 넷이 아델레보다 조금 커 보이는 것은 약함 — 막지 않음(사용자 2026-12-12 선택창). 그림 · 코드 0.
- **7368 083b-4 그대로 닫음**: 페루초 가운 채도는 윤곽이 받쳐 괜찮다(사용자 2026-12-12 선택창). 그림 · 코드 0.
- **7369 기록**: 후보를 넣으면 MANIFEST 피포 줄(60행)의 상태를 `edited`로, 출처 = 지금 원본 `basis/client-pippo.png` + `fitclient.ps1`(080b) + `facetouch.ps1` + 손질 데이터 `docs/style/samples/G05-client-pippo-face.psd1` + (G면) 생성 원본 `docs/style/basis/client-pippo-face.png` + sha256 + "얼굴 밖 바뀐 화소 0". G면 `basis/README.md`에 한 줄(프롬프트 · 호출 · "얼굴 획만 얹음"). `docs/style/GENERATION.md`에 "### 계획 G05" — 생성한 장 모두(쓰거나 버림 · 호출 · 입력 해시 · 버린 까닭). `.import`는 그대로(같은 크기 · 같은 uid).

## 작업

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 0 | 사전 읽기(sonnet, 고치지 않음) | ① 가지 `tools-art`, `git status` 깨끗, 머리 712b275(또는 C0 커밋). ② 이 트리와 `C:\godot\bravi-096e2`에서 `facetouch` · `G05-` · 7360~7369 Grep 0. ③ `pippo.png` 크기 · sha256, `clientmeasure.ps1 -Img … -Hint 'top=215;chin=380'` CSV 전체를 `base.csv`로. ④ 450 장에서: 눈 점 둘의 중심 · 지름 · 비낀 쪽, 눈썹 둘의 양 끝 · 꼭대기 · 굵기, 눈썹-눈 틈, 입 상자 · 지름, **코 덩이 상자**, 얼굴 윤곽선이 얼굴 살 상자와 닿는 곳, 살빛 칠 · 그림자 두 색, 선 색과 안쪽 선 굵기(코 · 눈썹에서), **얼굴 살 상자 안 지금 장의 화소 가운데 두 선분(선 색↔칠 · 선 색↔그림자)에서 채널 거리 8 안에 드는 비율**(98% 아래면 문턱 8이 이 그림에 안 맞는다 — 값을 적고 메인에 알림, 메인이 문턱을 그 값으로 고쳐 7362에 적는다). ⑤ 얼굴 살 상자(`Fh_j` 상자와 살 덩이) | `%TEMP%\bravi-G05\task0.md` · `base.csv` | 다섯 답이 기록에 있다. ③의 `Fh_j`가 166이 아니면 근거 줄을 고치고 메인에 알림 |
| 1 | `docs/style/tools/facetouch.ps1`(새) · `docs/style/tools/README.md`(표에 한 줄 — `cutpocket.ps1` 줄 뒤) | 7362대로(구현자 Sonnet — Edit · Write만, 저장소의 다른 파일 0). README 줄: 하는 일 "의뢰인 그림의 얼굴 획(눈 · 눈썹 · 입)만 지우고 다시 그리거나 생성 장의 획을 얹는다. `-Verify`는 허용 상자 밖 바뀐 화소 · 낯선 색 · 허용 상자가 밟은 화소를 센다(계획 G05 결정 7362)", 판정 칸 "의뢰인 표정 손질", 인자 칸 "`-Src -Overlay -Out`, `-Verify -Base -Img -Allow -Line -Fill -Shade`" | 도구 · README | 구현자 보고: 자가 확인 셋(빈 오버레이 같음 · 두 번 같은 해시 · 점 하나 `outside_changed=0`), ASCII(Grep `[^\x00-\x7F]` 0), `git status`에 두 파일만. 메인이 diff를 본다 |
| 2 | 손질 T1 · T2(sonnet 그림 준비) | 작업 0의 값으로 오버레이 둘(`%TEMP%\bravi-G05\T1.psd1` · `T2.psd1`, 7361)을 쓰고 도구를 돌려 `T1\final.png` · `T2\final.png`. 7364 ⓐ~ⓔ | 작업 폴더 | 판정 줄(ⓐ~ⓓ PASS / 걸린 줄, ⓔ 값). 걸리면 오버레이만 고쳐 다시(0장, 두 번까지 — 그 뒤엔 걸린 줄을 판에 적고 올리지 않음) |
| 3 | 생성 G1 · G2 | 메인이 프롬프트 둘을 쓰고(7363 — `<쪽>`은 작업 0의 비낀 쪽) C1b 커밋 → 사용자에게 "생성 2장(상한 3)"을 알림 → `run-codex.ps1` 두 번. 결과 원본을 `%TEMP%\bravi-G05\gen\`에 모음 | 프롬프트 둘 · 생성 원본 | 두 호출의 `done`과 막는 장치 통과(스크립트 출력), 장 수 2(또는 다시 1 — 7363의 까닭) |
| 4 | 얹기 G1 · G2(sonnet 그림 준비) | 생성 장마다 `Stamp` 오버레이(`Rects` = 눈썹 · 눈 띠 하나 + 입 상자 하나, 코 상자를 피함)를 써서 도구를 돌림. 7364 ⓐ~ⓔ와 `ALIGN` | 작업 폴더 | 판정 줄. `ALIGN=WARN`이면 그 장은 판에 "얼굴이 달라진 생성"으로 적고 올리지 않는다(7363 다시의 까닭) |
| 5 | 눈 판정(새 sonnet) | 7365 | `%TEMP%\bravi-G05\eye.md` | 네 물음의 답이 장마다 있다 |
| 6 | 판 S-F(sonnet이 HTML을 짓고 메인이 `start` · 선택창) | 7366 | `board-SF.html` · 사용자 답 | 답 원문을 `%TEMP%\bravi-G05\answer.md`에 적는다 |
| 7 | 넣기(고른 것이 후보일 때만) | 고른 `final.png`를 `assets/art/clients/pippo.png`로 복사. 오버레이를 `docs/style/samples/G05-client-pippo-face.psd1`로(G면 `Stamp.Src`를 `docs/style/basis/client-pippo-face.png`로 고치고 그 원본을 복사). 저장소에서 도구를 다시 돌려 같은 해시가 나오는지. 7369의 기록. 입을 비낀 후보면 바이블 137 · 159행(7366) | 그림 · 손질 데이터 · (원본) · MANIFEST · GENERATION · (basis/README · 바이블) | 다시 돌린 해시 = 넣은 장 해시, `-Verify`가 저장소 경로로 7364 ⓐ와 같은 값. 바이블을 고쳤으면 `check027.ps1`의 못 찾은 수 0 |
| 8 | 확인 V1 · V2 → C2 | "확인" 절 | — | 기대 요약 |
| 9 | 문서 → C3 → 멈춤 | "문서" 절. 번호가 바뀌니 HANDOFF 커밋 뒤 멈추고 `/clear`를 청한다 | 문서 | 10장 꼴의 보고, `git status` 깨끗 |

"지금 그대로"면 작업 7 · 8을 건너뛰고 9로(그림 0장 — 생성 원본은 GENERATION.md에 "버림"으로만 적고 저장소에 넣지 않는다).

## 확인

명령은 모두 메인이 `C:\godot\bravi-arttools`에서 전경으로, `PARTIAL`이면 같은 명령을 다시.

- C1 · C1b 앞: 바뀐 경로가 `docs/*`뿐 — check.ps1을 돌리지 않는다(Ignore).
- **V1**(작업 7 뒤): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 450` → 기대: `import: OK`, 고른 테스트(`counter_art_tests` 등 역색인이 고른 것) ALL PASS, 로그에 `INFO T176 pippo.png: … 20화소 이상 덩이 0`, UI `counter-*` **모두 SAME**(피포가 서는 UI 장이 없다 — 근거의 마지막 항목), `CHECK: OK`. `git status`에 `pippo.png.import`가 바뀌지 않았다.
  - UI 장 하나라도 DIFF면: 그 장의 다른 상자를 sonnet이 보아 피포 얼굴이면 "피포가 서는 UI 장이 있었다"로 기대를 고쳐 보고서에 적고, 아니면 G04의 흔들림 처리처럼 `-NoCache -Ui <그 장>`으로 한 번 다시 찍어 흔들림인지 본다. 테스트 FAIL은 그림 한 장이 낼 결과가 아니다 — 멈추고 `fail:` 줄을 보고에.
- **V2**(C2 직전): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 450 -Full`을 `OK`까지 → 빠른 층 + 통계 층 ALL PASS, 걸음 · 골든 SAME, UI SAME, `CHECK: OK`. 이 트리로 C2.
- "지금 그대로"면 V1 · V2 없음(바뀐 경로가 `docs/*`뿐).
- 돌리지 않는 것: verifier · playtester · 의뢰인 찍기 `run_client_shots.ps1`(그림의 크기 · 자리가 그대로라 상자 판정이 바뀌지 않는다 — 카운터 크기의 모습은 판 S-F의 300×450 열이 대신한다).

## 커밋

- **C0** 이 계획(메인).
- **C1** `docs/style/tools/facetouch.ps1` · `README.md`(작업 1). 생성 0 · Godot 0.
- **C1b** `docs/style/prompts/G05-pippo-face1.txt` · `face2.txt` — 첫 호출 전에(다시 1장이 프롬프트를 바꾸면 그 호출 전에 덧커밋).
- **C2**(후보를 넣을 때만) `assets/art/clients/pippo.png` · `docs/style/samples/G05-client-pippo-face.psd1` · (G면 `docs/style/basis/client-pippo-face.png` · `basis/README.md`) · `assets/MANIFEST.md` · `docs/style/GENERATION.md` · (입을 비낀 후보면 `docs/STYLE_BIBLE.md`). V2 OK 트리.
- **C3** 문서(아래). "지금 그대로"면 GENERATION.md도 여기에.

## 문서(C3)

- `docs/DECISIONS.md`: 7360~7369 한 줄씩 + 실행 줄(쓴 장 수 / 상한 3, 후보마다 7364 ⓐ~ⓔ 값, 눈 판정 요약, 판 S-F의 답 원문, 넣은 장 sha256 또는 "그대로").
- `docs/BACKLOG.md`: 799행 080b-4 끝에 "**닫음(G05, 2026-12-12 — 판 S-F에서 <답>, 얼굴 밖 바뀐 화소 0, 결정 7360 · 7366)**"(그대로면 "**닫음(G05 — 판 S-F에서 사용자가 지금 그대로를 고름, 7366)**"). 791행 080b-2 끝에 "**닫음(G05, 2026-12-12 — 그대로 둠, 사용자 선택창, 7367)**", 815행 083b-4 끝에 "**닫음(G05, 2026-12-12 — 그대로 둠, 사용자 선택창, 7368)**".
- 보고서 `docs/reports/G05-pippo-face.md`(CLAUDE.md 10장 꼴). 4번에 사용자 결정 없음이면 "없음". 5번: `facetouch.ps1`을 다른 표정 걸림(있으면)에 쓸 수 있다는 한 줄.
- `docs/PROGRESS.md` 끝 한 문단, `docs/HANDOFF.md`의 G 문단: "G05 끝, 다음 G 계획은 정해진 것 없음(결정 7370부터)".

## 합칠 때 겹칠 수 있는 줄

- `assets/MANIFEST.md` 60행(피포 줄) — 다른 가지가 이 줄을 고쳤으면 겹친다. 작업 0 ②에 `C:\godot\bravi-096e2`의 그 줄이 이 트리와 같은지 한 번 본다(다르면 보고서 4번에 알림).
- `assets/art/clients/pippo.png`(이진) — 다른 가지가 바꾸면 겹친다(지금 바꾸는 갈래 없음).
- `docs/DECISIONS.md` 끝 · `BACKLOG.md` 791 · 799 · 815 · `PROGRESS.md` 끝 · `HANDOFF.md` G 문단 · `docs/style/GENERATION.md` 끝 · `basis/README.md` 끝 · README 표 — 끝에 더하는 줄(G 갈래의 늘 겹치는 자리).

## 위험

- **R1 손질이 붙인 티가 난다**(획 굵기 · 번짐이 코 · 윤곽과 다름): 선 색 · 굵기를 작업 0이 코 · 눈썹에서 재고, 4배로 그려 줄인다. 눈 판정 물음 3. 걸리면 오버레이만 고침(0장).
- **R2 생성이 얼굴을 옮기거나 바꾼다**: 획만 떼어 얹고 살빛은 지금 장 것이라 몸 · 얼굴 꼴은 바뀌지 않는다(7360). 맞춤이 크게 어긋나면 `ALIGN=WARN`으로 그 장을 버린다.
- **R3 모든 후보가 여전히 놀람으로 읽힌다**: 판에 그대로 올리고 메인 추천은 눈 판정 1의 차례가 가장 앞선 후보 또는 "지금 그대로". 상한 밖 생성은 없다 — "다시"는 한 번, 0장 오버레이 고침이나 남은 몫 안.
- **R4 생성의 획이 코 · 윤곽선과 섞여 떼어진다**: `Rects`가 코 상자를 피하고, 7364 ⓐ `allow_hits`가 막는다.
- **R5 `clientmeasure.ps1`의 눈썹 셈이 옮긴 눈 점에 속는다**(점을 눈썹으로 읽음): ⓒ 값이 엉뚱하면 sonnet이 눈썹 상자만 따로 재어 적고 INFO로 넘긴다(눈 판정이 앞선다).
