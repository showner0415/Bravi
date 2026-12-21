# 계획 G06b 보고 — 쳐내진 팔 넓히기 ㄱ (2026-12-22)

계획 `docs/plans/G06b-knocked-arm-rollout.md` v2 · 결정 8370~8382 · 가지 `art-G06b`(= `art-119b2` c07cef8 위, 작업 폴더 `C:\godot\bravi-arttools`, 합칠 수 있음 · 공용에 안 듦 · push 안 함). BACKLOG G06-2. 1주차 상대 다섯(02 브루노 · 03 로렌초 · 05 아고스티노 · 06 베아트리체 · 07 굴리엘모). 이미지 생성 2장(로렌초, `gpt-6.3-astra` · 추론 high — 합성 넷은 0장). 검토 2회: 1회차 design APPROVE · tech REVISE(T1 도구의 지움 · 캔버스 규칙과 Deg 0 확인 / T2 교정 PNG의 자리와 되돌림 확인 / T3 0.3초 뒤 장이 없음) → v2 → 2회차 tech APPROVE(design 이전 승인 유지).

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `14c0871` C0p | 계획 v2 |
| `2a5ab7a` C1 | 칼만 돌리는 도구 `knockarm.ps1` · 값 `knockarm-G06b.psd1` · 찍기 묶음 M 8 → 23장 · 자체 확인(Deg 0 바이트 같음, Deg 30 칼끝 거리 차 0.0009px) |
| `78c3494` C2 | 합성 넷(브루노 · 아고스티노 · 베아트리체 · 굴리엘모) · 교정(바르톨로 30 PASS · 45 FAIL, θ 30 · Sign +1) · 주먹 거리 자 고침 · T860 · T185 · MANIFEST |
| `1bbbd06` · `1d69e32` | 로렌초 프롬프트 arm1 · arm2(호출 전 커밋) |
| `1ec4770` C2g-lorenzo | 로렌초 생성 2장(arm1 버림 · arm2 씀) · 조각 셋 · `cutarms.ps1` 덧칸 둘 · 게임 안 눈 판정 |
| C3 | 문서: DECISIONS 8370~8382 · BACKLOG(G06-2 · G06-3 덧줄, G06b-1~6 · G06b-n) · HANDOFF_BOARDS 판 G06b · PROGRESS · HANDOFF · HANDOFF_HISTORY · STYLE_BIBLE 5절 · 이 보고서 |

바뀐 파일(`git diff --stat c07cef8..HEAD`, 34개): 새 PNG 일곱(+ `.import`) — `bruno` · `agostino` · `beatrice` · `guglielmo`의 `arm_knocked_sword.png`, `lorenzo`의 `arm_knocked.png` · `arm_knocked_fist.png` · `arm_knocked_sword.png` / 다섯 `data/opponents/*_art.tres`(`arm_knocked` 칸) / `tests/feel_shots.gd` · `run_feel_shots.ps1` · `hit_art_tests.gd` · `ninth_opponent_tests.gd`(T185 해시 다섯) / 도구 `knockarm.ps1` · `knockarm-G06b.psd1` · `cutarms.ps1` · `cutarms-G06b-lorenzo.psd1` / 프롬프트 둘 · `basis/lorenzo-arms-knocked.png` · `basis/README.md` · `GENERATION.md` · `assets/MANIFEST.md` / 계획. `scripts/` · 일정 · 사연 · 골든 0줄.

합성(8371): 올린 팔의 소매 · 주먹 층을 그대로 가리키고 칼 PNG만 쥔 점에서 30도 돌린 조각, `rotation_deg` 180 그대로. 로렌초만 생성(8380 · 8381).

## 2. 확인한 것 / 못 한 것

- 눈 판정(8374, 상대마다 새 sonnet, 이름 가림): 브루노 · 아고스티노 · 베아트리체 · 굴리엘모 PASS(브루노는 쳐내짐이 기준보다 아주 살짝 약함, 베아트리체 · 굴리엘모는 소매 윗끝 · 주먹과 손목 이음이 애매 — 올린 팔 그림의 것). 로렌초 합성은 FAIL ⑤(날밑이 주먹 층에 가림) → 생성 arm2는 첫 판 FAIL(소매 끝이 어깨 밖) 뒤 소매를 줄여 PASS.
- 찍기 묶음 M 마지막 `FEEL SHOTS OK 23`(error 0 · warning 0): 로렌초 `fist_d` 11.56 / 50.4 = 0.23 `fist=own`, 합성 넷 `fist=shared`, 다섯의 `tip_dx` −57.5 · −81.0 · −60.6 · −61.1 · −60.0(바르톨로 −42.4와 같은 부호).
- `check.ps1 -Turn artG06b -Budget 300 -Full` OK k1-46ea1bb(테스트 ALL PASS · 스모크 · 카운터 23 · 걷기 골든 42 · 100 · 상대 찍기 57 · 패턴 167 · UI 202, fail 없음).
- 못 한 것: 창의 손 플레이(0.225초 동안의 읽힘 · 손맛 — 사용자), 움직이는 중의 팔 바뀜.

## 3. 계획과 다르게 한 것

- **8379**(사용자 선택창 "자를 합성에 맞게 고침"): 찍기의 주먹 거리 자(≤ 0.3 × 주먹 너비)는 합성 팔에 맞지 않는다 — 합성의 주먹은 올린 팔과 같은 자리인데 그 자리가 한도 밖(아고스티노 0.39 · 베아트리체 0.46 · 굴리엘모 0.40). 8371의 전제 "올린 팔과 같은 자리라 Hand에 붙음"이 틀렸다. `_m_fist_shared`로 shared는 거리 한도를 안 대고, 생성 팔(own)은 0.3 그대로.
- **8380**(사용자 선택창 "새 그림 생성"): 로렌초는 합성에서 빼고 생성으로. arm1 버림(칼 8~10도만 — 꼴 글 "narrow V"가 약함), arm2 씀("손목을 세게 꺾고 60도" → 잰 38도).
- **8381**: `cutarms.ps1`에 `FistLine` · `SleeveCut` 덧칸(없으면 옛 출력 그대로 — 조각 21개 해시 같음). 생성 팔이 armUp보다 11% 길어 관절을 올리는 대신 소매를 줄임.
- 8382: T860의 칼 층 단위 줄을 "armUp 칼 층 또는 제 소매 층"으로.
- 견줌 세트 `set-NN.txt`(hold_arm_deg)는 만들지 않고 그 상대의 `*-hold` · `-engage` 장 전부를 눈 판정에 줌. 8378의 각도 차 칸은 판에 안 넣음(찍기 줄의 `arm_deg`만). 메인이 실수로 빈 워크플로 하나를 띄움(에이전트 0 · 영향 없음).

## 4. 사용자가 결정해야 할 것

판 G06b(막지 않음, 기본 = 넣은 그대로, `%TEMP%\bravi-G06b\board-G06b.html`):
- G06b-1 다섯을 둘지 · 뺄 상대.
- G06b-2 합성 넷의 칼 기울기(이대로 30 / 45 / 20).
- G06b-3 G06c(코르넬리아 · 바스티아노 · 로산나 · 페루초 · 마르치아)를 바로 할지, G06-1 답 뒤에 할지.
- G06b-4 합성 넷도 로렌초처럼 생성으로 바꿀지(기본 합성 그대로).
- 판 G06-1(K1을 손으로 쳐 보고 그대로 둘지 · 문턱 0.25 · 길이 0.225초)은 여전히 열린 채.

## 5. 다음 작업 제안

- G06c(다음 다섯, 합성 전에 주먹 너비와 날밑 너비를 먼저 잼 — G06b-4) 또는 사용자가 고름: 114b2 · 109b4. 다음 빈 결정 8383.
- 뼈대 세션에 알릴 것은 BACKLOG G06b-n(`art-G06b`는 `art-119b2`를 통째로 담음 · 다른 가지가 다섯 `*_art.tres`를 고치면 T185 해시가 다시 걸림).

검토 2회, 최종 design APPROVE · tech APPROVE.
