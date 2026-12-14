# 계획 111b 보고서 — 의뢰인 그림 둘: 모데스토 · 콘체타

- 계획: `docs/plans/111b-modesto-concetta-portraits.md` v1. 검토 1회 — tech APPROVE, design 해당 없음(그림 · 데이터 · 테스트 표만). 라운드 수 1. 최종 판정: APPROVE.
- 날짜: 2026-12-15. 작업 폴더 `C:\godot\bravi-arttools`, 가지 `art-111b`(`art-109b` a73c4a5에서 냄, 뼈대 `story-111` 96831b0을 받음 — 합침 4863edc). 결정 8118~8144(+ 덧줄), 새 테스트 ID 없음.
- 커밋: 준비 `4863edc` · C0 `f72b7d6`(계획 v1) · C1 `e01d605`(견본 · 명세 · 바이블 · 프롬프트 둘) · C2 `f7b29d6`(그림 · 감은 눈 장 · 데이터 · 테스트 · 기록) · C3(문서). C1b 없음(다시 그리기 없음).

## 1. 한 일

- **의뢰인 그림 둘**(35 → 37, `assets/art/clients/`): 모데스토(`leaflet_1` · `leaflet_3` · `leaflet_4`, `modesto.png`) · 콘체타(`marketday_1` · `marketday_3` · `marketday_4`, `concetta.png`). 111이 `NO_PORTRAIT`에 넣었던 여섯을 111b가 다시 비움(그림 빠짐 0).
- 모데스토: 마르고 어깨 굽은 인쇄소 직공, 바랜 장밋빛 가슴받이 앞치마(`#AA747C`)에 잿빛 잉크 자국, 청회색 리넨 셔츠에 걷은 소매, 한 손에 낱장의 뒷면만, 다른 손에 가죽 잉크 공. 표정 새 줄 "살핌". 콘체타: 통통한 장터 좌판 아주머니, 짙은 자두빛 머릿수건(이마 위 솟은 끝 둘)과 같은 칠의 드레스(`#6D5472`), 연한 레몬빛 앞치마(`#CFD088`), 팔에 건 얕은 바구니의 레몬, 손바닥을 위로 든 손. 표정 새 줄 "너스레". 파스콰 · 넬라와는 짜임을 거꾸로 두어 가른다.
- 생성 2장 / 상한 4(사람마다 1), 다시 그리기 0 · 막힌 호출 0. `gpt-6.2-sol` · `high` · read-only를 호출마다 명시. 칠 옮김 둘(0장): 콘체타 드레스 · 수건 `71526D` → `6D5472` · 모데스토 앞치마 `BA797C` → `AA747C`. 모데스토의 입 손질 한 번(0장, 아래 3번).
- 감은 눈 장 둘(`assets/art/clients/blink/`, `-Verify` 세 값 0): 깜빡이는 의뢰인 둘이 늘었다(계획이 센 기준 22 → 24).
- 변경한 파일: `assets/art/clients/modesto.png` · `concetta.png` · `blink/` 둘 + `.import` 넷 · `assets/MANIFEST.md` · 의뢰 여섯 `data/commissions/chains/leaflet_1 · 3 · 4.tres` · `marketday_1 · 3 · 4.tres`(각 세 줄) · `tests/counter_art_tests.gd`(`PORTRAITS` · `NO_PORTRAIT` · `NEW_THREE` · 주석) · `tests/ambient_motion_tests.gd`(`BLINK_BOXES`) · `tests/client_shots.gd` · `tests/run_client_shots.ps1`(찍기 31) · `docs/STYLE_BIBLE.md` 4 · 8절 · `docs/style/STYLE_SPEC.md` · `docs/style/GENERATION.md` · `docs/style/basis/`(원본 둘 + README) · `docs/style/prompts/111b-*.txt` · `docs/style/samples/111b-clients.html` · `docs/style/tools/blink-*.psd1`.
- 문서(C3): `docs/DECISIONS.md`(계획 111b 절 8118~8144) · 이 보고서 · `docs/rules/commissions.md` 16행 · `docs/HANDOFF_BOARDS.md`(판 111b) · `docs/BACKLOG.md`(111b-1~10) · `docs/PROGRESS.md` · `docs/HANDOFF.md` · `docs/HANDOFF_HISTORY.md`. `scripts/` · 일정 · 사연 글 · 골든 0줄. `CLAUDE.md` · 로드맵 097 · `docs/style/act2-faces.md`는 0줄(합칠 때 — BACKLOG 111b-10).

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

| 확인 | 결과 |
|---|---|
| 판 S0(스케치, 생성 0) | 굳은 확인 43 PASS · 0 FAIL · 14 INFO. 눈 1회 조건부(모데스토 표정 멍함 · 콘체타 웃음 터짐 · 굽은 어깨 약함 · 잉크 공이 접시로 읽힘) → 스케치 고침 → 43 PASS → 눈 통과. 프롬프트 두 줄 고침(잉크 공의 꼴 · 콘체타의 작은 입과 낮은 눈썹) |
| 판 S1a 콘체타 | 25 PASS · 2 FAIL · 8 INFO. 칠 옮김 뒤 드레스 290° · Y 0.359. FAIL 둘(`no-red` 297화소 — 3~6화소의 어두운 선 가장자리, 붉은 덩이 0 · `basket-lemon` 5화소 / 25화소 위)은 눈 확인으로 받음. 눈 통과 |
| 판 S1b 모데스토 | 17 PASS · 4 FAIL · 10 INFO. 칠 옮김 뒤 앞치마 351.1° · Y 0.502. FAIL 넷(`brow-lift` 0.0301 · `sheet-chest` 0.185 Fh · `sheet-blank` 58화소 · `counter-line` 잉크 공 가운데 y 614)은 눈 확인으로 받음. 눈 조건부(입이 막대로 읽힘) → 입 손질 → 마무리 |
| 감은 눈 장 | W1 → W2 한 번에 둘 다 붙임, `-Verify` 세 값 0 |
| V1 `check.ps1` | OK(k1-0c7c4f9 — tests fast 65파일 ALL PASS, storygold · storygold100 same, UI 69장 OK). 첫 부름은 백그라운드로 넘어가 메모리 부족으로 꺼졌고 `-Budget 300`으로 다시 돌려 PARTIAL → 다시 → OK |
| V2 판 S5(playtester, 창) | `RESULT: OK (CLIENT SHOTS OK 31, 1280x720, error lines 0, warning lines 0)`, `portrait` 31줄 모두 80,120,300,450, ⓐ~ⓔ 예 |
| V3 `check.ps1 -Full` | OK(같은 열쇠 k1-0c7c4f9 — fast 457 + stats 9 ALL PASS, 스모크 OK, 카운터 23, 걷기 골든 same, 상대 57, 패턴 154, UI 185). `-Long`은 안 돌림(계획대로) |

확인 못 한 것:

- 손으로 한 플레이(140일차 콘체타 · 145일차 모데스토가 서는 날).
- 모데스토의 손질한 입(m3)의 독립된 눈 판정 — 손질한 에이전트의 4배 확대 자기 확인과 S5 playtester의 한 줄만 있다(BACKLOG 111b-4).
- 깜빡임의 움직이는 모습(T866이 덮음, 녹화 안 함).
- `-Long`(걷기 긴 판 — 계획이 안 돌리기로 함).

## 3. 설계 문서와 다르게 구현한 부분과 이유

- **콘체타 `no-red` 297화소를 눈으로 받았다.** 계획 8130 ①은 "붉은 덩이 0"을 자의 한계로 넘기지 않는다고 했다. 297화소는 모두 3~6화소 폭의 어두운 선 가장자리이고 V ≥ 0.40의 붉은 화소 0 · 붉은 덩이 0 · 눈 판정 "붉은 것 없음"이라, 붉은 덩이 0이라는 뜻은 지켜졌다고 보고 받았다(8137).
- **모데스토의 입을 다시 그리지 않고 손질했다(생성 0장).** 계획 8130 ③은 다시 그리기만 길로 적었다. 몫은 지키고(쓴 2 / 상한 4) 막대가 마이크로 읽히는 한 가지만 고치려고 System.Drawing으로 상자 (221, 296, 40, 16) 안만 덮었다(상자 밖 변화 0 · 바뀐 화소 600). `facetouch.ps1`은 그림자 경계를 밝은 살빛으로 덮어 못 썼다(8139).
- 프롬프트 낱말: 모데스토 15행 `number of shapes` → `count of shapes` · `No fabric weave texture,` → `No fabric weave,`(없어야 할 말 `number` · `text`에 걸림), Do not add에서 모데스토는 `rolled-up sleeves`, 콘체타는 `a headscarf` · `an apron`을 뺐다(자기 꼴이라).
- `check027.ps1`의 못 찾은 수는 V1 4 · V2 9로 계획의 "0"과 다르지만 이 계획 전(HEAD)에도 같은 값이었다(새로 생긴 것 0).
- 판 S1b의 `no-beard`는 원 계산 44화소(선의 안티앨리어싱)를 3×3 침식 뒤 0으로 판정하게 자를 바꿨다. 판 S1a · S1b의 자는 106b 사본이 안 맞아 사람마다 새로 썼다(BACKLOG 111b-9).
- Codex 설정 파일의 기본 모델이 `gpt-6.2-astra` · `medium`이라 호출마다 `-m gpt-6.2-sol -c model_reasoning_effort=high -s read-only`를 명시했다(설정 해시 전후 같음).
- 판 111b의 물음을 계획의 넷에서 여섯으로 늘렸다(⑤ 레몬을 더 노랗게 · ⑥ 모데스토의 손질한 입 · 굽은 어깨 · 잉크 공의 꼴).
- **메인의 실수**: V1을 `-Budget 450`으로 불러 전경 한도를 넘겨 백그라운드로 넘어갔고 메모리 부족에 꺼졌다(실패 아님) → `-Budget 300`으로 다시.

## 4. 사용자가 결정해야 할 것

- **꼭 정할 것 없음**(위임 묶음 — 결정 8118~8144는 메인이 대신 고름 · 임시). 메인이 대신 고른 것: 후보 없이 한 장씩(8119 · 8126), 모데스토의 꼴(8120), 콘체타의 꼴과 짜임을 파스콰와 거꾸로 둔 것(8121), 색과 칠 옮김 둘(8122 · 8137 · 8138), 표정 살핌 · 너스레(8123), 걸린 채 받은 여섯(8137 · 8138), 모데스토의 입 손질(8139), 깜빡임을 붙인 것(8128 · 8140).
- **판 111b**(`%TEMP%\bravi-111b\board-111b.html`): 띄움 · 막지 않음, 기본값 모두 "이대로". 물음 여섯 — ① 모데스토의 "바랜 붉은 잉크"를 앞치마의 바랜 장밋빛으로 둔 것(대안 더 바랜 분홍, 0장 칠 옮김) ② 콘체타의 레몬빛을 앞치마에 · 머릿수건과 드레스를 자두빛으로 둔 것(대안 수건도 레몬) ③ 얼굴 · 소품 ④ 콘체타가 파스콰 · 넬라와 섞이는가 ⑤ 레몬을 더 노랗게 ⑥ 모데스토의 손질한 입 · 굽은 어깨가 약한 것 · 잉크 공의 꼴. 반대하면 남은 몫(상한 4 가운데 2) 안에서 그 사람만 다시(덧계획 111b2).
- 막지 않는 볼 거리: 모데스토의 잉크 공이 카운터 띠에 반쯤 걸림(BACKLOG 111b-3) · 도장 · 뚫어뻥처럼 보일 수 있음, 콘체타의 레몬이 연해 배 · 올리브로도 읽힘(111b-6).

## 5. 다음 작업 제안

- 다음은 사용자가 고른다: 곁 109b2(뼈대 115 뒤) · G06b · 104b2 · 106b2 · 101b2 · 111b2(판 111b의 답 뒤).
- 뼈대가 `art-111b`를 합칠 때: 결정 8144 — `art-111b`는 `tools-art` · `art-100b` · `art-104b` · `art-106b` · `art-101b` · `art-109b`와 뼈대 `story-111`까지를 통째로 담는다. 뼈대 `story-112`(7e503ff)와 겹치는 파일은 `data/commissions/chains/marketday_1.tres`(대사 한 줄) · `tests/counter_art_tests.gd`(`PORTRAITS` 세 항목 — 상수 이름으로 맞추고 `NO_PORTRAIT`는 합친 나무에서 다시 셈) · `docs/rules/commissions.md`(한 줄)와 문서 덧붙임뿐이다. `CLAUDE.md` 9장 · 로드맵 097의 301 · 378행 · `docs/style/act2-faces.md` 212 · 235행의 111b 끝 표시는 합칠 때 단다(BACKLOG 111b-10).
- 의뢰인 몫 16 가운데 106b 2 · 111b 2를 써 116b · 119b에 8이 남는다.

## 검토 라운드

라운드 수 1 · 판정 APPROVE(tech) · design 해당 없음.
