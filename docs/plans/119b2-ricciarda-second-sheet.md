# 계획 119b2: 리차르다 의뢰인 그림을 둘째 장으로 — 뜬 선 둘만 지움 (생성 0장)

- 계획 번호 119b2(119b의 덧계획) · 버전 v1.1 · 2026-12-21
- v1.1 고침(메인, 검토 1회차 tech REVISE T1): 작업 0 ④ · ⑥과 위험 R2 — 재기는 옛 폴더의 것을 `-Out`만 바꿔 부름 · `w2.ps1` 뺌 · 옛 파일 있음 확인. 비차단 제안(cut450 뒤 `fitclient.ps1` 단계)은 작업 0 ②가 sha로 찾을 때 후보로 보고 찾은 단계를 8364의 MANIFEST 사슬에 넣는다.
- 개발 단계: 6단계 콘텐츠(메인 스토리 2막의 곁 세션 — 의뢰인 그림). 단계를 넘지 않는다.
- 작업 나무 `C:\godot\bravi-arttools`, 가지 `art-119b2`(바탕 `art-118b` a0e01b6). 모든 경로는 이 나무 기준. 작업 폴더 `%TEMP%\bravi-119b2\`(새로), `%TEMP%\bravi-119b\`는 **읽기만**.
- 결정 8361~8368, 새 테스트 ID 없음.

## 사용자 결정 필요

없음(사용자 지시 확정 — 아래 "근거" 첫 줄). 진행 중의 물음은 "멈춤 조건"에서만.

## 근거

- **사용자 지시(2026-12-21)**: 둘째 장과 셋째 장을 다시 보고 "둘째 장이 더 낫다 — 뜬 선만 지우고 둘째 장으로 바꿔 줘". 결정 8335(셋째 장을 받음)를 뒤집는다.
- 둘째 장: `docs/style/generated/119b-ricciarda-2-t2.png`(추적 안 됨, sha256 `F5DCF678…4C77`, 1024×1536). 판 G2의 걸림(GENERATION 1375행 · 결정 8335): **팔 옆에 뜬 가는 선 둘** · 눈에서 먼 눈썹 · 띠 쥔 손 뭉툭함, 자 근소 둘(`mk-belt` 띠 끝 642 / 문턱 632 · `mk-barrel` 통 0.89 / 0.9 Fh). 고칠 것은 첫째만, 나머지는 사용자가 알고 받음.
- 판 G2의 산출이 작업 폴더에 남아 있다: `%TEMP%\bravi-119b\g\ricciarda-2-orig.png` · `ricciarda-2-cut450.png` · `ricciarda-2.png`(450 손질본) · `measure-G-ricciarda-2.txt`(PASS 17 · FAIL 2 — 위의 둘뿐) · 지우기 명령 `g\cut2.ps1`(`clientmeasure.ps1 -CutMode four`, 팔레트 한 줄) · 재기 `m\m119g2.ps1`(G2용 부류 표).
- 지금 든 것(셋째 장): `assets/art/clients/ricciarda.png`(sha `37A8A21B…2646`) · `blink/ricciarda.png`(`facetouch.ps1 -Overlay docs/style/tools/blink-ricciarda.psd1`, 8325) · `docs/style/basis/client-ricciarda.png`(셋째 장 원본 `D72A3489…D273`) · `assets/MANIFEST.md` 111 · 121행 · `docs/style/basis/README.md` 81행.
- 테스트에 박힌 값: `tests/ambient_motion_tests.gd` 49행 `"ricciarda.png": Rect2i(173, 249, 104, 23)`(BLINK_BOXES — facetouch report의 `allow=` 상자 합, 20행 주석) — **다시 잼**. `tests/counter_art_tests.gd` 75행 PORTRAITS · `tests/client_shots.gd` 45행 찍기 · `run_client_shots.ps1`(37) — 고침 0.
- 도구 조사(지우기의 길): `facetouch.ps1`의 `EraseRects`는 **같은 줄의 가장 가까운 살 부류 화소**를 베낀다 — 바탕 · 옷 위의 선에 쓰면 살색이 칠해져 못 쓴다. `cutpocket.ps1`은 회색 바탕(d2)만 지운다. **`clientprops.ps1`의 `Move`**(111b2 8165 — Poly ∩ Zone − Protect 안에서 원본의 (x−Dx, y−Dy) RGBA를 보간 없이 베낌, 알파도 바뀐다, 100b2가 튀어나온 곳을 지운 길)가 맞다: 이웃의 투명 화소를 베끼면 지워지고, 옷 칠을 베끼면 덮인다. `-Verify`(`outside_zone_changed` · `protect_changed` · `alpha_changed_outside_zone` · `rederive`)가 있다. 새 도구 0, 도구 고침 0.

## 목표와 범위

- 게임의 리차르다(`widow_1` · `widow_2` · `widow_4`)가 둘째 장으로 카운터에 서고, 팔 옆의 뜬 선 둘이 보이지 않으며, 지운 자국이 눈에 띄지 않는다. 감은 눈 장도 둘째 장의 눈으로.
- **안 하는 것**: 생성(0장) · 얼굴 손질(눈썹 그대로) · 손 손질(주먹 그대로) · 칠 옮김 · 배율 손질 · 판정 코드 · 의뢰 데이터(`client_portrait` 경로 그대로 — 파일을 덮어쓴다) · 도메니코 · 다른 의뢰인. 판 119b의 다른 물음(①③④⑤)에 답하지 않는다.

## 설계 결정

8361. (사용자 답, 2026-12-21) **리차르다 = 둘째 장, 뜬 선 둘만 지움**. 8335를 뒤집는다. 사용자가 받는 걸림: 눈에서 먼 눈썹 · 띠 쥔 손 뭉툭함 · `mk-belt` 642 / 632 · `mk-barrel` 0.89 / 0.9 Fh(셋째 장의 `mk-belt` 635 대신). 의뢰인 그림 수 43 · `NO_PORTRAIT` 0 · 찍기 37 · `BLINK_BOXES` 30 그대로.

8362. (메인이 대신 고름 · 임시) **바탕 지우기는 판 G2의 명령 그대로**: `g\cut2.ps1`을 `%TEMP%\bravi-119b2\`로 베껴 `$t`만 새 폴더로(팔레트 · `-CutMode four` 글자 그대로). 먼저 **재현 시험**: 같은 꼴로 셋째 장(`basis/client-ricciarda.png`, 지금 것)을 돌린 결과(cut450 뒤에 단계가 있었으면 그것까지 — 작업 0 ②)가 `assets/art/clients/ricciarda.png` sha와 같아야 길이 맞다. 둘째 장의 결과는 `%TEMP%\bravi-119b\g\ricciarda-2.png`(판 G2가 재고 사용자가 본 장)와 sha가 같아야 한다. 다르면 멈춤 ①.

8363. (메인이 대신 고름 · 임시) **뜬 선 지우기 = `clientprops.ps1`의 `Move` 명세 하나** — `docs/style/samples/119b2-client-ricciarda-lines.psd1`(`Zone` = 선마다 선 상자를 2px 키운 상자, `Move` = 선마다 `Poly`(선을 감싸는 다각형) · `Dx`/`Dy`(베낄 자리 — 선이 투명 바탕 위면 같은 투명 쪽, 옷 위면 같은 칠 · 같은 그림자 쪽, 윤곽선 · 그림자 경계를 넘지 않는 가장 짧은 옮김), `Protect` = 팔 · 몸의 바깥 윤곽선이 상자에 들면 그 화소 상자). Recolor · Shapes · Paste 없음. 선이 팔 윤곽선에 붙어 있으면 붙은 몇 화소는 윤곽선 쪽을 남기고 떨어진 몫만 지운다. 이유: 기존 도구 · 기존 검증으로 끝나고, 명세만 지우면 되돌아간다.

8364. (메인이 대신 고름 · 임시) **재현 기록**: 지우기(8362)를 두 번 돌려 sha가 같으면 MANIFEST 출처 = "`basis/client-ricciarda.png` → `clientmeasure -CutMode four`(팔레트는 이 줄) → `clientprops -Spec …119b2-client-ricciarda-lines.psd1`". 다르면 111b2 8163의 꼴로 450 입력의 바이트 사본을 `docs/style/basis/client-ricciarda-119b2-450.png`로 두고 그것을 `-Src`로.

8365. (메인이 대신 고름 · 임시) **굳은 확인**(작업 3): ① `clientprops.ps1 -Verify -Base <450 입력> -Img <final.png> -Spec <명세>` → `outside_zone_changed=0` · `protect_changed=0` · `alpha_changed_outside_zone=0` · `rederive=same` ② `facetouch.ps1 -Verify -Base <450 입력> -Img <final.png> -Allow <Zone 상자들>` → `outside_changed=0`(101b의 두 도구 견줌) ③ 작업 폴더의 한 번 쓰는 줄(저장소 밖)로 알파 ≥ 128의 8방향 덩이 수 — 지우기 전 "몸 덩이 + 떨어진 선 덩이 k"(k는 작업 1이 잰 값), 뒤 "몸 덩이 1 + 0"(선이 몸에 붙은 경우는 Zone 안 선 색 화소 수가 0으로) ④ **다시 잼** — `m119g2.ps1`을 판 G2와 같은 인자로(작업 0 ②가 찾음): 기대 = `measure-G-ricciarda-2.txt`와 같은 판정(PASS 17 · FAIL 2 — `mk-belt` 642 · `mk-barrel` 0.89만), `frame`의 figure x 범위는 선이 끝에 있었으면 좁아질 수 있음(INFO). 다른 줄이 바뀌면 멈춤 ③. 근소 둘은 **사용자가 받음**(8361)으로 적고 넘긴다 — 메인이 넘긴 것이 아니다.

8366. (메인이 대신 고름 · 임시) **눈 판정**(작업 4 — 새 sonnet, 판정 줄만): 게임 크기 장 · 3배 확대 장(선 둘레) · 지우기 전과 나란히. 물음: ⓐ 뜬 선 둘이 보이는가 ⓑ 지운 자리에 얼룩 · 끊긴 윤곽 · 칠 결의 어긋남이 보이는가 ⓒ 다른 뜬 표시가 남았는가. ⓐⓑ가 하나라도 "보임"이면 명세를 한 번 고쳐 다시(작업 2~4), 두 번째도 걸리면 멈춤 ②. 손가락 수 · 주먹 꼴 · 팔과 몸통의 이음(8306)과 눈썹은 **INFO**로만 받는다(8361).

8367. (메인이 대신 고름 · 임시) **깜빡임 — 둘째 장으로 다시**(119b 8325의 길 그대로, 0장): W1 = 눈 점 · 아래눈꺼풀 선 자리를 재어 `docs/style/tools/blink-ricciarda.psd1`을 고쳐 씀(머리 줄의 src sha · `LineColor` = 눈 점의 가장 어두운 쪽 화소 · 굵기 6 · `EraseRects` · `Arcs`, 아래눈꺼풀 선은 상자 밖 — `-Protect`), `facetouch.ps1 -Src <새 ricciarda.png> -Overlay … -Out <작업 폴더>` → `-Verify` `outside_changed=0` · `foreign_color=0` · `allow_hits=other:0,protect:0`. W2 = 새 sonnet이 뜬 눈 장 · 감은 눈 장을 나란히(감은 선이 아래눈꺼풀과 두 줄로 보이지 않는가 · 졸음 · 울음으로 읽히지 않는가) → "붙임". `BLINK_BOXES` 값 = report의 `allow=` 상자 합 `Rect2i(x0, y0, x1−x0+1, y1−y0+1)`. W2가 "붙이지 않음"이면 굵기를 한 번 바꿔 W3, 그래도면 멈춤 ④(깜빡임을 뺄지는 사용자).

8368. (메인이 대신 고름 · 임시) **확인 · 커밋 · 되돌리기**: "확인" · "커밋" · "되돌리기" 절 그대로(Q01의 꼴 — 봇 · `-Long` · 녹화 안 돌림).

## 작업 목록

차례대로. 그림 준비 · 재기 · 눈 판정은 `sonnet` 하위 에이전트가 **판 하나마다 새로**, 재기 출력은 `%TEMP%\bravi-119b2\*.txt`로 돌려 판정 줄만 받는다. **메인은 장을 Read하지 않는다.** 저장소 고침은 Edit로만, 고친 뒤 다시 읽지 않는다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 확인**(sonnet, 고침 0, 기록 `task0.md`). ① 가지 `art-119b2` · `git status` 깨끗 · 머리 a0e01b6 또는 C0p. ② `%TEMP%\bravi-119b\`에서 판 G2 · G3의 명령을 찾는다: `gen-log.md` · `g\cut2.ps1` · `g\cut3.ps1` · `m\m119g2.ps1` · `m\m119g3.ps1` · `measure-G-ricciarda-2.txt` 머리줄로 `m119g2.ps1`의 인자(`-Who` · `-Mode` · `-Tag` · `-Csv`), cut450 → 450 손질본 사이 단계가 있는지(`g\ricciarda-3.png` · `ricciarda-3-cut450.png` · `assets/art/clients/ricciarda.png`의 sha 셋, 둘째도 같은 셋). ③ sha256: `generated/119b-ricciarda-2-t2.png` = `g\ricciarda-2-orig.png` = `F5DCF678…4C77`인가. `assets/art/clients/*.png` · `blink/*.png` 전부(`clients-sha.txt`). ④ 베끼는 것은 쓰는 스크립트뿐(T1): `g\cut2.ps1`(과 깜빡임 재기 `eye.ps1`)을 `%TEMP%\bravi-119b2\`에 베끼고 `$t`만 새 폴더로(다른 글자 0 — diff로). 재기 `m\m119g2.ps1`은 **베끼지 않고 옛 폴더의 것을 그대로 부른다**(쓰는 곳이 `-Out` 하나뿐 — `-Png <새 final.png> -Csv <판 G2가 쓴 csv — ②가 찾음> -Who ricciarda -Mode old -Tag G -Out %TEMP%\bravi-119b2\measure-G2b.txt`, 의존 `an.ps1` · `an.cs` · `m109.cs` · `color35.ps1` · `table40.txt` · `pairs-info40.txt`는 옛 폴더에서 읽기만). `w2.ps1`은 람베르토 전용 · 옛 폴더에 쓰니 **쓰지 않는다** — W2의 나란히 장은 새 폴더에 새로 쓴다. ⑤ `check.ps1 -Turn art119b2 -DryRun` ⑥ 옛 폴더에 `g\cut2.ps1` · `g\ricciarda-2-orig.png` · `g\ricciarda-2.png` · `measure-G-ricciarda-2.txt` · `m\m119g2.ps1`과 ④의 의존 파일 여섯이 있는가 | `task0.md` | 여섯 답이 기록에 있다. ③의 원본 sha가 다르거나 ⑥에서 하나라도 없으면 멈춤 ① |
| 1 | **재현 · 지우기 · 뜬 선 찾기**(sonnet). ① 셋째 장으로 재현 시험(8362) → sha가 `37A8A21B…`와 같다. ② 둘째 장 원본을 `docs/style/basis/client-ricciarda.png`로 바이트 복사(저장소에서는 이 한 파일), 그것으로 지우기 두 번 → sha 같음 · `g\ricciarda-2.png`와 같음(8364). ③ 450 입력에서 뜬 선 둘의 자리: 선마다 상자(450 좌표) · 화소 수 · 선 색 · 둘레가 투명인지 옷 칠인지 · 몸 덩이와 이어졌는지, 8방향 덩이 수(8365 ③의 "전"), 게임 크기 · 3배 확대 장 `lines-before.png` | `basis/client-ricciarda.png`, `find-lines.txt` | 재현 sha 둘 같음. 찾은 선이 **정확히 둘**(아니면 멈춤 ⑤) |
| 2 | **명세와 지우기**(sonnet). 8363의 명세를 쓰고 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\docs\style\tools\clientprops.ps1 -Src <450 입력> -Spec C:\godot\bravi-arttools\docs\style\samples\119b2-client-ricciarda-lines.psd1 -Out %TEMP%\bravi-119b2\p1`(-Out은 저장소 밖 폴더). 먼저 `Move` 없는 같은 명세로 돌려 출력 sha = 입력 sha(100b2의 꼴) | 명세 · `p1\final.png` · `p1\report.txt` | report의 `move_px` > 0 · `outside_zone_changed=0` |
| 3 | **굳은 확인**(8365 ①~④ — 같은 sonnet 또는 새로) | `verify.txt` · `measure-G2b.txt` | 네 줄 모두 기대대로. 근소 둘은 "사용자가 받음(8361)"으로 적힘 |
| 4 | **눈 판정**(8366 — 새 sonnet). 걸리면 명세 고침 → 2~4 한 번 | `eye.txt` | ⓐⓑⓒ 걸림 0 |
| 5 | **게임에**: `p1\final.png` → `assets/art/clients/ricciarda.png`(바이트 복사, sha가 작업 3 · 4가 본 장과 같음) | 그림 | `clients-sha.txt`와 견줘 바뀐 것은 이 한 파일 |
| 6 | **깜빡임**(8367 — W1 sonnet, W2 새 sonnet). `blink-ricciarda.psd1` 고쳐 씀, 감은 눈 장을 작업 폴더에서 만든 뒤 `assets/art/clients/blink/ricciarda.png`로 바이트 복사 | 덮개 · 감은 눈 장 | `-Verify` 세 값 0 · W2 "붙임". 저장소 경로로 다시 돌린 장의 sha = W2가 본 장 |
| 7 | **테스트 값**(구현자 — Sonnet, Edit로만, 세션 폴더 밖이라 49행 근처를 한 번 Read): `tests/ambient_motion_tests.gd`의 `"ricciarda.png": Rect2i(…)` 한 줄의 넷 값만(작업 6의 allow 합) | 한 줄 | diff 한 줄. `scripts/` · `data/` · 다른 테스트 diff 0 |
| 8 | **V1 → V2 → V3 → C1**("확인" 절). `git status`로 `.import`가 바뀌었는지 본다(바뀌면 C1에 · `uid=` 그대로인지) | — | 아래 기대 요약. C1 트리 = V3 OK 트리 |
| 9 | **판 띄움**(막지 않음): sonnet이 `%TEMP%\bravi-119b2\board-119b2.html`(셋째 장 · 둘째 장 지우기 전 · 지운 뒤 · 찍은 카운터 장 · 선 둘레 3배)을 만들고 메인이 `start`로 띄운다. 답을 기다리지 않는다 | 판 | 띄움 |
| 10 | **문서 → C2**("문서" 절) | 문서 | `git status` 깨끗. 10장 형식의 보고 |

## 확인

명령은 모두 `C:\godot\bravi-arttools`에서, 앞에 `$env:BRAVI_CHECK_FG_SEC='480'`, 전경(timeout 600000), 요약만 읽는다.

- **V1**(작업 7 뒤): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn art119b2 -Budget 300` → `import: OK`, 고른 테스트 ALL PASS(`ambient_motion_tests` T866 · `counter_art_tests` T77 · T167 ③ 포함), 걷기 골든 SAME, UI SAME, `CHECK: OK`. `PARTIAL`이면 같은 명령을 다시.
- **V2**(의뢰인 찍기 — 119b · 118b의 길): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name art119b2 -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 verifier에게 이름을 넘긴다 → `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_client_shots.ps1 -Shots %TEMP%\bravi-119b2\shots` 한 번 → 기대 `RESULT: OK (CLIENT SHOTS OK 37, error 0, warning 0)`. 끝나면(실패해도) `-Release`. `sleep` 폴링 없음. 그 뒤 새 sonnet이 `shots\counter-ricciarda.png`를 본다(뜬 선 · 지운 자국 · 이름 글 · 말풍선과 다툼, 소품 · 쥔 손이 카운터 앞 띠에 묻힘 — INFO, 그림을 바꾸지 않고 판 119b 줄에 덧붙임).
- **V3**(C1 직전): `… check.ps1 -Turn art119b2 -Full -Budget 300`을 OK까지 → 테스트 ALL PASS(수는 118b의 V3 518과 같음 — 새 ID 0) · 스모크 · 카운터 · 걷기 골든 · 상대 · 패턴 · UI same · `CHECK: OK`. V3 뒤 트리를 고치면 V3를 다시. C2는 문서만이라 더 돌리지 않는다.
- 다르면: T866 FAIL은 `BLINK_BOXES` 값(작업 6의 allow 합)부터, 카운터 · UI 찍기가 다르면 멈춘다(이 계획은 카운터 장의 의뢰인 그림만 바꾼다 — 카운터 골든에 리차르다가 들면 그 차이를 적고 사용자에게).

## 멈춤 조건(메인이 대신 받지 않고 사용자에게 선택창으로 묻는다 — `board-119b2.html`을 띄우고)

1. 원본 sha가 `F5DCF678…`가 아니거나, 재현 시험(셋째 장 → `37A8A21B…`)이 안 맞거나, 둘째 장의 지우기가 `g\ricciarda-2.png`와 다르다 — 길이 판 G2와 다른 그림이 된다.
2. 명세를 한 번 고친 뒤에도 눈 판정이 뜬 선 · 지운 자국을 본다(**생성 없이 안 지워짐**) — 묻기: 자국을 받음 / 새 장(생성) / 셋째 장으로 되돌림.
3. 다시 잰 자가 판 G2와 다른 줄에서 FAIL(근소 둘 밖) — 지우기가 몸 · 소품을 건드렸다.
4. 깜빡임 W3도 "붙이지 않음" — 깜빡임을 뺄지(`blink/ricciarda.png` · `BLINK_BOXES` 줄 지움)는 사용자가.
5. 작업 1이 찾은 뜬 선이 둘이 아니다 — 판 G2의 블라인드가 본 둘이 어느 것인지 장으로 묻는다.
6. `check.ps1`이 백그라운드로 넘어가 꺼짐 — 전경 명령을 그대로 다시, 메모리 부족으로 거듭 꺼지면 멈춰 보고.

## 문서(C2 — 코드 0줄)

- `docs/DECISIONS.md` 끝(6388행 뒤)에 "계획 119b2" 8361~8368 + 실행 줄(가지 · 커밋 · 계획과 다른 것 · 다음 빈 결정 8369). 8335 줄은 고치지 않는다(8361이 뒤집음).
- `docs/reports/119b2-ricciarda-second-sheet.md`(10장 형식).
- `assets/MANIFEST.md` 111행(그림 — 출처 = 8364의 사슬, 둘째 장 · `119b2` 명세, sha256 새 값) · 121행(blink — sha256 새 값, 덮개는 같은 이름).
- `docs/style/basis/README.md` 81행: "셋째 장(`…-3-t3.png` · `D72A3489…`)" → "둘째 장(`generated/119b-ricciarda-2-t2.png`과 같은 바이트, sha256 `F5DCF678…4C77`)", 프롬프트 `prompts/119b-ricciarda-2.txt` · thread `01a29744-14d7-7092-967a-4b347f029d73`, 비고 "계획 119b2 — 사용자가 둘째 장으로 바꿈(8361), 뜬 선 둘만 지움(`clientprops` Move), 근소 둘 642 · 0.89". (450 입력 사본을 두었으면 그 줄 하나 더 — 8364.)
- `docs/style/GENERATION.md` "### 계획 119b"의 "손질" 리차르다 줄 끝에 "→ 계획 119b2(2026-12-21)에서 둘째 장으로 바꿈 — 뜬 선 둘만 `clientprops` Move로 지움, 생성 0장, 게임 그림 sha `…`" 한 줄(표 1375 · 1376행은 그대로).
- `docs/HANDOFF_BOARDS.md` 판 119b: 1403행 띄울 장에 `%TEMP%\bravi-119b2\board-119b2.html` 더함, ② 줄(1406행)을 둘째 장의 걸림으로 — "띠 끝 642 / 632 · 통 0.89 / 0.9 Fh(사용자가 받음 8361) · 눈썹이 눈에서 뜸 · 띠 쥔 주먹 뭉툭(사용자가 알고 받음) · 뜬 선 둘은 지움(119b2)". 판 119b-G에 "119b2 — 둘째 장으로 바꿈(8361)" 한 줄.
- `docs/BACKLOG.md` 119b-2를 둘째 장의 값으로 고쳐 적고, `119b2-n`(합칠 때 — 바뀐 파일 목록) · 필요하면 `119b2-1`(작업 4 · V2의 INFO) 한 줄씩.
- `docs/PROGRESS.md` 끝 한 줄, `docs/HANDOFF.md` 1번의 곁 갈래 문단(Grep `art-118b`로 자리만 — 파일이 크다): "119b2 끝(가지 art-119b2 …, -Full OK, push 안 함 · 합칠 수 있음), 다음은 사용자가 고름(114b2 · 109b4 · G06b), 다음 빈 결정 8369". 갈래 문단을 갈면 앞 문단은 `HANDOFF_HISTORY.md` 머리로.

## 커밋

- **C0p**: 이 계획(검토 뒤 판).
- **C1**(V3 OK 트리): `assets/art/clients/ricciarda.png` · `blink/ricciarda.png`(+ 바뀌었으면 `.import`) · `docs/style/basis/client-ricciarda.png`(+ 8364의 사본이 있으면) · `docs/style/tools/blink-ricciarda.psd1` · `docs/style/samples/119b2-client-ricciarda-lines.psd1` · `tests/ambient_motion_tests.gd` 한 줄.
- **C2**: "문서" 절.

## 위험

- **R1 선이 팔 윤곽선에 붙음 · 옷의 그림자 경계 곁** → 8363의 `Protect` · 짧은 옮김, 눈 판정 ⓑ, 두 번째도 자국이면 멈춤 ②.
- **R2 판 G2의 사본 도구가 `%TEMP%\bravi-119b\`에 쓴다** → 쓰는 스크립트(`cut2.ps1` · `eye.ps1`)만 새 폴더로 베껴 `$t`만 바꾸고, 재기는 `-Out`만 새 폴더로 주어 옛 것을 부르며, `w2.ps1`은 안 쓴다(작업 0 ④ · ⑥).
- **R3 옛 `BLINK_BOXES` 값을 남김** → T866 FAIL(작업 6 · 7에서 다시 잼).

## 되돌리기

C1 `git revert` 하나(셋째 장 · 그 원본 · 옛 덮개 · 옛 `BLINK_BOXES` 값이 돌아오고 명세 파일은 지워진다) + C2 revert. 추적 안 된 `generated/119b-ricciarda-3-t3.png`는 그대로 둔다.
