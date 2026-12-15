# 계획 101b2: 공증인 견습 아델레의 소품(서류 꾸러미 · 끈 · 잉크병)을 생성으로 다시

- 계획 번호 101b2(101b의 덧계획) · **v2** · 2026-12-15
- v2 고침(tech 1회차 REVISE T1~T5, 모두 받음 — 8178 · 작업 0 · E0 · 8180만):
  - T1 → 8178 ⑤(띠를 병 덩이 + 붙은 외곽선 밖 1~4px로) · 작업 0 ⑨(0장 합성 시험 — 종이 앞 병에서 ⑤ ≥ 0.20, 지금 그림에서 떨어짐).
  - T2 → 8178 ④(병 칠 덩이를 4px 안끼리 묶고 붙은 외곽선 포함) · 작업 0 ⑨(끈이 목을 지나는 사본에서 높이 = 도형 ± 2) · 8180 ②(재기 탓이 아닐 때만).
  - T3 → 8178 ⑥(4-이웃이 모두 종이 부류인 어두운 덩이만) · 작업 0 ⑤(지금 그림 ⑥ = 0).
  - T4 → 8178 ⑧(쌍 수 ≤ 바탕값, 칠 중앙값 줄 그대로) · 작업 0 ⑩(가짜 경계의 바탕값).
  - T5 → 8178 ①에 `-Img <final.png>`.
  - 통틀어 → 8178 머리에 "생성 전에만 자를 고침" 한 줄. 비차단 제안 → 8178 ⑦에 알파 구멍 0.
- 단계: 6단계 끝 뒤의 곁 갈래(그림) — 2막 의뢰인 그림 고침. 단계 넘김 없음.
- 작업 폴더 `C:\godot\bravi-arttools`, 가지 `art-101b2`(`art-111b2` a2f0a93에서 냄). 모든 경로는 이 절대 경로로 쓴다(`C:\godot\bravi`의 같은 이름 파일은 옛 판이라 보지 않는다). 작업용 폴더 `%TEMP%\bravi-101b2\`.
- 결정 번호 **8173~8184**(곁 구간, 실행 줄은 `8184a` 꼴로 덧붙임), 새 테스트 ID 없음.

## 근거

- 결정 8146(사용자 2026-12-15, 판 101b의 답): ① 새 그림을 쓰는 범위 이대로(`circuit_adele` · `notary_adele_*` 셋) ② **소품(서류 꾸러미 · 끈 · 잉크병)은 생성으로 다시 — 몫 3장** ③ 토시 이대로(`#6E7588` / `#5C6273`) ④ 화풍 이대로.
- BACKLOG 101b-1(판 S5): 잉크병이 게임 화면에서 **아주 작은 어두운 점**이라 잉크병으로 안 읽힌다. 지금 병은 명세 42~47행의 도형 — 몸 약 26×14(293~319 × 487~501) · 목 · 마개까지 높이 약 27px(450 공간, 화면 약 18px), 몸 `#3B4458` / `#2A3042`가 **팔꿈치 바깥의 어두운 망토**(`--ad-cloak` `#3B585A`, Y 0.32) 앞에 달려 있다. 101b 8075는 "꾸러미 아래쪽 **앞**"을 뜻했으나 실제는 종이 밖으로 나갔다 — 작은 크기와 어두운 바탕 위의 어두운 병, 둘이 원인이라고 본다(작업 0이 잰다).
- 지금 그림의 사슬(MANIFEST 69 · 75 · 76행): `assets/art/clients/adele.png`(1막, sha256 `02f225dd…0326`) + `clientprops.ps1 -Spec docs/style/samples/101b-client-adele-notary.psd1` = `adele_notary.png`(`01b50e28…d4f6`), 감은 눈 `blink/adele_notary.png`(`9092ce46…bf17`) = 새 그림 + `facetouch.ps1 -Overlay docs/style/tools/blink-adele.psd1`(1막과 같은 덮개 — 눈 상자 (160, 261, 99, 18)).
- 101b 명세의 몫: Zone `183,525,252,564;184,571,326,607`(토시) · `185,430,334,512;185,513,277,518`(소품), Protect 여덟 상자(1행 — 얼굴 · 머리 · 땋은 머리 · 두 손 등), 토시 `Recolor` 둘 · `Behind` 하나(186~336 × 500~527 — 팔 부류 위에 도형을 안 그림) · 토시 도형 열넷(14~29행) · **소품 도형 열일곱(30~47행)**. 소품 덩이 상자 `189,443,320,515`, 아래 끝 ≤ 600행(화면 520 — 카운터 윗선 그림 630행보다 30행 위).
- 소품의 뜻(101b 8075, `docs/style/act2-faces.md` 347행, 바이블 · 명세 `STYLE_SPEC.md` 2321 · 2323행): 보는 쪽 **오른쪽** 팔꿈치 곁, **팔짱 뒤에** 가로로 끼운 접은 종이 묶음(종이 서넛의 엇갈린 가장자리), 끈 하나가 묶고 그 남은 끝에 **작고 납작한 잉크병**(둥근 몸 · 짧은 목 · 마개). 글자 · 봉랍 · 표지 · 깃펜 없음(프루덴차의 장부 · 안셀모의 두루마리 · 니노의 깃펜과 가름). 칠: 종이 `--cl-ribbon` `#E2D3B4` / `#C9B995`, 끈 `--sc-strap` `#6B4A32`, 병 `#3B4458` / `#2A3042`, 마개 `#B08B5E`, 선 `#3F291B`.
- 지키는 테스트(Grep): T167 `tests/counter_art_tests.gd`(50 · 54행 경로, 69행 `NEW_THREE`의 틀 ③ — 위 4줄 · 좌우 4열 불투명 0), T866 `tests/ambient_motion_tests.gd` 23행 `"adele_notary.png": Rect2i(160, 261, 99, 18)`(감은 장 · 뜬 장이 상자 밖 바이트 같음), `tests/chapter_tests.gd` 1300행(경로만). 그림의 sha를 지키는 테스트는 없다. 셋 다 0줄로 지나야 한다.
- 본뜬 계획: 106b2(기준 그림 + `Change:` 줄 → 영역만 `Paste`, 8153~8161), 111b2(판 · 상한 · 눈 판정, 8162~8172). 배운 것: `Paste`는 s=1에서도 쌍삼차로 번진다(8172b) — 붙인 영역 밖 화소 0을 자로 본다, 제자리 옮김은 `Move`. 111b2는 자를 못 넘은 생성 장을 사용자가 골랐다(8172f · g) — 이 계획은 그 고름을 처음부터 사용자 몫으로 못 박는다(8181).

## 목표와 범위

1. 카운터 화면(1280×720) 크기에서 **잉크병이 병으로**(몸 · 목 · 마개), **꾸러미가 끈으로 묶은 접은 종이로** 읽힌다 — 무엇인지 듣기 전의 눈 판정(8179의 블라인드 물음)에서.
2. 소품 셋은 생성 장에서 그 영역만 붙인다. **얼굴 · 머리 · 땋은 머리 · 망토 · 토시 · 팔 · 손 · 몸은 지금 `adele_notary.png`와 화소가 같다** — 바뀐 화소는 (옛 소품 화소 ∪ 새 붙임 영역) 안에만 있다.
3. 감은 눈 장은 같은 덮개로 다시 짓고, 눈 상자 안 바이트가 옛 감은 장과 같다(`BLINK_BOXES` 0줄).
4. 생성은 **상한 3장**. 자를 못 넘은 장은 메인이 받지 않는다(8181).

범위 밖: 토시(사용자 이대로 — 101b-2~5는 BACKLOG에 그대로), 1막 그림 `adele.png` · `blink/adele.png`(0바이트), 의뢰 `.tres` · `scripts/` · 판정 · 일정 · 글 · 테스트 0줄.

## 설계 결정

모두 **메인이 대신 고름 · 임시**(묶음 규칙) — 8181만 사용자 지시. 실행 중 정한 값(Map · 칠 맞춤 · 쓴 장 · 고른 장)은 덧줄로 DECISIONS에.

8173. **몫과 차례**: 생성 **상한 3장**(8146). 첫 호출 1장, 둘째 · 셋째는 8180의 가지일 때만, 각 호출 **전에** 그 프롬프트를 커밋(C1b · C1c). 막힌 호출은 세지 않는다(106b 8059 — 같은 프롬프트로 한 번 더, 또 막히면 8181의 0장 대안). 되돌리기: 쉽다 — 그림 둘 · MANIFEST 두 줄 · 명세 한 파일을 101b의 것으로.

8174. **길 — 1막 그림 위에 토시는 101b 그대로, 소품만 붙임**: 최종 그림 = `clientprops.ps1 -Src assets/art/clients/adele.png -Spec docs/style/samples/101b2-client-adele-notary.psd1`. 이 명세는 101b 명세를 복사해 **소품 도형 열일곱(30~47행)만 빼고** `Paste`(소품 — 8177)를 더한 것이다. 토시 `Recolor` 둘 · `Behind` · 토시 도형 열넷 · `LineColor` · Protect는 글자까지 그대로, Zone은 101b의 넷에 새 소품 상자를 더한다(Protect와 겹치면 도구가 멈춘다 — 겹치면 새 상자를 그 Protect 밖으로 자른다. Protect는 고치지 않는다).
- 까닭: 옛 소품이 있던 자리는 1막 그림의 망토 바이트로 저절로 돌아가고(옛 소품을 덮어 지울 망토 칠을 생성 장에서 가져오지 않아도 된다), 붙이는 곳은 새 소품의 윤곽 + 테두리 띠뿐이라 이음이 가장 짧다. 토시 바이트는 같은 명세 줄로 다시 지어진다 — 작업 0 ④가 생성 전에 확인한다.
- 버린 길: ㄴ 지금 그림의 바이트 사본을 basis에 두고 그 위에 붙이기(111b2 8163의 꼴) — 옛 소품 화소를 지우려면 붙임 영역이 옛 소품 상자 전체를 덮어야 해 생성 장의 망토가 넓게 들어온다. **작업 0 ④가 떨어질 때만**(토시 자리 바이트가 다시 안 지어질 때) 이 길로 간다 — 그때 Src = `docs/style/basis/client-adele-notary-101b-450.png`(지금 그림 사본), Poly ⊇ 옛 소품 화소 + 2px.
- 팔짱 앞에 그리지 않는다: 꾸러미는 팔 **뒤**라 `Paste`의 Poly가 팔 · 손 · 토시 실루엣(+ 2px)을 뺀다. Poly는 다각형 여럿(`Paste` 배열)으로 팔 윤곽을 따라 깎는다. 다각형으로 못 깎으면(8180 ⑥) 도구에 `Paste`의 `Keep` 가림(원 그림의 칠 부류 + Grow — `Behind`와 같은 뜻)을 더한다 — 구현자 Sonnet, 이 계획 안 조건부.

8175. **소품의 꼴과 자리 — 잉크병을 키우고 밝은 종이 앞에 단다**:
- **꾸러미**: 지금처럼 보는 쪽 오른쪽 팔꿈치 곁, 팔짱 뒤. 긴 변 80~140px(지금 약 89), 종이 너덧의 엇갈린 위 가장자리 · 접힌 귀퉁이 하나, 끈이 한 번 두르고 앞에 작은 매듭. 글자 · 봉랍 · 표지 없음.
- **잉크병**: 매듭에서 늘어진 끈 끝이 병의 목을 잡고, 병은 **종이의 아래쪽 앞**(밝은 종이가 병 뒤의 바탕)에 걸린다. 납작한 둥근 몸 · 짧고 좁은 목 · 밝은 마개. **크기 — 마개까지 높이 40~64px · 폭 26~48px**(450 공간, 화면 약 27~43px 높이 — 지금의 1.5~2.4배). 64를 넘으면 술병 · 물병으로 읽힌다(101b 둘째 판의 "술병").
- 칠은 101b 그대로(종이 · 끈 · 병 · 마개 · 선). 종이 앞이면 병 몸 Y 0.25 대 종이 Y 0.84 — 대비가 꼴을 읽게 한다.
- 자리가 모자라면(작업 0 ⑤가 종이 앞에 40px 병이 들어갈 틈이 없다고 재면 — 꾸러미의 보이는 높이가 팔짱 윗선까지 짧음) **갈래 ㉯**: 병을 팔꿈치 바깥(지금 자리)에 두되 몸을 밝은 도기 칠로 — 후보 칠은 작업 0이 잰다(Y ≥ 0.50, 망토 · 토시 · 소매 · 종이와 채널 차 > 24). ㉯로 가면 프롬프트의 병 줄과 칠 줄만 바뀐다(메인이 작업 1 전에 정하고 덧줄).

8176. **프롬프트 `docs/style/prompts/101b2-adele-notary.txt`**(영어 · ASCII · 큰따옴표 0, 게임 · 작가 · 다른 작품 이름 없음, `gen.ps1 -Phrases`의 F11 세 구절 그대로): `067-A1a-client-adele.txt`를 복사해 아래만 바꾼다.
- 넣는 그림 in-1 = **지금 게임 그림을 1024×1536으로 키워 바탕 `#D8D8D8`에 얹은 장** `docs/style/generated/in/101b2-in-client-adele-notary.png`(로컬 · gitignore — 101b 8078의 꼴, `HighQualityBicubic`, 배율 1024/450). 토시와 옛 소품의 자리가 보여야 새 소품이 같은 자리에 오고 Map이 450/1024 근처로 맞는다.
- `Pose and layout`의 첫 항목(8행)을 106b2 8155의 base 꼴로: `The attached image is our own finished picture of this same character and it is the base. Keep it: the same face and expression, the same eyes, eyebrows and mouth, the same plait, the same body, shoulders and folded arms, the same hands, the same cloak, dress and oversleeves, the same colors, framing, size and line weight. Redraw it the same, and change only what the Change: lines say.`
- 그 블록 뒤에 `Change:` 두 줄(갈래 ㉯이면 둘째 줄의 자리 · 칠 낱말만 바꾼다):
  - 꾸러미: `Change: the bundle of papers. Tucked behind her folded arms near her viewer's-right elbow is a bundle of four or five folded sheets of paper lying across her body at a slight slant, about as wide as her face. Its top shows the uneven edges of the separate sheets, and one corner of the front sheet is turned down. A thin cord goes once around the bundle and is tied in a small knot on its front. The sheets are plain, with nothing on them.`
  - 병: `Change: the ink bottle. The loose end of the cord hangs down from the knot and holds a small squat ink bottle by its neck. The bottle hangs in front of the lower part of the papers, so the whole bottle shows against the paper. It has a round flat body that is wider than its neck, a short narrow neck and a pale cork, and it is about one third as tall as her face. The bottle and the cord do not cover her arms, her hands or her face.`
- `Subject:`(5행) 끝에 한 문장: 토시(`Over each forearm she wears a plain cloth oversleeve.`)와 소품(`Tucked behind her folded arms is a tied bundle of folded papers with a small ink bottle hanging from its cord.`). `Colors`의 첫 줄 끝에 `plain oversleeves 6E7588 with shadow 5C6273, papers E2D3B4 with shadow C9B995, cord 6B4A32, ink bottle 3B4458 with shadow 2A3042, cork B08B5E`.
- 그대로: `Style` 블록 · `Colors` 둘째 줄 · `Background`(067과 글자까지 같음 — diff).
- **없어야 할 말**(바꾼 줄에서, 낱말 앞머리로 Grep — `Do not add` 안 · 칠 줄의 hex는 세지 않음): 101b 8078의 목록(`quill` · `pen` · `feather` · `book` · `ledger` · `scroll` · `seal` · `wax` · `letter` · `writing` · `text` · `sword` · `blade` · `knife` · `blood` · `red` · `bandage` · `glove` · `armor` · `bracer` · `wine` · `potion` · `lantern` · `judge` · `duel` · `notary`) + 106b2의 색 이름(`grey` · `gray` · `brown` · `white` · `cream` · `blue` · `black` — 칠은 hex로만). 앞머리 견줌이라 `open`은 `pen`에 걸리지 않고, `red`만은 낱말 전체로 센다(base 줄의 `Redraw` — 106b2 · 111b2와 같다). 걸리면 그 낱말을 바꾼다.
- 둘째 · 셋째 호출용 `101b2-adele-notary-2.txt` · `-3.txt`는 8180의 가지대로, 각 호출 **전에** C1b · C1c.

8177. **원천 · Map · Poly**(sonnet — 106b2 · 111b2와 같은 걸음):
- 원천: 생성 장 → 배경 지우기(111b2 작업 폴더의 걸음 사본) → 칠 맞춤(111b2의 recolor 사본 — 새 장의 종이 · 끈 · 병 · 마개 · 선 · 망토 · 소매 · 토시를 **8174의 칠과 1막 그림의 잰 값**으로) → `client-adele-notary-101b2-cut.png`(1024×1536).
- Map `s,dx,dy`: 기대 `0.439453125,0,0`(in-1이 정확히 1024/450배). 맞추는 표지는 **붙이지 않는 쪽** — 두 손 덩이의 외접 상자 가운데, 소품 곁 팔짱 윗선(x 세 자리의 y), 턱 아래 끝. 잔차 ≤ 2px.
- Poly(`Paste` 배열): Map으로 옮긴 원천의 **새 소품 덩이(종이 · 끈 · 병 · 마개 · 그 테두리 선 부류) + 2px 띠**를 덮는 다각형 여럿. 빼는 것: 팔 · 손 · 토시 · 소매 실루엣 + 2px(작업 0 ⑤의 가림), 얼굴 상자, 땋은 머리, 토시 `Recolor`의 두 다각형(겹치면 토시 칠이 붙인 화소를 다시 옮긴다 — 0이어야 함).
- 섞음: 꾸러미와 병은 한 장에서 가져온다. 다른 장의 병을 쓰는 것은 끈이 매듭에서 이어질 때만(8178 ⑧의 이음 자 그대로).
- 이음 손질: 이음 자 ⑧에 걸린 곳만 `Shapes` 셋까지(끈 끝 잇기 · 테두리 선 한 토막) — 손질도 같은 자를 다시 넘는다.

8178. **자(판 S1의 굳은 확인 — 450 공간)**. 작업 0이 지금 그림으로 ④ · ⑤ · ⑥ · ⑧의 값을 먼저 잰다(병 크기 · 대비는 지금 그림이 떨어지는 것이 기대값 — 자가 흠을 잡는지 확인). 작업 0 ⑨ · ⑩의 합성 · 바탕 시험은 좋은 쪽이 넘는지를 본다(자가 좋은 장도 막지 않는지 확인).
- **자를 고치는 때**: E0의 합성 · 바탕 시험에서 좋은 쪽이 넘지 못하는 자는 생성 **전에** 메인이 정의를 고치고 덧줄을 남긴다. 생성 장을 본 뒤에는 고치지 않는다(8181).
- ① `clientprops.ps1 -Verify -Base assets/art/clients/adele.png -Img <final.png> -Spec <101b2 명세>`: `outside_zone_changed=0` · `protect_changed=0` · `alpha_changed_outside_zone=0` · `rederive=same`.
- ② **지금 그림과의 견줌**: 새 장 ≠ `adele_notary.png`인 화소가 모두 (옛 소품 화소 ∪ Paste Poly) 안. 옛 소품 화소 = 101b 소품 Zone 안에서 `adele_notary.png` ≠ `adele.png`인 화소(작업 0 ④가 마스크로 저장). 밖 0.
- ③ 지킴 가림: 얼굴 상자(눈 상자 (160, 261, 99, 18) 포함) · 땋은 머리 · 팔 · 손 · 토시 · 소매(작업 0 ⑤의 칠 부류 가림 + 2px) 안 바뀐 화소 0. 토시 `Recolor` 두 다각형 안 바뀐 화소 0.
- ④ 병 크기: **병 덩이** = 병 칠 부류(병 몸 · 그림자 · 마개, 채널 차 ≤ 24)의 연결 덩이들 가운데 서로 4px 안에 있는 것을 하나로 묶고(끈이 목을 가로질러 덩이가 마개 · 몸으로 끊겨도 한 병), 그 묶음에 4-이웃으로 붙은 선 색 부류(외곽선)를 더한 것. 그 외접 높이 **40~64** · 폭 **26~48**.
- ⑤ 병 대비: 병 몸 부류의 평균 Y와, 병 덩이(④ — 외곽선 포함) 바깥 **1~4px** 띠(끈 · 선 색 부류 뺌)의 평균 Y 차 **≥ 0.20**. 갈래 ㉯(밝은 도기)도 같은 자.
- ⑥ 꾸러미: 종이 부류 덩이의 긴 변 **80~140**, 그리고 **4-이웃이 모두 종이 부류인 어두운 덩이**(선 색 부류, 4~60화소 — 끈 · 매듭 · 병 · 외곽선 부류에 한 화소라도 닿는 덩이는 뺌) **0**(글자 · 봉랍 막음). 끈이 종이 덩이를 갈라도 갈린 종이 조각마다 같은 뜻으로 센다.
- ⑦ 자리: 소품 덩이 아래 끝 ≤ **600**, 위 끝 ≥ 턱 + 0.4 Fh(clientmeasure), 얼굴 상자 · 땋은 머리와 겹침 0. 틀 — 위 4줄 · 위 450행의 좌우 4열 불투명 0(T167 ③). 실루엣 밖으로 나온 소품은 Zone 안에서만, 소품 덩이에 안 붙은 20화소 이상 덩이(d2) 0. 알파 구멍: Poly ∩ `adele.png`(1막)의 불투명 화소 가운데 새 장의 알파 < 255인 화소 **0**(병 · 꾸러미가 1막 실루엣 밖으로 나온 곳은 뺌 — `Paste`는 레이어의 알파 0도 그대로 쓴다, 도구 109~111행).
- ⑧ 이음(106b2 S1b′): Poly 경계 안팎 4-이웃 쌍 가운데 둘 다 불투명 · 같은 칠 부류(채널 차 ≤ 24)인데 채널 차 > 12인 쌍의 수가 **바탕값 이하**(작업 0 ⑩ — 같은 길이의 가짜 경계에서 센 수. 자연스러운 그라데이션의 몫, 111b2 8172i). 바탕값을 넘으면 걸림(8180 ①). 붙인 종이 · 끈 · 병 · 선 칠의 중앙값이 8174의 칠과 채널 차 ≤ 6.
- ⑨ 맞춤 잔차 ≤ 2px(8177).
- **8178a(작업 0 뒤 · 생성 전 — 메인이 자를 고침, `%TEMP%\bravi-101b2\task0.md` ⑨)**: 글자 그대로의 ④ · ⑤는 합성 시험의 좋은 쪽(종이 앞 병 B 도형 34×42)을 막았다(④ 25×32 — 마개 덩이가 몸과 6~9px 떨어짐, B2의 ⑤ 0.174). 망토 칠(`455A59` · `354949`)이 병 몸 `3B4458`의 채널 차 24 안이기도 하다. 고친 정의(이 줄이 위 ④ · ⑤보다 앞선다): **병 부류는 채널 차 ≤ 6**(칠 맞춤 뒤의 장에서 잰다), ④는 병 부류 덩이를 **12px 안**끼리 묶고 선 색 부류를 **3걸음** 더한 외접 상자 — 높이 **36~64** · 폭 26~48(도형 40이 39로 재짐), ⑤는 그 상자 덩이 바깥 **4~7px** 띠에서 끈 · 선 · 팔 가림 · 선에 닿는 번짐 화소를 빼고 평균 Y 차의 **절댓값 ≥ 0.20**. 이 정의로 합성 B 41×36 · 0.525, B2 39×30 · 0.515, ㉯ 합성 D 37×30 · 0.512(모두 넘음), 지금 그림 16×28 · 0.021(떨어짐). 재기는 `%TEMP%\bravi-101b2\run-measure.ps1`. 생성 장을 본 뒤에는 고치지 않는다.
- **8178b(같은 때)**: ⑧의 바탕값 = **9**(1막 그림에 옛 소품 마스크 + 2px를 가짜 경계로 — 둘레 쌍 438, 자리 일곱에서 3~9). ⑥은 지금 그림에서 0(긴 변 95). 길은 8174 그대로(껍데기 명세와 다른 화소 6268이 모두 옛 소품 Zone 안 → `old-props-mask.png`).
- **8178c(첫 장의 판 S1 뒤 — 메인, 장과 상관없는 자의 흠)**: ③의 "팔 · 손 · 소매 가림(+ 2px) 안 바뀐 화소 0"은 길 8174에서 어떤 장으로도 0이 못 된다 — 옛 소품의 테두리가 팔 가림의 + 2px 띠(y 506~515 · x 253~294)에 21화소 걸려 있어, 옛 소품을 빼면 그 화소가 1막 `adele.png`의 바이트로 돌아간다(껍데기 명세만 돌려도 같다 — 생성 장과 무관). ③은 "가림 안에서 바뀐 화소 가운데 **새 값이 1막 `adele.png`와 같은 옛 소품 화소는 빼고** 0"으로 읽는다(팔 위에 새 화소가 그려지면 그대로 걸린다). 8181의 뜻(걸린 생성 장을 받지 않음)과 다른 것이라 고치되, 보고서 3번에 적는다.
- **8175a(같은 때)**: 갈래 **㉮**(병을 종이 앞에). 순수 종이만의 틈은 34×10뿐이나 병이 끈 · 줄무늬 선을 덮는다고 보면 폭 26에 높이 56 · 최대 75×40의 틈이 있다(꾸러미의 보이는 높이 약 67). ㉯의 칠 후보는 몸 `D5DCE0` / 그림자 `B8C2C8`(8180 ④의 셋째 호출용).

8179. **판과 눈 판정**: 판의 장 · 재기는 sonnet(판 하나마다 새로, 재기 출력은 `%TEMP%\bravi-101b2\measure-<판>.txt`로 돌려 판정 줄만), 판정 에이전트는 준비 에이전트와 따로 새로. 메인은 그림을 Read하지 않고 판정 줄만 받는다. 그림 준비 에이전트는 저장소 밖에만 쓰고 저장소 문서는 Edit로만 고친다(PowerShell로 덧붙이면 백틱이 깨진다). 스크립트를 복사할 때 박힌 경로(`111b2` · `modesto` · `bravi-111b2`)를 먼저 Grep한다.
- **카운터 합성 장**(1280×720): 바탕 = `%TEMP%\bravi-111b2\shots\counter-adele-notary.png`(지금 그림의 게임 찍기). 새 450 장을 300×450으로 줄여(`HighQualityBicubic`) (80, 120)에 놓되, 바꾸는 화소는 (옛 소품 화소 ∪ Poly)를 화면으로 옮긴 상자 + 2px 안만 — 그 안에서 옛 · 새 알파가 모두 255면 새 화소, 아니면 새 장을 그 찍기 화소 위에 알파 합성. 이름 글 · 말풍선 화소가 그 상자에 있으면 찍기 그대로. 게임의 축소와 조금 다를 수 있다 — 참 확인은 판 S5′.
- **블라인드 물음 먼저**: 판정 에이전트에게 처음에는 소품의 뜻을 주지 않고 합성 장만 준다 — "이 사람이 팔짱 곁에 끼고 있는 것, 거기 매달린 작은 것은 각각 무엇으로 보이나(한두 낱말씩)". 통과: 꾸러미 → 종이 · 서류 · 편지 묶음(책 · 상자 · 빵 · 주머니 · 장부 아님), 매달린 것 → 잉크병 · 작은 병(점 · 단추 · 방울 · 열쇠 · 술병 · 물병 · 물약병 아님). 그 뒤 지시문에 소품의 뜻(근거의 "소품의 뜻" — 오른쪽 팔꿈치 곁 팔짱 뒤의 접은 종이 묶음, 그 끈 끝의 작고 납작한 잉크병, 깃펜 없음)을 적고 아래 판의 눈 확인을 묻는다.

| 판 | 언제 | 굳은 확인 | 눈 확인 |
|---|---|---|---|
| **E0** 지금 그림 읽기(0장) | 작업 0 | 작업 0 ④ · ⑤의 값, 지금 병의 ④ · ⑤ · 꾸러미 ⑥(= 0이어야 함) 값, 종이 앞의 틈(병이 들어갈 상자), 합성 시험(⑨ — 종이 앞 병의 ④ 높이 = 도형 ± 2 · ⑤ ≥ 0.20), 이음 바탕값(⑩). 좋은 쪽이 못 넘으면 생성 전에 자를 고침(8178 머리) | 지금 그림의 합성 장(= 바탕 찍기 그대로)에 블라인드 물음 — 지금 병이 "점"으로 답해지면 자와 물음이 흠을 잡는다는 뜻. 3배 장: ⓐ 병 뒤의 바탕이 무엇인가 ⓑ 꾸러미가 팔짱의 어디 뒤로 들어가고 위로 몇 px 보이나 ⓒ 종이 앞에 병을 달 틈이 있나(8175 갈래) |
| **S1** 생성 장 붙임 | 작업 3 · 4 | 8178 ①~⑨ | 블라인드 물음(합성 장) → ① 게임 크기(합성 장)에서 병이 몸 · 목 · 마개의 병으로, 꾸러미가 끈 묶은 접은 종이로 읽힘 ② 책 · 장부(프루덴차) · 두루마리(안셀모) · 술병 · 물약병이 아님, 깃펜 없음 ③ 이음 자국 없음(4배 — 팔 윤곽 · 망토가 경계에서 이어짐, 옛 소품의 그림자 · 끈 잔재 없음) ④ 같은 사람 · 같은 화풍(선 굵기 · 그림자 한 단 — 소품이 나머지 그림에 붙음) ⑤ 니노 · 모데스토(잉크 공 · 낱장)와 한눈에 다름 |
| **S5′** 게임(창) | 작업 6 — playtester | `RESULT: OK (CLIENT SHOTS OK 31, …)`, `portrait,` 31줄이 (80, 120) 300×450 ± 2 | `counter-adele-notary`에 블라인드 물음 먼저 → 병 · 꾸러미가 읽힘, 이름 글 · 말풍선과 다투지 않음, 소품이 카운터 앞 띠 위. `counter-adele`(1장)은 1막 그림 그대로 |
| **판 101b2** 띄움(막지 않음) | 작업 7 | — | 8184 |

8180. **걸리면 — 호출의 가지**(각 가지는 S1의 어느 줄이 걸렸는지로 고른다. 둘째 · 셋째 호출은 그 전에 프롬프트 커밋):
- ① **이음 · 맞춤 · 칠만 걸림**(⑧ · ⑨ · 칠 중앙값) → Poly · Map · 칠 맞춤을 고쳐 다시 붙인다(0장, 한 장에 두 번까지).
- ② **병이 작거나 점으로 읽힘**(④ 아래 · 블라인드 "점" — ④ 아래는 E0 ⑨의 합성 시험이 ±2로 맞은 정의에서 잰 값일 때만. 끈 · 외곽선 때문에 작게 재진 것이면 이 가지가 아니다) → 다음 호출: 병 줄의 `about one third as tall as her face`를 `almost half as tall as her face, clearly bigger than her thumb`으로, `pale cork`에 `big`을 더한다.
- ③ **병이 술병 · 물약병으로 읽힘**(④ 위 · 블라인드 "술병") → 다음 호출: `squat`를 `low and wide, wider than it is tall, like a small inkwell`로, 키 낱말을 `one quarter`로.
- ④ **병 대비가 모자람**(⑤) → 다음 호출: 병의 자리를 `right in the middle of the front of the papers`로 세게. 그래도 걸리면 셋째는 갈래 ㉯(8175 — 밝은 도기 칠).
- ⑤ **꾸러미가 책 · 상자 · 장부로 읽힘**(⑥ · 눈 ②) → 다음 호출: `the sheets are thin and fanned a little, their edges uneven, with no cover`.
- ⑥ **자리가 틀어짐**(⑦ · 잔차 > 2px · 소품이 팔 앞으로 나옴 · 생성 장의 팔이 옮겨 Poly가 팔을 못 피함) → 먼저 Poly를 깎아 본다(0장, 두 번). 다각형으로 못 깎으면 `Keep` 가림(8174 끝, 구현자 — 101b · 106b2 · 111b2 명세 셋의 출력 sha가 고치기 전과 같음 · 같은 입력 두 번 같은 sha · ASCII를 통과 조건으로). 그래도 걸리면 다음 호출: 꾸러미 줄에 `the bundle stays exactly where the old bundle is, behind the arms; her arms, hands and oversleeves stay exactly as they are`.
- 두 가지 이상이 걸리면 그 줄들을 한 프롬프트에 함께 고친다. 셋째 호출은 첫 둘에서 통과한 줄의 낱말은 그대로 둔다.
- 골든 · 테스트 FAIL은 그림 표 안에서 원인을 좁히고, 골든이 다르면 멈춘다(그림은 걷기에 닿지 않는다).

8181. **메인은 자를 못 넘은 생성 장을 대신 받지 않는다**(사용자 지시 2026-12-15 — 111b2 8172f~i의 교훈): S1의 굳은 확인 ①~⑨와 눈 확인(블라인드 + ①~⑤)을 **모두** 넘은 장만 메인이 넣는다. 111b2 8168 끝의 "한 줄이 문턱에 2px 안이면 메인이 받음" 같은 줄은 이 계획에 없다.
- 셋째 장까지(또는 막혀 더 부를 수 없을 때까지) 넘은 장이 없으면 메인은 **멈추고 판 101b2-S를 띄워 묻는다**(`%TEMP%\bravi-101b2\board-101b2-S.html` — 장마다 450 · 바뀐 영역 3배 · 합성 장, 자의 표(줄마다 값 · 문턱 · 통과), 블라인드 답, 지금 그림 나란히). 물음: ㉠ **지금 손 그림 그대로 닫음**(0장 대안 — 그림 0바이트, C2 없음, BACKLOG 101b-1 남김) ㉡ 장 k를 걸린 채 받음(걸린 줄을 BACKLOG 101b2-n으로) ㉢ 한 장 더(상한 3 → 4). 메인 추천은 적지 않아도 된다. 답이 ㉡ · ㉢이면 그대로 잇고 DECISIONS에 덧줄.
- 사용자가 답할 수 없는 자리(세션이 끝나야 함)라면 ㉠으로 닫고(그림을 안 바꾸니 안전) 보고서 4번 · HANDOFF_BOARDS에 같은 물음을 남긴다.

8182. **감은 눈 — 같은 덮개로 다시(0장)**: 새 그림에 `facetouch.ps1 -Overlay docs/style/tools/blink-adele.psd1`(덮개 0줄 — 머리말이 1막 `adele.png`를 가리키고 MANIFEST 76행이 두 장의 관계를 적는다). 통과: `-Verify` `outside_changed=0 · foreign_color=0 · allow_hits=other:0,protect:0`, 보고의 `allow=` 합 = `Rect2i(160, 261, 99, 18)`, **새 감은 장의 눈 상자 안 바이트 = 옛 감은 장의 그것**, 그리고 새 감은 장 ≠ 옛 감은 장인 화소가 8178 ②의 영역 안뿐. 넷이 맞으면 눈 판정을 돌리지 않는다(106b2 8158의 지름길). `BLINK_BOXES` 0줄.

8183. **기록**:
- `docs/style/basis/`: `client-adele-notary-101b2.png`(쓴 생성 원본 1024×1536) · `client-adele-notary-101b2-cut.png`(원천), `basis/README.md` 두 줄. 섞음(8177)이면 쓴 장마다.
- 명세 `docs/style/samples/101b2-client-adele-notary.psd1`(머리말: 계획 · 결정 · `-Src assets/art/clients/adele.png` · Map · 쓴 장). `Paste`의 `Src`는 저장소 basis의 원천.
- `assets/MANIFEST.md` 75행 출처를 "`art/clients/adele.png` + `clientprops.ps1 -Spec docs/style/samples/101b2-client-adele-notary.psd1`(토시는 101b 그대로 · 소품은 생성 n장에서 영역만 붙임, 바뀐 화소는 옛 소품 ∪ 붙임 영역 안)"로, sha256 새 값. 76행 sha256.
- `docs/style/GENERATION.md` 끝 "계획 101b2" 절(호출 · thread · 쓴 장 · Map · 칠 맞춤 값 · 블라인드 답 · 배운 것) — `%TEMP%\bravi-101b2\gen-log.md`에서 C2 때 옮긴다.
- `STYLE_SPEC.md` 2321행(101b의 소품 줄) 끝에 "→ 101b2: 생성으로 다시, 병 높이 n px · 종이 앞"의 한 구절, 갈래 ㉯이면 169행(`STYLE_SPEC.md`) · 329행(`STYLE_BIBLE.md`)의 병 칠 낱말. 바이블 4절 아델레 줄은 소품 뜻이 같아 0줄(Grep으로 "잉크병" 줄이 크기 · 자리를 적었으면 한 구절만).

8184. **판 101b2**(띄움 · 막지 않음 — 답이 없으면 기본값 "받음"): `%TEMP%\bravi-101b2\board-101b2.html` 한 장 — 앞(101b) · 뒤 나란히(450 장 · 소품 영역 3배 · 카운터 합성 게임 크기, 판 S5′의 찍기), 굳은 확인 요약, 블라인드 답, 쓴 장 수. 물음 하나: **잉크병 · 꾸러미가 이제 읽히나**(기본값 받음 · 대안 — 남은 몫이 있으면 다시 / 없으면 BACKLOG 101b2-n과 다음 덧계획). 8181 ㉠으로 닫혔으면 판 101b2-S의 물음이 이 판이다. HANDOFF_BOARDS에 판 101b를 닫고(머리에 "**닫힘**: 사용자 2026-12-15 결정 8146 → 덧계획 101b2") 판 101b2 절을 111b2 절(855행) 꼴로 연다.

## 작업 목록

차례대로. 그림 준비 · 판 합성 · 재기는 `sonnet`(판 하나마다 새로), 판정은 따로 새 sonnet. 메인은 그림을 Read하지 않는다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기 · 판 E0**(저장소 고치지 않음). ① 가지 `art-101b2` · 머리 a2f0a93(+ C0) · `git status` 깨끗 ② `adele.png` `02f225dd…` · `adele_notary.png` `01b50e28…` · `blink/adele_notary.png` `9092ce46…`가 근거의 값과 같음, `~/.codex/config.toml` 해시 ③ `%TEMP%\bravi-111b2\`의 `gen.ps1` · `run-codex-111b2.ps1` · 배경 지우기 · 칠 맞춤 · S1 재기 스크립트를 `%TEMP%\bravi-101b2\`로 복사해 이름을 바꾸고 박힌 경로를 Grep으로 고침 — `gen.ps1`은 Plan `101b2` · Name `adele-notary` · in-1 기본 경로 ⑧ · `-TimeoutSec 540`, **호출 폴더 이름 `%TEMP%\bravi-style\codex\101b2-<name>-<redo>-<Try>`** ④ **토시 다시 짓기 시험**(8174): 101b 명세를 `adele.png`에 돌린 `final.png` sha = `01b50e28…`, 껍데기 명세(101b − 소품 도형 30~47행, `Paste` 없음)의 출력과 `adele_notary.png`가 다른 화소가 모두 101b 소품 Zone 안 · 토시 `Recolor` 다각형과 토시 도형 자리에서 0 → 그 다른 화소를 `old-props-mask.png`(옛 소품 화소)로 저장 ⑤ 재기: 얼굴 상자 · 턱 · Fh · 땋은 머리 · 팔 · 손 · 토시 · 소매 가림(+ 2px → `arm-mask.png`), 지금 병의 8178 ④ · ⑤ 값 · 꾸러미 ⑥ 값(지금 매듭 `Ellipse 239,493,248,502`가 빠져 **⑥ = 0**인지), 종이 앞의 틈(40×26 병이 들어갈 상자가 있나) ⑥ 판 E0 눈(8179) ⑦ 다른 의뢰인 그림 · 감은 눈 장의 sha 목록 `hashes-before.txt` ⑧ in-1(8176)을 만들어 크기 1024×1536 · 바탕 `#D8D8D8` 확인 ⑨ **자의 합성 시험(0장)**: 101b 명세의 병 도형(42~47행 — 몸 · 마개 · 외곽선 `#3F291B`)을 종이 앞 틈(⑤)으로 옮기고 끈 선(`#6B4A32`)이 목을 가로지르게 한 사본을 `clientprops.ps1`로 만들어 8178 ④ 높이 · 폭(도형 값과 ± 2 안이어야 함)과 ⑤(≥ 0.20 — 넘어야 함)를 재고, 지금 그림의 ⑤(떨어져야 함)와 나란히 적음(⑤가 틈이 없다고 재면 병을 지금 자리에 둔 채 갈래 ㉯ 후보 칠로 바꾼 사본으로 ④ · ⑤를 잰다 — 검토 2회차 비차단 제안) ⑩ **이음 바탕값**: 지금 그림 안 붙이지 않은 망토 · 종이 영역에 8174 Poly 경계와 같은 길이의 가짜 경계를 두고 8178 ⑧의 쌍 수를 셈(⑧의 문턱) | `%TEMP%\bravi-101b2\task0.md` | 열 답이 기록에. ⑨에서 좋은 쪽이 넘지 못하거나 ⑥ ≠ 0이면 메인이 생성 **전에** 8178의 정의를 고치고 덧줄(8178 머리). ④가 떨어지면 메인이 길 ㄴ(8174)으로 바꾸고 덧줄. ⑤ · ⑥으로 메인이 갈래 ㉮ / ㉯(8175)를 정하고 덧줄 — ㉯면 작업 1의 병 줄 · 칠 줄만 바뀐다 |
| 1 | **프롬프트**. 8176대로 `docs/style/prompts/101b2-adele-notary.txt`(Edit · Write로만) | 프롬프트 | ASCII · 큰따옴표 0 · 없어야 할 말 0(바꾼 줄, 앞머리 — `red`는 낱말 전체) · `docs/style/tools/check027.ps1` 못 찾은 수가 HEAD와 같음. 바꾸지 않은 블록(Style · Colors 둘째 줄 · Background)이 `067-A1a-client-adele.txt`와 글자까지 같음(diff). `gen.ps1 -DryRun`의 명령 줄에 `-m gpt-6.2-sol` · `model_reasoning_effort=high` · `-s read-only`, `--image` 하나(= in-1), F11 세 구절 True, 호출 폴더 이름이 `101b2-`로 시작 |
| 2 | **C1 커밋**(프롬프트 하나 — 게임 파일 0이라 check 안 돌림) | — | 커밋 뒤 `git status` 깨끗 — 생성 전 조건 |
| 3 | **알림 → 생성 1장(상한 3) → 원천 → 붙이기 → 판 S1**. 메인이 사용자에게 "아델레 소품 1장(상한 3), `gpt-6.2-sol` · `high`"를 알리고(묻지 않음) `gen-log.md`에 먼저 적은 뒤 `& "$env:TEMP\bravi-101b2\gen.ps1" -Name adele-notary -TimeoutSec 540`을 **전경**으로(감싸개가 `docs/style/tools/run-codex.ps1`을 `&`로 부르고 `git-before.txt` · `git-after.txt` · 설정 해시를 남김). 나온 장 → sonnet: 원천 · Map · Poly(8177) → 명세 초안 → `final.png` · 합성 장 → 재기 `measure-S1.txt` → 판정 sonnet(새로)이 블라인드 물음 → 눈 확인 | 로컬 `docs/style/generated/101b2-adele-notary*.png`, 작업 폴더의 `-cut.png` · 명세 초안 · `composite-S1-<n>.png` · `measure-S1.txt` · `gen-log.md` | S1의 굳은 확인 ①~⑨ · 눈 확인 모두 통과(아니면 작업 4). 호출 전후 `git status` 깨끗 · 설정 해시 같음. 원천의 종이 부류 화소 수가 배경 지우기 전후 같음(위험 첫 줄) |
| 4 | **걸리면**(8180 · 8181). 가지대로 0장 고침, 또는 `-2.txt` → **C1b** → 둘째 호출 → S1, `-3.txt` → **C1c** → 셋째 호출 → S1. 셋 다 못 넘으면 판 101b2-S를 띄우고 **멈춰 묻는다** | 프롬프트 · 작업 폴더 | 쓴 장 ≤ 3(사용자가 ㉢을 고르면 그 수). 넘은 장 하나 또는 사용자 답(덧줄). ㉠이면 작업 5를 건너뛰고 작업 6의 V3 · 작업 7 · 8로 |
| 5 | **게임에**. 명세 → `docs/style/samples/101b2-client-adele-notary.psd1`, 원본 · 원천 → `docs/style/basis/`, 출력 → `assets/art/clients/adele_notary.png`, 감은 장(8182) → `blink/adele_notary.png`, MANIFEST 75 · 76행, basis README, GENERATION.md, STYLE_SPEC 구절(8183). `Keep`을 더했으면 도구 · `docs/style/tools/README.md`도 | 위 파일 | 저장소 명세로 다시 돌린 `final.png` sha = 넣은 그림 sha(원천 경로는 저장소 basis), 저장소 덮개로 다시 돌린 감은 장 sha = 넣은 장 sha, 8182의 넷. `git status --short assets/`가 그림 둘뿐(`.import` 0), `hashes-before.txt`의 다른 장 sha 같음, `git diff --stat tests/ scripts/ data/` 0 |
| 6 | **V1 → V2(판 S5′) → V3 `-Full` → C2 커밋** | — | 아래 "확인"의 기대 요약. C2의 트리가 V3가 OK를 낸 트리와 같다 |
| 7 | **판 101b2 띄움**(8184). sonnet이 HTML 한 장을 만들고 메인이 `start`. 기다리지 않는다 | HTML 한 장 | 띄웠다는 줄이 `gen-log.md`에 |
| 8 | **문서 → C3 커밋 → 멈춤**("커밋" 절) | 문서 | 10장 형식 보고, `git status` 깨끗. 다음 덧계획 100b2로 번호가 바뀌니 HANDOFF 커밋 뒤 멈추고 `/clear`를 청한다 |

## 확인

명령은 `C:\godot\bravi-arttools`에서, 앞에 `$env:BRAVI_CHECK_FG_SEC='480';`, 전경(timeout 600000), 요약만 읽고 `PARTIAL`이면 같은 명령을 다시(`-Budget 450`은 전경 한도를 넘는다 — 300). 믿는 바탕 k1-056bffb(111b2 V3).

- **V1**(작업 6 앞): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Budget 300` → `CHECK: OK`, 고른 테스트 ALL PASS(`counter_art_tests`(T167) · `ambient_motion_tests`(T866) 등 — 수는 그 실행의 고름 줄), UI SAME(헤드리스 UI 기록은 그림 화소를 담지 않는다 — 101b 8083a), 테스트 파일 diff 0.
- **V2 = 판 S5′**(playtester): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 이름을 넘긴다. playtester는 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_client_shots.ps1 -Shots %TEMP%\bravi-101b2\shots`를 한 번 → 8179의 S5′. 지시문에 소품의 뜻을 적되 블라인드 물음을 먼저 하게 한다. 끝나면(실패해도) 메인이 `-Release`.
- **V3**(C2 직전 — 다음 덧계획 100b2로 번호가 바뀌니 여기서 한 번): `… check.ps1 -Turn arttools -Full -Budget 300`을 OK까지 → 테스트 ALL PASS(수는 111b2 `-Full`과 같음 — 새 ID 0) · 골든(`storygold` · `storygold100` · `storygold500`) SAME · 카운터 · 상대 · 패턴 · UI SAME · `CHECK: OK`. 8181 ㉠으로 그림이 안 바뀌었어도 C3 앞에 한 번(캐시로 짧다). C3는 문서만이라 더 돌리지 않는다.
- 돌리지 않는 것: verifier · 봇 · 녹화 · `-Long`.

## 커밋

- **C0** 계획(메인).
- **C1** 프롬프트 `101b2-adele-notary.txt`.
- **C1b** · **C1c** `-2.txt` · `-3.txt`(그 호출일 때만, 호출 전에).
- **C2** 명세 · 그림 · 감은 장 · 원본 · 원천 · basis README · MANIFEST 75 · 76행 · GENERATION.md · STYLE_SPEC(· 바이블) 구절 · (조건부) `clientprops.ps1` `Keep` · tools README(V3 OK 트리). 8181 ㉠이면 없음.
- **C3** 문서: `docs/DECISIONS.md` 끝 "계획 101b2" 절 8173~8184(+ 실행 줄 — 갈래 ㉮/㉯ · 쓴 장 · Map · 블라인드 답 · 걸린 길 · 사용자 답), 보고서 `docs/reports/101b2-adele-notary-props.md`(4번에 판 101b2의 물음), `docs/BACKLOG.md`(101b-1 닫음 — 취소선 + "101b2"; ㉠이면 남기고 "101b2에서 생성 n장으로도 안 됨" 덧말; 새 것은 101b2-n), `docs/HANDOFF_BOARDS.md`(판 101b 닫음 + 판 101b2 절 — 8184), `docs/PROGRESS.md` 끝, 이 폴더 `docs/HANDOFF.md`의 그림 곁 문단("101b2 끝 · 다음은 100b2" — 결정 8151의 차례).

## 위험

- **배경 지우기가 종이를 먹음**: 종이 `#E2D3B4`가 바탕 `#D8D8D8`과 가깝다(채널 차 36). 배경은 가장자리에서 시작해 테두리 선에서 멈추는 채움으로 지우고 색 키로 지우지 않는다. 작업 3의 "종이 부류 화소 수 전후 같음"이 잡는다.
- **새 꾸러미가 대부분 팔 뒤로 숨음**: 보이는 종이가 작아 ⑥ · 블라인드에 걸린다 → 8180 ⑤ · ⑥.
- **종이 앞의 병이 팔짱 윗선에 닿음**: 병이 팔 앞으로 나오면 ③(팔 가림 바뀐 화소 0)이 막는다 — 그 장은 넘지 못한다. 작업 0 ⑤의 틈이 40px보다 작으면 처음부터 갈래 ㉯.
- **새 소품 상자가 Protect 상자와 겹침**(오른손 `278,513,339,562`): 도구가 멈춘다 → Zone 상자를 그 밖으로 자르고, 그래서 잘린 소품은 ⑦ · 이음 ⑧이 본다. Protect는 고치지 않는다(토시 바이트가 바뀐다).
- **Paste의 번짐**: s ≈ 0.44의 쌍삼차가 Poly 경계 안쪽에 반투명 띠를 만든다 — ⑧과 ②(Poly 밖 0)가 본다.

## 사용자 결정 필요

- 없음(막는 것). 판 101b2는 띄우고 기다리지 않는다(8184).
- **조건부 하나**(8181): 셋째 장까지 자를 모두 넘은 장이 없으면 메인이 멈추고 판 101b2-S로 묻는다 — ㉠ 지금 손 그림 그대로 닫음 ㉡ 장 k를 걸린 채 받음 ㉢ 한 장 더. 답에 따라 달라지는 것: ㉠ 그림 0바이트 · C2 없음 · BACKLOG 101b-1 남음, ㉡ 그 장이 들어가고 걸린 줄이 BACKLOG 101b2-n, ㉢ 생성 상한 3 → 4와 C1d.
