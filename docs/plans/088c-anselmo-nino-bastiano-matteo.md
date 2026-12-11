# 088c — 메인 보강 ㄴ ③ 안셀모 · 니노 · 바스티아노 · 마테오: 소식 다섯 · 1막 끝 뒤 판 하나 · 093-5 · 088-1

- 계획 번호 088c(088 묶음의 셋째 · 마지막 덩어리), 버전 **v1.1**(2026-12-11 — 검토 1회 design APPROVE · tech APPROVE. 메인이 제안 둘을 받음: 마테오 사연의 놀라움 구절에 "그 군모 판 뒤로,"(design) · `load_steps` 207(tech))
- 단계: 1~6단계 끝, 진행 중 ① 메인 스토리(로드맵 `docs/plans/091-long-run-roadmap.md`, 088 `docs/plans/088-main-cast-rewrite.md` v2의 2652 범위 — 210~221행)
- 번호: 결정 **2660~2665**, 새 테스트 id **없음**(T440을 넓힌다 — T443은 쓰지 않고 남긴다)
- 작업 나무 `C:\godot\bravi-096e2`, 가지 `story-088`, 바탕 `6fc1d49`. 차례표 이름 `story088c`. 걷기 바탕 `C:\godot\bravi-088-gold\c2\walk.txt`(088b V1 b — 다시 돌리지 않음), 이 계획의 산출 폴더 `C:\godot\bravi-088-gold\c3\`(나무 밖)
- 사용자 결정 2650(한도): 답이 없다 → **(가) 40% 그대로**. 이 계획의 판은 모든 손에서 엔딩 날 뒤라 (가) · (나) 어느 쪽에도 걸리지 않는다(2660).

## 사용자 결정

(묶음은 멈추지 않는다 — 메인이 기본값으로 진행하고 보고서 4번에 남긴다)

| # | 무엇 | 기본값(메인이 대신 고름) | 답에 따라 달라지는 것 |
|---|---|---|---|
| U1 | 2650 한도 (가) 40% / (나) 42% | (가) | 이 계획의 데이터는 그대로. (나)면 088b "(나)로 옮길 때"만 — 마테오 판은 처음부터 1막 끝 뒤 판이라 옮기지 않는다 |
| U2 | BACKLOG 088-1(걷기 어느 손에도 서지 않는 증인 줄 다섯)을 **받아들이고 닫는다** / 증인 줄 돌려 뽑기(`scripts/` — `CAMEO_LIMIT` 안에서 저장마다 차례를 돌림)를 새 계획으로 연다 | 닫음(2664) — 돌려 뽑기는 BACKLOG 새 줄로만 | 돌려 뽑기를 고르면 072 앞에 작은 규칙 계획 하나(코드 · `walkcameo` · 골든), 이 계획은 그대로 |
| U3 | 마테오 판의 상대: 페루초(대학 학생 — 조례 편 원로가 대리로 세움) / 코르넬리아(조례 편 검사관 — 이미 판 열하나) | 페루초(2661) | 코르넬리아면 상대 · 귀띔 낱말("빗금") · 조합 열쇠(08 × 무장 해제는 `lace_4`가 있어 `PAIRED` 줄 하나) · 상대 명단 테스트 둘이 바뀐다 |

## 근거

- 088 v2 196행(공통 제약 — 장 이야기 플래그 · 가르는 세 길), 210~221행(2652 표 · 072 경계 · 088 묶음 끝의 `-Full`), 76행(2647 "내세우는 조건": 판 셈으로 내세우는 줄은 걷기에서 적어도 한 손에 선다).
- 088b 계획 v1.1의 꼴(2653 장 밖 이야기 · 끝마다 사본 · 날 목록 밖 · 다시 온 이야기 길, 2657 `Tables.ACT_END_TALES` · T440)과 보고서 `docs/reports/088b-adele-serafina.md`(걷기 표: 장 첫날 · 끝 날, `walkqueue` 여섯 손 모두 2, 소식 셋이 여섯 손에 섬, 골든 처음 다른 날 60).
- 걷기 바탕 `C:\godot\bravi-088-gold\c2\walk.txt`의 `walkchap`(첫날 · 끝 · 끝 날): always ledger 33 · scar 46 kept 46 · edict 60 / half ledger 44 · scar 60 failed 60 · edict 78~81 / halfb 43 · 59 failed · 75~78 / declinekey ledger 35 declined 41 · scar 50 declined 55 · edict 64~68 / fail ledger 50 · scar 66 failed · edict 80~86. `walknews` 날(always 39 carnival · 41 serafina · 47 nino_ledger · 49 guild_vote · 53 masterpiece …).
- 소식 규칙(`scripts/story/story_text.gd` `news_problems` 280~345행 · `news_for` 193~214행): 자리 = 다음 장 `min_day` − 이 장 `min_day` − 2(ledger 11 · scar 12), 열쇠가 다시 오는 날(ledger · scar 모두 `decline_returns` 2 × `decline_wait_days` 2 → 2 · 4)은 못 씀, 같은 자리의 두 줄은 서로 배타(`needs_end`가 서로 다른 끝이면 배타 — 421행), 글 60자(`NEWS_MAX`) · 문단 하나 · id 24자. 장의 열림 · 끝 · 다시 청함이 있는 날(event)에는 소식이 서지 않는다. 한 폐점에 소식 하나 — 목록 차례로 처음 맞는 줄.
- 쓰인 자리: ledger 3 `bastiano_tavern`(done) · 6 carnival 둘 · 8 세라피나 간판 둘 · 11 appeal 둘 → **남은 1 · 5 · 7 · 9 · 10**. scar 1 `nino_ledger`(kept) · 3 `guild_vote` · 7 · 8 · 9 · 10 · 11 · 12 → **남은 5 · 6**(2 · 4는 열쇠가 다시 오는 날).
- `guild_matteo`(`data/tales/guild_matteo.tres`): 4장 곁, `chapter_wait_days` 2 — 4장 첫날 + 2에 선다. 4장 열쇠 `scar_nino`는 거절하면 2 · 4일 뒤 다시 온다 → 거절한 손(declinekey)에서 4장 끝(declined)은 첫날 + 5(55일차)이고 마테오는 그 앞(52일차)에 선다. 그래서 `excluded_flags story.end.scar.declined`로는 가를 수 없다(마테오가 설 때 그 표시가 아직 없다) — 2663.
- 인물 노트 `docs/story/characters.md`: bastiano 334~347행(S1 "088도 한 판" 341행), anselmo 363~375행(놀라움 374행 〔노트만 → 088〕), nino 377~389행(S1 384행), matteo 391~403행(S1 398행 · 놀라움 402행 〔노트만 → 088〕), ferruccio 461~474행(나오는 판 474행). 자리 표 `docs/story/characters-audit.md` 77행(088 줄).
- T404 조합 열쇠(`tests/chain_tests.gd` 492~516행 `_same_duel_base` · `_combo_errors`): 페루초(opponent_12)의 열쇠는 target_part 2 · 4 · 5 · spar · first_blood — **12 × `disarm_condition.gd`는 빈 열쇠**(`data/trials/`에도 opponent_12 없음).
- T440(`tests/chain_tests.gd` 1099~1247행): ④는 failed · declined 사본을 kept 사본과 `_act_copy_diff`(1131행 — 표시 칸 둘만 뺌)로 견준다 → 끝마다 글이 다른 사본은 지금 틀로는 못 둔다(2661).
- 지금 수: 의뢰 나무 131(`provoke_tests.gd` 270 · `sequence_tests.gd` 193 · `timed_tests.gd` 239), T490 `ROW_COUNT` 78(`score_script_tests.gd` 18행, 이름 24행 "스물여덟"), `day_schedule.tres` `load_steps` 190 — **1행이 `load_steps=190format=3]`로 공백이 빠져 있다**(088b가 남김, 지금은 읽힌다 — C1a ⑤에서 고침).
- 확인의 꼴: `docs/rules/workflow.md` 20~34행.

## 목표와 범위

이 계획으로 확인할 결과:

1. **니노 3 → 4**: 3장 끝 뒤 소식 `nino_hears_name`(ledger 7) — 그 이름이 닿은 날 필경실에서 한 줄도 베끼지 못했다(쥐는 힘의 이면). 증인 줄이 아니라 소식으로(2662).
2. **안셀모 놀라움**: 4장 뒤 소식 `anselmo_abstain`(scar 5) — 모자란 한 표는 길드장 제 표였다. 복선 `guild_vote`(scar 3, 이틀 앞) · `guild_matteo` "조례를 업신여긴 셈". 안셀모 2 → 3.
3. **바스티아노 3 → 4**: 4장 끝 뒤 소식 하나 — 끝마다 다른 면(`needs_end` 셋, scar 6): 해냄 = 손등의 줄을 공증인에게 보이고 증서를 받는다(절차를 믿는 사람) / 못 해냄 = 멀쩡한 손을 들어 조례를 말하나 잔은 들지 않는다 / 거절 = 니노가 다시 오지 않았다는 말에 술집에서 일찍 일어난다.
4. **마테오 3 → 4 · 놀라움**: 1막 끝(5장 끝 표시) 뒤 「길드장의 아들 마테오」의 판 하나(× 페루초 · 무장 해제 · piazza, 사본 셋 — 해냄 손은 고쳐진 조례의 장부에 증인으로 적은 이름, 못 해냄 · 거절 손은 아버지가 다시 낼 안의 첫 서명 때문에 조례 편 원로들이 페루초를 대리로 세움). 값은 길드 장부가 아니라 제 주머니에서 — 제 이름으로 서는 첫 판. 놀라움은 사연 한 구절("그 군모 판 뒤로, 회관 연회에 브루노 아저씨 군모는 쓴 채 두자고 아버지께 청한 것도 저예요"). 늘 해냄 63일차에 "다시 온 손님"으로 선다(아델레 61 · 세라피나 62 다음).
5. **BACKLOG 093-5 닫음**: `guild_matteo`의 끝 문장을 어느 손에도 맞는 글로(니노가 이 가게 이름 앞에서 펜을 멈추더라 — 일러 준 것이 아니다). 077의 "4장 곁 사연 한 줄"(니노)은 남는다.
6. **BACKLOG 088-1 닫음**(받아들임 — 2664): 데이터 0줄, 까닭과 돌려 뽑기 거리를 BACKLOG 새 줄로.
7. **걷기**: 모든 손의 `walkratio`의 `1-end`(늘 해냄 `72,180,40`)와 엔딩으로 잘리는 창(`15-34` · `35-54` · `55-74` · `75-end`) · `bandend` · `walkchap` · `walkcameo` · `walkgap`이 V0(`c2\walk.txt`)과 같다. 받아들이는 다름: `walkratio,<손>,1-98` 여섯 줄(made +1 · fought 그대로 — 늘 해냄 87/294 → 88/294), `walkgapwin,*,1-98`, 판 하나가 더해진 데서 따라오는 `walkfoe` · `walkmoney` · `walksum`, 새 소식의 `walknews`, `walkqueue`(여섯 손 모두 **3 이하** — 088b 뒤 2에 마테오가 하나 더).

**완료 기준**: `check.ps1 -Turn story088c -Budget 450` `CHECK: OK`(골든 넷을 다시 쓴 뒤) · `-Long` 한 번 OK, 걷기 여섯 손의 견줌이 위 7의 기대대로, 새 소식 다섯이 각각 적어도 한 손의 `walknews`에 서고(안셀모는 declinekey에서 서지 않아도 된다 — "위험"), UI 다름이 받아들이는 목록 안, 새 의뢰의 대본 채점 줄 둘이 통과. 그다음 C2 문서 · `-Full` · HANDOFF "다음은 089"(088 묶음 끝).

범위 밖: 새 그림 · 새 인물 · 새 상대 · `scripts/` 0줄. R08의 조건 · 덧조건은 쓰지 않는다. R08e · f 목록의 의뢰 파일(`docs/plans/R08-quest-variety-roadmap.md` 139~154행 — `guild_hat` · `boar_drive` 포함)은 고치지 않는다(복선으로만 읽음). 증인 줄 데이터(`chapter_02.tres` · `chapter_05.tres`의 `cameos`)는 고치지 않는다. 072(엔딩 뒤 후일담 — 안셀모 · 니노 · 바스티아노 S1)와 095(마테오의 이듬해 몰이 판)의 몫은 쓰지 않는다.

## 설계 결정

**2660. 088c의 폭.** 소식 다섯(안셀모 1 · 니노 1 · 바스티아노 3 — 끝마다 하나) · 1막 끝 뒤 판 하나(마테오 — 사본 셋) · `guild_matteo` 글 한 문장 · BACKLOG 088-1 닫음. 늘 해냄 1~60일차의 결투 판 0(2652) — 마테오 판은 모든 손에서 그 손의 엔딩 날 뒤에 서서 `walkratio`의 `1-end` · 반반 `bandend`에 들지 않는다. 그래서 2650의 (가) · (나) 어느 답에도 이 계획은 그대로다. 되돌리기 쉬움: 데이터 13파일(새 11 — 의뢰 3 · 이야기 3 · 소식 5, 고침 2 — `guild_matteo` · `day_schedule`) · 표 한 줄 · 테스트 함수 하나의 갈래.

**2661. 마테오 판 — × 페루초 · 무장 해제 · piazza, 끝마다 사본(088b 2653의 길), 글 묶음 둘.**
- 꼴은 2653 그대로: 장 밖 이야기 셋(`from_day` 60, 날 목록 밖, 돌려보내면 닫힘), 의뢰 `requires_flags` = [제 끝], `excluded_flags` = 나머지 둘(kept · failed · declined 차례), 차례는 `day_schedule.tres` `tales` 끝(세라피나 셋 다음) → 다시 온 몫이 하루 하나라 아델레 · 세라피나 다음 날(늘 해냄 63 · 반반 84 · halfb 81 · declinekey 71 · fail 89 — 어림).
- **글이 끝마다 다르다**(2652 표 — 해냄: 고쳐진 조례의 장부에 증인으로 제 이름 / 못 해냄 · 거절: 아버지가 다시 낼 안에 첫 서명). 088b의 사본은 글이 같아야 했다(T440 ④). 이 계획은 표 `ACT_END_TALES`의 줄에 고를 칸 `texts`(끝 → 글 묶음)를 더한다: 마테오 줄은 `{"kept": "kept", "failed": "failed", "declined": "failed"}`. T440 ④는 다른 묶음의 사본끼리는 글 칸 `ACT_TEXT_KEYS`(`dialogue` · `success_line`)만 빼고 견주고, 같은 묶음(declined ↔ failed)은 모든 칸을 견준다. `texts`가 없는 줄(아델레 · 세라피나)은 지금과 한 줄도 다르게 돌지 않는다. 조건 · 상대 · 무대 · 보수 · 나머지 정산 줄은 세 사본이 같다(T426의 뜻 — 사본은 같은 판).
- 상대 페루초: 법학부 대리(⑦ `appeal_2`) · 원로가 제 돈으로 산 대리(⑫ `physician_1`)로 이미 "조항을 쥔 칼"로 서 왔다 — 조례 편 원로들이 서명한 이에게 세울 칼로 맞는다. 코르넬리아는 판이 열하나라 더 쌓지 않는다(U3). 조건 무장 해제는 아버지의 5장 판(`edict_anselmo` — 받아넘긴 틈에 칼만)의 메아리이고, 해냄 손에서는 "아버지 판처럼", 못 해냄 · 거절 손에서는 "아버지 판에서 못 본 걸"로 받는다. 조건 값은 `town_gown_2` · `wedding_1`과 같다(셋 · 여유 0.5 · 벰 40 · 스침 0 · 0/20/40) — 대본 줄은 `disarm_ok` · `disarm_bad`를 경로만 바꿔 쓴다. 자세 7 · 3은 페루초의 다른 판(`town_gown_1` · `_3` · `appeal_2` · `draper_gown`)과 같다. T404: 12 × `disarm_condition.gd`는 빈 열쇠 — 단위 하나, `PAIRED` 0줄.
- 마테오의 다른 면(입체화): 늘 "장부가 허락하지 않아요"로 대리인을 사던 사람이 값을 제 주머니에서 낸다(흥정 거절 줄 "제 주머니가 허락하지 않아요"), 거절 줄은 `guild_matteo`의 "그럼 제가 서야겠죠. 장부 넘기는 손으로요."를 받아 "서명한 손으로요". 놀라움(회관의 법을 지키던 아들이 처음 예외를 청함)은 둘째 문단 한 구절 — 복선 `guild_hat`(R08e 목록이라 고치지 않음).
- 의뢰인 이름은 `"길드장의 아들 마테오"` 그대로(그림 `matteo.png` 하나에 이름 하나 — T167, `RENAMED` 0줄).

**2662. 소식 다섯의 자리.**
- `nino_hears_name`: ledger **7**, `needs_end` "done"(3장의 세 끝 모두 "그 이름은 곧 니노에게도 닿을 것이다"로 끝난다). 7은 declinekey의 3장 끝(첫날 + 6)보다 뒤라 모든 손에 설 수 있다. 증인 줄로 두지 않는다 — `CAMEO_LIMIT` 2에 2 · 5장의 줄이 이미 차 있어 088-1과 같은 "서지 않는 줄"이 되기 쉽다(2647). 날: 늘 해냄 40 · 반반 51 · halfb 50 · declinekey 42 · fail 57(어림).
- `anselmo_abstain`: scar **5**, `needs_end` ""(4장이 열려 있어도). `guild_vote`(scar 3)의 이틀 뒤에 그 한 표가 누구 것이었는지 드러낸다. declinekey에서는 scar 5 = 4장이 거절로 끝나는 날(55 — event)이라 서지 않는다(받아들임 — "위험"). 날: 늘 해냄 51 · 반반 65 · halfb 64 · fail 71.
- `bastiano_after_kept` · `_failed` · `_declined`: scar **6**, `needs_end` "kept" · "failed" · "declined"(서로 다른 끝이라 같은 자리에서 배타 — `_news_exclusive`). 6은 declinekey의 4장 끝(55)보다 뒤(56)라 거절 줄도 한 손에 선다. 5와 6을 바꾸지 않는 까닭: 바스티아노 줄은 4장이 끝나야 서는데 declinekey의 5는 끝나는 날(event)이라 거절 줄이 어느 손에도 서지 않게 된다(2647). 날: 해냄 늘 해냄 52 · 못 해냄 반반 66 · halfb 65 · fail 72 · 거절 declinekey 56.
- 거절 줄은 "니노"를 부른다 — 니노 노트의 "이름만"에 그 경로를 더한다(판 셈에는 넣지 않는다).

**2663. BACKLOG 093-5 — (ㄷ) 끝에 상관없는 글 하나.** `guild_matteo`는 4장 첫날 + 2에 서서 거절한 손에서도 4장 끝(첫날 + 5) **앞**이다. 그래서 (ㄴ) 사본(`excluded_flags story.end.scar.declined`)은 설 때 그 표시가 아직 없어 가르지 못하고, 3장 끝 사본은 엇갈림과 상관이 없다(3장의 세 끝 모두 같은 줄로 끝난다). 끝 문장 "아버지 곁에서 장부를 적는 필경사 니노가 이 가게를 일러 줬어요."를 "아버지 장부를 적는 필경사 니노가 이 가게 이름 앞에서 펜을 멈추더군요. 까닭은 묻지 않았어요."로 — 니노가 가게를 권한 것이 아니라 마테오가 니노의 손을 보고 찾아온 것이라 해냄(놓아 줌) · 못 해냄(말없이 돌아감) · 거절(다시 오지 않음) 어느 손에도 맞고, 해냄 손에서는 전날 소식 `nino_ledger`("길드 장부 끝에 이 가게의 판을 적어 넣었다")와 이어진다. 077의 "4장 곁 사연 한 줄"(2015 #3 — 니노)은 남는다. 사연 249 → 266자(T117 280 안). 의뢰 파일은 R08 목록 밖(088 v2 226행). 되돌리기 쉬움: 한 문장.

**2664. BACKLOG 088-1 — 받아들이고 닫는다(U2).** 다섯 줄(H4 `sided_baker` · H2 `washer_done` · H5 `sparred_master` · H6 `dunned_master` · E3 `dojo_kept`)은 걷기의 손이 그 편을 고르지 않거나(H4 · H5 · H6 · E3) 앞 두 줄에 밀린다(H2). 여섯 손 모두 2장에서 `tomaso_helped` · `sided_hatter`를 가지므로 목록 차례를 바꾸면 다른 이름(베아트리체 · 토마소)이 걷기에서 빠질 뿐이다(제로섬). `CAMEO_LIMIT`을 올리는 것은 `scripts/`이고 카드가 붐빈다(판 S-U의 볼 거리). 그래서 2647의 처리 그대로 — 글은 남기고(실제 플레이어는 그 편을 고르면 만난다) 판 셈에 넣지 않는다 — 로 닫는다. 새 BACKLOG 줄 하나: "증인 줄 돌려 뽑기(같은 장에서 셋 이상 맞으면 저장마다 차례를 돌림 — `scripts/story/story_text.gd` `cameos_for`, 072가 증인 줄을 더할 때 함께 본다)".

**2665. 테스트 번호.** 새 id는 없다 — T440의 이름 · 규칙을 넓힌다. 스토리 갈래의 다음 빈 번호는 그대로 T443.

**판 셈(T424 INFO — 파일마다 하나):** 마테오 +3(사본 셋) · 페루초 +3 · 안셀모 +1 · 니노 +1(이름만 +1은 셈 밖) · 바스티아노 +3. 보고서에는 "플레이어가 만나는 판"으로 — 안셀모 2 → 3(놀라움), 니노 3 → 4, 바스티아노 3 → 4, 마테오 3 → 4, 페루초 +1.

## 새 데이터 전문

글자 수는 공백 · 문장부호를 넣어 센 어림이다(구현자는 글을 고치지 않는다 — 한도를 넘으면 테스트가 잡고, 그때 메인에게). 정산 · 흥정 줄은 56자 이하 · 숫자 · 큰따옴표 · 역슬래시 · "치료비" · "%" 없음(T59의 규칙을 스스로 지킴 — `client_line_tests.gd` `PATHS`에 넣지 않는다, 088b와 같음). 사연은 문단 둘(줄바꿈 하나) · 280자 이하 · 귀띔("첫 장" — `habit_tests.gd` 595행 `HINT_WORDS[12]`)은 첫 문단. `duel_music`은 두지 않는다.

### ① 마테오의 의뢰 — `data/commissions/variants/matteo_signature_kept.tres`

```
[gd_resource type="Resource" script_class="Commission" load_steps=8 format=3]

[ext_resource type="Script" path="res://scripts/commission/commission.gd" id="1_commission"]
[ext_resource type="Script" path="res://scripts/commission/commission_condition.gd" id="2_condition"]
[ext_resource type="Script" path="res://scripts/commission/disarm_condition.gd" id="3_disarm"]
[ext_resource type="Resource" path="res://data/opponents/opponent_12.tres" id="4_opponent"]
[ext_resource type="Resource" path="res://data/stages/piazza.tres" id="5_stage"]
[ext_resource type="Texture2D" path="res://assets/art/clients/matteo.png" id="6_portrait"]

[sub_resource type="Resource" id="condition_disarm"]
script = ExtResource("3_disarm")
disarms_needed = 3
min_margin = 0.5
hit_penalty = 40
graze_penalty = 0
partial_scores = PackedInt32Array(0, 20, 40)

[resource]
script = ExtResource("1_commission")
client_name = "길드장의 아들 마테오"
dialogue = "길드장의 아들 마테오입니다. 고쳐진 조례의 장부에 제가 증인으로 이름을 적었더니, 조례 편 어른들이 대학의 페루초를 대리로 세워 결투장을 냈어요. 그 학생은 칼 든 손을 두 번 스치면 교본 첫 장으로 돌아가 허리를 벤대요.
아버지 판처럼, 받아넘긴 틈에 칼만 떨궈 주세요. 값은 길드 장부가 아니라 제 주머니에서 나가요. 그 군모 판 뒤로, 회관 연회에 브루노 아저씨 군모는 쓴 채 두자고 아버지께 청한 것도 저예요. 법에도 사람 하나 비켜 갈 자리는 있어야죠."
opponent = ExtResource("4_opponent")
opponent_posture_max = 7
opponent_recover_posture = 3
stage = ExtResource("5_stage")
client_portrait = ExtResource("6_portrait")
conditions = Array[ExtResource("2_condition")]([SubResource("condition_disarm")])
base_reward = 50
tip_max = 25
reputation_effect = {"accept": 0, "success": 3, "fail": -1, "win": 1}
haggle_min_stars = 3
success_line = "칼만 떨어졌어요. 증인 칸의 제 이름 옆에 그대로 적었습니다."
decline_line = "그럼 이번엔 제가 서죠. 서명한 손으로요."
fail_line = "칼은 끝내 안 떨어졌어요. 어른들이 웃겠네요. 값은 못 드려요."
partial_line = "칼은 떨어졌는데 피를 봤대요. 제 주머니 셈대로 조금 덜게요."
haggle_agree_line = "제 돈이라 조금만 얹을게요."
haggle_refuse_line = "제 주머니가 허락하지 않아요. 처음 값으로 해 주세요."
requires_flags = PackedStringArray("story.end.edict.kept")
excluded_flags = PackedStringArray("story.end.edict.failed", "story.end.edict.declined")
```

- 글자 수: 사연 첫 문단 124 · 둘째 123(합 248), success 34 · decline 23 · fail 35 · partial 34 · 흥정 15 · 30.
- 조건 칸은 `data/commissions/chains/town_gown_2.tres` · `wedding_1.tres`와 같다(구현자: `wedding_1.tres`의 `partial_scores`가 `(0, 20, 40)`인지 Read로 한 번 보고, 다르면 멈추고 메인에게 — 대본 줄 `disarm_bad`의 띠 20이 그 값에 기댄다).

**`_failed.tres` · `_declined.tres`**(글 묶음 "failed" — 2661): 위와 같되 다음 네 칸만 다르다.

- `dialogue` = `"길드장의 아들 마테오입니다. 아버지가 다시 낼 조례 고칠 안에 제가 첫 서명을 했더니, 조례 편 어른들이 대학의 페루초를 대리로 세워 결투장을 냈어요. 그 학생은 칼 든 손을 두 번 스치면 교본 첫 장으로 돌아가 허리를 벤대요.` + 줄바꿈 + `아버지 판에서 못 본 걸 이번엔 보여 주세요. 받아넘긴 틈에 칼만 떨궈 주세요. 값은 길드 장부가 아니라 제 주머니에서 나가요. 그 군모 판 뒤로, 회관 연회에 브루노 아저씨 군모는 쓴 채 두자고 아버지께 청한 것도 저예요. 법에도 사람 하나 비켜 갈 자리는 있어야죠."`(첫 문단 127 · 둘째 140, 합 268)
- `success_line` = `"칼만 떨어졌어요. 아버지 안의 첫 서명 밑에 이 판을 적어 둘게요."`(37)
- `_failed`: `requires_flags = PackedStringArray("story.end.edict.failed")`, `excluded_flags = PackedStringArray("story.end.edict.kept", "story.end.edict.declined")`.
- `_declined`: `requires_flags = PackedStringArray("story.end.edict.declined")`, `excluded_flags = PackedStringArray("story.end.edict.kept", "story.end.edict.failed")`.
- `_failed`와 `_declined`는 표시 두 칸 밖이 **글자까지 같다**(T440 ④ — 같은 묶음).

### ② 이야기 셋 — `data/tales/<id>.tres`

`data/tales/redirect_serafina_kept.tres`의 꼴(`load_steps=3`, `1_tale` 스크립트 + `2_commission`, 칸 `id` · `commission` · `from_day` · `until_day` · `decline_returns` · `decline_wait_days` — `chapter` · `chain`은 적지 않음) 그대로. id = 파일 이름 = 의뢰 파일 이름:

| id | commission | from_day | until_day | decline_returns | decline_wait_days |
|---|---|---|---|---|---|
| `matteo_signature_kept` · `_failed` · `_declined` | `res://data/commissions/variants/<같은 id>.tres` | 60 | 0 | 0 | 0 |

### ③ 소식 다섯 — `data/story/news/<id>.tres`

`data/story/news/serafina_sign_plain.tres`의 꼴(`load_steps=2`, 칸 `id` · `text` · `after_chapter` · `wait_days` · `needs_end` · `requires_flags` · `excluded_flags`) 그대로. 플래그 두 칸은 모두 `PackedStringArray()`.

| id | text | after_chapter | wait_days | needs_end |
|---|---|---|---|---|
| `nino_hears_name` | `니노에게 그 이름이 닿았다고 한다. 그날 필경실에서 그는 한 줄도 베끼지 못했다나.`(46) | `&"ledger"` | 7 | `"done"` |
| `anselmo_abstain` | `모자란 한 표는 길드장 안셀모 자신의 표였다고 한다. 제 안에 손을 들면 조례를 업신여긴 셈이라나.`(55) | `&"scar"` | 5 | `""` |
| `bastiano_after_kept` | `바스티아노가 손등의 줄을 시 공증인에게 보이고 증서를 받아 갔다고 한다. 조례대로 다친 손이라나.`(54) | `&"scar"` | 6 | `"kept"` |
| `bastiano_after_failed` | `바스티아노가 멀쩡한 손등을 들어 보이며 이번에도 조례가 손을 지켰다고 했다 한다. 잔은 들지 않았다나.`(57) | `&"scar"` | 6 | `"failed"` |
| `bastiano_after_declined` | `바스티아노가 술집에서 떠들다 말고 일찍 일어났다고 한다. 니노가 다시 오지 않았다는 말을 듣고서라나.`(56) | `&"scar"` | 6 | `"declined"` |

### ④ `guild_matteo`의 끝 문장 — `data/commissions/story/guild_matteo.tres` 21행

- 전: `… 가볍게 끝내 주세요. 아버지 곁에서 장부를 적는 필경사 니노가 이 가게를 일러 줬어요."`
- 후: `… 가볍게 끝내 주세요. 아버지 장부를 적는 필경사 니노가 이 가게 이름 앞에서 펜을 멈추더군요. 까닭은 묻지 않았어요."`
- 21행의 그 문장만 바꾼다(20행 첫 문단 · 다른 칸 0). 사연 어림 249 → 266자.

## 작업 목록

### 작업 0 — 메인(읽기 · 바탕 복사, 코드 0줄)

| # | 무엇 | 완료 확인 |
|---|---|---|
| ① | `docs/DECISIONS.md`에서 `^- 266[0-5]\.` Grep, 이 나무 · `C:\godot\bravi-r02b`의 `tests/`에서 `"id": "T44[3-9]"` Grep(새 id는 쓰지 않지만 T440의 이름을 고치니 겹침만 본다) | 결정 0건(있으면 다음 빈 자리로 밀고 이 계획의 번호를 한꺼번에 고친다) |
| ② | 새 이름 Grep(`data/` · `tests/` · `scripts/`): `matteo_signature` · `nino_hears_name` · `anselmo_abstain` · `bastiano_after` · `ACT_TEXT_KEYS` | 0건 |
| ③ | 조합 열쇠: `data/commissions/` · `data/trials/`에서 `opponent_12.tres`와 `disarm_condition.gd`를 함께 가진 파일 | 0건(있으면 `PAIRED` 줄 하나를 C1b ①에 더하고 대표를 정렬 첫째로 — 2655의 꼴) |
| ④ | 골든 바탕 복사: `C:\godot\bravi-096e2\tests\golden\*.txt` → `C:\godot\bravi-088-gold\c3\golden_before\`(`6fc1d49` 그대로의 골든) | 파일 수가 원본과 같음 |
| ⑤ | R08 16판 목록(`docs/plans/R08-quest-variety-roadmap.md` 139~154행)에 `guild_matteo` · `town_gown_2` · `wedding_1`이 있는지 본다(이 계획은 `guild_matteo` 한 문장만 고치고 나머지는 본뜨기만) | `guild_matteo`가 목록에 있으면 멈추고 사용자에게(088 v2 226행은 "목록 밖") — 나머지는 "규칙 갈래에 알릴 파일"에 이름을 더함 |

### C1a — 데이터(구현자)

| # | 파일 | 무엇 | 완료 확인 |
|---|---|---|---|
| 1 | 새 `data/commissions/variants/matteo_signature_kept.tres` · `_failed.tres` · `_declined.tres` | "새 데이터 전문" ① 그대로(`_failed` · `_declined`는 네 칸만 다름) | V1 c의 T117 · T349 · T440 · T490 |
| 2 | 새 `data/tales/matteo_signature_kept.tres` · `_failed.tres` · `_declined.tres` | ② 표 그대로 | T305 · T440 |
| 3 | 새 `data/story/news/` 다섯 | ③ 표 그대로 | T411 |
| 4 | `data/commissions/story/guild_matteo.tres` 21행 | ④의 전 → 후(그 문장만) | T117 · `counter-ch4-side` 장 |
| 5 | `data/day_schedule.tres` | 1행을 `[gd_resource type="Resource" script_class="DaySchedule" load_steps=207 format=3]`로(190 → 207 — ext 198 + 새 8 + 1, 1행의 190은 전부터 낡은 값. 빠진 공백을 넣음 — tech 제안 v1.1). `ext_resource` 여덟: 이야기 셋은 180행(`t_redirect_serafina_declined`) 다음에 id `t_matteo_signature_kept` · `t_matteo_signature_failed` · `t_matteo_signature_declined`, 소식 다섯은 201행(`n_serafina_sign_plain`) 다음에 id `n_nino_hears_name` · `n_anselmo_abstain` · `n_bastiano_after_kept` · `n_bastiano_after_failed` · `n_bastiano_after_declined`(옆 줄의 꼴 그대로). `tales` 배열(206행 — 긴 줄, offset · limit으로 그 줄만 Read) 끝 `ExtResource("t_redirect_serafina_declined")` 뒤에 셋을 위 차례로, `news` 배열(209행) 끝 `ExtResource("n_serafina_sign_plain")` 뒤에 다섯을 위 차례로. **`days` 배열 · 날 파일은 건드리지 않는다**(2653) | T411 · T440 · T305, 게임이 일정을 읽음(V1 c 스모크) |

### C1b — 테스트 · 노트(구현자)

| # | 파일 | 무엇 | 완료 확인 |
|---|---|---|---|
| ① | `tests/story_tables.gd` 84~90행 | 84행 주석 끝 "T404는 한 줄의 셋을 한 단위로 센다." 뒤에 " 줄에 `texts`(끝 → 글 묶음)가 있으면 다른 묶음끼리는 글 칸(`ACT_TEXT_KEYS`)만 다를 수 있다(088c 2661)." 그리고 90행 `]` 앞에 셋째 줄 — 아래 "표 줄" | T440 · T404 |
| ② | `tests/chain_tests.gd` 1099행 다음 | `const ACT_TEXT_KEYS: Array[String] = ["dialogue", "success_line"]` 한 줄(주석 한 줄 — "막 끝 사본의 글 묶음이 다르면 이 칸만 다를 수 있다(088c 2661)") | 아래 ③ |
| ③ | `tests/chain_tests.gd` `_act_copy_diff`(1131행) | 머리를 `func _act_copy_diff(base: Commission, other: Commission, skip: Array[String] = []) -> String:`로, 1134행 지우는 칸 목록에 `skip`의 칸도 더해 지운다(`for key in ["requires_flags", "excluded_flags"] + skip:` 꼴 — 타입이 맞지 않으면 두 고리로) | T440(실제) OK |
| ④ | `tests/chain_tests.gd` `_act_end_errors`(1151~1211행) | (a) 1158행 다음에 `var texts: Dictionary = row.get("texts", {})`. `texts`가 비지 않았으면 — 열쇠가 `ACT_END_ENDS` 셋과 같고, 값이 모두 `ACT_END_ENDS` 안이고, `texts["kept"] == "kept"`이고, 끝 e마다 `texts[texts[e]] == texts[e]`(묶음의 대표는 저 자신) — 어기면 `"[①] %s 줄의 texts %s가 틀렸다" % [row["person"], str(texts)]`. (b) 1203~1206행(④)을 아래 "④의 꼴"로 바꾼다 | T440(실제) OK, 아델레 · 세라피나 줄은 지금과 같은 견줌 |
| ⑤ | `tests/chain_tests.gd` 49행 · `t440_act_end_tales`(1214~1247행) | 49행 이름을 `"막 끝 이야기(2653 · 2657 · 2661): 표의 사본 셋 · 끝 표시 문 · 날 목록 밖 · 다시 온 길 · 사본끼리 같음(글 묶음은 글 칸만 다름)"`으로. 1246행 다음(`return` 앞)에 어김 셋 — 아래 "T440 어김" | T440 OK |
| ⑥ | `tests/score_script_tests.gd` | 18행 `ROW_COUNT` 78 → **80**, 24행 이름 "의뢰 스물여덟" → "의뢰 스물아홉". 202행(`redirect_serafina_kept` "실수" 줄의 끝) 다음, 203행 주석 앞에 — 아래 "대본 줄" | T490 OK(80줄 · 종류 10) |
| ⑦ | 나무 수 단언 `tests/provoke_tests.gd` 270행 · `tests/sequence_tests.gd` 193행 · `tests/timed_tests.gd` 239행 | 131 → **134**(단언 값과 메시지의 "기대" 둘 다) | T514 · T517 · T520 OK |
| ⑧ | `tests/second_opponent_tests.gd` 180행 | 페루초 목록 끝에 `"matteo_signature_kept.tres", "matteo_signature_failed.tres", "matteo_signature_declined.tres"` | 그 테스트 OK |
| ⑨ | `tests/counter_art_tests.gd` `PORTRAITS` 끝 줄 · `tests/stage_tests.gd` `ASSIGNED` 끝 줄(둘 다 `redirect_serafina_declined.tres`가 있는 줄 — Grep으로 찾음) | 그림: `matteo_signature_*` 셋 → `"matteo.png"`. 무대: 셋 → `"piazza.tres"` | 두 테스트 OK(`RENAMED` 0줄 — 이름이 같음) |
| ⑩ | `docs/story/characters.md` | 아래 "노트" | T423 · T425 OK |

**표 줄(①)**:

```
	{"person": "matteo", "chapter": "edict", "from_day": 60, "decision": 2661,
		"tales": {"kept": "matteo_signature_kept", "failed": "matteo_signature_failed", "declined": "matteo_signature_declined"},
		"texts": {"kept": "kept", "failed": "failed", "declined": "failed"}},
```

(앞 줄 세라피나의 `}}` 뒤 쉼표는 이미 있다 — 88~89행.)

**④의 꼴**(1203~1206행을 갈음):

```
			if kept_tale != null and kept_tale.commission != null and end != "kept":
				var group := String(texts.get(end, "kept"))
				var skip: Array[String] = []
				if group != "kept":
					skip = ACT_TEXT_KEYS.duplicate()
				var diff := _act_copy_diff(kept_tale.commission, c, skip)
				if diff != "":
					out.append("[④] %s가 kept 사본과 %s 칸이 다르다" % [id, diff])
				if group != "kept" and group != end:
					var lead := _tale_in(schedule, String(map.get(group, "")))
					if lead != null and lead.commission != null:
						var same := _act_copy_diff(lead.commission, c)
						if same != "":
							out.append("[④] %s가 %s 사본과 %s 칸이 다르다" % [id, group, same])
```

(`texts`가 없는 줄은 `group` = "kept"라 지금과 같다.)

**T440 어김**(복제는 `duplicate()` — 불러온 자원은 고치지 않는다. 088b의 `_copy_schedule` · `_swap_tale` · `_tale_in`을 그대로 쓴다):

- `bad_lead`: `matteo_signature_declined`의 의뢰 복제에서 `dialogue`에 `"x"`를 붙여 갈음 → `"[④]"`를 잡아야 한다(같은 묶음 failed와 다름). 메시지 "[어김 ④] 같은 글 묶음의 dialogue 변경을 못 잡는다".
- `bad_rest`: `matteo_signature_failed`의 의뢰 복제에서 `base_reward`를 +1 → `"[④]"`(다른 묶음이어도 글 칸 밖은 kept와 같아야 함). 메시지 "[어김 ④] 글 묶음이 달라도 보수 변경을 못 잡는다".
- `bad_texts`: 표의 마테오 줄을 `duplicate(true)`하고 `"texts"`를 `{"kept": "kept", "failed": "declined", "declined": "failed"}`로 바꾼 한 줄짜리 표로 `_act_end_errors(live, [그 줄])` → `"[①]"`. 메시지 "[어김 ①] 대표가 저 자신이 아닌 texts를 못 잡는다".
- 허용(실제 데이터가 이미 보임): 마테오 kept · failed의 `dialogue`가 다른데 `[실제]`가 빈다.

**대본 줄(⑥)**:

```
	# 088c의 1막 끝 판(결정 2661): 조건 칸이 wedding_1 · relic_4(무장 해제 셋 · 여유 0.5 · 0/20/40)와 같아 같은 사건을 경로만 바꿔 쓴다. failed · declined 사본은 T440이 kept와 글 칸 밖이 같음을 본다.
	rows.append(_row(VARIANTS + "matteo_signature_kept.tres", "해냄", disarm_ok, win, 100, 100, true))
	rows.append(_row(VARIANTS + "matteo_signature_kept.tres", "실수", disarm_bad, timeout, 20, 20, false))
```

**노트(⑩)** — 긴 줄이라 Grep으로 줄을 찾고 그 줄만 Read한 뒤 Edit. 다른 칸은 건드리지 않는다. 경로는 모두 백틱으로 감싼 전체 경로:

- anselmo 374행(한 번의 놀라움) 끝 `〔노트만 → 088〕` → "드러남은 `data/story/news/anselmo_abstain.tres`(4장 뒤 — `guild_vote` 이틀 뒤). 〔판〕". 375행 나오는 판의 ` / 이름만` 앞에 ` · data/story/news/anselmo_abstain.tres`.
- nino 384행(S1)의 "088도 한 판." → "088c — 3장 끝 뒤 그 이름이 닿은 날 필경실에서 한 줄도 베끼지 못했다는 소식(`data/story/news/nino_hears_name.tres`)." (줄 끝 표시 `〔노트만 → 072〕`는 그대로 — 견습 청함은 072). 389행 나오는 판의 ` / 이름만` 앞에 ` · data/story/news/nino_hears_name.tres`, 이름만 끝에 ` · data/story/news/bastiano_after_declined.tres`.
- bastiano 341행(S1)의 "088도 한 판." → "088c — 4장 끝 뒤 소식 하나(끝마다: 손등의 줄을 공증인에게 보이고 증서를 받음 / 멀쩡한 손을 들어 조례를 말하나 잔은 들지 않음 / 니노가 다시 오지 않았다는 말에 술집에서 일찍 일어남 — `data/story/news/bastiano_after_kept.tres` · `data/story/news/bastiano_after_failed.tres` · `data/story/news/bastiano_after_declined.tres`)." (줄 끝 `〔노트만 → 072〕` 그대로). 347행 나오는 판의 ` / 이름만` 앞에 소식 셋.
- matteo 398행(S1): "088이 길드 표결 뒤 … S0 그대로. 〔노트만 → 088〕"(095 몫 뒤의 문장들)을 "088c가 1막 끝 뒤 판 하나를 더한다 — 5장 끝 표시의 사본 셋(`data/commissions/variants/matteo_signature_kept.tres` · `data/commissions/variants/matteo_signature_failed.tres` · `data/commissions/variants/matteo_signature_declined.tres`): 해냄 손은 고쳐진 조례의 장부에 증인으로 적은 제 이름, 못 해냄 · 거절 손은 아버지가 다시 낼 안의 첫 서명 때문에 조례 편 원로들이 페루초를 대리로 세웠고, 그는 값을 길드 장부가 아니라 제 주머니에서 낸다(× 페루초 · 무장 해제). 거절 = 플래그 없음. 〔판〕 095의 이듬해 몰이 판은 〔노트만 → 095〕."로. 402행(놀라움) 끝 `〔노트만 → 088〕` → "드러남은 `data/commissions/variants/matteo_signature_kept.tres`의 둘째 문단(사본 셋 모두). 〔판〕". 403행 나오는 판 끝에 사본 셋.
- ferruccio 474행 나오는 판 끝에 ` · 1막 끝 뒤 ` + 마테오 사본 셋.

## 확인

### V1 — 커밋 C1 앞

| # | 누가 | 무엇 | 기대 |
|---|---|---|---|
| a | verifier(차례는 메인이 먼저 `wait_turn.ps1 -Name story088c` 백그라운드로 받고 넘김, 명령 하나씩, 출력은 UTF-8 파일로 `C:\godot\bravi-088-gold\c3\`에) | 골든 넷 다시 쓰기 — `powershell -ExecutionPolicy Bypass -File tests\run_story_walk.ps1 -Mode base -Hands always -WriteGolden` · `… -Mode base -Long -Hands always -WriteGolden` · `… -Mode base -WriteGolden` · `… -Mode base -NoStory -WriteGolden`, 그다음 `tests\golden_day_diff.ps1 -Before C:\godot\bravi-088-gold\c3\golden_before -After C:\godot\bravi-096e2\tests\golden -MinDay 60` | `RESULT` OK, 파일마다 **처음 다른 날 60 이상**(`story_walk_100` · `story_walk_500` · `tale_walk_100` · `tale_walk_100_nostory` — 60일차 폐점의 `tale_missed.matteo_signature_*`부터. 소식 · 사연 글은 골든에 없다 — 088b에서 11일차 소식이 골든을 바꾸지 않았다). 60 앞에서 다르면 멈추고 메인에게 |
| b | verifier(같은 차례) | 걷기 여섯 손 — `powershell -ExecutionPolicy Bypass -File tests\run_story_walk.ps1 -Mode base -Hands always,half,halfb,declinekey,fail,failhurt` → `C:\godot\bravi-088-gold\c3\walk.txt`, `C:\godot\bravi-088-gold\c2\walk.txt`와 기계로 견줌(`Compare-Object`) | **같아야 할 줄**: 모든 손의 `walkratio,<손>,1-end`(늘 해냄 `72,180,40`) · 잘리는 창(`15-34` · `35-54` · `55-74` · `75-end`) · `bandend`(반반 81 OK) · `walkchap` · `walkcameo` · `walkgap` — 하나라도 다르면 멈추고 메인에게. **받아들이는 다름**: `walkratio,<손>,1-98` 여섯 줄(made가 c2 + 1 이하, fought 그대로 — 늘 해냄 87/294 → 88/294), `walkgapwin,*,1-98`, `walkfoe` · `walkmoney` · `walksum`(판 하나 × 12), `walknews`(새 소식 — 날은 2662의 어림), `walkqueue`. `walkqueue` 여섯 손 모두 **3 이하**(c2는 모두 2 — 넘으면 멈추고 메인에게, "위험"). 보고서에 손마다 표: 니노 소식 날 · 안셀모 소식 날(declinekey는 빈 칸이어도 됨) · 바스티아노 소식 날과 끝 · 마테오 판 날과 사본. **2647 "내세우는 조건"**: 새 소식 다섯 · 마테오 사본 셋이 각각 적어도 한 손에 서야 한다(바스티아노 kept = always, failed = half 계열 · fail, declined = declinekey / 마테오 kept = always · half · halfb, failed = fail · failhurt, declined = declinekey). 서지 않은 줄은 노트 경로를 되돌리고 보고 |
| c | 메인 | `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story088c -Budget 450`(전경, `PARTIAL`이면 같은 명령을 다시), 그다음 `-Long` 한 번 | `CHECK: OK` — 테스트 조각 A~D ALL PASS(T440 · T490 80줄 · 종류 10, T404 INFO의 둘인 열쇠 수 그대로(짝 표 15줄), T514 · T517 · T520 134, T117 · T349 · T305 · T410 · T411 · T421 · T422~T425 · T167 · T198 그대로 통과), storygold(42) SAME, storygold100 · storygold500 SAME(a에서 다시 씀), storylong OK, opponent 57 · pattern 125 바탕과 같음. **UI 다름 받아들이는 목록**: `counter-ch4-side`(마테오 사연 끝 문장), 연습 목록 `select-*`(새 의뢰 셋이 목록에 들면). 다른 장이 다르면 멈추고 메인이 본다 |
| d | `sonnet` 하위 에이전트(새로, 장 경로와 볼 것만) | `counter-ch4-side` 한 장(그리고 `select-*`가 달랐으면 그 한 장) | 판정 줄만 — 사연 둘째 문단의 끝 문장이 판 안 · 잘림 · 겹침 · 깨진 글자 0 |

→ **커밋 C1**(데이터 · 테스트 · 골든 넷 · 노트). 메시지에 "088c C1 — 안셀모 · 니노 · 바스티아노 소식 다섯 · 마테오 1막 끝 사본 판 · guild_matteo 한 문장(093-5), 결정 2660~2665".

### C2 — 문서(메인, 코드 0줄)

- `docs/DECISIONS.md`: 계획 088c 절 — 2660~2665 한 줄씩 + 실행에서 달라진 것.
- `docs/rules/commissions.md` 이야기 손님 절의 "막 끝 이야기"(088b) 줄 끝에: "끝마다 글이 다른 사본은 표의 `texts`로 묶고, 묶음이 달라도 글 칸 밖은 같다(088c)."
- `docs/BACKLOG.md`: 093-5 닫음((ㄷ) — 088c 2663), 088-1 닫음(받아들임 — 2664), 새 줄 "증인 줄 돌려 뽑기"(2664의 글 그대로 — 072와 함께).
- `docs/story/characters-audit.md` 77행(088 줄 — "088c 남음" → "088c **끝**", 맨 끝 칸의 셈을 실제로), 안셀모 · 니노 · 바스티아노 · 마테오 · 페루초의 수가 있는 줄이 있으면 그 줄. 로드맵 `docs/plans/091-long-run-roadmap.md`의 088 줄에 "끝"(Grep `088`로 그 줄만).
- `docs/PROGRESS.md` 끝, 보고서 `docs/reports/088c-anselmo-nino-bastiano-matteo.md`(V1 b의 손마다 표, 처음 다른 골든 날, 088 묶음 전체의 한 문단 요약).
- 이 나무의 `CLAUDE.md` 9장 진행 ① 줄: 088 묶음(088 · 088b · 088c) 끝을 한 구절로(088 v2 221행 · 2652 — 이력은 PROGRESS로, 여기엔 "끝"만).
- **마지막 걸음(088 묶음 끝 — 088 v2 2649)**: ① `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn story088c -Full`(전경, `PARTIAL`이면 같은 명령을 다시) → `CHECK: OK`. ② `docs/HANDOFF.md` 1번을 "다음은 089"로(앞 문단은 `docs/HANDOFF_HISTORY.md` 머리로), "규칙 갈래 알림" 줄에 아래 표의 수를 옮김 → 커밋. ③ 계획 번호가 바뀌므로(088 → 089) 멈추고 `/clear` 뒤 "계획 계속 진행해줘"를 청한다(CLAUDE.md 11장).

## 규칙 갈래에 알릴 파일

(088b 표에 더하는 몫 — 메인이 HANDOFF의 규칙 갈래 알림 줄에 옮긴다. R08f가 같은 수를 따로 고치고 있으니 늦게 드는 쪽이 두 갈래의 더함을 합쳐 다시 센다)

| 파일 | 이 계획이 고치는 것 | 규칙 갈래와 겹칠 곳 |
|---|---|---|
| `tests/score_script_tests.gd` | `ROW_COUNT` 78 → 80, 이름 "스물아홉", 줄 둘(202행 뒤) | R08e · f가 같은 상수를 올린다 — 합칠 때 088b +4 · 088c +2를 규칙 갈래의 수에 더함 |
| `tests/provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd` | 나무 수 131 → 134(088b +6 · 088c +3, 바탕 125) | R08e · f가 의뢰 나무를 바꾸면 합친 수 |
| `tests/chain_tests.gd` | `ACT_TEXT_KEYS` 상수, `_act_copy_diff`의 인자, `_act_end_errors` ① · ④, T440 이름 · 어김 셋 | R08e가 `_combo_key`의 덧조건 칸을 만진다 — 다른 함수라 글 겹침은 없을 것 |
| `tests/story_tables.gd` | `ACT_END_TALES` 셋째 줄 · 주석 | 없음(`PAIRED` 0줄) |
| `tests/second_opponent_tests.gd` · `counter_art_tests.gd` · `stage_tests.gd` | 페루초 목록 · 그림 · 무대 표에 셋씩 | R08f가 의뢰를 더하면 같은 줄 끝 — 먼저 든 쪽 뒤에 붙임 |
| `data/day_schedule.tres` | 1행 `load_steps` 190 → 207(공백 고침), `ext_resource` 여덟, `tales` · `news` 끝 | R08e · f가 날 파일만 고치면 없음. 이 파일을 고치면 `load_steps`를 합쳐 다시 셈 |
| `data/commissions/story/guild_matteo.tres` | 사연 한 문장 | R08 목록 밖(088 v2 226행 — 작업 0 ⑤가 다시 봄) |

## 경계

- **072**(엔딩 뒤 후일담): 안셀모 S1(조례를 고친 / 그대로 읽는 길드장) · 니노 S1(견습 청함) · 바스티아노 S1(후일담 의뢰인)은 072. 이 계획의 소식은 1막 안(3 · 4장 뒤)이고 마테오 판은 1막 끝 뒤의 막간이다. 072의 계획이 마테오 판(늘 해냄 63일차 어림)과 같은 날 다시 온 몫을 쓰면 072 작업 0이 날을 고른다(088 v2 220행). 증인 줄 돌려 뽑기(2664의 새 BACKLOG 줄)도 072가 증인 줄을 더할 때 본다.
- **095**: 마테오의 이듬해 몰이 판(멧돼지 S1과 같은 판)은 095 갈래(`C:\godot\bravi-095`). 이 나무에는 없다 — 노트 398행의 095 몫은 〔노트만 → 095〕로 남긴다.
- **089 · 097**: 2막의 안셀모 · 니노 · 바스티아노 · 마테오(S2)는 그 계획. 이 계획은 S1까지.
- **R08e · f**: `guild_hat` · `boar_drive`(마테오 놀라움의 복선)는 읽기만.

## 위험

- **`walkqueue`가 3에 닿음**: 엔딩 날 폐점에 막 끝 이야기 셋(아델레 · 세라피나 · 마테오)이 함께 줄에 선다. c2는 모든 손 2(= 둘)였으니 마테오로 3이 된다 — 한도 안이나 여유 0. 그날 다른 이야기가 이미 기다리면 4가 된다(V1 b에서 멈춤). `from_day`를 미루는 길은 T440 ①(`from_day` = 장 `min_day`)과 부딪히고, 늦게 끝나는 손에서는 어차피 셋이 함께 서므로 이 계획 안의 고칠 길은 없다 — 넘으면 메인이 사용자에게(가: 마테오 판을 072로 미룸 / 나: 걷기 한도를 4로).
- **안셀모 소식이 declinekey에서 서지 않음**: scar 5가 그 손의 4장 끝 날(event)이다. 다른 네 손(always · half · halfb · fail 계열)에 서면 2647을 지킨다. 실제 플레이어도 4장 열쇠를 두 번 거절하면 못 본다 — 받아들이고 보고서에 한 줄.
- **바스티아노 · 니노 소식이 늦게 여는 손에서 장 사건 날과 겹침**: 5장 첫날 = 4장 첫날 + 6(`gap_days`)이 되는 손에서는 바스티아노 소식(scar 6)이 그날의 event에 밀려 서지 않는다. 걷기 여섯 손은 5장이 `min_day` · 매듭 문으로 더 늦게 열려 겹치지 않는다(c2 `walkchap`). 겹치는 실제 손은 받아들인다.
- **같은 날 다른 장의 소식과 겹침**: 한 폐점에 소식 하나라 목록 앞 줄이 이긴다(새 다섯은 목록 끝). c2 `walknews`의 날로 어림하면 여섯 손 모두 빈 날이다(2662) — V1 b가 확인.
- **"다시 온 손님" 꼬리표 · 연습 목록의 사본 셋 · 옛 저장**: 088b "위험"과 같다(받아들임). 마테오 사본은 글이 둘이라 연습 목록에서 같은 의뢰인의 카드가 두 글로 선다.
- **T205 시간**: 의뢰 셋이 는다 — `check.ps1`이 `PARTIAL`을 내면 같은 명령으로 잇는다.
- **`day_schedule.tres` 1행 고침**: 지금 `load_steps=190format=3`가 읽히는 것은 Godot의 너그러움이다. 공백을 넣는 것이 맞는 꼴이고, 바꾼 뒤 일정이 안 읽히면 스모크와 T305가 곧바로 잡는다.

## 메인이 대신 고름

- U1 · U2 · U3의 기본값(위 "사용자 결정").
- 니노 +1을 증인 줄 대신 소식으로(2662), 093-5를 (ㄷ)로(2663) — 088 v2 2652가 088c에 맡긴 고름.
- V1 d의 눈 판정이 "글이 판 밖"이면 `guild_matteo`의 새 끝 문장에서 "까닭은 묻지 않았어요."를 빼고(사연 266 → 252) 같은 V1 c를 다시.
- V1 b에서 어떤 새 소식이 어느 손에도 서지 않으면: 그 소식의 `wait_days`를 같은 장의 남은 자리(ledger 1 · 5 · 9 · 10 / scar는 남은 자리가 없음 — 그때는 노트 경로만 되돌림)로 옮기고 b를 다시 한 번.

## 검토

판정 · 조건 · 일정(날 목록 밖 이야기 · 소식 자리 · 걷기 한도)과 글(인물의 다른 면 · 093-5 문장)이 함께 걸리니 **design · tech 둘 다**. tech는 특히 C1b ④의 두 겹 견줌(`texts`가 없는 줄이 한 줄도 다르게 돌지 않는지)과 V1 b의 `walkqueue` 기대, design은 마테오 사연 둘의 결(끝마다 맞는지 · 놀라움 한 구절의 무게)과 093-5 새 문장이 세 끝 모두에 맞는지를 본다.
