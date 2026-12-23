# 계획 G06c 보고 — 쳐내진 팔 넓히기 ㄴ (2026-12-22)

계획 `docs/plans/G06c-knocked-arm-rollout-2.md` v1.2 · 결정 8383~8392 · 가지 `art-G06c`(= `art-G06b` 0598378e 위, 작업 폴더 `C:\godot\bravi-arttools`, 합칠 수 있음 · 공용에 안 듦 · push 안 함). BACKLOG G06-2 · G06b-2. 상대 다섯(08 코르넬리아 · 10 바스티아노 · 11 로산나 · 12 페루초 · 13 마르치아). 이미지 생성 1장(페루초, `gpt-6.3-astra` · 추론 high — 합성 넷은 0장). 검토 3회: 1회차 design REVISE(D1 송곳 가림과 겹침) · tech APPROVE → v1.1, 2회차 design APPROVE · tech REVISE(T1 신규 — 표지가 `live`로 서려면 `covered_at`) → 상한에 닿아 사용자 선택창 "고치고 tech 한 번 더" → v1.2 → 3회차 tech APPROVE.

## 1. 한 일

| 커밋 | 내용 |
|---|---|
| `06aaa4c3` C0p | 계획 v1.2 |
| `55862cdd` C1 | 날밑 자 `knockarm.ps1 -Measure` · 값 줄 덧칸 `Erase` · 값 파일 `knockarm-G06c.psd1` · 찍기 묶음 M 23 → 40장(다섯 상대 + 송곳 가림과 겹친 빈틈 M39 · M40) |
| `fe28af20` C2 | 합성 다섯(30도 · 지움 끔) · `*_art.tres` 다섯 · T860 열하나 · T185 코르넬리아 해시 · MANIFEST · STYLE_BIBLE |
| `51b4a5c9` | 페루초 프롬프트 arm1(호출 전 커밋) · `run-codex.ps1`이 PATH의 `codex`를 씀 |
| `cea24e84` C2g-ferruccio | 페루초 생성 1장(arm1 씀) · 조각 셋 · 제 층 셋 · GENERATION · basis |
| C3 | 이 문서 · 결정 · BACKLOG · 판 · HANDOFF · PROGRESS |

합성(8383 · 8385): 올린 팔의 소매 · 주먹 층을 그대로 가리키고 칼 PNG만 쥔 점에서 30도 돌린 조각, `rotation_deg` 180. 자루 끝 지움은 다섯 모두 끔. 페루초만 생성(8386 · 8390).

바뀐 파일: `assets/art/opponents/{cornelia,bastiano,rosanna,marzia}/arm_knocked_sword.png`(+`.import`) · `assets/art/opponents/ferruccio/arm_knocked{,_sword,_fist}.png`(+`.import`) · `data/opponents/{cornelia,bastiano,rosanna,ferruccio,marzia}_art.tres` · `tests/feel_shots.gd` · `tests/run_feel_shots.ps1` · `tests/hit_art_tests.gd` · `tests/ninth_opponent_tests.gd` · `docs/style/tools/knockarm.ps1` · `knockarm-G06c.psd1` · `cutarms-G06c-ferruccio.psd1` · `run-codex.ps1` · `docs/style/prompts/G06c-ferruccio-arm1.txt` · `docs/style/basis/ferruccio-arms-knocked.png` · `basis/README.md` · `docs/style/GENERATION.md` · `assets/MANIFEST.md` · `docs/STYLE_BIBLE.md` · 문서(계획 · 결정 · BACKLOG · HANDOFF · HANDOFF_BOARDS · HANDOFF_HISTORY · PROGRESS · 이 보고서). `scripts/` · 일정 · 사연 · 골든 0줄.

## 2. 확인한 것 / 못 한 것

- 날밑 자(8384, `guard_hidden` / `ratio` / `guard_erased`): 바르톨로 0.183 / 0.785 / 562 · 브루노 0.215 / 0.878 / 336 · 로렌초(G06b 합성 FAIL) 0.187 / 0.845 / 473 · 아고스티노 0.194 / 0.800 / 472 · 베아트리체 0.153 / 0.882 / 678 · 굴리엘모 0.202 / 0.905 / 463 · 코르넬리아 0.148 / 0.724 / 811 · 바스티아노 0.188 / 0.864 / 485 · 로산나 0.235 / 0.897 / 377 · 페루초 0.192 / 0.868 / 503 · 마르치아 0.195 / 0.899 / 497. 로렌초가 통과 범위 안 — **자가 못 가름**, 문턱 없음.
- 눈 판정(상대마다 새 sonnet, 이름 가림):
  - 1회차(지움 켬): 다섯 모두 FAIL ⑤(날밑 끝이 깎임 · 잘림 — 3배에서 뚜렷). 페루초는 ①도 "K1보다 약함".
  - 2회차(지움 끔, 물음 전부 다시): 코르넬리아 · 바스티아노 · 로산나 PASS. 마르치아 FAIL ⑥(주먹 아랫선이 점선처럼 끊기고 자투리 — 3배에서 보임, 1배에서 아주 희미) → 견줌 판정(G06b 통과 넷 · K1과 나란히) "같은 수준" → 넣은 채 판에(8391). 페루초 FAIL ①(또 "K1보다 약함" — 칼끝이 몸통 가장자리를 못 넘음).
  - 3회차(페루초 합성 45도): ① K1과 같음, FAIL ⑤(날밑 한쪽이 주먹에 가려 1배에서도 잘린 꼴) → 버림.
  - 4회차(페루초 생성 arm1): PASS — ① 또렷 · ② 없음 · ③ 쥔 주먹 · ④⑤⑥ 없음 · ⑦ 없음.
  - ② 예비 동작(`*-hold` · `-engage` 전부)과 헷갈림은 모든 회차 0. ⑦ 송곳 가림 표지(코르넬리아 · 페루초)는 모든 회차 "읽기 그대로".
- 찍기 묶음 M 마지막(r4) `FEEL SHOTS OK 40`(error 0 · warning 0): 합성 넷 `fist=shared` `tip_dx` −51.5 · −56.5 · −45.0 · −43.3, 페루초 `fist=own` `fist_d` 1.25 / 33.7 `tip_dx` −94.9, M39 `cover=[2]` `tip_col=0` · M40 `cover=[1]` `tip_col=1`, 0.3초 뒤 줄은 `armThrust`로 빠짐. G06b 다섯 · 바르톨로의 줄은 그대로(−57.5 · −81.0 · −60.6 · −61.1 · −60.0 · −42.4).
- 도구 자체 확인(C1): 옛 도구와 고친 도구의 PNG sha256 · `knock,` 줄이 G06b 네 상대 모두 같음, `-Measure`는 PNG를 안 씀, `Erase = $false`는 크기 · 관절 · 칼끝 그대로 · 지움 0.
- 자동 확인(모두 verifier가 돌림): 바탕 OK k1-46ea1bb(전부) · C1 OK k1-ba7170f · C2 OK k1-201f333 · 끝 `-Full` OK k1-637162b(2026-12-23 — 테스트 ALL PASS · 카운터 23 · 걷기 골든 42 · 100 · 상대 57 · 패턴 167 · UI 202 · fail 0).
- 못 한 것: 창의 손 플레이(0.225초 동안의 읽힘 · 손맛 — 사용자), 움직이는 중의 팔 바뀜. 메인은 그림을 한 장도 Read하지 않았다(눈 판정은 모두 하위 에이전트).

## 3. 계획과 다르게 한 것

- **8390**: 페루초의 생성 앞에 계획에 없던 **45도 합성**을 한 번 시험(생성 0장으로 풀리는지). ①은 섰으나 ⑤에 걸려 버리고 계획의 생성 갈래로.
- **8391**: 마르치아의 2회차 FAIL ⑥을 견줌 판정 하나로 "G06b 통과 묶음과 같은 수준"이라 보고 넣은 채 둠(판 G06c-1의 후보). 계획에는 지움 끔 뒤 ⑥의 갈래가 없었다.
- **8392**: 지움 끔 뒤의 눈 판정을 ⑤⑥만이 아니라 전부 다시, ⑤⑥에 "1배에서도 보이는가"를 더함.
- 검토 3회(상한 2회 — 사용자 선택창 "고치고 tech 한 번 더").
- 이 세션의 모델이 Fable이라 `check.ps1` · 찍기를 메인이 아니라 verifier(Haiku)가 돌림(사용자 2026-12-22).
- 작업 2(날밑 자) · 작업 4(합성)는 그림 준비 대신 구현자 · 메인이 도구로 돌림(그림을 안 보는 일).
- 바탕 확인이 메모리 부족으로 두 번 꺼져 여러 부름에 나뉨(다른 세션의 테스트와 겹침 — 병렬 수를 줄여 이음).
- `run-codex.ps1`에 한 줄(npm `codex.cmd`가 없으면 PATH의 `codex` — 이 컴퓨터).
- 메인이 실수로 빈 워크플로 하나를 띄움(에이전트 0 · 영향 없음).

## 4. 사용자가 결정해야 할 것

판 G06c(막지 않음, 기본 = 넣은 그대로, `%TEMP%\bravi-G06c\board-G06c.html`):
- G06c-1 열 명 가운데 뺄 상대 — 후보 마르치아(주먹 아랫선의 끊김 · 자투리, 3배에서 보임).
- G06c-2 합성 여덟의 칼 기울기(이대로 30 / 45 / 20 — 페루초에서 45도는 날밑 한쪽이 주먹에 가렸다).
- G06c-3 합성 상대 가운데 로렌초 · 페루초처럼 생성으로 바꿀 상대.
- G06c-4 다음 — G06d(04 세라피나 · 14~18) 바로 / 판 G06-1을 손으로 쳐 본 뒤.
- 곁가지: G06b 합성 넷(브루노 · 아고스티노 · 베아트리체 · 굴리엘모)도 지움을 꺼 다시 만들지(BACKLOG G06c-n1 — 생성 0장).
- 판 G06-1(K1을 손으로 쳐 보고 그대로 둘지 · 문턱 0.25 · 길이 0.225초)은 여전히 열린 채.

## 5. 다음 작업 제안

- G06d(처음부터 지움 끔으로 합성, 옷이 넓은 상대는 생성을 예상 장 수에 넣음 — BACKLOG G06c-2 · G06c-3) 또는 사용자가 고름: 114b2 · 109b4 · G06c-n1. 다음 빈 결정 8393.
- 뼈대 세션에 알릴 것은 BACKLOG G06c-n(`art-G06c`는 `art-G06b`를 통째로 담음 · 다른 가지가 `cornelia_art.tres`를 고치면 T185 해시가 다시 걸림).

검토 3회, 최종 design APPROVE · tech APPROVE.
