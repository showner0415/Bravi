# 계획 G06b: 쳐내진 팔 넓히기 ㄱ — 1주차 상대 다섯(브루노 · 로렌초 · 아고스티노 · 베아트리체 · 굴리엘모), 합성이 먼저

- 계획 번호 **G06b** · 버전 **v2** (2026-12-21)
- v2 고침(1회차 검토 tech REVISE): T1 → 8371 도구(좌표 · 어깨 쪽 반평면 · 캔버스 합집합 · 주먹 알파 오프셋 · 지움의 정의 · Deg 0 확인, 새 `joint`는 돌리지 않고 옮기기만) · 작업 1. T2 → 8372 되돌림 줄 · 작업 3(cal PNG 자리 · 교정 중 데이터 꼴 · 지움 · `git status --porcelain` 견줌) · W6. T3 → 8377 M에 상대마다 `parry_later`(M9~M23 · `M = 23`) · 8374 · 작업 1 · 2 · 6 · 8. design 제안 → 8377 INFO `arm_deg` · 8373 ⓒ · 8378 수 줄의 각도 차. 자세한 것은 끝의 "검토 대응".
- 갈래: 곁 갈래 G(그림). 개발 단계는 넘지 않는다 — 4단계 "컷아웃 애니메이션"의 다듬기이고, 판정 · 규칙 · 일정 0줄.
- 작업 폴더 `C:\godot\bravi-arttools` · 가지 `art-G06b`(`art-119b2` c07cef8 위). 결정 번호 8370부터, 확인 차례 이름 `artG06b`.

## 근거

- **사용자 지시(2026-12-21 선택창)**: "G06b 쳐내진 팔 넓히기"(BACKLOG G06-2). 판 G06-1(K1을 손으로 쳐 본 답 · 문턱 0.25 · 보이는 길이 0.225초)은 열린 채로 넓힌다 — 사용자가 알고 골랐다. 맞은 표정은 "각도만"으로 닫혔으니 **팔만**(`head_hit` 0줄).
- **그림 생성**: 장 수 상한 · 몫 없음(질이 될 때까지), 돌리기 전에 메인이 예상 장 수를 알린다. 모델 `gpt-6.3-astra` · 추론 `high` · read-only — `docs/style/tools/run-codex.ps1` 30행이 이미 그렇게 부른다. 눈 판정에 손가락 수 · 주먹 꼴 · 팔과 몸통(소매)의 이음. 같은 사람의 새 그림은 체형 · 옷 · 색 그대로(7344), **기존 조각의 재활용 · 합성이 생성보다 먼저**.
- **G06(결정 7370~7385, 보고서 `docs/reports/G06-hit-face-knocked-arm.md`)**에서 가져오는 것: 칸 `OpponentArt.arm_knocked`(열쇠 `armKnocked`, `arm_arts`에 넣지 않음, 비면 옛 동작 — 7371), 보이는 때(열린 패리 · w ≥ 0.25 · 0.225초, 무장 해제가 앞섬 — 7372), 그림 규칙(주먹은 쥔 채 · 큰 베기의 든 팔과 갈림 · 같은 사람의 띠 · 주먹이 Hand 노드에 붙게 — 7377), 굳은 확인(7378), 눈 판정(7379), 찍기 묶음 M(`fist_d` ≤ 0.3 × 주먹 폭 — 7382). 사용자가 고른 **K1은 칼이 팔 축에서 약 28.5도 누운 꼴**이었고(K3 약 85도는 "또렷"했으나 안 골라짐), 눈 판정은 K1을 "쳐내짐이 약함, 큰 베기 예비와는 안 헷갈림"으로 읽었다(7383). 생성 모델은 부탁한 칼 기울기를 안 따른다(G06-4), 칼이 크게 누운 시트는 `cutarms.ps1`의 'up' 규칙으로 주먹이 안 잘린다(G06-3).
- **코드의 사실**(고치지 않는다):
  - `ArmLayer`(`scripts/duel/arm_layer.gd`)는 `PartArt`(`texture` · `joint` · `units_per_px` · `outline` · `tip`) + `part`뿐이라 **층 하나만 돌릴 칸이 없다**. 회전은 묶음(`ArmArt.rotation_deg`) 하나이고, 묶음을 돌리면 주먹이 Hand 노드에서 떨어진다(`fist_d` — 7384 ⑤).
  - 사람 상대 열일곱의 armUp은 모두 `rotation_deg = 180.0`, 층 셋(`layer_up_sword` part −1 · `tip` 있음 / `layer_up` 3 / `layer_up_fist` 4 · `outline` 있음). 멧돼지(`boar_art.tres`)는 armUp이 없다 — 대상 밖.
  - `OpponentArmArt.build_group`은 층마다 새 Sprite2D · 새 재질을 만든다 → 두 `ArmArt`가 같은 `ArmLayer` 하위 자원을 함께 가리켜도 된다.
- **이 칸을 박아 둔 테스트**: `tests/hit_art_tests.gd` T860 183~191행("바르톨로 말고는 두 칸이 비어 있다"), `tests/ninth_opponent_tests.gd` T185 262~271행 `OTHER_ART_SHA`(아고스티노 · 베아트리체 · 브루노 · 굴리엘모 · 로렌초의 `*_art.tres` 해시가 박힘), 열다섯째~열여덟째 상대 테스트(자노비 · 디아만테 · 람베르토 · 빈첸차의 두 칸 null — 이 계획은 안 건드림), T861 ⑨(칸 없는 그림의 대조군 = 세라피나 · 비운 바르톨로 사본), 찍기 묶음 M(M7 · M8 = 세라피나, `tests/run_feel_shots.ps1` 50행 `M = 8`). 걷기 골든(`tests/event_digest.gd` 159행)은 `opponent_NN.tres`만 해시한다 — 그림 데이터는 안 걸린다.
- **만나는 횟수**(`data/` 안의 `opponent_NN.tres` 참조 수, 가볍게): 03 로렌초 24 · 06 베아트리체 22 · 07 굴리엘모 22 · 02 브루노 20 · 11 로산나 약 19 · 05 아고스티노 18 · 08 코르넬리아 17 · 12 페루초 약 16 · 04 세라피나 11 · 10 바스티아노 7, 13~18은 여섯이 합쳐 약 59.

## 목표와 범위

이 계획이 끝나면 확인되는 것:

1. 브루노(02) · 로렌초(03) · 아고스티노(05) · 베아트리체(06) · 굴리엘모(07)의 **열린 패리 순간**(w ≥ 0.25, 0.225초)에 바르톨로처럼 칼이 쳐내진 팔이 보인다. 찍기 묶음 M에서 다섯 모두 `shown == [armKnocked]` · `fist_d` ≤ 0.3 × 주먹 폭 · 무장 해제가 앞섬.
2. 다섯의 쳐내진 팔은 **먼저 합성(생성 0장)으로** 만든다 — 그 상대의 armUp 소매 · 주먹 층을 그대로 쓰고 칼만 쥔 점에서 돌린 새 PNG(8371). 합성이 눈 판정에 걸린 상대만 생성한다(8375).
3. 쳐내진 팔이 그 상대의 **어떤 예비 동작의 버팀 장과도 같은 동작으로 읽히지 않는다**(원칙 4 — 8373의 견줌 세트, 블라인드 눈 판정).
4. 게임 코드 0줄 — `opponent_view.gd` · `opponent_art.gd` · `opponent_arm_art.gd` · 판정 모두 그대로. 바뀌는 것은 도구 하나 · 값 파일 · 그림 · 상대 그림 데이터 다섯 · 테스트 둘 · 찍기 묶음 M · 문서.
5. 걸음 골든 · UI · 상대 찍기 · 패턴 찍기는 same(쳐내진 팔은 열린 패리 순간에만 보이고 그 장들은 그 순간을 안 찍는다 — G06-5).

**범위 밖**: 바르톨로(K1 그대로 — 교정의 기준으로만 쓴다), 세라피나(04 — T861 ⑨ · 찍기 M7 · M8의 "칸 없는 대조군"이라 대조군을 옮기는 계획에서), 코르넬리아 이하 열(G06c · G06d — 8370), 맞은 표정(`head_hit`), 문턱 0.25 · 길이 0.225초(G06-1 — 사용자 손), 멧돼지.

## 설계 결정

### 8370. 첫 묶음 다섯 — 일찍 · 자주 서는 1주차 상대, 세라피나는 대조군이라 뒤로

- **다섯**: 02 브루노 · 03 로렌초 · 05 아고스티노 · 06 베아트리체 · 07 굴리엘모. 1주차부터 서고, 참조 수가 바르톨로 다음으로 많은 쪽(18~24)이며, 다섯 모두 armUp이 `cutarms.ps1`(장갑 변형 없음)로 잘린 보통의 층 셋이라 합성 도구 하나로 같은 꼴로 다룬다.
- **세라피나를 뺀 까닭**: T861 ⑨와 찍기 M7 · M8이 그녀를 "칸 없는 그림"의 대조군으로 쓴다. 그녀를 채우려면 대조군을 다른 상대로 옮기는 테스트 고침이 함께 가야 해서, 남은 상대를 다 채우는 마지막 묶음의 몫이다.
- **한 계획에 다 넣지 않는 까닭**: 판 G06-1의 답이 K1을 빼거나 문턱을 바꾸면 버리는 양이 줄고, 교정(8372)으로 정한 θ가 다섯에서 서는지 먼저 본 뒤 넓히는 편이 싸다. 한 세션 안에서 끝나는 크기.
- **뒤의 덧계획(제안, 이 계획이 만들지 않음)**: G06c = 08 코르넬리아 · 10 바스티아노 · 11 로산나(장갑 자르개 `cutarms-glove`) · 12 페루초 · 13 마르치아. G06d = 14 우고 · 15 자노비(자노비의 팔은 우고 시트의 색만 옮긴 사본 — `recolor-zanobi.ps1` — 이라 합성 · 생성 하나로 둘) · 16 디아만테 · 17 람베르토 · 18 빈첸차 + 04 세라피나(대조군을 칸을 비운 사본으로 옮김). 열다섯째~열여덟째 테스트의 null 줄은 G06d가 고친다.
- 임시 · 되돌리기 쉬움: 다섯의 `arm_knocked` 칸만 지우면 옛 동작(7371).

### 8371. 합성 C — armUp 소매 · 주먹 그대로, 칼만 쥔 점에서 돌린다(생성 0장)

- **꼴**: 새 `ArmArt` `arm_knocked` = 열쇠 `armKnocked` · `rotation_deg = 180.0`(그 상대 armUp과 같음) · 층 `[layer_knocked_sword, layer_up, layer_up_fist]` — 소매 · 주먹은 **armUp의 하위 자원을 그대로 가리킨다**(새 PNG 0, 같은 사람 7377의 띠는 비 1.00으로 저절로 맞음, 주먹이 armUp과 같은 자리라 Hand에 붙음). 칼 층만 새 PNG `assets/art/opponents/<이름>/arm_knocked_sword.png`(armUp 칼 PNG를 돌린 것, `units_per_px`는 armUp 칼 층과 같음, 새 `joint` · `tip`).
- K1과의 차: K1은 손목이 꺾인 새 주먹이었고 합성은 주먹이 armUp 그대로다. 사용자가 고른 K1이 "칼이 누움"이 주된 읽기였으므로(7383) 칼의 기울기만으로 K1 급의 읽기가 서는지를 바르톨로에서 먼저 잰다(8372).
- **도구 `docs/style/tools/knockarm.ps1`(새 파일, PowerShell · System.Drawing — `propcut.ps1` 314행의 축 돌림 꼴)**:
  - 입력: `-Layout docs/style/tools/knockarm-G06b.psd1 -Only <줄 이름> -Out <폴더>`. 값 파일의 줄마다 `Name` · `Sword`(armUp 칼 PNG) · `SwordJoint` · `SwordTip` · `Fist`(armUp 주먹 PNG) · `FistJoint` · `Deg` · `Sign`(+1 / −1). 값은 그 상대 `*_art.tres`의 `layer_up_sword` · `layer_up_fist`에서 옮긴다(묶음 원점 기준 같은 좌표계 — 두 층의 `units_per_px`가 같은지 도구가 먼저 본다, 다르면 멈춤).
  - **좌표(v2, T1)**: 모든 계산은 칼 PNG의 화소 좌표(x 오른쪽 · y 아래)에서 한다. **팔 축의 방향** `u` = (`SwordJoint` − `SwordTip`)의 단위 벡터(칼끝 → 칼 층 관절, 곧 어깨 쪽 — 예: 브루노 칼 PNG에서 쥔 점 약 y 616 · joint y 907이면 `u`는 대략 +y지만 도구는 +y를 가정하지 않고 이 벡터만 쓴다). 소매 · 주먹은 돌지 않으므로 `u`는 돌린 뒤에도 원래의 것을 쓴다.
  - **주먹 알파를 칼 좌표로**: 주먹 PNG의 화소 q는 칼 PNG의 q + (`SwordJoint` − `FistJoint`)에 놓인다(두 층이 묶음 원점 = 각자의 `joint`에서 겹치므로). 이 오프셋은 반올림한 정수, 캔버스를 넓힌 뒤에는 넓힌 만큼(아래 `o`)을 더해 같은 자리에 겹친다. 주먹 알파는 알파 > 0인 화소의 집합.
  - **쥔 점(축) P**: 칼의 가운데 선(칼끝 `tip`에서 칼 알파의 가장 먼 아래 끝까지) 위에서 주먹 알파 무게중심(위 오프셋으로 옮긴 것)에 가장 가까운 점.
  - **돌림과 캔버스**: 칼 PNG를 P에 대해 `Sign × Deg`도 돌린다(고품질 보간). 새 캔버스 = **원 캔버스(0, 0, W, H)와 돌린 알파 상자의 합집합**, 넓힌 만큼의 정수 오프셋 `o` = (max(0, −상자 최소 x의 내림), max(0, −상자 최소 y의 내림)). 원 화소 · P · 주먹 알파는 모두 `o`만큼 옮긴 자리에 놓인다. `Deg = 0`이면 돌림을 건너뛰고(보간 없이 원 화소 복사) 캔버스는 원 캔버스 그대로 · `o` = (0, 0).
  - **자루 끝 지움**: 다음을 모두 만족하는 출력 화소 p를 투명으로 — ① 돌린 칼의 알파 > 0, ② **어깨 쪽 반평면** (p − P′)·`u` > 0(P′ = P + `o`), ③ 주먹 알파 밖, ④ **원 칼(돌리기 전, `o`만큼 옮긴 것)이 그 자리에서 알파 0** — 곧 돌린 뒤 새로 어깨 쪽에 들어간 화소만(armUp에서 이미 보이던 자루 끝은 그대로 둔다, 손잡이 끝이 소맷부리 옆으로 새로 삐져나오지 않게). `Deg = 0`이면 ④가 늘 거짓이라 **지움 0**이 정의로 선다. 지운 화소 수를 적는다.
  - 출력: PNG 하나(`<Out>\arm_knocked_sword.png`) + 줄 `knock,<Name>,deg=,sign=,pivot=,offset=,size=,joint=,tip=,pommel_erased=,blobs=,holes=`. **새 `joint` = 원 `SwordJoint` + `o`**(돌리지 않는다 — 소매 · 주먹이 돌지 않으니 칼 층의 관절도 묶음 원점에 그대로 있어야 P가 주먹 안에 남는다. v1의 "같은 변환으로 옮긴 자리"는 칼을 주먹에서 떼어 놓았다), **새 `tip`** = P′ + R(`Sign × Deg`)·(`SwordTip` + `o` − P′)(돌린 칼끝).
  - 자체 확인(작업 1의 완료 확인): `Deg = 0`이면 출력 PNG가 입력과 크기 · 화소가 같고, `offset=(0,0)` · `joint` = `SwordJoint` · `tip` = `SwordTip` · `pommel_erased=0`. 덧으로 `Deg = 30`에서 `joint` = `SwordJoint` + `o`인지, `tip`과 P′ 사이 거리가 돌리기 전과 1px 안에서 같은지.
- **버린 길**: `ArmLayer`에 층 회전 칸을 더함(`opponent_arm_art.gd` · `arm_layer.gd` 코드 — 이 계획의 "코드 0줄"을 깬다), 묶음 `rotation_deg`만 바꿈(주먹이 Hand에서 떨어짐 · 소매까지 같이 돌아 armUp과 다를 바 없음 — 지금의 "각도만"과 가까움).

### 8372. θ와 쪽은 바르톨로에서 한 번 정한다(교정 — 넣지 않음)

- 바르톨로 armUp으로 합성 둘을 만든다: `cal30`(Deg 30 — K1 실측 28.5) · `cal45`(Deg 45). `Sign`은 게임 화면에서 칼끝이 K1의 M4 장과 같은 쪽(몸 바깥)에 오는 부호 — 찍기 M 줄의 새 INFO 칸 `tip_dx`(화면에서 칼끝 x − 주먹 가운데 x, 8377)의 부호가 K1과 같은 쪽.
- 교정 장은 `bartolo_art.tres`의 `arm_knocked` 층을 **작업 중에만** 바꿔 찍고 되돌린다 — 교정 PNG의 자리 · 교정 중 데이터의 꼴 · 지움 · 되돌림 확인(`git status --porcelain`이 작업 3 앞과 같음)은 작업 3(v2, T2). 바르톨로는 K1 그대로 남는다.
- **고르는 줄**(블라인드 눈 판정 8374의 ①②): 둘 다 ① "바깥으로 쳐내짐"이 K1과 같거나 더 또렷하고 ② 바르톨로의 어느 예비 버팀과도 같은 동작으로 안 읽히면 **30**(사용자가 고른 K1에 가까운 쪽). 30만 걸리면 45. 둘 다 ①에서 K1보다 약하거나 ②에 걸리면 **합성 길을 닫고** 다섯 모두 생성 갈래(8375)로 간다 — 메인이 예상 장 수(다섯 × 1)를 알린 뒤.
- 정한 θ · Sign은 다섯에 같게 쓴다(상대마다 다시 고르지 않는다 — 판 G06b-2가 묻는다).

### 8373. 원칙 4 — 상대마다 견줄 장

쳐내진 팔은 회수(빈틈)에 보인다. 이것이 예비 동작으로 읽히면 플레이어가 빈틈에 막기를 쥔다. 합성은 소매 · 주먹이 armUp(든 팔) 그대로라 **든 팔을 쓰는 예비 동작**이 가장 가까운 실루엣이다.

- **견줌 세트(상대마다)**: ⓐ `tests/run_opponent_shots.ps1 -Opponent res://data/opponents/opponent_NN.tres -Shots %TEMP%\bravi-G06b\opp\NN`의 `*-hold` 장 모두(멀리 `*-hold-far`는 뺌 — 교전 간격에서 견준다; 로렌초처럼 덧장 `dive-hold`가 붙는 상대는 그것까지). ⓑ 그 상대의 고유 검술 · 버릇의 예비 버팀 — `tests/run_pattern_shots.ps1 -Only opponent_NN -Tier last -Shots %TEMP%\bravi-G06b\pat\NN`의 교전(`-engage`) 장 가운데 예비 동작인 장. ⓒ 이 가운데 **예비 자세의 팔 그림이 armUp인 것**을 그림 준비가 데이터에서 골라 따로 표시한다(그 상대 공격의 `tell_pose` → `arm_art`를 Grep, 목록은 `%TEMP%\bravi-G06b\set-NN.txt` — 장 이름마다 그 공격의 `hold_arm_deg`를 함께 적는다, 8378 각도 차).
- 눈 판정 물음 ②가 이 세트 전부와 견준다(8374). 하나라도 "같은 동작"이면 그 상대의 합성은 걸린다.

### 8374. 눈 판정 — 블라인드, 새 sonnet, 판마다 하나

- **받는 장**(이름 가림, 상대 이름 대신 A~E): 그 상대의 M 찍기 parry 첫 장(넣은 것) · 0.3초 뒤 장(M의 `parry_later` 줄 — 8377, v2 T3) · 지금(작업 2의 기준 찍기 — 칸 없음) · 견줌 세트(8373) · 바르톨로 K1의 M4 장(기준). 게임 크기와 3배 자른 장(주먹 둘레 · 소맷부리 둘레).
- **물음**: ① 칼이 몸 바깥으로 쳐내졌다로 읽히는가 — 또렷 / K1과 같음 / K1보다 약함 / 아니오. ② 견줌 세트의 어느 장과 같은 동작(칼을 들어 치려 함)으로 읽히는가 — 없음 / 장 이름. ③ **손가락**: 보이는 손가락 수와 펴진 손가락이 있는가, **주먹 꼴**: 쥔 주먹인가(펴진 손은 무장 해제 1/2의 "손이 풀렸다"로 읽힘 — R04). ④ **팔과 몸통의 이음**: 소매가 어깨에서 떨어져 보이거나 몸통과 겹쳐 튀는 곳. ⑤ 칼과 주먹: 손잡이 끝이 주먹 아래 · 소맷부리 옆으로 삐져나오는가, 날밑(컵)이 주먹을 파고들거나 떠 보이는가, 칼이 주먹을 지나지 않고 옆에 붙어 보이는가. ⑥ 붙인 티: 칼날 선의 번짐 · 계단 · 굵기가 armUp 칼과 다름.
- **통과**: ① 또렷 또는 K1과 같음, ② 없음, ③ 쥔 주먹 · 펴진 손가락 0, ④⑤⑥ 없음. 걸린 줄은 판에 그대로 붙인다.
- 수의 자(7378 ⓑ 덩이 1 · 구멍 0, ⓒ `tip`이 주먹에서 가장 먼 불투명 화소, 찍기 `fist_d`)는 눈 판정 뒤의 덧 근거다(109b3-2 · 8238의 차례 — 자가 넘어도 눈이 걸면 안 받는다).

### 8375. 생성 갈래 — 합성이 걸린 상대만

- 넣는 그림 `docs/style/basis/<이름>-arms.png`(그 상대의 armUp을 자른 원 시트), 프롬프트 `docs/style/prompts/G06b-<이름>-arm<n>.txt` = G06 `G06-bartolo-arm1.txt`의 꼴(시트의 소매 · 소맷부리 · 주먹 · 칼 · 색 · 선 · 바탕 그대로, 세 팔을 첫째 팔 자리의 팔 **하나**로) + **G06-4대로 각도 숫자 대신 꼴로**: "the blade has been knocked outward: it leans away from the arm axis so that arm and blade make a narrow V, the cup stays above the fist; the fingers stay closed tightly around the grip". 걸린 줄(8374 ③~⑤)이 있으면 그것을 막는 한 줄을 더한다. `Do not add`는 G06과 같다.
- 호출: `run-codex.ps1 -Plan G06b -G <이름> -Name arm<n> -Images <넣는 그림>`(스크립트가 `gpt-6.3-astra` · `model_reasoning_effort=high` · read-only를 붙임 — 호출 전에 `-DryRun`으로 명령 줄을 본다). 프롬프트 파일은 호출 전에 커밋한다. **호출마다 그 앞에** 메인이 사용자에게 한 줄로 알린다("이번 1장 — <이름> arm<n>, 이 계획에서 쓴 장 n, 모델 `gpt-6.3-astra` · 추론 `high`"), `%TEMP%\bravi-G06b\gen-log.md`에 먼저 적는다.
- 자르기 · 재기는 G06 7377 · 7378 그대로: `cutarms.ps1 -Sheet <생성 장> -Layout docs/style/tools/cutarms-G06b-<이름>.psd1`(`Kind = 'up'`, `File = 'arm_knocked'`) → 조각 셋, 같은 사람의 띠(소매 · 주먹 ±10%, 선 ±15%, 어깨 → 주먹 ±15% — 벗어나면 값 파일 `K`), `outline.ps1`로 주먹 윤곽, `rotation_deg`는 어깨 → 주먹 벡터가 Arm +y에 서게. 칼이 크게 누워 'up' 규칙으로 주먹이 안 잘리면 G06에서 되돌린 `FistBox` 덧칸을 다시 붙인다(BACKLOG G06-3, 결정 7385의 길 — 새 칸이 없으면 옛 출력 그대로, 해시 같음을 확인).
- **장 수**: 상한 없음. 다시는 눈 판정 줄을 막는 한 줄을 더해 같은 꼴로. **멈춤 한 줄**: 같은 상대에서 다시 셋째까지 원칙 4(②)에 걸리면 메인은 그 상대의 칸을 비운 채 닫고 G06c로 넘긴다(판에 걸린 장과 줄을 올린다 — 사용자가 더 돌릴지 고름). 이것은 장 수 상한이 아니라 같은 실패를 되풀이하지 않는 줄이다.
- 기록: 생성한 장 모두 `docs/style/GENERATION.md` "### 계획 G06b"(씀 · 버림 · 호출 · 입력 해시 · 버린 까닭), 쓴 원본은 `docs/style/basis/<이름>-arms-knocked.png` + `basis/README.md` 한 줄.

**예상 장 수**(메인이 작업 3 앞에서 사용자에게 알리는 값):

| 상대 | 합성(생성 0) 예상 | 걸리면 생성 예상 |
|---|---|---|
| 02 브루노 | 섬 | 1~2 |
| 03 로렌초 | 섬 | 1~2 |
| 05 아고스티노 | 섬 | 1~2 |
| 06 베아트리체 | 섬 | 1~2 |
| 07 굴리엘모 | 섬 | 1~2 |
| 계 | **0장** | 최악 10장 안팎(교정에서 합성 길이 닫히면 처음부터 5장) |

### 8376. 데이터의 꼴(합성 상대 · `<이름>_art.tres` 하나마다)

- `[ext_resource type="Texture2D" path="res://assets/art/opponents/<이름>/arm_knocked_sword.png" id="<빈 번호>_knocked_sword"]` 하나(빈 id는 그 파일에서 Grep).
- `[sub_resource ... id="layer_knocked_sword"]` — `texture` 위 자원 · `joint` · `tip`은 도구 줄 · `units_per_px`는 그 파일 `layer_up_sword`와 같음 · `part = -1`.
- `[sub_resource ... id="arm_knocked"]` — `key = &"armKnocked"` · `rotation_deg = 180.0` · `layers = [SubResource("layer_knocked_sword"), SubResource("layer_up"), SubResource("layer_up_fist")]`. 세 하위 자원은 `arm_aim` 뒤 · `[resource]` 앞.
- `[resource]`에 `arm_knocked = SubResource("arm_knocked")` 한 줄. 머리줄 `load_steps`를 +3(ext 하나 · sub 둘).
- 새 PNG의 `.import`는 그 상대 `arm_up_sword.png.import`와 `[params]`가 같다(`mipmaps/generate=true` — 7384 ⑥).
- 생성 상대는 바르톨로의 꼴(층 셋 모두 새 PNG, `rotation_deg`는 잰 값).

### 8377. 테스트와 찍기

- **T860 넓힘**(`tests/hit_art_tests.gd` 141~192행): 상수 `KNOCKED_STEMS := ["opponent_01", "opponent_02", "opponent_03", "opponent_05", "opponent_06", "opponent_07"]`. 이 상대들은 지금 바르톨로에 하는 `arm_knocked` 검사(열쇠 · `arm_arts`에 없음 · `arm_arts.size() == 3` · 층 part `[-1, 3, 4]` · 주먹 층 `outline` · 칼 층 `tip`)를 같게 받고, 덧줄 둘: 칼 층의 텍스처가 그 상대 폴더(`res://assets/art/opponents/<이름>/`) 안, 칼 층 `units_per_px`가 그 상대 armUp 칼 층과 같음(합성) 또는 소매 층과 같음(생성). 나머지 상대(빌린 몸 제외 — 지금 줄 189~190 그대로)는 두 칸 null. **모든 상대의 `head_hit`이 null**(7383 — 각도만으로 닫힘)을 한 줄 더한다. 실패 글의 "(시범 한 명)"은 "(G06b 다섯 + 바르톨로)"로.
- **T185**(`tests/ninth_opponent_tests.gd` 263 · 265 · 266 · 268 · 269행): 아고스티노 · 베아트리체 · 브루노 · 굴리엘모 · 로렌초의 해시를 새 파일 값으로. 다른 줄 0.
- **T861**: 0줄(⑨의 대조군 세라피나 · 비운 바르톨로 사본은 그대로 선다).
- **찍기 묶음 M**(`tests/feel_shots.gd` 174~177행 · 7행 머리 주석, `tests/run_feel_shots.ps1` 10행 · 50행): 기존 여덟 뒤에 상대마다 셋(v2, T3 — 바르톨로 M4~M6과 같은 셋) — `M9-bruno-parry`(`opponent_02`, `parry`) · `M10-bruno-parry-0.3s`(`parry_later`) · `M11-bruno-parry-disarm`(`parry_disarm`) · M12~M14 로렌초(03) · M15~M17 아고스티노(05) · M18~M20 베아트리체(06) · M21~M23 굴리엘모(07). `$counts` `M = 8` → `23`, `run_feel_shots.ps1` 10행 주석 · `feel_shots.gd` 7행 머리 주석의 수도 23으로. `parry_later` 줄은 판정 줄 그대로 "0.3초 뒤 쳐내진 팔이 빠지고 그 앞의 그림으로"(`shown == groups_before`)를 본다 — 눈 판정 8374의 "0.3초 뒤 장"이 이 줄의 장이다. 줄 끝에 INFO 칸 둘 — `tip_dx=%.1f`(칸이 있을 때 칼 층 `tip`의 전역 x − 주먹 가운데 전역 x, 없으면 0 — 8372의 쪽 맞춤), `arm_deg=%.1f`(그 장의 `Torso/Arm` `rotation_degrees` — `contact_tests.gd` 407행과 같은 값, 8378 수 줄의 각도 차에 씀). 둘 다 판정에 안 쓴다. 판정 줄(`_pose_m`)은 그대로라 칸이 비면 "지금"의 줄로 PASS한다.
- **바뀌지 않는 것**(기대): `tests/run_tests.gd` · `impact.psd1` 0줄(`hit_art_tests`는 이미 들어 있다 — 작업 0에서 Grep으로 확인, 빠졌으면 `hand-art-data`의 `Tests`에 넣는다), 둘째 · 셋째 · 다섯째 · 여섯째 · 일곱째 상대 테스트(그들은 `arm_arts`만 바르톨로와 견준다 — 작업 0에서 그 파일들에 `get_files` · 폴더 안 PNG 수를 세는 줄이 없는지 Grep, 있으면 그 줄을 이 목록에 더한다), `tests/opponent_art_tests.gd`의 MANIFEST 대조는 새 PNG마다 MANIFEST 줄이 있으면 선다.

### 8378. 판 G06b(막지 않음) · 기록 · 뼈대에 알릴 것

- **판**: 메인이 `%TEMP%\bravi-G06b\board-G06b.html` 한 장을 `start`로 띄운다(메인은 장을 Read하지 않는다). 맨 위 줄 = 교정(바르톨로 K1 · cal30 · cal45 · 큰 베기 버팀, 고른 θ와 까닭). 그 아래 상대마다 한 줄: 지금(칸 없음) · 넣은 것(M parry 첫 장 · 0.3초 뒤) · 3배 자른 장 · armUp 예비 버팀 장(8373 ⓒ) · 눈 판정 줄 · 수 줄(`fist_d` · `tip_dx` · 지운 화소 · **각도 차** — 8373 ⓒ로 고른 armUp 예비 버팀마다 그 공격의 `hold_arm_deg`(데이터 — 그림 준비가 `set-NN.txt`에 함께 적음)와 M parry 줄 `arm_deg`의 차 |Δ|, 가장 작은 것을 한 칸에. W1 "각도가 다르다"의 숫자 근거이고 판정에는 안 쓴다(v2, design 제안)) · 합성 / 생성 n장.
- **선택창 물음**(기본값 = 넣은 그대로, 계획은 답을 기다리지 않고 닫는다): G06b-1 다섯의 쳐내진 팔 — 이대로 / 상대를 골라 빼기(이름) / 모두 빼기. G06b-2 칼의 기울기 — 이대로 / 더 눕히기(45) / 덜(20). G06b-3 다음 넓히기 — G06c 바로 / 판 G06-1을 손으로 쳐 본 뒤. 답은 데이터 몇 줄의 덧계획(G06b2)이나 칸 지우기로 받는다.
- **문서(C3)**: `docs/DECISIONS.md` 8370~(실행에서 생긴 것은 뒤 번호), `docs/BACKLOG.md` G06-2 줄에 "G06b — 다섯 넣음, 남은 열은 G06c · G06d" + 새 `G06b-n`(걸린 것 · 미룬 것), `assets/MANIFEST.md` 새 PNG마다 한 줄(출처 = 그 상대 `arm_up_sword.png` + `knockarm.ps1` + `knockarm-G06b.psd1`의 줄 + θ · Sign · sha256 · 관절 · 단위, 생성 상대는 G06 7381의 꼴), `docs/STYLE_BIBLE.md` 5절 따로 그린 팔의 쓰임 줄(G06이 넣은 "열린 패리 직후" 줄)에 "합성 — armUp 칼을 쥔 점에서 θ 돌림, 계획 G06b" 한 줄(Grep `ArmKnocked`로 자리), `docs/PROGRESS.md` 끝, `docs/HANDOFF.md` G 문단, `docs/HANDOFF_BOARDS.md` 판 G06b, 보고서 `docs/reports/G06b-knocked-arm-rollout.md`.
- **뼈대 세션에 알릴 것**(게임 파일 0 · 알림만): ① 상대 다섯의 `*_art.tres`에 `arm_knocked` 하위 자원 둘 · ext 하나 · `load_steps` — 뼈대가 같은 파일을 고친 가지와 합칠 때 그 줄들이 겹칠 수 있다. ② T185 `OTHER_ART_SHA` 다섯 줄이 바뀐다 — 뼈대 쪽이 같은 그림 데이터를 고치면 합친 뒤 해시를 다시 세야 한다. ③ T860은 `KNOCKED_STEMS` 밖의 새 상대를 null로 본다 — 새 상대(19~)는 칸을 비워 두면 0줄.

## 작업 목록

일손: 도구 · 테스트 · 데이터는 Sonnet 구현자(Edit로만, 다시 읽지 않음, 작업 폴더 밖 경로 금지), 그림 만들기 · 재기는 판마다 새 `sonnet` 그림 준비(재기 출력은 `%TEMP%\bravi-G06b\measure-<판>.txt`, 돌려주는 것은 판정 줄만), 눈 판정도 새 `sonnet`, 창 찍기는 verifier(메인이 먼저 `tests/wait_turn.ps1 -Name artG06b -MaxWaitSec 0`을 백그라운드로 걸고 TURN 뒤에 넘김, 끝나면 실패해도 `-Release`). 메인은 이미지를 Read하지 않는다. 모든 경로는 `C:\godot\bravi-arttools` 기준 절대 경로로 넘긴다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | 바탕(메인) | 가지 · `git status` · Grep: T185 다섯 줄 · T860 183~191행 · `$counts` M · 다섯 `*_art.tres`의 `load_steps` · 빈 ext id(다섯 + 교정용 `bartolo_art.tres` — 작업 3 ⓒ) · `impact.psd1`의 `hit_art_tests` · 8377 "바뀌지 않는 것"의 `get_files` 줄 | `%TEMP%\bravi-G06b\base.txt`에 줄 번호 · 값. 가지가 c07cef8 위이고 깨끗 |
| 1 | C1 도구 · 찍기 틀(구현자) | 새 `docs/style/tools/knockarm.ps1` · `docs/style/tools/knockarm-G06b.psd1`(줄 일곱: bartolo-cal30 · bartolo-cal45 · 다섯 — 다섯의 `Deg` · `Sign`은 작업 3 뒤에 채움), `tests/feel_shots.gd`(M9~M23 — 상대마다 parry · parry_later · parry_disarm · INFO `tip_dx` · `arm_deg`, 7행 주석), `tests/run_feel_shots.ps1`(10행 주석 · 50행 `M = 23`) | `knockarm.ps1`를 바르톨로 줄 `Deg = 0`으로 돌려 8371 "자체 확인" 그대로(출력 크기 · 화소 = 입력, `offset=(0,0)` · joint · tip 그대로 · `pommel_erased=0`), 덧으로 `Deg = 30`의 `joint` = `SwordJoint` + `o` · 칼끝 거리 1px 안. 출력은 `%TEMP%\bravi-G06b\selftest\`(저장소 밖). `check.ps1 -Turn artG06b -Budget 300` OK(바뀐 테스트 파일의 파싱 · 빠른 층) |
| 2 | 기준 찍기 "지금"(verifier) | `run_feel_shots.ps1 -Group M -Shots %TEMP%\bravi-G06b\shots\r0` | `RESULT: OK` 23줄 PASS(다섯은 칸이 없어 "지금"의 줄), M4 바르톨로 `tip_dx` 부호 기록 |
| 3 | 교정(그림 준비 → 구현자 → verifier → 눈 판정 → 되돌림) | **(v2, T2)** ⓐ 시작 전 메인이 `git status --porcelain`을 `base.txt`의 `status-before-3` 칸에 적는다. ⓑ 그림 준비: `knockarm.ps1 -Only bartolo-cal30 -Out %TEMP%\bravi-G06b\cal30`(cal45도 같게) → 나온 `arm_knocked_sword.png`를 `assets/art/opponents/bartolo/_cal30_sword.png` · `_cal45_sword.png`로 복사(ext_resource가 가리키려면 res:// 안이어야 한다. `.import`는 찍기의 `--import`가 그 옆에 만든다). ⓒ 구현자 — 교정 중 `bartolo_art.tres`의 꼴(8376과 같은 꼴): ext 한 줄 `[ext_resource type="Texture2D" path="res://assets/art/opponents/bartolo/_cal30_sword.png" id="30_cal"]`(빈 id는 작업 0의 Grep — 지금 27~29 다음), `load_steps` 57 → 58, `layer_knocked_sword`의 `texture = ExtResource("30_cal")` · `joint` · `tip`은 cal30 도구 줄 · `units_per_px`는 `layer_up_sword`의 값, `arm_knocked`의 `rotation_deg = 178.05` → `180.0` · `layers`를 `[SubResource("layer_knocked_sword"), SubResource("layer_up"), SubResource("layer_up_fist")]`로(K1의 `layer_knocked` · `layer_knocked_fist`는 쓰이지 않은 채 둔다). r2 앞에는 ext 경로를 `_cal45_sword.png`로 · `joint` · `tip`을 cal45 줄로만. ⓓ verifier: `-Group M -Shots …\r1`(30) · `r2`(45). 바르톨로 견줌 세트(8373)는 `run_opponent_shots.ps1 -Shots …\opp\01`(빈 `-Opponent` = 바르톨로) · `run_pattern_shots.ps1 -Only opponent_01 -Tier last -Shots …\pat\01`(교정 데이터와 무관 — 언제 찍어도 된다). ⓔ 되돌림(메인): `git checkout -- data/opponents/bartolo_art.tres`, `assets/art/opponents/bartolo/_cal30_sword.png` · `_cal30_sword.png.import` · `_cal45_sword.png` · `_cal45_sword.png.import` 지움 | `git status --porcelain`이 `base.txt`의 `status-before-3`과 글자까지 같다(교정 PNG · `.import` · `bartolo_art.tres`가 남지 않음 — C2의 `git add`에 섞이지 않게). r1 · r2의 M4 · M5 · M6 PASS · `tip_dx` 부호가 r0과 같음(다르면 `Sign`을 뒤집어 그 판만 다시). 눈 판정 줄 → 8372로 θ · Sign을 정해 `knockarm-G06b.psd1` 다섯 줄에 채움. 합성 길이 닫히면 작업 4 대신 8375 |
| 4 | 합성 다섯(그림 준비) | `knockarm.ps1 -Only <이름>` 다섯 → `assets/art/opponents/<이름>/arm_knocked_sword.png` + `.import` | 줄마다 `blobs=1` · `holes=0` · `tip`이 주먹에서 가장 먼 불투명 화소(7378 ⓒ) · 지운 화소 수. 도구 줄을 `measure-4.txt`에 |
| 5 | C2 데이터 · 테스트(구현자) | 다섯 `*_art.tres`(8376), `tests/hit_art_tests.gd`(T860 — 8377), `tests/ninth_opponent_tests.gd`(T185 다섯 줄), `assets/MANIFEST.md` 다섯 줄 | `check.ps1 -Turn artG06b -Budget 300` OK — 기대 요약은 아래 "확인 줄" |
| 6 | 게임 안 찍기 · 견줌 세트(verifier) | `-Group M -Shots …\r3`, 다섯마다 `run_opponent_shots.ps1 -Opponent res://data/opponents/opponent_NN.tres -Shots …\opp\NN` · `run_pattern_shots.ps1 -Only opponent_NN -Tier last -Shots …\pat\NN` | M 23줄 PASS(다섯의 parry 줄 `groups=[armKnocked]` · `fist_d` ≤ 0.3 × `fist_w`, parry-0.3s 줄은 `armKnocked`가 빠짐, parry-disarm 줄 PASS), 다섯의 `tip_dx` 부호 = 바르톨로. 찍기 도구 둘은 각자의 `OK` 줄 |
| 7 | 눈 판정(새 sonnet 하나 — 다섯을 한 판에) | 8374의 장 · 물음, 견줌 세트 목록 `set-NN.txt`(그림 준비가 8373 ⓒ로 만듦) | 상대마다 판정 줄 하나(통과 / 걸린 물음). 통과한 상대는 끝 |
| 8 | 걸린 상대만 생성(메인 Codex → 그림 준비 → 구현자 → verifier → 눈 판정) | 8375. 그 상대의 데이터를 생성 꼴로(층 셋 · `rotation_deg`), 합성 PNG는 지움 | 그 상대의 M 세 줄 PASS · 눈 판정 통과. 멈춤 한 줄(8375)에 걸리면 그 상대의 칸 · PNG · MANIFEST 줄을 빼고 T860 `KNOCKED_STEMS`에서 지움 |
| 9 | 끝 확인(메인) | `check.ps1 -Turn artG06b -Budget 300 -Full` | 아래 "확인 줄"의 `-Full` 기대 |
| 10 | 판 · 문서(메인) | 8378의 판 HTML `start` · C3 문서 | 판이 떠 있음(답은 기다리지 않음), 문서 커밋 |

### 확인 줄

- 빠른 확인: `$env:BRAVI_CHECK_FG_SEC='480'; powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn artG06b -Budget 300` 전경, `PARTIAL`이면 같은 명령을 다시. 기대 요약: OK — 빠른 층의 `hit_art_tests`(T860 · T861) · `ninth_opponent_tests`(T185) · 둘째 · 셋째 · 다섯째 · 여섯째 · 일곱째 상대 테스트 · `opponent_art_tests` PASS, 걸음 골든 same(그림 데이터는 `event_digest`에 안 든다), UI same.
- 끝: 같은 명령에 `-Full`. 기대: OK, 걸음 smoke · counter · storygold · storygold100 same, 상대 찍기 57 · 패턴 125 · UI 같은 수 same(쳐내진 팔은 열린 패리 순간에만 — G06-5). DIFF가 나면 그 장의 이름을 판에 적고 까닭을 본다(그림 데이터를 읽는 해시 줄이 생긴 것인지).

### 커밋 단위

- **C0** 이 계획(검토 뒤 판).
- **C1** `knockarm.ps1` · `knockarm-G06b.psd1`(다섯 줄은 θ 칸 비움) · `feel_shots.gd` · `run_feel_shots.ps1`. 작업 1의 확인 뒤.
- **C1b** `knockarm-G06b.psd1`의 θ · Sign(작업 3 뒤, 한 줄 커밋).
- **C2** 새 PNG 다섯 + `.import` · 다섯 `*_art.tres` · `hit_art_tests.gd` · `ninth_opponent_tests.gd` · `MANIFEST.md` · `STYLE_BIBLE.md` 5절 한 줄. 작업 5 · 6 · 7 뒤(눈 판정에 걸린 상대는 작업 8이 끝날 때까지 이 커밋에서 빼고 넣는다 — 걸린 상대 없이 C2를 먼저 해도 된다 — 그때 T860 `KNOCKED_STEMS` · T185 줄도 넣은 상대만).
- **C2g-<이름>** 생성 상대마다: 프롬프트(호출 전 커밋) → 조각 · 값 파일 · 데이터 · GENERATION · basis(통과 뒤).
- **C3** 문서(8378). 커밋마다 생성 중 저장소가 깨끗한지(`git status` 호출 전후 같음).

## 위험

- **W1 합성이 큰 베기 예비로 읽힘**(원칙 4): 소매 · 주먹이 armUp과 같은 그림이라 가장 큰 위험. 막는 것: 교정(8372)의 ②, 상대마다 armUp 예비를 따로 표시한 견줌 세트(8373 ⓒ), 걸리면 생성 갈래(8375). 열린 패리 순간의 Arm 노드 각도는 예비 버팀과 다르다는 것이 기댈 곳이지만 눈 판정이 먼저다.
- **W2 칼과 주먹이 어긋나 보임**(손잡이 끝 · 날밑 · 칼이 주먹 옆에 붙음): 자루 끝 지움(8371)과 물음 ⑤. 걸리면 그 상대만 생성.
- **W3 돌린 선 그림의 번짐**: 고품질 보간이라도 칼날 선이 흐려질 수 있다 — 물음 ⑥. 게임 크기(교전 0.85배)에서는 작게 보이나, 걸리면 그 상대만 생성.
- **W4 판 G06-1의 답이 K1을 빼거나 문턱을 바꿈**: 다섯도 같이 따라간다. 칸을 지우는 것은 각 `*_art.tres`의 몇 줄과 T860 · T185 줄 — 되돌리기 쉽다. 문턱은 상수 하나라 다섯에 저절로.
- **W5 합칠 때의 겹침**: 8378의 뼈대 알림 ①②.
- **W6 교정 중 `bartolo_art.tres` · 교정 PNG · `.import`를 그대로 둔 채 커밋**: 작업 3 ⓔ의 지움과 `git status --porcelain` 견줌(작업 3 앞과 같음)이 막는다.

## 사용자 결정 필요

막는 것 없음 — 계획은 판의 답을 기다리지 않고 닫는다(기본값 = 넣은 그대로).

- **판 G06-1(이미 열림)**: K1을 손으로 쳐 본 답이 오면 바르톨로와 다섯이 함께 바뀐다(W4).
- **판 G06b(이 계획 끝에 띄움)**: G06b-1 다섯을 둘지 · 뺄지, G06b-2 칼의 기울기(이대로 / 45 / 20), G06b-3 다음 넓히기를 바로 할지 · G06-1 뒤에 할지. 답에 따라 덧계획 G06b2(데이터 몇 줄) 또는 G06c.
- **조건부(그때만 묻는다)**: 생성 갈래에서 같은 상대가 원칙 4에 세 번 걸려 멈춤 줄(8375)에 닿으면, 더 돌릴지(장 수는 상한 없음) · 그 상대를 G06c로 미룰지 — 메인의 기본은 미룸.

## 검토 대응

- **v2(1회차 — design APPROVE · tech REVISE)**
  - T1: 8371 도구를 다시 씀 — 좌표 · `u`(tip → SwordJoint)의 어깨 쪽 반평면 · 캔버스 = 원 캔버스 ∪ 돌린 상자와 오프셋 `o` · 주먹 알파는 `SwordJoint` − `FistJoint` + `o`로 겹침 · 지움은 "돌린 뒤 새로 어깨 쪽에 든 화소"(Deg 0이면 정의로 0) · Deg 0은 보간 없이 복사. 같이 고침: 새 `joint`는 돌리지 않고 `o`만 더함(v1대로 돌리면 칼이 주먹에서 떨어진다). 작업 1의 확인을 이에 맞춤.
  - T2: 작업 3에 ⓐ~ⓔ(교정 PNG `_cal30_sword.png` · `_cal45_sword.png`, 교정 중 데이터의 꼴, 되돌린 뒤 PNG · `.import` 지움, `git status --porcelain` 견줌), 8372 · W6 · 작업 0을 맞춤.
  - T3: `parry_later`를 더하는 쪽을 고름 — 바르톨로 M4~M6과 같은 셋이라 일관되고, 장 다섯이 늘 뿐 찍기 한 번 안이다. 빼는 쪽은 8374가 이미 "지금"(작업 2 r0)을 받고 있어 같은 장이 둘이 되고, "0.3초 뒤 팔이 빠지는지"를 다섯에서 못 본다. 8377 · 8374 · 작업 1 · 2 · 6 · 8.
  - design 제안: 8377 INFO `arm_deg` · 8373 ⓒ의 `hold_arm_deg` · 8378 수 줄의 각도 차.
