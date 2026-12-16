# 계획 109b2: 람베르토의 의뢰인 그림 — 결투 파츠 합성 + 입회인 지팡이

- 버전: v1.1 (2026-12-17) — 고침(메인, tech 1회차 REVISE): **T1** 8288 ④ · 8288a(`Fit`)를 뺌 — 맞춤 식에서 못 푸는 죽은 길(8288 · 8290 · 작업 0 ⑥ · 작업 1 · R1 · R5), **T2** 8292 ⓔ의 주먹 줄을 손 층 마스크로 다시 적음. 권고도 받음: `-Scene` 인자, 8288 ①에 보고 줄 314~318행 · 262행, V2는 playtester 대신 verifier.
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리(2막 로드맵 `docs/plans/097-act2-roadmap.md` 377행 109b 줄)의 곁 계획. BACKLOG 109b-10(1193행)의 덧계획. 단계를 넘지 않는다. 결정은 **메인이 대신 고름 · 임시**이고 사용자에게 막는 물음은 없다(멈춤 조건에 걸릴 때만 묻는다).
- 번호: 결정 **8285~8299**(계획) · 실행 덧줄 **8300~8309**(116b가 8284까지 — 작업 0 ②가 Grep 0을 다시 본다). **새 테스트 ID 없음** — T77 · T167 ③ · T866의 표와 의뢰인 찍기 수만 고친다.
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `art-109b2`(`art-116b` ff7f0a2에서 냄 — 뼈대 `story-116` ff4034f까지 담음). 모든 경로는 이 나무 기준. 차례표 이름 `arttools`. 작업 폴더 `%TEMP%\bravi-109b2\`.
- 전제: ff7f0a2 트리의 `check.ps1 -Full` OK(k1-75627a0 — 116b 보고서 2번). 아니면 시작하지 않는다.
- 시작 수: 의뢰인 그림 서른아홉(작업 0 ③이 `assets/art/clients/*.png`를 센다), `NO_PORTRAIT` 하나(`rite_lamberto`), `BLINK_BOXES` 26, 의뢰인 찍기 33. **생성 상한 0장.** 끝 수: 그림 마흔, `NO_PORTRAIT` 0, 깜빡임 27(붙이면), 찍기 34.

## 근거

- **의뢰**(`data/commissions/story/rite_lamberto.tres` — 읽은 사실): 1행 `load_steps=10`, ext_resource 여섯(3~8행 — id `1_commission` · `2_condition` · `3_seq` · `4_opponent` · `5_stage` · **`7_step`**, `6_`은 비어 있음), sub_resource 셋, 25행 `client_name = "옛 결투장 터의 람베르토"`, 31행 `stage = ExtResource("5_stage")`, `client_portrait` 없음. 상대 15 자노비 · 무대 court. 사연: 입회인으로서 자노비의 도전장을 맡기는 노인, "마지막 줄은 잊은 게 아니오. 내 손으로 지웠소". 같은 `client_name`은 데이터에 이 하나뿐(다른 판의 람베르토는 사연 속 상대 — `vineyard_3` · `league_leandro` · `bet_witness` · `matteo_yard`, Grep) → T167 ①에 걸리는 다른 의뢰 0.
- **인물 노트**(`docs/story/characters.md` 607~620행 · `docs/style/act2-faces.md` 86~110행 — 읽기만): 60대 후반 · 굽은 등 · 마른 팔 · 짧은 흰 수염 · 대머리 테 · 긴 소매의 낡은 입회인 외투 · 바랜 자두빛. **소품: 짧은 옛 칼 · 입회인 지팡이(의뢰인 그림만)**. 견줄 상대 브루노 · 바스티아노, 한 색의 피할 이웃 안셀모. 장점이 곧 약점은 "기억" — 끝을 본 판의 마지막 입회인, 판을 멈추는 쪽의 사람.
- **결투 파츠**(`data/opponents/lamberto_art.tres` — 읽은 값): `part_torso` joint (148.5, 366) · upp (0.504, 0.67), `part_head` (109.5, 241.5) · 0.445, `part_arm` (39.5, 16) · (0.39, 0.3), `part_hand` (40, 11) · 0.5(윤곽 82행 — 높이 약 88px), `part_sword` (65, 482) · 0.49. **자리 칸이 tres에 있다**: `neck` (0, −199) · `shoulder` (−58, −164) · `hand_at` (0, 98) · `sword_at` (0, 19). 머리 셋 · 모자 · 깃털 · 팔 층 아홉은 합성에 쓰지 않는다. `head.png`가 표정 "지켜봄"(109b 결정 8093 · 바이블 4절 158행 — 눈에서 높이 떨어진 짧은 수평 막대 · 작은 점 눈 · 수염 속 짧은 가로선)이다. 손 파츠는 칼자루를 감싼 맨손 주먹(109b3 — 주먹 가운데 손 좌표 y 17.1~17.5, 투명 틈 0).
- **앞선 본**: G02(`docs/plans/G02-bartolo-client-portrait.md` v2 결정 7332~7341 · 보고서) — 파츠 넷(몸통 · 머리 · 팔 · 손, 다른 팔은 좌우 뒤집음, 회전 0)을 `partsclient.ps1`로 허리 위 450×675에 합성, 칼 · 모자 없이, 칼 손 주먹에 소품(접은 종이) 하나, 0장 · s=2.1 · Fh 180 · 굳은 확인 23 PASS. 116b(`docs/plans/116b-nofri-cataldo-portraits.md` v1.1 · 보고서)의 테스트 표 · 깜빡임 · 찍기 · MANIFEST · 문서 걸음. 사용자 규칙 "같은 사람의 새 그림은 체형 · 머리 · 옷 그대로"(G02 판 S-P, 결정 7344). 판 109b 답(8150): 외투 색 · 길이 · 짧은 칼 그대로. 109b3: 멀리의 굽은 등은 **사용자가 지금 그대로 두고 닫음** — 이 계획은 등을 굽히지 않는다.
- **도구에서 읽은 사실**: `docs/style/tools/partsclient.ps1` — 자리 칸을 art tres에서 먼저 읽는다(117~124행). `-Overlay`가 있으면 `LineSeed` · `EraseRects` · `ProtectCircles` · `Brows` · `Mouth` · `Paper`가 **모두 있어야** 돈다(189~267행 — 빠진 열쇠를 건너뛰는 갈래 없음). 손 윤곽 굵기를 **손 그림의 40~90행에 박아** 잰다(193행 `OutlineThickness($bm['hand'], 40, 90, 95)`) — 람베르토 손은 약 88행이라 89 · 90행이 그림 밖이다(BACKLOG G02-1 "바르톨로로만 돌려 봤다"가 걸리는 자리). 그리는 차례는 몸통 → 머리 → [눈썹 · 입] → 팔 둘 → [종이] → 손 둘(253~272행). `docs/style/tools/clientprops.ps1`은 알파 0인 화소에 쓰지 않고(2행) `Paste`만 알파를 바꾸되 영역 안 RGBA를 갈아 끼우고 보간으로 번진다(10 · 11행, 111b2 보고서 13 · 29행).
- **테스트에서 읽은 사실**: `tests/counter_art_tests.gd` 9~67행 `PORTRAITS`(66행 `"ferry_1.tres": "cataldo.png", …`가 끝 줄, 67행 `}`), 68 · 71행 주석, 73행 `RENAMED`, 74행 `NO_PORTRAIT`(`["rite_lamberto.tres"]`), 75행 주석 · 76행 `NEW_THREE`(끝 `"nofri.png", "cataldo.png"`), 78행 `PORTRAIT_SIZE` 450×675, 167행 T77 수 검사, 289~302행 T167 ③ 틀. `bartolo.png`는 `NEW_THREE`에 없다(G02가 뼈대에 넘김 — 이 계획 밖). `tests/stage6_tests.gd` 387~388행 T198 ⑨는 `NO_PORTRAIT.has`라 빈 배열에서도 고침 0. `tests/ambient_motion_tests.gd` 21~47행 `BLINK_BOXES`(이름순 26 — 34행 `"ines.png"` · 35행 `"leandro.png"`). `tests/client_shots.gd` 3행 머리 주석("서른셋", "… 116b가 둘을 더했다") · 43행 `counter-cataldo`가 끝, `story/` 의뢰도 이미 찍는다(25 · 37 · 39행). `tests/run_client_shots.ps1` 6 · 7 · 8행 주석 · 27행 `$count = 33`. `ui_shots.gd` · 골든에 `rite_lamberto`의 그림 칸 0(골든은 이야기 id 칸뿐 — Grep).
- **카운터의 자**: `scripts/day_ui.gd` 30행 `CLIENT_ART_RECT := Rect2(-40, -44, 300, 450)` → 화면 (80, 120) 300×450(`run_client_shots.ps1` 8행), 배율 2/3. 41행 `COUNTER_FRONT_Y := 540.0` → 캔버스 행 (540 − 120) × 1.5 = **630**부터 앞 띠가 덮는다.

## 목표와 범위

**확인할 결과**:

1. 166일차 9장 곁 `rite_lamberto`에 색 도형으로 서던 의뢰인이 결투 화면의 람베르토 **그 몸 그대로**(머리 · 흰 머리 테 · 수염 · 외투 · 깃 · 소매 · 손) 카운터에 서고, 칼 · 모자 · 깃털 없이 **칼 쥐던 손에 입회인 지팡이**를 쥔다. `NO_PORTRAIT`가 빈다(그림 마흔).
2. 지팡이가 칼 · 칼집 · 몽둥이가 아닌 나무 지팡이로, 주먹이 그것을 쥔 것으로 읽힌다. 같은 지팡이 손님 베네데토와 한눈에 갈린다.
3. 그림을 다시 만드는 길이 저장소에 있다 — `partsclient.ps1`(빠진 열쇠를 건너뛰고 `Staff`를 그리게 고침 — G02의 출력은 한 바이트도 안 바뀜)과 오버레이 `docs/style/samples/109b2-client-lamberto-overlay.psd1`로 같은 해시.
4. 감은 눈 장(0장)이 붙어 카운터 · 정산에서 깜빡인다(걸리면 깜빡임 없음).
5. 판정 · 채점 · 일정 · 사연 글 · `scripts/` 0줄. check.ps1 OK, 마지막 트리의 `-Full` OK, 의뢰인 찍기 33 → 34.

**범위 밖**: 사연 · 한마디 · 의뢰의 다른 칸, 결투 파츠(`assets/art/opponents/lamberto/` · `lamberto_art.tres` 0줄), 굽은 등(109b3에서 닫힘), 바르톨로의 `NEW_THREE` 줄(G02의 몫), `docs/story/`(읽기만), `CLAUDE.md` · 로드맵 097 · `act2-faces.md` lamberto 줄(뼈대가 합칠 때 — BACKLOG 109b-11).

## 설계 결정

모두 **메인이 대신 고름 · 임시**. 실행 중 정한 값은 덧줄(`8289a` 꼴)이나 8300부터의 실행 줄로 DECISIONS에 적는다.

8285. **범위 — 한 장, 의뢰 하나**: `rite_lamberto.tres` → `assets/art/clients/lamberto.png`. `RENAMED` 고침 0. 되돌리기 쉽다 — 그림 · `.import` · 감은 눈 장 · 덮개 · MANIFEST 줄, 의뢰의 세 줄, `PORTRAITS` 줄을 `NO_PORTRAIT`로, `NEW_THREE` · `BLINK_BOXES` · 찍기 한 줄. 도구 고침(8288)은 G02 출력이 같으니 남겨도 된다.

8286. **길 — 결투 파츠 합성(0장), 생성 상한 0장**(BACKLOG 109b-10 · 결정 7344 "같은 사람의 새 그림은 파츠 합성이 먼저"). 의뢰인 몫 16 가운데 남은 4는 119b의 것이라 쓰지 않는다. 합성 + 오버레이로 굳은 확인 · 눈 확인을 못 넘으면 **메인이 생성하거나 걸린 장을 받지 않고 멈춰 사용자에게 선택창으로 묻는다**("멈춤 조건" 절). 버린 길: 전신 `basis/lamberto-front.png`을 잘라 씀(칼 쥔 몸짓 · 다리가 몸에 겹쳐 0장으로 못 지우고, 플레이어가 아는 몸은 파츠 — G02 7332), 생성으로 지팡이 쥔 손을 그림(몫 0, 몸이 옮겨짐 — G02 v1).

8287. **포즈 — G02와 같은 길**: 파츠 넷, 허리 위, 회전 0(파츠를 그린 방향의 내린 팔), 다른 팔은 칼 팔 · 손을 좌우로 뒤집어 맞은편 어깨에. 모자 · 깃털 · 칼 · 팔 층 · 다리 없음, **맨머리**(대머리 테가 그의 표지 — 결투의 모자는 의뢰가 씌울 때만). **칼 쥐던 손(화면 왼쪽 · 원래 손)에 입회인 지팡이** — 칼자루가 지나던 주먹을 지팡이 자루가 지나간다(109b 계획 129행이 짚은 꼴). 뜻: 칼을 내려놓고 판을 멈추는 입회인의 막대를 쥔 노인(사연 "내 손으로 지웠소"), 굽은 노인의 짚는 지팡이를 겸한다. 다른 손(뒤집은 손)은 빈 주먹 그대로.
- 버린 길: 지팡이를 뒤집은 손에(베네데토의 "보는 쪽 왼손"에서 비키는 길 — 그러나 둘을 가르는 것은 손의 쪽보다 길이 · 색 · 끝 · 모자 · 옷이 크고, 칼 손에 쥐는 뜻을 잃는다), 두 손을 지팡이 머리에 겹쳐 얹음(파츠에 굽은 팔이 없다 — G02 7332), 칼집을 찬 허리(의뢰인은 칼을 들지 않는다 — 바이블 4절 · G02 7324).

8288. **도구 — `partsclient.ps1`에 두 가지 고침(구현자 Sonnet, 0장)**. 까닭: 지금 도구는 오버레이가 있으면 종이 · 눈썹 · 입을 반드시 그리고, 손 굵기를 바르톨로 손의 행에 박아 람베르토에서는 그림 밖을 읽는다. 지팡이는 몸 실루엣 밖(알파 0)까지 나가고 주먹 아래 층이어야 하는데 `clientprops.ps1`의 `Shapes`는 알파 0에 못 쓰고 `Paste`는 영역의 RGBA를 갈아 끼우며 번진다 → 종이와 같은 자리(팔 뒤 · 손 앞)에 그리는 `partsclient.ps1`이 맞다.
- ① **빠진 열쇠는 건너뜀**: `EraseRects` · `ProtectCircles` · `Brows` · `Mouth` · `Paper`가 없으면 그 그리기 · 지우기 · 허용 상자를 건너뛴다(`LineSeed` · `LineThreshold` · `BoxMargin` · `FaceTop` · `FaceBottom`은 여전히 필수 — 선 색 · Fh). `Mouth`가 없으면 `WidthFactor`를 읽지 않는다. 262행의 `Draw-Curve`(Mouth)와 **보고 줄 314~318행**(`Mouth.WidthFactor` · `LiftPx` · 종이 bbox — `$paperCorners`가 null)도 같은 열쇠로 막는다(종이 없는 오버레이가 보고 앞에서 멈추지 않게).
- ② **손 굵기의 행을 열쇠로**: `HandLineRows = @(y0, y1)`(없으면 지금의 40, 90 — 바이트 같음), 그림 높이 안으로 자른다.
- ③ **`Staff` 열쇠**(종이 자리 — 팔 둘 뒤 · 손 둘 앞에 그린다): `@{ Grip = @(hx, hy)`(손 그림 좌표, 지팡이 축이 지나는 점) `; AngleDeg`(세로에서, + 는 윗끝이 몸 바깥) `; Above`(쥔 점에서 윗끝까지, 캔버스 px) `; Width`(캔버스 px) `; Fill ; Shade`(그림자 한 단계 — 몸 쪽 절반) `; RingFrom`(윗끝에서 띠 줄까지, 0이면 없음) `}`. 아래는 캔버스 밑(675)을 넘어 잘린다. 윤곽은 `LineSeed`로 잰 선 색 · 손 굵기 펜(종이와 같은 `paperPenW`), 윗끝은 둥근 끝. 허용 상자에 지팡이 상자를 더하고 보고에 `staff bbox · angle · width · top row · grip row · visible length above row 630` 한 줄.
- ④ (v1.1 — 뺌, T1) 맞춤을 바꾸는 열쇠(`Fit`)는 더하지 않는다: 155~162행의 식에서 몸통 아래 끝이 675행에 붙고 S가 이미 `min(sV, sH)`라, s를 키우면 틀이 깨지고 줄이면 얼굴이 작아지며 주먹이 내려간다. 작업 0 ⑥에서 **Fh < 140 또는 > 220이면 넘김 + 판 109b2 ②의 물음**, **쥔 주먹 가운데 y > 590이면 멈춤 조건 ②**(선택창)로 바로 간다. 덧줄 8288a는 쓰지 않는다.
- **바이트 같음 확인**(굳음): 모든 부름에 `-Scene scenes/duel/opponent_view.tscn`(필수 인자 — G02 계획 104행)을 붙인다. 고치기 전 도구로 `-Art data/opponents/bartolo_art.tres -Overlay docs/style/samples/G02-client-bartolo-overlay.psd1`과 오버레이 없는 람베르토를 돌린 `base.png` · `final.png` · 바르톨로 `final.png`의 sha256(작업 0 ⑤)이 고친 도구에서 같다. 다르면 C1을 만들지 않고 고친다. 같은 입력 두 번 같은 해시. ASCII(`[^\x00-\x7F]` Grep 0). `-Out`이 저장소 안이면 멈추는 줄은 그대로.

8289. **지팡이의 꼴과 색**(시안 — 작업 2가 0장 고침으로 맞추고 덧줄 8289a에 값):
- 곧은 **짙은 나무** 자루 하나, 칠 `#5A4636` / 그림자 `#4A392C`(명세 `--la-hose` 줄의 "신" 값 — **그의 팔레트 안, 새 색 0**). 외투 `--la-coat` `#94788C`(Y 0.50)보다 Y 0.2 남짓 어둡다. 윗끝은 둥근 끝, 윗끝에서 조금 아래에 선 색 띠 줄 하나(깎은 고리 — 지팡이 표지). **쇠 · 놋 · 흰 끝 없음**(칼의 날밑 · 폼멜 · 날이 금속이라 칼로 읽힐 길을 막는다 — `--la-beard`의 회백도 금속 회색에 가까워 쓰지 않는다).
- 폭: 같은 s로 그린 칼날(`sword.png`) 폭의 **1.5배 이상**, 주먹 세로의 절반 이하(작업 0 ⑦이 잰다).
- 길이: 쥔 점 위로 **0.3~0.6 Fh** 나오고(칼처럼 폼멜 · 날밑이 아니라 같은 굵기의 자루가 주먹 위로 이어져야 지팡이로 읽힌다), 아래는 캔버스 밑으로 나간다(땅을 짚는 지팡이 — 앞 띠가 630행 아래를 덮는다). 윗끝은 **어깨선 아래**(베네데토의 "위 끝은 챙 높이"와 길이로 가른다 — 바이블 4절 194행).
- 기울기 0~12°(작업 2가 틀 · 소매와의 겹침으로 고름). 주먹 위로 나온 자루가 소매 끝 앞을 지나는 것은 받는다(종이와 같은 층).
- 짝과 가름: **베네데토**(바랜 회녹 겉옷 · 모자 · 등의 함 · 밝은 `--sc-knob` 지팡이, 위 끝 챙 높이) 대 맨머리 · 자두빛 외투 · 짙은 짧은 지팡이. **아고스티노**(결투 상대 — 지팡이를 짚는 노검객)는 의뢰인 그림이 없어 짝 줄에만. **브루노 · 안셀모 · 바르톨로**(같은 파츠 합성 꼴) · **노프리**(희끗한 늙은이) 대 대머리 테 · 흰 수염 · 자두빛.

8290. **자(값과 출처)** — 모두 450×675 손질본에서 잰다:
- 캔버스 450×675(`counter_art_tests.gd` 78행). 맞춤은 `partsclient.ps1` 155~161행(머리 위 ≥ 8행 · 좌우 4열 비움 · 몸통 아래 끝 = 675행). 회전 · 비 바꿈 0.
- 틀(T167 ③ — `counter_art_tests.gd` 289~302행): 위 두 모서리 알파 0, 위 4줄과 위쪽 450행의 좌우 4열 불투명(알파 ≥ 128) 0 — **지팡이 포함**.
- 얼굴 높이 Fh 창 153.4~207.6(G02 7335 — 054 ⓐ 클라라 · 비토리오 평균 ±15%). 창 밖이면 s · 파츠의 비를 바꾸지 않고 **넘김**으로 적는다. Fh < 140 또는 > 220이면 판 109b2에 "카운터에서 얼굴이 작다 / 크다" 물음을 단다.
- 카운터 윗선(106b-4 · 116b 8266): 지팡이를 쥔 주먹 덩이 가운데 y ≤ 590, 빈 주먹도 같은 자로 INFO. 지팡이는 그림 아래로 나가는 것이 꼴이라 이 자에서 빼고, 630행 위로 보이는 길이(위로 나온 것 + 주먹 아래에서 630까지) ≥ 0.8 Fh.
- 얼굴 상자(눈썹 윗줄 아래 — 111b 8125) 안 소품 0(G8). d2 20화소 이상 덩이 0(T176).
- 눈 높이 E ≤ N_mid(116b 8264) · 눈썹 들림 −0.02~+0.03 Fh(G02 7336 ⓔ)는 **INFO** — 얼굴은 결투 머리 그대로라 고치지 않는다(8291).

8291. **표정 — `head.png` 그대로("지켜봄")**: 결투 머리의 표정이 이미 노트가 넘긴 "지켜봄"이고, 판 109b가 그 얼굴을 받았다. 오버레이에 `Brows` · `Mouth` · `EraseRects`를 두지 않는다 → `facetouch.ps1` 0. 작업 0 ⑧이 `head.png`의 눈썹 · 눈 · 입이 바이블 158행의 줄과 맞는지(막대 수평 · 점 눈 · 수염 속 가로선), E · N_mid · 들림을 재어 적는다. 눈 확인이 슬픔 · 졸음 · 멍함 · 화남으로 읽어도 고치지 않고 판 109b2 ③의 물음으로 둔다(고치면 결투의 얼굴과 달라진다 — 사용자 규칙). 표정 표에 새 줄 0.

8292. **굳은 확인**(G02 7336을 이 사람에 맞춤. 재기는 `clientmeasure.ps1 -Pal`(람베르토는 표에 없다 — `--la-*`와 지팡이 칠) + 작업 폴더의 스크립트, 출력은 `%TEMP%\bravi-109b2\measure-<판>.txt`):
- ⓐ `final` 대 `base`에서 허용 상자(지팡이 상자 + 여유) 밖 바뀐 화소 0.
- ⓑ 몸의 비: 파츠마다 그려진 불투명 폭 ÷ s = 파츠 불투명 폭 × units_per_px ± 2%(머리 · 몸통 · 팔 · 손).
- ⓒ 외투 잰 색이 `torso.png` 외투 잰 색과 채널 차 ≤ 4.
- ⓓ 틀 · Fh(넘김 가능) · 카운터 윗선 · 얼굴 상자 안 소품 0 · d2(8290).
- ⓔ 지팡이: 지팡이 칠 부류 덩이 하나 · 폭 ≥ 칼날 폭 × 1.5 · 기울기 0~12° · 쥔 점 위로 0.3~0.6 Fh · 윗끝 행 ≥ 어깨선 행 · **주먹이 앞**(v1.1, T2 — 기계 판정 하나): 쥔 손 층(hand_l)을 같은 맞춤으로 캔버스에 그린 불투명(알파 ≥ 128) 마스크를 1px 깎은(가장자리 안티에일리어스 띠를 뺀) 자리 위에서 `final`의 지팡이 칠 부류 화소 0 · **이어짐**: 그 마스크의 맨 윗행 위 6행과 맨 아랫행 아래 6행(캔버스 안)에 각각 지팡이 칠 부류 화소가 있는 행이 4 이상(주먹 경계 상자 안에서 실루엣 밖으로 보이는 자루는 받는다).
- ⓕ 칼 없음: 금속 회색 부류(`#CFC8BA` ± 24 와 `sword.png`에서 잰 날 · 날밑 칠) 덩이 0, 칼집 · 칼띠 0(작업 0 ④가 `torso.png`에 칼집이 없음을 먼저 본다), 모자 · 깃털 부류(`hat.png` · `feather.png`의 잰 칠) 덩이 0.
- ⓖ 맨머리: 머리 위에 살 · 흰 머리 테 · 선 색 밖 덩이 0.
- 대표 면의 색 규칙(서른아홉과 색조 차 ≥ 20° 또는 Y 차 ≥ 0.08)은 **INFO** — 몸은 그대로라 칠을 옮기지 않는다(G02 7326). 가장 가까운 셋과 안셀모와의 차를 판에 적는다.

8293. **눈 확인**(새 sonnet — 메인은 장을 Read하지 않는다):
- **블라인드 먼저**(이름 · 직함 · 사연 · 결투 그림을 주지 않은 새 에이전트, 카운터 합성 한 장): "나이 · 직업 · 성격 한 줄, 손에 든 것은 무엇인가". 굳은 줄 하나 — **든 것이 칼 · 칼집 · 몽둥이 · 무기로 읽히면 걸림**. 직업 짐작(노인 · 관리 · 입회인 · 은퇴한 군인 · 스승 쪽이면 좋음, 수도사 · 거지 · 순례자 · 목동이면 판에 적음)은 막지 않는다.
- **뜻을 알려 준 물음**(다른 새 에이전트, G02 7337의 꼴): `final` · `base` · 게임 `head.png` · `torso.png` · `basis/lamberto-front.png`을 나란히 받고 "`final`이 `base`와 다른 곳을 모두 적어라(머리 · 머리털 · 얼굴 · 몸 두께 · 어깨 · 깃 · 소매 · 손 · 색 · 그 밖)" — 통과 = 지팡이뿐. 더해: 지팡이가 나무 지팡이로 · 주먹이 그것을 쥔 것으로 읽힌다, 칼 · 모자 · 깃털 · 글자 · 피 없음, 목 · 어깨 · 손목 이음새가 끊겨 보이지 않는다, 뒤집은 팔이 어색하지 않다, 짝 줄(8289)과 섞이지 않는다(특히 베네데토), "지켜봄"이 담담히 지켜보는 얼굴로 읽히는가(INFO — 8291).

8294. **판 109b2(막지 않음)**: `%TEMP%\bravi-109b2\board-109b2.html` 한 장 — 카운터 합성(게임 크기 — 의뢰인 자리 (80, 120) 300×450, 630행 위 앞 띠), 450 장, `base` · 결투 전신 `basis/lamberto-front.png`, 짝 줄(베네데토 · 브루노 · 안셀모 · 바르톨로 · 노프리 의뢰인 그림, 같은 판의 상대 `basis/zanobi-front.png`), 감은 눈 나란히(작업 5 뒤에 채워 다시 띄움), 굳은 확인 요약(PASS · 넘긴 줄 · Fh와 창 · 색 INFO), 블라인드 한 줄, 맨 아래 마흔 한 줄. 메인이 `start`로 띄우고 기다리지 않는다. 물음(기본 모두 "이대로"): ① 지팡이의 꼴(손 · 길이 · 색 · 기울기) ② 얼굴 크기(Fh가 넘김일 때) ③ 표정 "지켜봄" 그대로 ④ 그 밖. 답에 따라: ① · ②는 오버레이 · `Fit`만 고치는 0장 덧계획(109b2b), ③ · ④가 얼굴 · 몸을 바꾸라면 몫이 0이라 사용자가 몫을 정한다.

8295. **깜빡임 — 넣는다**(G10의 길, 0장 — 116b 8269와 같은 까닭: 뜬 점 눈, 모자 없음, 파츠 합성 바르톨로도 붙었다(`BLINK_BOXES` 25행 — 덮개 둘의 길, MANIFEST 78행)):
- W1(그림 준비 sonnet) → W2(다른 새 sonnet, G10 계획 70~81행의 ⓐ~ⓔ + ⓓ 덧물음 "흰 눈썹 · 수염이 튀지 않는가") → 고침 한 번(W3) → 두 번 걸리면 **깜빡임 없음**(BACKLOG 109b2-n). 생성으로 고치지 않는다.
- 꼴: 굵기 6 시작, 선 색은 눈 점의 가장 어두운 쪽 화소(111b-7). 눈 상자가 눈썹 · 수염 상자와 1px 넘게 겹치면 바르톨로처럼 덮개 둘(`blink-lamberto-cover.psd1` → `blink-lamberto.psd1`).
- 파일: `docs/style/tools/blink-lamberto.psd1`(+ 덮개), `assets/art/clients/blink/lamberto.png`, `BLINK_BOXES`에 `"lamberto.png": Rect2i(…)`를 34행 `"ines.png"` 뒤(35행 `"leandro.png"` 앞)에 — W1 allow 합 `Rect2i(x0, y0, x1 − x0 + 1, y1 − y0 + 1)`.
- 작업 0 ⑨의 재기에서 눈 점이 지름 4px 아래(450 장)라 감은 선이 안 읽힐 것이 확실하면 W1을 돌리지 않고 없음으로 둔다(덧줄 8295a).

8296. **데이터 · 테스트**("테스트" 절):
- `rite_lamberto.tres` 세 줄: 1행 `load_steps=10` → `11`(숫자와 `format` 사이 띄어쓰기 하나 — 085b 2457a), 8행 `7_step` 다음 새 9행 `[ext_resource type="Texture2D" path="res://assets/art/clients/lamberto.png" id="8_portrait"]`(`6_`이 비어 있어도 가장 큰 7 다음을 쓴다 — 헷갈림 막음), `stage = ExtResource("5_stage")` 줄 바로 다음에 `client_portrait = ExtResource("8_portrait")`. 다른 칸 0줄.
- 판정 · 뇌 · 채점 · 일정 · 상대 · 날 · 이야기 · 장 · `data/day_schedule.tres` · `scripts/` · 골든 · 노트 0줄.

8297. **확인 — Q01의 꼴**("확인" 절): 메인이 `$env:BRAVI_CHECK_FG_SEC='480'` 뒤 `tests\check.ps1 -Turn arttools -Budget 300` 전경, `PARTIAL`이면 같은 명령을 다시. 의뢰인 찍기는 check.ps1이 고르지 않으니 V2(verifier — `RESULT:` 줄과 `portrait,` 줄 수만)로 한 번 돈다 — 116b가 못 돌린 둘(BACKLOG 116b-6)을 함께 본다. 새 PNG의 `.import`(그림 · 감은 눈 장)는 첫 check의 가져오기가 만들고, **`.import`가 든 트리에서 `-Full`을 한 번 더**. verifier · 봇 · `-Long` · 녹화는 돌리지 않는다(새 규칙 · 상대가 아니고, 골든에 그림 칸 0).

8298. **커밋의 차례**: C0p(계획 — 메인) → C1(도구 고침 · 오버레이 · 명세 · 바이블 — 판 S1 통과 뒤, Godot 0) → C2(그림 · 감은 눈 장 · `.import` · 덮개 · MANIFEST · GENERATION · 의뢰 · 테스트 — V3 `-Full` OK 트리) → C3(문서). 눈 확인(S1)을 그림을 넣기 **앞에** 두어 C2가 곧 `-Full` 트리가 되게 한다(지시의 "C1 그림 → 눈 판정"과 차례가 다른 까닭 — 넣은 뒤 걸리면 그림 · `.import` 커밋을 다시 만든다). 오버레이 고침은 몇 번이든 0장이고 C1 앞의 작업 폴더에서 한다.

8299. **애셋 기록**: `assets/MANIFEST.md` 의뢰인 절 — `art/clients/bartolo.png` 줄(117행)의 꼴로 한 줄(`art/clients/cataldo.png` 줄 뒤, Grep): 상태 `edited`, "생성 아님 — 결투 파츠 넷(`assets/art/opponents/lamberto/`의 head · torso · arm · hand, 모자 · 깃털 · 칼 뺌)을 `partsclient.ps1`로 허리 위에 합성(s · 다른 팔은 칼 팔을 뒤집음) + 오버레이 `docs/style/samples/109b2-client-lamberto-overlay.psd1`(칼 손 주먹을 지나는 짙은 나무 지팡이, 표정은 결투 머리 그대로)", sha256, 굳은 확인 넘긴 줄, "`.import`는 밉맵 끔". blink 줄은 `blink/cataldo.png` 줄(115행) 뒤. 0장이라 `docs/style/basis/client-lamberto.png` · `basis/README.md` 줄은 만들지 않는다(G02 7341). `docs/style/GENERATION.md` 끝에 "### 계획 109b2"(생성 0장 · 합성의 기록 — 입력 해시 · s · 도구 해시 · 오버레이 고침 횟수). 명세 `docs/style/STYLE_SPEC.md` 끝(116b의 줄 뒤)에 "계획 109b2의 줄"(오버레이 값 · 지팡이 칠 출처 · 자 · 판정 줄), 바이블 `docs/STYLE_BIBLE.md` 4절 194행의 "의뢰인 하나(계획 G02 v2 …)" 구절 끝에 람베르토 한 구절("— 람베르토(109b2): 칼 쥐던 주먹에 짙은 나무 지팡이, 표정은 결투 머리 그대로"). 새 팔레트 줄 · 표정 줄 0. `docs/style/tools/README.md`는 고치지 않는다(106b-8).

## 판

작업 폴더 `%TEMP%\bravi-109b2\`. 판의 장은 sonnet 에이전트가 만들고 메인은 판정 줄만 받는다(판 하나마다 새로).

| 판 | 무엇을 | 굳은 확인 | 눈 확인 |
|---|---|---|---|
| **S0** 기본 합성(작업 0 ⑥, 도구 고치기 전) | 오버레이 없는 `base.png`, 카운터 합성 | 틀 · Fh · 주먹 행 · 몸의 비(8292 ⓑ ⓓ) — 수만 적음(8288 ④ · 8290의 갈림을 정함) | 없음 |
| **S1** 지팡이(작업 2, 0장 — 고침은 오버레이만, 세 번까지) | `final` · `base` · 450 장 · 카운터 합성 · 짝 줄 | 8292 ⓐ~ⓖ | 8293(블라인드 → 뜻을 알려 준 물음) |
| **판 109b2** 띄움(8294) | `board-109b2.html` | — | 메인이 `start`, 기다리지 않음 |
| **W1 · W2** 감은 눈(8295) | G10 계획 70~81행 그대로 | `-Verify` `outside_changed=0 · foreign_color=0 · allow_hits=other:0,protect:0` | ⓐ~ⓔ + 덧물음. 붙임 / 고침 / 뺌 |
| **S5** 게임(V2 — verifier, 수 열만 받는다. 눈 열은 S1의 카운터 합성이 대신 보고 창 눈 판정은 안 돌림 — v1.1) | 의뢰인 찍기 서른넷(창) | `RESULT: OK (CLIENT SHOTS OK 34, 1280x720, …)`, `portrait,` 34줄이 (80, 120) 300×450 ± 2 | `counter-lamberto` · `counter-nofri` · `counter-cataldo`: 이름 글 · 말풍선과 다투지 않는다, 머리 윗끝이 위 벽 줄에, 주먹과 지팡이가 앞 띠(화면 y 540)에 묻히지 않는다. 눈에 걸린 것은 그림을 바꾸지 않고 HANDOFF_BOARDS의 판 109b2 줄과 BACKLOG로 |

## 테스트(결정 8296 — 새 ID 없음)

| ID · 파일 | 고침 |
|---|---|
| T77 · `tests/counter_art_tests.gd` `PORTRAITS` | 66행 뒤(67행 `}` 앞)에 탭 하나로 `"rite_lamberto.tres": "lamberto.png",` |
| T77 · 같은 파일 68 · 74행, 71행 뒤 | 68행 끝 "(116b가 다시 비웠다)" → "(109b2가 비웠다 — 남은 의뢰 0)". 71행 뒤에 `## 115가 람베르토의 rite_lamberto를 그림 없이 더했고 109b2가 결투 파츠 합성 그림을 넣어 PORTRAITS로 옮겼다(결정 3015 · 8285).` 74행 → `const NO_PORTRAIT: Array[String] = []`(타입 그대로) |
| T167 ③ · 같은 파일 75 · 76행 | 76행 `NEW_THREE` 끝(`"cataldo.png"` 뒤)에 `, "lamberto.png"`. 75행 끝 "… 116b의 둘." → "… 116b의 둘, 109b2의 하나(람베르토 — 결투 파츠 합성 + 지팡이)." |
| T167 ① · 73행 `RENAMED` · T176 · T198 ⑨ | 고침 0 |
| T866 · `tests/ambient_motion_tests.gd` `BLINK_BOXES` | 붙였을 때만 34행 `"ines.png"` 뒤에 `"lamberto.png": Rect2i(…),` |
| 찍기 · `tests/client_shots.gd` | 43행 뒤에 `["counter-lamberto", "res://data/commissions/story/rite_lamberto.tres"],`. 3행 "의뢰인 서른셋" → "의뢰인 서른넷", "… 116b가 둘을 더했다" → "… 116b가 둘을, 109b2가 하나를 더했다" |
| 찍기 · `tests/run_client_shots.ps1` | 27행 `$count = 34`. 6행 "(33 shots … plan 116b two)" → "(34 shots … plan 116b two, plan 109b2 one)", 7행 "CLIENT SHOTS OK 33" → "34" · "thirty-three" → "thirty-four", 8행 "thirty-three" → "thirty-four"(ASCII · BOM 없음) |

## 작업 목록

차례대로. 완료 확인은 메인의 diff · 파일 읽기, 재기 도구의 판정 줄, check.ps1의 요약이다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기 · 재기**(고치지 않는다 — sonnet 그림 준비 하나, 출력은 파일). ① 가지 `art-109b2`, `git status` 깨끗, 머리 ff7f0a2 또는 C0p, `git log --oneline --first-parent -8`. ② 이 나무와 `C:\godot\bravi-096e2`(`git grep` — 읽기만)에서 8285~8309 · `assets/art/clients/lamberto.png` · `109b2-client` · `blink-lamberto` · `Staff`(`partsclient.ps1` 안) · `HandLineRows` Grep 0. ③ 의뢰인 그림 수(`assets/art/clients/*.png` — 39 기대)와 그 sha256, `assets/art/opponents/lamberto/` 넷 · `lamberto_art.tres`의 sha256. ④ `torso.png`에 칼집 · 칼띠 · 칼자루가 있는가(눈 — sonnet, 한 줄). ⑤ **고치기 전 도구**로 G02 바르톨로 오버레이 `final.png`와 람베르토 오버레이 없는 `base.png`를 두 번씩 돌린 sha256(8288의 바이트 같음 바탕). ⑥ 판 S0: 람베르토 `base.png`의 report(s · 파츠마다 화소 배율 · 틀 여유)와 `clientmeasure.ps1 -Pal`의 Fh · Fw · 얼굴 상자, 두 주먹 덩이의 가운데 y, 어깨선 행. ⑦ 같은 s로 칼날 폭 · 칼자루 폭(`sword.png`), 주먹 세로, 주먹 안 칼자루 축의 손 좌표(`Grip` 시안). ⑧ `head.png` 표정 요소와 E · N_mid · 눈썹 들림(INFO). ⑨ 눈 점 지름 · 눈 상자 어림(8295). ⑩ `check.ps1 -Turn arttools -DryRun` | `%TEMP%\bravi-109b2\task0.md` | 열 답이 기록에 있다. ④가 "있음"이면 멈춤(멈춤 조건 ③). ⑥에서 주먹 가운데 y > 590이면 멈춤 조건 ②, Fh가 140~220 밖이면 넘김 + 판 물음(8288 ④), ⑨로 깜빡임을 돌릴지(8295a)가 정해진다 |
| 1 | **도구 고침**(구현자 Sonnet — Edit로만, 다시 읽지 않기, 세션 폴더 밖이라 고칠 범위를 한 번 Read, `partsclient.ps1` 한 파일). 8288 ①~③(`Fit` 없음). 머리 주석 1~6행에 "109b2: optional keys, Staff, HandLineRows" 한 줄 | `docs/style/tools/partsclient.ps1` | 8288의 바이트 같음 — 작업 0 ⑤의 세 해시가 고친 도구에서 같다(sonnet이 돌림 — 판정 줄만). ASCII Grep 0. 저장소 `git status`에 이 파일만 |
| 2 | **오버레이와 판 S1**(0장). sonnet이 `docs/style/samples/109b2-client-lamberto-overlay.psd1`(ASCII — `LineSeed`는 `head.png` 눈썹 선, `FaceTop` · `FaceBottom`은 ⑥의 값을 머리 좌표로, `HandLineRows`는 ⑦의 주먹 행, `Staff`는 8289 시안, `Brows` · `Mouth` · `Paper` · `EraseRects` 없음)를 쓰고 `-Out %TEMP%\bravi-109b2\c\`로 돌려 8292를 잰다. 걸리면 오버레이 값만 고쳐 다시(세 번까지 — 넘으면 멈춤 조건 ②). 통과하면 8293의 두 눈 확인(새 에이전트 둘) | 오버레이 하나, `c\base.png` · `final.png` · `report.txt` · `measure-S1.txt` · `board-S1.png` | 8292 굳은 줄 전부 PASS(넘김은 Fh · 8290 INFO 줄만), 블라인드가 무기로 안 읽음, 뜻을 알려 준 물음의 "다른 곳"이 지팡이뿐. 같은 입력 두 번 같은 해시 |
| 3 | **C1 커밋** — 도구 · 오버레이 · 명세 "계획 109b2의 줄" · 바이블 4절 구절(8299). Godot 0 | — | `git status` 깨끗 |
| 4 | **판 109b2 띄움**(8294) | `%TEMP%\bravi-109b2\board-109b2.html` | 띄운 기록이 `task0.md` 끝에 |
| 5 | **그림을 게임에** · **감은 눈**(8295). `final.png` → `assets/art/clients/lamberto.png`(작업 2의 해시와 같음). W1 → W2(→ W3). 붙이면 덮개 · 장 · MANIFEST blink 줄. MANIFEST 그림 줄 · GENERATION "### 계획 109b2"(8299) | 위 파일 | 해시 대조. 다른 의뢰인 서른아홉 · 람베르토 파츠의 해시가 작업 0 ③과 같다. `-Verify` 세 값 0, W2 "붙임"(아니면 없음과 까닭) |
| 6 | **데이터 · 테스트**(구현자 Sonnet — Edit로만, 다시 읽지 않기, 고칠 범위를 한 번 Read, 새 이름 Grep). 8296의 세 줄(지시문에 `load_steps=11` · 새 9행 · id `8_portrait` · "`stage =` 줄 바로 다음"을 못박음)과 "테스트" 절의 표 | `data/commissions/story/rite_lamberto.tres`, `tests/counter_art_tests.gd` · `ambient_motion_tests.gd`(붙였을 때) · `client_shots.gd` · `run_client_shots.ps1` | 의뢰 diff 세 줄, 1행을 메인이 `load_steps=11 format=3`으로 Grep, `8_portrait`가 파일 안에 둘(정의 · 쓰임). 테스트 diff가 표 · 주석 · 찍기 줄뿐. `run_client_shots.ps1` ASCII · BOM 없음. `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `tests/golden/` diff 0 |
| 7 | **V1 → `.import` 봄 → V2(S5) → V3 `-Full` → C2 커밋**("확인" 절). V3 뒤에 트리를 고치면 V3를 다시 | — | "확인" 절의 기대 요약. C2 트리 = V3가 OK를 낸 트리 |
| 8 | **문서 → C3 커밋 → 멈춤**("커밋" 절 C3). 다음 곁 계획은 사용자가 고른다(119b · 114b2 · 109b4 · G06b · 판 109b2의 답이 부르면 109b2b) | 문서 | 10장 형식의 보고. `git status` 깨끗 |

## 확인(결정 8297)

명령은 모두 `C:\godot\bravi-arttools`에서, 매 명령 앞에 `$env:BRAVI_CHECK_FG_SEC='480'`, check.ps1은 전경(PowerShell timeout 600000)이고 요약만 읽는다.

- **작업 0 ⑩**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -DryRun` → Godot 0, `check:` 줄의 바탕(k1-75627a0)과 바뀐 경로.
- **V1**(작업 6 뒤): `… check.ps1 -Turn arttools -Budget 300` → 기대: `import: OK`, 고른 테스트 ALL PASS(`counter_art_tests`(T77 · T167 · T176) · `stage6_tests`(T198 ⑨) · `ambient_motion_tests`(T866 · T875) · 의뢰 폴더를 읽는 테스트 — 수는 그 실행의 고름 줄 그대로), 걷기 골든 SAME, UI SAME, `CHECK: OK`. `PARTIAL`이면 같은 명령을 다시. 끝나면 `git status`로 새 `.import`(그림 · 감은 눈 장)를 보고 `uid=` · `mipmaps/generate=false`를 Grep(`assets/art/clients/cataldo.png.import`와 같은 꼴).
- **V2 = 판 S5**(v1.1 — playtester 대신 **verifier**: 자리 · 크기는 T77이 헤드리스로 단정하니 `RESULT:` 줄과 `portrait,` 줄 수만 받는다. 눈 물음은 S1의 카운터 합성이 본다): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 이름을 넘긴다. verifier는 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_client_shots.ps1 -Shots %TEMP%\bravi-109b2\shots`를 한 번 돌려 "판" 절 S5를 본다. 끝나면(실패해도) `-Release`. `sleep` 폴링 없음. `RESULT:`가 실패면 C2 전에 고친다(찍기 표 · 데이터 안). 창을 못 띄우면(차례 · 환경) 막지 않고 BACKLOG 109b2-n에 116b-6과 함께 적는다.
- **V3**(C2 직전, `.import`가 든 트리): `… check.ps1 -Turn arttools -Full -Budget 300`을 OK까지(PARTIAL이면 다시) → 기대: 테스트 ALL PASS(수는 k1-75627a0와 같음 — 새 ID 0) · 스모크 · 카운터 · 걷기 골든 SAME · 상대 · 패턴 · UI SAME · `CHECK: OK`. C3는 문서만이라 더 돌리지 않는다.
- 다르면: 테스트 FAIL은 `fail:` 줄과 `logs:`의 걸음 로그로 좁혀 그림 · 데이터 · 테스트 표 안에서 고친다. 골든 · UI가 다르면 멈춘다(그림은 걷기 · UI 장에 닿지 않아야 한다).

## 멈춤 조건(메인이 대신 받지 않고 사용자에게 선택창으로 묻는다)

1. **생성이 필요해짐** — 지팡이 쥔 손이 파츠로 안 서거나(주먹이 쥔 것으로 끝내 안 읽힘), 판 109b2의 답이 얼굴 · 몸을 바꾸라 할 때. 상한 0장이라 메인은 돌리지 않는다. 물음: 몫을 줄지(119b의 4에서 당길지) / 이대로 넣을지 / 그림 없이 둘지.
2. **자를 못 넘는 장** — 8292의 굳은 줄(ⓐ ⓑ ⓒ ⓔ ⓕ ⓖ · 틀 · 카운터 윗선 · 얼굴 상자)이 오버레이 고침 세 번 뒤에도 걸리거나, 블라인드가 든 것을 무기로 읽을 때. 메인이 넘김으로 받지 않는다(넘김은 Fh와 8290의 INFO 줄만).
3. **`torso.png`에 칼집 · 칼띠가 있다**(작업 0 ④) — 몸 그대로의 규칙과 의뢰인은 칼을 들지 않는다는 규칙이 부딪힌다. 물음: 오버레이로 덮음 / 그대로.
4. **도구의 바이트 같음이 깨짐**(8288) — 고쳐도 G02 · 기본 합성의 해시가 다르면 C1 없이 멈춘다.
5. **check.ps1이 백그라운드로 넘어가 꺼짐** — 다시 걸지 않고 전경 명령을 그대로 다시 돌린다. 메모리 부족으로 거듭 꺼지면 멈춰 보고한다.
6. 골든 · UI 장이 달라짐(V1 · V3).

## 커밋

- C0p — 계획(메인).
- C1 — `docs/style/tools/partsclient.ps1` · `docs/style/samples/109b2-client-lamberto-overlay.psd1` · `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md`(8299). 생성 0 · Godot 0.
- C2 — `assets/art/clients/lamberto.png` · `blink/lamberto.png`(붙였을 때) · `.import` · 덮개 · `assets/MANIFEST.md` · `docs/style/GENERATION.md` · `rite_lamberto.tres` · 테스트 넷. V3(`-Full`) OK 트리.
- C3 — 문서:
  - `docs/DECISIONS.md` 끝 "계획 109b2" 절 8285~8299(+ 덧줄 · 8300부터 실행 줄 — s · Fh · 지팡이 값 · 오버레이 고침 횟수 · 깜빡임 · V1 · V3 요약 · 합치는 쪽에 알릴 것 · 다음 빈 결정).
  - 보고서 `docs/reports/109b2-lamberto-client-portrait.md`(4번에 메인이 대신 고른 것과 판 109b2의 물음).
  - `docs/rules/commissions.md` 16행 — 표 칸 끝(마지막 ` |` 앞)에 " 계획 109b2가 람베르토(결투 파츠 합성)를 더해 그림 마흔 — `NO_PORTRAIT`는 비었다." 한 문장(덧붙임만).
  - `docs/HANDOFF_BOARDS.md` — 판 109b2(물음 넷 · 기본값 · HTML 경로).
  - `docs/BACKLOG.md` — 109b-10을 취소선 + "닫음: 109b2", G02-1을 닫음(람베르토 — 자리 칸이 tres에 있는 상대로 돌았다, 손 굵기 행을 열쇠로 — 8288 ②), 새 줄 `109b2-n`(넘긴 줄 · 깜빡임 없음이면 그 까닭 · V2를 못 돌렸으면 116b-6과 함께 · 합칠 때 달 것).
  - `docs/PROGRESS.md` 끝, 이 곁 세션 폴더의 `docs/HANDOFF.md` 그림 곁 문단("109b2 끝 · 가지 `art-109b2` 끝 커밋 · 합칠 수 있음 · 판 109b2 열림").
  - `CLAUDE.md` · 로드맵 097 · `act2-faces.md` · `docs/story/`는 고치지 않는다.

## 합치는 쪽에 알릴 것(뼈대 — C3의 HANDOFF 문단과 BACKLOG `109b2-n`에 옮긴다)

- **이 가지가 담는 것**: `art-109b2` = `art-116b`(ff7f0a2 — `art-114b`까지의 곁 계획 전부 + 뼈대 `story-116` ff4034f) + 이 계획의 C0p~C3.
- **겹칠 수 있는 파일** — 메인이 C3 전에 `git -C C:\godot\bravi-096e2 branch --list "story-1*"`로 뼈대의 지금 가지를 보고(읽기만), `git -C C:\godot\bravi-arttools diff --stat ff4034f <뼈대의 지금 가지> -- data/commissions/story/rite_lamberto.tres tests/counter_art_tests.gd tests/ambient_motion_tests.gd tests/client_shots.gd tests/run_client_shots.ps1 assets/MANIFEST.md docs/style/STYLE_SPEC.md docs/STYLE_BIBLE.md docs/style/GENERATION.md docs/rules/commissions.md docs/style/tools/partsclient.ps1`의 결과를 HANDOFF 문단에 한 줄로.
  - `rite_lamberto.tres`: 그림 줄 셋. 뼈대가 이 파일에 ext_resource를 더했으면 `load_steps`를 ext + sub + 1로 다시 세고 id가 겹치지 않게(이 계획은 `8_portrait`). 글 줄은 3방향.
  - `tests/counter_art_tests.gd`: `PORTRAITS`(덧붙임), **`NO_PORTRAIT`는 합친 나무에서 다시 셈**(이 가지는 `[]` — 뼈대가 117 · 118 · 119에서 그림 없이 더한 의뢰는 남긴다), 68 · 71 · 75행 주석은 낱말 단위 3방향, `NEW_THREE`(덧붙임). 줄 번호가 아니라 상수 이름으로.
  - `BLINK_BOXES`(덧붙임), 찍기 수(합친 나무에서 다시 셈).
  - 그림 · 기록 · 명세 · 바이블 · GENERATION · `commissions.md` 16행 — 덧붙임끼리는 두 쪽을 다 남긴다. `partsclient.ps1`은 뼈대가 건드리지 않는다.
- **합칠 때 달 것**(이 계획은 0줄): `CLAUDE.md` 9장의 109b2 끝 표시, 로드맵 097 377행(109b 줄)의 "곁 109b2" 끝 표시, `act2-faces.md` lamberto 줄(BACKLOG 109b-11과 함께), `docs/story/characters.md` 615행의 "그림은 곁 109b를 합칠 때까지 색 도형, 3015" — 노트의 주인(뼈대)이 고친다.
- **글**: 람베르토를 글로 그릴 때 카운터의 그는 맨머리(흰 머리 테) · 짧은 흰 수염 · 바랜 자두빛 입회인 외투 · 칼 없이 짙은 나무 지팡이를 쥔 노인이다.

## 위험

- **R1 얼굴이 작다**(몸통 · 외투가 길면 허리 위 맞춤이 머리를 줄인다 — 바르톨로 Fh 180): → 작업 0 ⑥이 재고, 창 밖이면 넘김, 140 아래면 판 109b2 ②의 물음(맞춤 열쇠는 없다 — 8288 ④). 비는 바꾸지 않는다.
- **R2 지팡이가 칼(칼끝을 아래로 쥔)로 읽힌다**: → 금속 0 · 날밑 0 · 칼날의 1.5배 굵기 · 같은 굵기가 주먹 위로 이어짐 · 띠 줄, 블라인드의 굳은 줄(멈춤 조건 ②).
- **R3 주먹 위 자루가 소매 · 손목과 엉킨다**: → 기울기 · 위로 나온 길이를 오버레이로(세 번까지), 뜻을 알려 준 물음의 이음새 줄.
- **R4 지팡이가 틀(왼쪽 4열)에 닿는다**(칼 손이 틀 가까이 — 맞춤이 팔 끝에 4열을 둔다): → 8290 틀 자, 기울기를 몸 쪽으로.
- **R5 주먹이 앞 띠에 묻힌다**: → 카운터 윗선 자(작업 0 ⑥ — 590을 넘으면 멈춤 조건 ②), S1의 카운터 합성.
- **R6 도구 고침이 G02 출력을 바꾼다**: → 바이트 같음 확인(멈춤 조건 ④).
- **R7 손 굵기 행이 그림 밖**(193행의 40~90): → 8288 ②.
- **R8 베네데토와 섞인다**: → 짧고 짙은 지팡이 · 윗끝 어깨선 아래 · 맨머리 · 자두빛, 짝 줄 첫째.
- **R9 표정이 멍함 · 슬픔으로 읽힌다**(작은 점 눈이 높은 눈썹에서 멀다): → 고치지 않고 판 109b2 ③(8291).
- **R10 깜빡임이 흰 눈썹 · 수염과 겹친다**: → 덮개 둘의 길(바르톨로), 두 번 걸리면 없음.
- **R11 `NO_PORTRAIT`가 비어 T77의 "그림 없으면 도형" 갈래를 데이터가 덮지 않는다**: → 116b · 111b 때도 비었던 적이 있다(68행 "다시 비웠다"). 이 계획은 테스트를 더하지 않는다 — 다음 새 의뢰인이 그림 없이 들어오면 다시 덮인다(BACKLOG에 한 줄 INFO).
- **R12 뼈대와 겹친다**: 위 "합치는 쪽에 알릴 것".

## 되돌리기

- 쉽다. 8285의 되돌리기. 도구 고침은 바이트 같음이라 남겨도 되고, 빼려면 C1의 `partsclient.ps1`만 되돌린다(오버레이가 그 열쇠를 쓰므로 그림을 다시 만들 길은 사라진다).
- 지팡이의 꼴만 바꾸는 것(판 109b2 ①)은 오버레이 값 · 그림 · 감은 눈 장(같은 덮개로 다시 돌림) · MANIFEST sha256을 바꾸는 0장 덧계획.

## 사용자 결정 필요

- **막는 물음 없음.** 생성 0장 · 의뢰인 몫은 건드리지 않는다(남은 4는 119b).
- **판 109b2(막지 않음 — 답이 없으면 이대로)**: ① 지팡이의 꼴(칼 쥐던 손 · 짧고 짙은 나무 · 윗끝 어깨선 아래) ② 얼굴 크기(Fh가 넘김일 때만) ③ 표정 "지켜봄"을 결투 머리 그대로 ④ 그 밖. ① · ②는 0장 덧계획 109b2b, ③ · ④가 얼굴 · 몸을 바꾸라면 몫이 0이라 사용자가 몫을 정한다.
- 멈춤 조건에 걸리면 그때 선택창으로 묻는다(위 절).
- 단계: 9장의 단계를 넘지 않는다(진행 중 ① 2막 로드맵의 곁 계획).
