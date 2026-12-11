# 090 보고서 — 견습 고용: 줄 밖 손님을 화면 밖에서 맡는 일손 · 견습 탭 · 장부 글 · 걷기 (2026-12-11)

계획 `docs/plans/090-apprentice.md` v1.1 · 검토 라운드 2(1회 design APPROVE · tech REVISE T1 장부 판 넘침 → 메인이 계획을 v1.1로 고침(결정 7110) → 2회 둘 다 APPROVE) · 결정 2677~2688 · 가지 `story-090`(작업 폴더 `C:\godot\bravi-096e2`) · 커밋 계획 `ae255ff` · C1 `0d85453` · C2 `68a2db5` · C3 `ef70df6` · C4 `8ff743f` · C4b `fec0789` · C5(문서).

## 1. 한 일

- **견습의 하루**(C1, `scripts/economy/day_state.gd`): 폐점에 들어설 때 그날 줄 끝에서 돌아간 되풀이 손님 둘까지(`apprentice_takes` — 짝 · 이야기 · 장의 손님 · 궂은일 · 기본 보수 0 제외)를 화면 밖에서 맡는다. 주사위 `apprentice_roll(slot)`로 해내면 기본 보수의 80%, 맡은 판마다 품삯 8. `money += 몫 − 품삯`, 요약 `profit`에 더하고 열쇠 `apprentice`가 선다. 평판 · 표시 · 결과 · 손님 수 0(줄이 안 갈림). 저장 꼴 · 버전 그대로.
- **새 칸**: `EconomyRules`의 `apprentice_jobs` · `apprentice_skill`(60) · `apprentice_pay_percent`(80) · `apprentice_wage`(8), `UpgradeData`의 `unlock_any` · `requires_owned`, 하루 변수 `_open_morning_any`("새로 들어왔다" — 부상 표시의 길은 그대로).
- **물건 둘**(C3, `data/upgrades/`): `apprentice_hire` 견습 들이기(1500 · `apprentice_jobs` +2 · 장 5 `edict`의 끝 표시 셋 가운데 하나로 열림) · `apprentice_drill` 견습의 수련(1000 · `apprentice_skill` +20 · 들인 뒤). 카탈로그 13, 교본이 끝. 가게의 견습 탭이 선다. 도움말 "가게" 절 한 줄.
- **장부 글**(C2 · C4b, `scripts/economy/closing.gd`): 줄을 늘리지 않는다 — `MissedLine` 꼬리에 " · 그중 견습이 맡은 일 — 이네스 해냄 +32, 클라라 놓침", 쉰 날만 `ApprenticeLine`, `Income` 줄 "수입  (견습 +N)" · `Rent` 줄 "임대료 · 품삯  (N)"에 값을 더함. 상수 일곱(`_SHORT`는 상수만 있고 안 쓰임).
- **테스트**: T446(견습의 하루 — 사본) · T447(실제 데이터) · T448(장부 줄), T34 · T310 · T313 · T318 · T444 · T445의 실제 목록 단언, 스모크 · 찍기 규칙. 다음 빈 번호 T449.
- **걷기**(C4): `run_story_walk.ps1 -Shop` 때만 `walkapp` · `walkappend`(끝 정보 칸 둘).
- 판정 · 결투 · 카운터 · 그림 0줄.
- 변경 파일(`git diff --stat f9287ab HEAD`, 문서 전): `data/economy_rules.tres` · `data/upgrade_catalog.tres` · `data/upgrades/apprentice_drill.tres` · `apprentice_hire.tres` · `docs/plans/090-apprentice.md` · `scripts/economy/closing.gd` · `day_state.gd` · `economy_rules.gd` · `upgrade_data.gd` · `scripts/ui/help_book.gd` · `tests/apprentice_tests.gd`(+`.uid`) · `closing_tests.gd` · `day_smoke.gd` · `day_tests.gd` · `impact.psd1` · `run_story_walk.ps1` · `run_tests.gd` · `run_ui_shots.ps1` · `shop_tests.gd` · `story_walk.gd` · `story_walk_main.gd` · `ui_shots.gd` · `ward_tests.gd`.
- 문서(C5): 이 보고서 · `DECISIONS.md` 2677~2688 · `docs/rules/day-and-reputation.md` · `BACKLOG.md`(R01-5 · 090-1~4) · `HANDOFF_BOARDS.md`(S-K-4 · S-L-2) · `docs/story/characters.md` 니노 S1 · 로드맵 074 · 091 · `PROGRESS.md` · `HANDOFF.md` · `HANDOFF_HISTORY.md`.

## 2. 직접 실행해서 확인한 것 / 못 한 것

- 커밋마다 `tests\check.ps1` OK. 빠른 층 테스트 410(A 79 · B 98 · C 91 · D 142 — 089 끝 407. 계획의 기대 419는 통계 층 9를 더한 수) · UI 찍기 165장(+3: `closing-shop-tab-apprentice` · `closing-result-apprentice` · `closing-result-apprentice-full`) · 골든 `storygold` · `storygold100` SAME · 스모크 OK. `-Full`: C5 문서 트리의 `check.ps1 -Full` — OK(트리 03200ab — 테스트 410 + 통계 층 9 · 스모크 · 골든 SAME · 찍기 57 · 125 · UI 165).
- 장부 판 높이: `closing-result-apprentice-full` `book,540,584`(가장 줄 많은 폐점 + 견습 둘, 꼬리가 두 줄로 접힘 — 한도 584 · 내용 바닥 568), `closing-tale-full` 526 그대로. C3의 그 장은 견습이 한 건만 맡는 짧은 날(516)이어서 V1 눈 판정이 잡았고 C4b가 고침.
- V1 눈 판정(새 sonnet 하위 에이전트, 다섯 장): 견습 탭 OK(탭 줄 겹침 없음 · 잠긴 수련 줄 읽힘), 장부 장들 겹침 · 잘림 없음. `closing-result-apprentice`는 쉰 날이 아니라 일한 날로 찍힌다(쉰 날은 T448 ③이 노드로), 물건을 다 가진 폐점 장(`closing-result-daily-only` 등)에도 견습 글이 함께 선다.
- 걷기 V2(100일, 손 always · half · halfb, 안 사는 실행과 `-Shop lasting` — 출력 `C:\godot\bravi-090-gold\v2\base.txt` · `lasting.txt`, 오류 0). 기준은 재기 전에 정했다(2685).

| 기준 | 내용 | 결과 |
|---|---|---|
| **A** 다 산 날 `-` 또는 ≥ 75 | 늘 해냄 **86**(089는 78), 반반 · halfb는 다 산 날 `-` | OK |
| **D** 줄이 같다 | `walk,`(소지금 칸 뺌) · `walkchap` · `band` · `bandend` · `walkratio` · `walkgap` · `walkqueue` · `walkknot` · `walkfoe*` **641줄 SAME**(하루 결투 셋 · 비율 · 매듭이 견습 전후로 같다) | OK |
| **E1** 늘 해냄이 연 밤에 들임 | 연 날 60 · 들인 날 60 → 0 | OK |
| **E2** 늘 해냄 하루 순몫 +15~+45 | **+42.5**(몫 2340 · 품삯 640 · 일한 날 40) | OK |
| **E3** 쉰 날 ≤ 일한 날/3 | 쉰 날 0 | OK |
| **F** 반반 순몫 ≥ 0 | half **+39.4** · halfb **+37.6** | OK |
| **G**(정보) 연 날 = edict가 끝난 날 | always 60 · half 81 · halfb 78 | 같음 |

- `walkappend` 줄: `always,60,60,60,40,0,80,64,2340,640,425,9799,1700` · `half,81,81,83,19,0,38,28,1052,304,394,1915,748` · `halfb,78,78,84,22,0,44,31,1180,352,376,2232,828`(칸: 연 날 · 들인 날 · 수련 날 · 일한 날 · 쉰 날 · 맡음 · 해냄 · 몫 · 품삯 · 하루 순몫×10 · 일한 날의 profit 합 · 순몫 합). `walkshopend,always,lasting,86,1,9500,6,2`.
- 정보(기준 아님): 견습 없는 하루 순이익 어림 always 202.5 · half 61.4 · halfb 63.8 → **견습 순몫 ÷ 제 하루 벌이** 0.21 · 0.64 · 0.59.
- **값 다듬기(2686)는 하지 않았다** — 기준이 모두 서서 값은 계획 그대로(들이기 1500 · 수련 1000 · skill 60 → 80 · 몫 80% · 품삯 8).
- **못 본 것**: 창에서의 플레이(견습 탭 · 사기 · 장부 글의 느낌), 100일 넘는 긴 걷기에서의 견습. 쉰 날의 장부 장은 찍기에 없음(BACKLOG 090-3).

## 3. 계획과 다르게 한 것

- ① 장부 배치가 v1과 다르다 — v1의 새 줄 둘이 가장 줄 많은 폐점에서 판을 넘쳐(tech T1) v1.1에서 줄 수를 늘리지 않는 꼴로 고침(2683). `APPRENTICE_HEAD`는 design 제안으로 "그중 견습이 맡은 일 — ".
- ② 받은 비차단 제안 셋: `apprentice_takes` ④를 `get("success", 0) >= 0`로, T447 ②가 장의 `side_tales`도 봄, `walkappend` 끝에 정보 칸 둘.
- ③ 구현 중 메인이 직접 고침: `tests/apprentice_tests.gd`의 `HelpBook` preload 한 줄, `tests/story_walk.gd` · `story_walk_main.gd`의 들여쓰기.
- ④ `closing-result-apprentice-full`을 가장 줄 많은 폐점 + 견습 둘로 다시 짓고(C4b) 책 판 검사를 거기 걸었다 — 처음 장은 최악을 못 쟀다.
- ⑤ 테스트 수의 기대(419)는 통계 층을 더한 수라 실제 빠른 층은 410.

## 4. 사용자가 결정해야 할 것

- 없음(값 · 규칙은 메인이 대신 골랐다). 1막 끝 판 S-L-2(091 370행)에 물음 둘을 얹었다: ① **견습의 몫이 느껴지는가 · 장부의 견습 글이 읽히는가** ② **반반 손에게 견습 순몫이 제 하루 벌이의 6할쯤(0.64 · 0.59, 늘 해냄은 0.21)인데 값을 낮출까**(답이 값이면 `data/economy_rules.tres`의 `apprentice_pay_percent` · `apprentice_wage`만 — 결정 7110의 작은 고침).
- 사용자 결정 2650((가) 늘 해냄 `walkratio,1-end` 40%로 감)은 여전히 답 없음 — 090은 `walkratio`를 안 바꿈(D가 견습 전후로 같음을 지킴).

## 5. 다음 작업 제안

- **072(1막의 끝 — 엔딩과 후일담, 로드맵 074 398행 · 091 414행)**. 가지 `story-090`에서 `story-072`를 낸다. 088 · 089 · 090은 공용 `stage6-content`에 안 들었다 — 규칙 갈래와 합칠 때 `run_tests.gd` · `impact.psd1`의 새 줄은 서로 목록 끝에(알릴 파일 표는 계획 090의 "규칙 갈래에 알릴 파일").
- **072가 받을 것**: ① 견습 물건의 id `apprentice_hire`(니노의 청함 `story.apprentice_asked`는 072가 만들고, 090은 그 표시를 안 만들었다) ② `Closing.APPRENTICE_HEAD`의 자리(상수 하나 — 072가 장부 글의 머리를 바꿀 수 있다) ③ 견습은 이름 없는 젊은 검사다(니노가 아니다 — 니노의 청함은 펜 쪽 견습으로, 노트의 니노 S1 줄에 적음).
- 계획 번호가 바뀌니 `/clear` 뒤 "계획 계속 진행해줘".
