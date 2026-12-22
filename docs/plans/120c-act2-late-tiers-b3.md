# 계획 120c — 2막 늦은 단 ㄴ 셋째: 코르넬리아 8단 「서명 가림」과 S2 소식 둘(2장 끝으로 갈림)

- 계획 번호: 120c(120의 덧계획) · 버전 **v1.1** · 2026-12-22
- 고침(v1 → v1.1, 메인 — 검토 1회차 design D1 · 통과 조건 (a)): "처음 줄로 되돌아가"는 새 결이 아니다(F · G가 이미 준다) — 목표 1 · 3135 "손에 오는 것" · 3143 볼 거리 ① ② · `duel.md`와 노트에 넣을 문구를 실제로 새로운 것(대각선 셋을 다 지나는 3타 길에서 뒤 두 줄을 가림 — 봉인의 짝)에 맞춤. 길 · 가림 칸 · 수치는 그대로. 비차단 둘: `ferry_3` `fail_line`의 "말없이"와 전한 말을 두 문장으로 가름(design), C1 확인의 기대를 `CHECK: OK`로(tech).
- 개발 단계: 6단계 뒤 메인 스토리 묶음(진행 중 ①). 범위의 원본은 `docs/plans/120-act2-late-tiers-b.md` 3107(120c 줄) · 120b 덧계획 절. 메인이 대신 고르는 묶음이다.
- 작업 폴더 **`C:\godot\bravi`**, 가지 `story-120`, HEAD `2607fda4`(120b 끝 d7dd909 위에 Codex의 다른 계획 `docs/plans/121-part-strategy.md` v2 WIP가 얹힘 — 스토리 로드맵의 121과 별개). 차례 이름 `story120c`.
- 번호: 결정 **3134~3144**(121 WIP가 3130~3133을 씀). 새 테스트 ID 0(다음 빈 번호 **T476** 그대로 — WIP가 T474 · T475를 씀). 의뢰 트리 251 · T490 `ROW_COUNT` 404 · `ONE_OFFS` 52 · 상대 18 · UI 202는 그대로. `data/day_schedule.tres` `load_steps` 425 → **427**(새 소식 둘), `data/opponents/opponent_08.tres` `load_steps` 61 → **66**.

## 사용자에게 물을 것

- **없다(막는 것 0).** 단계를 넘지 않는다(097 안).
- 메인이 대신 고름(막지 않음, 되돌리기 쉬움 — 보고서 4번의 알림으로): **3134** 궤적 ㉥ `ferry_3`(177) → 8단 178일차, **3135** 8단의 꼴, **3136** S2를 판 사본 대신 소식 둘로(까닭은 그 절 — 메인이 받지 않으면 덧계획 120c2가 연계 판 사본 규칙부터), **3137** 까닭의 자리.
- 알릴 것: 다음은 120d(같은 번호)라 `/clear` 없이 잇는다. 컨텍스트가 200k 이상이면 C3 커밋 뒤에 끊는다. `-Full -Long`은 120d의 문서 커밋 앞, 그 뒤 `/clear`.

## 근거

- **범위**: 120 3107 — "120c = 08 코르넬리아 8단(궤적 ㉣ `marketday_4` 168 또는 ㉥ `ferry_3` 177 — 그 planner가 고름) + 노트 227행 S2의 늦은 단 첫 판 사본(2장 끝으로 갈림)". 규칙은 120 · 120b와 같다 — 버릇 · 판정 칸 · 기본 공격 0줄, `scripts/` 0줄, 새 포즈 0(2171), T113, T427 ②(끝 단은 앞 단과 고유 하나만 다름), 새 고정 날 판 0, 220 · 222 · 226~240일차는 쓰지 않음.
- **120b에서 겪은 것**(보고서): ① 표가 미리 적혀 첫 check가 한 번에 섰다 — 이번에도 고칠 표를 다 적는다(3138). ② 걷기 손 표가 9장을 202일차에 여는 두 손의 구간을 잡았다(BACKLOG 120-1) — 이번에도 작업 0ⓒ. ③ C1 check는 `storygold500`만 FAIL인 채 커밋(C2가 다시 쓰는 자리).
- **이 트리의 바탕**: 121 WIP가 상대 18명의 `graze_sword_arm` · `graze_sword_hand`를 2 → 1(08 포함 — `opponent_08.tres` 707 · 708행), `data/part_effects.tres`에 손 스침 뒤 회수 최소 0.55초 · 다리 스침 뒤 접근 0.8초 늦춤을 넣었고 이벤트 골든 72줄을 다시 썼다. 그래서 **120b 보고서의 봇 수는 바탕으로 못 쓴다** — V0을 이 트리에서 다시 잰다(작업 0ⓓ). 8단의 띠도 이 효과가 든 채로 본다.
- 데이터 · 코드로 확인한 것(트리 `2607fda4`):
  - **08 코르넬리아**(`data/opponents/opponent_08.tres`, 머리 줄 `load_steps=61 format=3`): 단 7(11 · 15 · 17 · 19 · 21 · 51일차, `tiers` 729행). 송곳 가림의 길 열(A~J — `tests/eighth_opponent_tests.gd` 42~53행 `ROUTE_SPECS`). 7단 `root_t7`(649~666행)은 6단 `root_t6`에 봉인 가림 둘(`seal_d` 613 · `seal_e` 631 — D · E와 같은 칸, 가림 [0, 1] · [2, 1]로 **마지막 줄을 비움**)을 더했다. 모든 뿌리: 예비 0.9 · 빈틈 1.0 · 무게 2.0 · `signature` · 녹청 `Color(0.15, 0.5, 0.45, 1)`. 걸음 자원 가운데 이번에 쓰는 것: `p_d1`(267 — 가 · [1] · 0.65, 찌르기 포즈) · `p_g1`(347 — 왼 · [2] · 0.65, 왼 베기 포즈) · `p_a1`(219 — 오 · [1] · 0.65, 오른 베기 포즈 — 새 걸음의 본). 버릇 "검사필 빗금"(`attack_slash` 145 — (왼, 하) → (가, 상), 주황 `Color(1, 0.75, 0.2, 1)`, 예비 1.0)은 가방 밖이다.
  - **송곳 가림의 규칙**(`docs/rules/duel.md` 67 · 114행): 빈틈 동안 가린 세로줄에 닿은 공격은 송곳에 걸려 빈틈이 닫힌다. 한 줄은 늘 빈다(가림 1~2개). 결정 835 — 단마다 가림 길의 반 이상이 마지막 타격의 줄을 가린다(7단은 열에 여섯). 표지(쇠빛 점선 · 송곳 꼭지)는 칸이 내고 예비가 시작될 때 선다.
  - **2막에 08이 서는 판**(골든 `story_walk_500.txt`, 늘 해냄 손): 168 `marketday_4`(연계 ㉣ 끝 — 첫 피 + 종 전, `chain.marketday.3`가 문) · **177 `ferry_3`**(연계 ㉥ 셋째 — 대련, 의뢰인 순례자 베네데토, 사연 "판관 나리가 이 나루 다툼을 적는다니", 해냄 한마디 "검사관이 빗금 대신 서명만 하더군요") · **190 `lastsheath_1`**(연계 ㉦ 첫째 — 다리 스침도, 의뢰인 칼집 장인 도메니코, 문 `story.act.2`라 2막의 모든 손이 만난다) · 218 `ottavia_seal`(한 번뿐인 판 — 첫 피 + 찌르기 금지, `day_218`의 머리). 08은 꼬리 · 되풀이 의뢰에 없다(`tests/story_tables.gd` 73 · 76행 주석).
  - **이야기의 날**: `data/tales/ferry_3.tres` `from_day = 177`(`chain = &"ferry"`), `marketday_4` 168, `lastsheath_1` 190, `ottavia_seal` 218. T427 ①(`tests/character_tests.gd` 1499~1502행)은 `after_tale`의 `from_day`를 읽는다 — 연계 판도 이야기라 그대로 선다(1막 08 줄의 `lace_3`과 같은 꼴).
  - **판 사본이 안 서는 자리**(3136의 근거): 8단 뒤 첫 08 판은 어느 궤적이든 연계 판(㉣이면 `ferry_3`, ㉥이면 `lastsheath_1`)이다. 연계 판에는 ① `tests/chain_tests.gd` `_chain_errors`(682~758행)가 이야기 id를 `<연계>_<n>`으로 1부터 빈틈없이(①), requires · excluded를 연계 표시 하나로(②), 의뢰를 from_day 날 파일의 머리로(③) 묶고 ② 장 끝으로 갈리는 사본 표 `ACT_END_TALES`(`story_tables.gd` 126행 · `chain_tests.gd` `_act_end_errors` 1219행)는 `chain`을 금한다. 한 번뿐인 판 `ottavia_seal`은 T410 ②(`_once_errors` 979~1030행 — 문은 `knot.*` 하나, 날 파일의 첫째)에 묶인다. 장 끝 표시로 갈리는 글의 시험된 꼴은 **소식 둘**(`data/story/news/bastiano_copy.tres` requires `story.end.edict.kept` / `bastiano_yard.tres` excluded 같은 표시 — 같은 자리 · 서로 배타, `scripts/story/story_text.gd` 416~429행 ⑥ ⑦)이다.
  - **2장 끝 표시**: 2장 id `hearing`(`data/story/chapter_02.tres` 59행, min_day 20) → `story.end.hearing.kept` · `.failed` · `.declined`(`scripts/story/story_line.gd` 46행, 끝난 장마다 옛 저장도 채움 — 2184). 지금 데이터에서 쓰는 곳 0. 소식 검사의 `all_flags`는 장마다 끝 표시를 넣는다(`tests/story_screen_tests.gd` 706행 둘레).
  - **소식의 자리**: 9장(`rite` 164) 뒤 1~26, 쓰인 날 1 · 3 · 8 · 10 · 14 · 16 · 25, 열쇠가 다시 오는 날 2 · 4 → **13은 빈다**(9장 첫날 164 손에게 177일차 폐점 = 8단 전날).
  - **봇**(`tests/verify.ps1`): 08을 `-Tier last`로 재는 것은 `tierclean` · `tierwrong`(144 · 145행)뿐이다. 나머지 08 판(`swarm*` · `spice*` 1단, `hearing*` · `matteo4*` · `oncetoll*` · `oncebooth*` · `vet3*` · `lace*` · `r08fbooth*` · `r11blace*` · `r11cdice*` 6단, `r116alenmarket4` 7단)은 단이 박혀 있다 — `verify.ps1` 고침 0.
  - **테스트 표**: `tests/eighth_opponent_tests.gd`(25 `FROM_DAYS` · 27~29 `LATE_NAME` · `LATE_ROUTES` · `LATE_TIER_INDEX` · 38 `BAG_SIZES` · 42~53 `ROUTE_SPECS` · 55~63 `TIER_ROUTES` · 65~73 `TIER_NAMES` · `_check_tiers` 221~306 · `_seal_errors` 310~324 · 581 · 582 `StyleTierPick` "기대 7"), `tests/style_tests.gd` 44행(`CORNELIA_PATH` 날), `tests/week2_frame_tests.gd` 48행(`8:`), `tests/story_tables.gd` 220행 `LATE_TIERS`(08의 1막 줄에 `"ladder_max": 21` — 1~6단이 11~21일차라 새 줄도 같은 값이 든다, T427 ③ 1470~1472행).

## 목표와 범위

이번 작업으로 확인할 결과:

1. **코르넬리아가 178일차부터 8단 "서명 가림"** — 송곳 가림 뿌리에 길 둘이 낀다. 봉인(7단)이 지나간 대각선과 엇갈리는 비스듬한 세 줄을 긋고, **처음 짚은 줄만 비우고 나머지 두 줄을 가린다.** 새로운 것은 답이 아니라 꼴이다 — "처음 줄이 빈다"는 2타 길 F · G(4단부터)가 이미 주는 답이고, 열 길 가운데 여섯에서 처음 줄이 열려 있다. 8단은 **대각선 셋을 다 지나는 3타 길에서 뒤 두 타격의 줄을 가리는** 첫 길이고, 7단 봉인("앞 둘을 봉하고 끝을 비움")의 짝("뒤 둘을 가리고 처음을 비움")이다. 같은 3타 대각선이 봉인이면 끝 줄, 서명이면 첫 줄 — 대각선의 기울기와 표지 두 줄로 갈라 읽는다. 표지는 예비가 시작될 때 다 보인다.
2. 까닭이 단보다 먼저 닿는다 — 177 `ferry_3`의 정산 한마디 셋(해냄 · 부분 · 못 해냄 — "칼도 서명하듯 긋겠다"), 9장 첫날 + 13의 소식 둘, 190 `lastsheath_1`의 첫 문단(2막의 모든 손).
3. **S2가 판의 글에 선다** — 2장을 해낸 손은 소식 `cornelia_record`("판관 앞 기록에 결투 판을 적는다"), 그 밖의 손은 `cornelia_witness`("칙령 쪽 증인으로 판관 앞에 선다"). 노트 227행의 〔노트만 → 120〕이 〔판〕이 된다.
4. 8단이 T113 · T427(앞 단과 고유 하나만) · 결정 835(가림 길의 반 이상이 마지막 줄을 가림 — 열둘에 여덟) 안. 새 포즈 0 · 새 막는 법 줄 0 · `scripts/` 0줄.
5. 봇 판의 다시 잰 수가 이 트리의 V0과 나란히 있고 띠 안이다. 한 번 재기 셋(8단이 실제로 서는 판 둘 + 가림을 안 읽는 손)의 수가 보고서에 있다.
6. 골든: `story_walk_500`만 다시 쓰고 처음 다른 날 ≥ 178(늘 해냄 손은 190), 다른 칸은 `opponent_08/7 → /8`뿐. 100일 · OLD14 골든 그대로. 이벤트 골든은 08 줄만.
7. 걷기 손 여섯의 첫 만남 표(작업 0ⓒ)가 보고서에 있고, 까닭보다 먼저 8단을 만나는 손은 BACKLOG에 수와 함께 있다.

범위 밖: 12 페루초 7단 · 놀라움 096e2-2 · 13 마르치아 7단(→ 120d). 늦은 단 첫 판의 **판 사본**(3136 — BACKLOG 120c-1로). 새 의뢰 · 이야기 · 날 파일 0, `ottavia_seal` · `marketday_4` 글 0줄, 121 WIP의 값(스침 칸 · `part_effects`) 0줄.

## 설계 결정

3134. **궤적 — ㉥ `ferry_3`(177) → 8단 178일차**(대신 고름):
- ㉣ `marketday_4`(168 → 169)를 고르지 않는 까닭: ① 그 판은 연계 ㉣을 이은 손만 만나고, 169 뒤 첫 08 판이 `ferry_3`(연계 ㉥을 이은 손만) · `lastsheath_1`(모든 손)로 갈려 까닭을 세 판(`marketday_4` 한마디 · `ferry_3` 첫 문단 · `lastsheath_1` 첫 문단)에 실어야 한다 — 그런데 `ferry_3`은 늘 해냄 손에게 177일차라 8단 전의 손에도 같은 첫 문단으로 서므로 "요즘 칼이 …"를 실을 수 없다. ② 판의 뜻이 단과 닿지 않는다(새벽 장터의 좌판 시비).
- ㉥의 까닭: ① `ferry_3`은 "판관 나리가 이 나루 다툼을 적는" 판이고 해냄 한마디가 이미 "검사관이 빗금 대신 서명만 하더군요"다 — 검사관의 검사가 판관의 기록에 오르는 판에서 그녀가 빗금 대신 이름을 쓰기 시작한다. 단의 꼴(서명)과 노트 S2(판관 앞의 기록)가 한 판에서 묶인다. ② 178 뒤 첫 08 판은 모든 손에게 190 `lastsheath_1`(문 `story.act.2`) 하나라 첫 문단 한 곳이 모든 손에 까닭을 싣는다. ③ 고칠 판이 둘(`ferry_3` 한마디 · `lastsheath_1` 첫 문단)로 ㉣보다 적다.
- `tests/story_tables.gd` `LATE_TIERS` 끝에 `"opponent_08_act2": {"opponent": "opponent_08", "tier": 8, "from_day": 178, "after_tale": "ferry_3", "decision": 3135, "ladder_max": 21}`. `ladder_max`를 빼면 T427 ③이 11~21일차 단을 사다리 밖으로 잡는다(1막 줄과 같은 값). T427 ③의 같은 상대 빼기(2925)가 7단 줄과 서로를 뺀다. 표 코드 · T427 · T409 ④는 고치지 않는다.
- 되돌리기: 쉽다 — 한 줄.

3135. **코르넬리아 8단 "서명 가림"**(178일차 = `ferry_3` 177 + 1):
- 뜻: 판관의 기록에 오르는 판에서 검사관은 빗금 대신 이름을 쓴다. 7단 봉인(검사를 마친 두 줄을 봉하고 마지막 줄을 비움)에서 한 걸음 — **봉인의 대각선과 엇갈리게 비스듬히 그은 서명은 첫 획 자리를 남긴다.** 기록은 첫 줄부터 다시 읽힌다(2장을 해낸 손에게는 "글자는 고칠 수 있다" — 고쳐 적을 자리, 그 밖의 손에게는 칙령 쪽 증인의 서명 — 단은 결과로 갈리지 않고 뜻만 둘로 읽힌다, 2171). 더 빠르지 않고 결이 다르다.
- 손에 오는 것(v1.1 — D1): 빈 줄이 첫 타격의 줄인 것과 마지막 막기 뒤 손을 가로로 다 옮기는 것은 F(4단부터 — (왼) → (오), 가림 [2, 1])에서 이미 겪는 손이고, K는 F에 가운데 타격 하나를 더한 꼴이다 — **새 부담이 아니다**. 실제로 새로운 것은 3타 대각선 길의 읽기다: 7단까지 3타 대각선(봉인 D · E)은 "앞 둘을 봉하고 끝 줄을 비움"이었는데, 8단은 엇갈린 대각선에서 "뒤 둘을 가리고 처음 줄을 비움"이라, 3타 대각선을 보면 끝 줄이라고 외운 손이 기울기와 표지 두 줄을 다시 읽어야 한다. 마지막 막기가 반대쪽 끝이라 빈틈(1.0초)에 손을 가로로 다 옮기는 것은 F와 같다. 예비 시작에 표지 두 줄과 고리 1의 줄이 함께 보이므로 반응 싸움이 아니다(원칙 4).
- **새 sub_resource 다섯**(`load_steps` 61 → **66** — 머리 줄은 숫자만 바꾼다. 차례: 걸음 `p_k2` → 길 `sign_k` · `sign_l` → `root_t8`, 자리는 `root_t7`(649~666행) 뒤 · `tier_2` 앞. `tier_8`은 `tier_7`(693~696행) 뒤 · `[resource]` 앞):
  - 걸음 `p_k2`: `p_a1`(219~233행)의 사본, `heights = [0]`만 다름(오 · [0] · 0.65 · 오른 베기 포즈 · 이름 "송곳 가림" · 빈틈 0 · `signature` · 녹청).
  - 길 `sign_k`: `attack_name = "서명 가림"`, 방향 0 · `heights = [2]` · 예비 0.9 · 빈틈 1.0 · 무게 2.0 · `is_big false` · `signature` · `cover_columns = [1, 2]` · 왼 베기 포즈(`pose_cut_left_tell` · `hold_arm_deg 118.0` · `pose_cut_left_strike` · `recover_arm_deg 10.8`) · 녹청 · `chain = [p_d1, p_k2]`.
  - 길 `sign_l`: 같은 값에 방향 2 · `heights = [0]` · `cover_columns = [1, 0]` · 오른 베기 포즈(`pose_cut_right_tell` · `hold_arm_deg -96.0` · `pose_cut_right_strike` · `recover_arm_deg -41.9`) · `chain = [p_d1, p_g1]`.
  - `root_t8`: `root_t7`의 사본(이름 "송곳 가림" · 길 A 그대로), `variants` = 7단의 아홉 + `sign_k` · `sign_l`.
  - `tier_8`: `from_day = 178`, `attacks` = `tier_7`의 목록에서 `root_t7` → `root_t8` 하나만. `tiers` 끝에.
- 셈: 칸 K (왼, 하) → (가, 중) → (오, 상) · L (오, 상) → (가, 중) → (왼, 하) — 봉인(D · E · I · J)의 대각선 (왼, 상) ↔ (오, 하)와 엇갈리는 다른 대각선이고, 기존 길의 칸과 겹치는 길 0. 가림의 차례는 친 차례(T164가 `str(cover)`로 견줌). 길이 0.9 + 0.65 + 0.65 = **2.2초**(≤ 3.5) · 3타 · 타격 사이 0.65(≥ 0.55). 새 이름이라 `_min_tells`의 짝이 없고 "송곳 가림"의 예비 0.9는 그대로. 새 걸음은 `p_k2` 하나(`p_d1` · `p_g1`은 같이 씀 — 096e3 봉인의 앞례).
- 결정 835: 8단 열둘 가운데 마지막 줄을 가리는 길 여덟(7단의 여섯 + K(마지막 오 ∈ [1, 2]) · L(마지막 왼 ∈ [1, 0])) → 8 × 2 = 16 ≥ 12. 한 줄은 늘 빈다(가림 둘).
- 읽을 양: 길마다 1 + 가림 2 + (1 + 1) × 3 = 9 → +18(096e3 봉인과 같은 셈).
- 판당: 가방 11장 가운데 송곳 가림 2장, 그 안의 열두 길 가운데 둘 → 공격의 약 3%. 판당 수는 V2b에서 꼭 뽑는다(1 미만이면 BACKLOG 120c-2, 무게는 그대로 — 096e3-2 · 120b-2의 꼴).
- 이름을 새로 두는 까닭(2621 · 2633과 같다): 상태 글 "서명 가림 (1/3)" · 봇 `routes,` 열쇠로 판당 수를 이름으로 셈 · 봉인과 글로 갈림.
- 다른 판에 닿는 것: `lastsheath_1`(다리 — 아래 줄)은 빈 줄이 양 끝이라 어느 쪽이든 다리가 닿는다. `ottavia_seal`(찌르기 금지)은 빈 줄이 가운데가 아니라 금지에 안 걸린다.
- 되돌리기: 쉽다 — 다섯을 지우면 7단.

3136. **S2 — 판 사본 대신 소식 둘, 2장 끝으로 갈림**(대신 고름):
- 브리프 · 120 3107의 꼴은 "늦은 단 첫 판의 사본"이었다. 그 판(㉥이면 190 `lastsheath_1`, ㉣이면 177 `ferry_3`)은 연계 판이고, 연계 판의 사본은 근거의 "판 사본이 안 서는 자리" 셋(`_chain_errors` ① ② ③ · `ACT_END_TALES`의 chain 금지 · `ottavia_seal`의 T410 ②)에 걸린다. 사본을 세우려면 연계 판 사본 규칙(새 표 · 세 검사의 갈래 · 날 파일 머리가 사본으로 바뀌는 길의 확인)이 먼저 든다 — 112b 크기를 넘고 하루 목록이 서는 길에 닿는다.
- 그래서 같은 갈림을 **시험된 꼴 — 같은 자리의 서로 배타인 소식 둘**(`bastiano_copy` / `bastiano_yard`)로 싣는다. 새 규칙 0, 새 테스트 0.
  - `data/story/news/cornelia_record.tres`: `id = &"cornelia_record"` · `after_chapter = &"rite"` · `wait_days = 13` · `needs_end = ""` · `requires_flags = ["story.end.hearing.kept"]` · `excluded_flags = []`.
  - `data/story/news/cornelia_witness.tres`: 같은 자리 · `requires_flags = []` · `excluded_flags = ["story.end.hearing.kept"]`(못 해냄 · 거절 · 끝 표시 없는 손 모두).
  - `data/day_schedule.tres`: ext_resource 둘(`n_cornelia_record` · `n_cornelia_witness` — `n_bruno_apart` 줄의 꼴) · `news` 배열 끝에 둘 · `load_steps` 425 → 427.
  - 13은 9장 뒤 빈 자리(근거) · 열쇠가 다시 오는 날 2 · 4를 비키고, 9장 첫날 164 손에게 177일차 폐점(8단 전날)이다. 걸리면 멈추고 메인이 12 · 11 가운데 고른다(14 이상은 164 손에게 8단 뒤).
- 글은 S2의 두 길(기록을 적는 사람 / 칙령 쪽 증인)과 8단의 모양 한 구절을 함께 싣는다(정본 표). 두 글 모두 "…고 한다. …나." 꼴.
- 따라오는 수: 의뢰 트리 251 · `ROW_COUNT` 404 · `ONE_OFFS` 52 · `PAIRED` 그대로(새 의뢰 0 — 대본 채점 줄 0), `load_steps` +2, 소식 검사(`news_problems` ①~⑦)가 둘을 본다. 사연을 고친 판은 `lastsheath_1` 하나라 T117 · T349 · T572 · T601 · T609 ④ ⑥에 걸린다(3137). T426 ⑧은 문 사본 묶음이라 닿지 않는다.
- BACKLOG **120c-1**: "코르넬리아 S2의 판 사본 — 120c는 소식 둘로 실었다(3136). 판으로 세우려면 연계 판 사본 규칙(`_chain_errors` ① ② ③ · `ACT_END_TALES` chain 금지의 갈래, 날 파일 머리의 사본)부터. 3막 S3(칙령의 날 '끝 없음' 검사필)을 세우는 계획이 판으로 옮길지 고른다."
- 되돌리기: 쉽다 — 소식 둘과 일정 네 줄.

3137. **까닭이 실리는 자리**(2171 · 093-6 · 120 D1 — 새 단을 처음 만나는 판 앞이나 그 판의 첫 문단, 한마디는 모든 결과에 참):
- ① 177 `ferry_3`(연계 ㉥을 이은 손) — 정산 한마디 셋(해냄 · 부분 · 못 해냄)에 "칼도 서명하듯 긋겠다"(베네데토가 전하는 검사관의 말 — 어느 결과든 그녀의 다음 다짐이라 참). 거절 한마디는 그대로(거절 손은 ② ③이 싣는다).
- ② 소식 둘(3136) — 모든 손. 9장 첫날 164 손은 177 폐점(8단 전날), 169 손(열쇠 거절)은 182, 202 손(못 해냄 · 다친 손)은 215.
- ③ 190 `lastsheath_1` 첫 문단 — 버릇 귀띔 문장("검사관 코르넬리아는 제복을 세 번 스치면 …") **바로 앞**에 한 문장(끝 문장 그대로 — T349). 2막의 모든 손이 이 판을 만나고, 178 뒤 08의 첫 판이다(작업 0ⓒ가 손마다 확인). 그래서 202 손도 첫 8단 판의 사연에서 까닭을 듣는다.
- 귀띔 구절은 몸짓과 모양만(몇 초 · 어느 칸인지 말하지 않음), 소문 · 짐작 꼴: "서명하듯 비스듬히 긋고, 첫 획 자리는 비워 둔다" · "첫 자리는 비운다나". 열둘 가운데 둘이라 "늘"이라 하지 않는다.
- 그대로 두는 판: `ottavia_seal`(218 — 190 뒤라 까닭이 이미 닿음), `marketday_4`(168 — 8단 전).

3138. **테스트 · 표**(테스트 함수는 `eighth_opponent_tests.gd`만 고친다 — 120 · 120b보다 크다. 다른 파일은 표 한 줄씩):
- `tests/story_tables.gd` 220행 `LATE_TIERS` 끝에 3134의 줄. 219행 주석 끝에 " 연계 판의 늦은 단 둘째도 after_tale(opponent_08_act2 — ferry_3, 결정 3134)."
- `tests/style_tests.gd` 44행 `CORNELIA_PATH: [11, 15, 17, 19, 21, 51, 178]`(T113). `tests/week2_frame_tests.gd` 48행 `8: [11, 15, 17, 19, 21, 51, 178]`(T196), 같은 파일에서 "코르넬리아 11 · 15 · 17 · 19 · 21 · 51(늦은 단)" 주석(096e3이 1259행 둘레에 둠 — Grep)이 있으면 뒤에 " · 178(2막 늦은 단)".
- `tests/eighth_opponent_tests.gd`:
  - 표: 25 `FROM_DAYS` 끝에 178 · 38 `BAG_SIZES` 끝에 11 · `ROUTE_SPECS`에 `"K": [0, 2, [[1, 1, 0.65], [2, 0, 0.65]], [1, 2]]` · `"L": [2, 0, [[1, 1, 0.65], [0, 2, 0.65]], [1, 0]]` · `TIER_ROUTES` 여덟째 줄 = 일곱째 + `"K", "L"` · `TIER_NAMES` 여덟째 줄 = 일곱째와 같음. 54행 주석 끝에 " 8단(2막 늦은 단 — 178일차)은 7단에 K · L을 더한다."
  - 상수(29행 뒤): `## 8단의 서명 가림(결정 3135): 첫 타격의 줄을 비우고 나머지 두 줄을 가린다.` · `const SIGN_NAME := "서명 가림"` · `const SIGN_ROUTES: Array[String] = ["K", "L"]` · `const SIGN_TIER_INDEX := 7`.
  - `_check_tiers` 252행: 기대 이름 = `SIGN_NAME if SIGN_ROUTES.has(names[key]) else (LATE_NAME if LATE_ROUTES.has(names[key]) else STYLE_NAME)`.
  - 256 · 257행: `if k != LATE_TIER_INDEX` → **`if k < LATE_TIER_INDEX`**, 글 "봉인 가림은 %d단부터 선다"(8단도 I · J를 품는다 — 지금 줄은 8단에서 떨어진다). `_seal_errors`의 짝 검사(6단 → 앞 단)는 8단에서 7단의 D · E를 보므로 그대로 선다.
  - 255행 블록 뒤에 같은 꼴의 블록: `if route.attack_name == SIGN_NAME:` — `k < SIGN_TIER_INDEX`면 "서명 가림은 %d단부터 선다", 그리고 `errs.append_array(_sign_errors(route, str(names[key])))`.
  - 새 순수 함수 `_sign_errors(route: AttackData, label: String) -> Array[String]`(`_seal_errors` 뒤, 주석 한 줄 "서명 가림 길의 규칙(결정 3135): 가림 둘 · 첫 타격의 줄을 비움 · 세 타격의 줄이 모두 다름. 빈 배열이 OK다."): ① 가림이 2개가 아니다 ② 가림이 첫 타격의 줄을 가린다 ③ 타격의 줄이 셋 다 다르지 않다.
  - 어김 단언(306행 뒤, 봉인 블록과 같은 꼴): `cor.tier_count() > SIGN_TIER_INDEX`이고 8단 뿌리가 있으면 방향 0인 `SIGN_NAME` 길의 `duplicate()`에 `cover_columns = [0, 1]`을 주어 `_sign_errors`가 "첫 타격의 줄"을 잡는지, `[1]`을 주어 "가림이 2개가 아니다"를 잡는지. 데이터는 고치지 않는다.
  - 581 · 582행 `_practice_checks`: `item_count != 7` → `!= 8`, 글 "기대 7" → "기대 8". 그 함수 위 주석의 "단 고르기 일곱"이 있으면 "여덟".
  - `style_label(30)` "6단"(182행)은 그대로(30 < 51). `_t164_*` · `_marks_and_texts` · `_help_in_duel`은 **고치지 않는다** — `ROUTE_SPECS` · `TIER_ROUTES`의 새 줄로 코어가 K · L의 타격 간격 · 마지막 STRIKE의 `cover` · 읽는 손 · 안 읽는 손을 잰다(096e3 2636의 꼴). 새 길에서 다르게 돌면 고치지 말고 보고.
- 고칠 것이 없어야 하는 것(떨어지면 데이터를 먼저 의심): T427(열여섯 줄), T113(`t113_limits`), T114, T162(`cover_tests` — 시험 상대), T164 · T165, T117 · 버릇 귀띔, T409 ④, T410(`ottavia_seal` 그대로), T136~T138, T551(08이 서는 관중 앞에서 판이 있으면 그 재주는 새 단에도 그대로), 막는 법 한도, T422~T425, `pattern_cell_tests`, 소식 검사(`news_problems`), T404(`PAIRED` 그대로).
- Grep 명단(C1b ⑧ — `tests/` · `tests/fixtures/` · `tests/verify.ps1`에서 `opponent_08` · `CORNELIA_PATH` · `tier_count` · `item_count` · `봉인 가림` · `LATE_TIER_INDEX` · `"단이` · `51`): 기본 규칙은 120 3112 — 옛 끝 단의 결을 뜻하면 단 번호로 박고, "끝 단"을 뜻하면 새 단으로, 지우거나 느슨하게 하지 않음. 갈리면 메인이 고른다.
- 되돌리기: 쉽다 — 표 줄과 함수 하나 · 상수 셋.

3139. **봇 판**(120b 3124의 꼴 — **V0은 이 트리에서 다시 잰 값**):
- **다시 재는 단계**(`check.ps1 -Bots tierclean,tierwrong`): 08 줄만 달라지고 다른 상대 줄은 V0과 글자까지 같다(같지 않으면 멈춤).
- **한 번 재기 셋**(V2b — verifier, 커밋 없음, 새 단계 0, `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\run_duel_stats.ps1 <인자>` 하나씩, 앞 단(7)의 줄이 V0 쪽):
  - ㉮ `sheath8`: `-Commission res://data/commissions/chains/lastsheath_1.tres -Opening 3 -Nine -Runs 60 -Tier 7,8 -Finisher low` — 190, 다리 스침도.
  - ㉯ `seal8`: `-Commission res://data/commissions/variants/ottavia_seal.tres -Opening 3 -Nine -Runs 60 -Tier 7,8` — 218, 첫 피 + 찌르기 금지(096e3 `dice`의 꼴 — 기본 봇).
  - ㉰ `blind8`: `verify.ps1` 187행 `swarmblind`의 인자에서 `-Tier`만 `7,8`(가림을 안 읽는 손 — `swarm_customs`는 단을 재는 그릇).
  - 인자가 도구 · 판에 맞지 않으면 verifier가 고친 인자와 까닭을 보고한다 — 두 단을 같은 인자로 재는 것만 지키면 된다.
- 띠(120b 3124와 같음): ① 평균 판 길이 앞 단 + 15초 이하 · 30~180초(앞 단이 이미 30초 아래면 바닥은 보고만) ② 시간 초과 앞 단 + 3 이하 ③ 해냄(100점) 수 앞 단 − 6 이상(㉮ ㉯). `tierclean` · `tierwrong` · ㉰는 ①②만. ㉮ ㉯가 두 단 모두 100점 0이면 ③은 못 잼으로 적고 BACKLOG(120b-3의 꼴).
- **판당 수**(꼭 뽑는다): `routes,` 줄에서 "서명 가림"으로 시작하는 열쇠의 합 ÷ 그 앞 `stat,` 줄의 판 수(`tierclean` · `tierwrong`의 08 줄, ㉮~㉰). ㉰는 `cover,` 줄의 판당 걸림 수도 7 → 8로 견준다 — 안 읽는 손(마지막 줄로 치는 손)이 더 걸리면 뜻한 결이다(서명은 마지막 줄을 가린다). 1 미만이면 BACKLOG 120c-2.
- **사다리**(C2 — 띠 밖일 때만, 커밋 없이, 두 걸음까지): ① `sign_l` 빼기(`root_t8` 변주 · 표 `TIER_ROUTES` 8단의 L · `SIGN_ROUTES`의 L — 읽을 양은 +9로 여전히 늚, 겹침 7/11 ≥ 반) ② 그래도 밖이면 멈추고 메인이 고른다.

3140. **골든**(120b 3125의 꼴): `tests/golden/story_walk_500.txt` 하나만 다시 쓴다(OLD14 셋 · 100일 셋은 그대로 — `git status`에 없어야). 견줌 ① `golden_day_diff.ps1 -MinDay 178 -SkipFrame` → `RESULT: OK`(`EARLY`면 되돌리고 멈춤 — 늘 해냄 손의 첫 8단 판은 190 `lastsheath_1`, 177 `ferry_3`은 7단 그대로). 견줌 ② 칸 — 다른 칸이 `opponent_08/7 → /8`(178일차부터)뿐, 이름 · 돈 · 평판 · 싸운 수 · flags 칸 같음(소식은 골든 줄에 안 실린다 — 112b). 이벤트 골든 `run_event_digest.ps1 -SkipImport` → 건너뜀이 08 줄뿐 → `-Write` → `EVENT DIGEST OK <줄 수> skipped 0`(121 WIP가 쓴 72줄이 바탕). 밖이면 쓰지 않고 멈춘다.

3141. **노트 · 자리 표**(C1a — `docs/story/characters.md`, 백틱에는 데이터에 있는 경로만 · 장 끝 표시는 백틱 없이 말로 — 노트 꼴 14행):
- `cornelia` S2(227행) 전체를 바꾼다: "  - S2 2막: (방향) 칙령도 글자 그대로 지키려 한다. 9장 첫날 + 13의 소식이 2장 끝으로 갈린다 — 2장을 해낸 손에서는 '글자는 고칠 수 있다'던 사람으로 판관 앞 기록에 결투 판을 적고(`data/story/news/cornelia_record.tres`), 그 밖의 손에서는 칙령 쪽 증인으로 판관 앞에 선다(`data/story/news/cornelia_witness.tres`). 178일차에 2막 늦은 단(8단 서명 가림 — 봉인과 엇갈리게 비스듬히 세 줄을 긋고 처음 짚은 줄만 비운다). 까닭은 177일차 `data/commissions/chains/ferry_3.tres`의 정산 한마디 셋('칼도 서명하듯 긋겠다'), 같은 소식 둘, 190일차 `data/commissions/chains/lastsheath_1.tres`의 첫 문단이 싣는다. 늦은 단 첫 판의 사본은 짓지 않았다 — 그 판이 연계 판이다(120c 3136). 〔판〕"
- 칼과 사연(231행)의 "…같은 글자다)." 뒤에 " 178일차에 둘째(서명 가림 — 봉인과 엇갈리게 비스듬히 그어 뒤 두 줄을 가리고 처음 짚은 줄만 비운다, 봉인의 짝. 판관의 기록에 이름을 남기는 사람의 칼이다)."
- 나오는 판(232행): "상대 `data/commissions/chains/marketday_4.tres`" 앞에 "상대 `data/commissions/chains/ferry_3.tres` · `data/commissions/chains/lastsheath_1.tres` · "(116 · 119가 빠뜨린 둘 — T424 INFO의 셈), 줄 끝에 " / 소식 `data/story/news/cornelia_record.tres` · `data/story/news/cornelia_witness.tres`".
- `docs/story/characters-audit.md`(C3): `INFO T424`의 cornelia 줄, 120 배정 줄(118행)의 "남은 칸: 코르넬리아 S2(늦은 단 첫 판 사본 → 120c)" → "**120c 끝 — 08**(칸 바뀜 1 — 코르넬리아 S2 〔노트만 → 120〕 → 〔판〕, 판 사본 대신 소식 둘 — 3136)".
- 옛 글 인용: 구현자가 `docs/story/` · `tests/`에서 `ferry_3`의 옛 한마디 구절("행렬은 나루터에서" · "말없이 닫아 주더군요" · "빗금 대신 서명만")과 `lastsheath_1` 첫 문단을 Grep(노트 557행의 "판관 나리 앞에서 그대로 말하겠습니다"는 새 해냄 한마디에 남는다). 인용이 깨지면 그 구절을 남기는 쪽으로 정본의 "줄일 꼴"을 쓴다.

3142. **겹침 · 확인 · 문서 · 커밋**(120b 3127의 꼴):
- 겹침(작업 0ⓑ — 결정 2760): 공용 `main`을 fetch해 `git diff --stat HEAD...main -- data/opponents/opponent_08.tres data/day_schedule.tres data/commissions/chains/ferry_3.tres data/commissions/chains/lastsheath_1.tres tests/story_tables.gd tests/style_tests.gd tests/week2_frame_tests.gd tests/eighth_opponent_tests.gd tests/golden`. 상대 데이터는 빈 출력이어야 한다(아니면 멈춤). 테스트 파일이 겹치면 줄 범위만 보고.
- 확인: 메인의 `check.ps1` 한 줄(봇은 `-Bots`, 500일 골든은 `-Long`), 긴 견줌(걷기 손 표 · 봇 V0 ↔ 새 · 한 번 재기 · 골든 · 이벤트 골든)은 verifier, 패턴 찍기 눈 판정은 새 sonnet 하위 에이전트(P1). playtester 0.
- 커밋 셋: C1 노트 · 데이터 · 표 · 글 · 테스트 → C2 봇의 수 · 골든 · 이벤트 골든(사다리를 밟았으면 그 값) → C3 문서. **`-Full` 없음 · `/clear` 없음**(다음은 120d). 컨텍스트가 200k 이상이면 C3 커밋 뒤에 끊는다. 121 WIP의 파일은 이 계획의 커밋에 넣지 않는다(`git add`는 이 계획이 고친 파일만).
- C3 문서: `docs/DECISIONS.md` "계획 120c" 절(3134~3144 한 줄씩 + 실행 줄), `docs/rules/duel.md` 114행(코르넬리아 괄호의 "7단 \"봉인 가림\"(… — 계획 096e3 2633)" 뒤에 " → 178일차 8단 \"서명 가림\"(봉인과 엇갈리게 비스듬히 세 줄을 긋고 뒤 두 줄을 가려 처음 짚은 줄만 비운다 — 봉인의 짝, 처음 줄이 비는 답은 F · G와 같다 — 계획 120c 3135)"), 노트 · 자리 표(3141), `docs/BACKLOG.md`(새 120c-1 · 120c-2(판당 수 1 미만이면) · 120c-3(P1이 넘긴 뷰가 있으면), 120-1에 "120c: " 한 줄(작업 0ⓒ의 W 손 · 구간, 없으면 "해당 없음"), R08f-2 끝에 " 08 8단이 이 가지에 듦(120c)."), `docs/HANDOFF_BOARDS.md`(볼 거리 — 3143 끝), 로드맵 `docs/plans/097-act2-roadmap.md` 315행 120 줄의 "**120b 끝 — 02 · 06**" 뒤에 " · **120c 끝 — 08**", `docs/PROGRESS.md` 끝, 이 작업 폴더의 `CLAUDE.md` 9장 진행 줄의 한 구절("… 120b(…) 끝 · 120c(코르넬리아 8단 서명 가림 178일차 · S2 소식 둘) 끝. 다음은 120d"), `docs/HANDOFF.md`(다음은 120d — `/clear` 없이 잇되 200k 이상이면 끊는다, 다음 빈 결정 3145 · 다음 빈 테스트 T476).

3143. **글**(아래 "글의 정본"이 정본. 아라비아 숫자 · 조건 이름 없음):
- 한도: 사연 T117 280자 · 문단 둘, 소식 `NEWS_MAX` 60 · id 24자, `FORBIDDEN` 글자 0. `ferry_3`의 정산 한마디는 지금 해냄이 81자로 `SETTLE_MAX`(56) 검사 밖의 판이다 — 새 한마디는 지금 그 파일의 가장 긴 줄(81) 이하로 두고, 걸리는 검사가 있으면 줄일 꼴. 괄호의 수는 손으로 센 어림 — 구현자가 `length()`를 보고한다.
- `lastsheath_1` 첫 문단의 새 문장은 버릇 귀띔 문장 바로 앞(끝 문장 그대로 — T349). 새 문장에 조건 낱말 · 버릇 낱말("다리" · "스치" · "제복" · "빗금" · "세 번" · "몸통")과 송곳 가림의 이름 낱말("송곳" · "가림")을 쓰지 않는다 — 119c R4의 규칙. 08에 `NO_COMMON_HINT` 같은 금지 낱말 표가 있으면(구현자가 Grep) 그것도.
- 말씨: 도메니코 하오체, 베네데토 합니다체, 소식은 "…고 한다. …나." 꼴.
- 볼 거리(C3가 `docs/HANDOFF_BOARDS.md`에): 연습 화면의 "코르넬리아 8단"이나 `tools/play-story-ch1.ps1 -Day 190`으로 `lastsheath_1`에서 ① 서명 가림의 첫 줄이 예비 시작에 표지 없는 줄로 읽히는가(되돌아 치는 손 자체는 4단부터의 F와 같다) ② 같은 3타 대각선인 봉인(끝 줄이 빔)과 서명(첫 줄이 빔)이 기울기와 표지로 갈려 읽히는가 — **8단이 앞 단과 다르게 느껴지는가, 아니면 F의 연장으로만 느껴지는가**(뒤쪽이면 BACKLOG에 새 줄 120c-4로 적고 2막 점검 123이 고른다), 외운 길이 배신한 느낌은 아닌가 ③ K의 첫 고리 (왼, 하)가 버릇 검사필 빗금의 첫 칸과 헷갈리지 않는가 ④ 정산 한마디 · 소식 · 첫 문단이 단을 납득시키는가 ⑤ 판당 수를 곁에.

3144. **판 · 알림**: 새 판 없음(볼 거리만). 규칙 갈래 알림은 아래 "규칙 갈래에 알릴 파일"을 작업 0ⓔ에서 HANDOFF 규칙 갈래 알림 줄로.

### 글의 정본

| 자리 | 지금 | 새 글(어림 자 수) | 줄일 꼴 |
|---|---|---|---|
| 새 `data/story/news/cornelia_record.tres` `text` | — | 코르넬리아가 판관 앞 기록에 결투 판을 적는다고 한다. 칼도 서명하듯 긋고 첫 자리는 비운다나.(53) | 코르넬리아가 판관 앞 기록에 판을 적는다고 한다. 칼도 서명하듯 긋는다나. |
| 새 `data/story/news/cornelia_witness.tres` `text` | — | 코르넬리아가 칙령 쪽 증인으로 판관 앞에 선다고 한다. 칼도 서명하듯 긋고 첫 자리는 비운다나.(53) | 코르넬리아가 칙령 쪽 증인으로 선다고 한다. 칼도 서명하듯 긋는다나. |
| `chains/lastsheath_1.tres` 첫 문단 — "검사관 코르넬리아는 제복을 …" 앞 | — | 세관 검사관은 요즘 칼도 서명하듯 비스듬히 긋고, 첫 획 자리는 비워 둔다 하오.(+44 — 사연 어림 224 → 268) | 그 검사관은 요즘 칼도 서명하듯 비스듬히 긋는다 하오. |
| `chains/ferry_3.tres` `success_line` | 함은 닫힌 채 세관을 지났습니다. 검사관이 빗금 대신 서명만 하더군요. 행렬은 나루터에서 배를 기다립니다. 판관 나리 앞에서 그대로 말하겠습니다.(81) | 함은 닫힌 채 세관을 지났습니다. 검사관은 빗금 대신 서명만 하고, 앞으로는 칼도 서명하듯 긋겠다더군요. 판관 나리 앞에서 그대로 말하겠습니다.(80) | 함은 닫힌 채 세관을 지났습니다. 검사관은 빗금 대신 서명만 하고, 칼도 서명하듯 긋겠답니다. 판관 나리 앞에서 그대로 말하겠습니다. |
| 같은 파일 `fail_line` | 함을 세관 탁자에서 열었습니다. 안을 본 검사관이 말없이 닫아 주더군요. 행렬은 나루터에서 배를 기다립니다. 값은 못 드립니다. | 함을 세관 탁자에서 열었습니다. 안을 본 검사관이 말없이 닫아 주고 서명하더군요. 칼도 서명하듯 긋겠답니다. 값은 못 드립니다.(어림 70 — 구현자가 `length()`로 다시 셈) | — |
| 같은 파일 `partial_line` | 부탁한 대로 다 되지는 않았답니다. 덜겠습니다. | 부탁한 대로 다 되지는 않았답니다. 검사관은 칼도 서명하듯 긋겠다더군요. 덜겠습니다.(47) | — |

- `ferry_3`의 사연 · 거절 · 흥정 줄은 그대로. 해냄 · 못 해냄에서 빠지는 "행렬은 나루터에서 배를 기다립니다"는 `ferry_4`의 사연이 행렬을 다시 세우므로 뜻이 빠지지 않는다 — 다만 3141의 인용 Grep에 걸리면 그 문장을 남기고 줄일 꼴을 쓴다.
- `ottavia_seal` · `marketday_4` · `giovanna_chest`의 글은 그대로.

## 작업 목록

### 작업 0 — 바탕(메인 + verifier)

- ⓐ **메인이 알린 이 트리의 `check -Full -Long` 결과가 OK인 것을 믿는 바탕으로 삼는다**(FAIL이면 121 WIP의 고침이 먼저 — 이 계획 밖, 멈춘다). 가지 `story-120`의 HEAD가 `2607fda4`인지(`git log -1`), 작업 나무가 깨끗한지.
- ⓑ 겹침(3142)의 `git diff --stat` — 상대 데이터 빈 출력.
- ⓒ **걷기 손 표**(verifier — 메인이 `wait_turn.ps1 -Name story120c -MaxWaitSec 0`을 백그라운드로 받고 이름을 넘김, 끝나면 `-Release`): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\run_story_walk.ps1 -Mode base -Long`(여섯 손)의 출력을 스크래치패드에 UTF-8로. `walk,` · `walkchap,` 줄에서 손마다 한 줄: 2장의 끝(해냄 · 못 해냄 · 거절 — 소식 둘 가운데 어느 쪽인지) · 9장 첫날(→ 소식 날 = + 13) · `ferry_3` 날(없으면 "-") · `lastsheath_1` 날 · 178일차 이후 첫 `/opponent_08/` 판(이름 · 날). 판정: 첫 판이 `lastsheath_1`이거나 그 날이 그 손의 소식 날보다 뒤면 OK. 첫 판이 연계가 늦은 `ferry_3` · `marketday_4`(8단 전 손에게도 같은 글로 서는 판)이면 W(3137 — BACKLOG 120-1에 손 · 구간). **그 밖의 판이면 멈추고 메인이 3143의 규칙으로 그 판 첫 문단에 한 문장을 더할지 고른다.** 판이 바뀌는 일이 아니라 V0 나무에서 잰다(단 칸만 다를 뿐 판의 차례는 같다 — 소식은 판의 차례를 안 바꾼다).
- ⓓ V0: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\check.ps1 -Turn story120c -Budget 450 -Bots tierclean,tierwrong` → `CHECK: OK`, 봇 로그와 `tests/golden/story_walk_500.txt` · `tests/golden/event_digest.txt`의 사본을 스크래치패드에. 이것이 3139의 "앞"이다(120b 보고서의 수는 121 WIP 앞이라 쓰지 않는다).
- ⓔ "규칙 갈래에 알릴 파일"을 `docs/HANDOFF.md` 규칙 갈래 알림 줄로(작업 전에).
- 완료 확인: 손 표 여섯 줄 · V0 로그 두 개가 스크래치패드에 있고, 겹침 출력이 보고에 한 줄.

### C1 — 노트 · 데이터 · 표 · 글 · 테스트(구현자 — Sonnet, Edit로만, 줄 범위를 지시문에)

- C1a 노트(3141) — 데이터보다 먼저.
- C1b ① `data/opponents/opponent_08.tres`(3135 — 다섯, `load_steps` 61 → 66) ② 소식 둘 `data/story/news/cornelia_record.tres` · `cornelia_witness.tres`(`bastiano_yard.tres`의 꼴) · `data/day_schedule.tres`(3136, `load_steps` 425 → 427) ③ 글 — 정본 표 그대로(`chains/ferry_3.tres` 한마디 셋 · `chains/lastsheath_1.tres` 첫 문단, 3143) ④ `tests/story_tables.gd` `LATE_TIERS` 한 줄 · 219행 주석(3134 · 3138) ⑤ `tests/style_tests.gd` · `tests/week2_frame_tests.gd` · `tests/eighth_opponent_tests.gd`(3138 — 582행 "기대 8"과 `_sign_errors` · 어김 단언 포함) ⑥ Grep 명단(3138) — 기본 규칙이 뚜렷한 것은 고치고, 갈리는 것만 줄 번호 · 지금 값 · 제안과 함께 보고. 소식 id를 이름으로 세는 테스트가 있으면(`bruno_apart`를 Grep) 같은 꼴로 더한다.
- 구현자 보고: `opponent_08.tres`의 `load_steps` 수, 정본 표 여섯 줄의 `length()`(`lastsheath_1`은 고친 뒤 `dialogue.length()`도), 고친 테스트 파일 · 줄, ⑥의 명단, 인용 Grep(3141) 결과.
- 완료 확인 ①(메인): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\check.ps1 -Turn story120c -Budget 450` → 기대 요약 `CHECK: OK`(`storygold500`은 `-Long`일 때만 돌고 이벤트 골든은 check의 걸음이 아니라, 두 골든의 다름은 C2의 다시 쓰기 앞에서만 보인다), tests ALL PASS(T427 · T409 · T196 · T113 · T114 · T136~T138 · T162 · T164 · T165 · T117 · T349 · T572 · T601 · T609 ④ ⑥ — `bubblestat` 줄을 보고에 — · 소식 검사 `news_problems` 포함) · UI 202 same · 상대 · 패턴 찍기는 08의 새 · 바뀐 장만 다름(P1로). `PARTIAL`이면 같은 명령을 다시. 실패가 ⑥의 명단 밖이면 멈추고 메인이 고른다.
- 커밋 C1.

### V1 — 봇 다시 재기(메인)

- `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\check.ps1 -Turn story120c -Budget 450 -Bots tierclean,tierwrong` → 08 줄과 V0(작업 0ⓓ)을 견준 표(평균 판 길이 · 시간 초과 · 판당 수). 다른 상대 줄이 V0과 글자까지 같은지는 verifier가 기계로 견준다(V2b와 한 묶음).
- 완료 확인: 띠 ①② 안(밖이면 C2 사다리).

### V2b — 한 번 재기 셋(verifier — 작업 0ⓒ와 같은 차례 받기 · 놓기)

- 3139의 ㉮~㉰를 하나씩(출력은 UTF-8 파일), 단마다 평균 판 길이 · 시간 초과 · 100점 · 진 판 · 판당 수(㉰는 `cover,` 걸림 수도)의 표. V1의 다른 상대 줄 견줌도 여기서.
- 완료 확인: 표 세 줄 + 띠 판정. 밖이면 C2 사다리.

### P1 — 패턴 찍기 판정(새 sonnet 하위 에이전트, 메인은 장을 Read하지 않는다)

- 볼 장: 확인 ①이 다르다고 낸 08의 패턴 · 상대 찍기 장(없으면 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\run_pattern_shots.ps1 -Only opponent_08 -Tier 8 -Shots <스크래치 폴더>`, 견줄 앞 단은 `-Tier 7`). 볼 것: ㉠ K · L 두 길 — 예비 시작 장에 고리 셋이 (왼, 하) ↔ (오, 상) 대각선에 서고, 쇠빛 점선 · 송곳 꼭지가 두 줄(K: 가운데 · 오른, L: 가운데 · 왼)에 서며 고리 1의 줄에는 표지가 없는가, 상태 글 "서명 가림 (1/3)" ㉡ K의 고리 1 (왼, 하)가 버릇 검사필 빗금의 예비 장(같은 칸 · 주황 · 표지 없음 · 고리 2가 (가, 상))과 한눈에 갈리는가 ㉢ (왼, 하) · (오, 상)의 고리와 표지가 아래 패널 · 내 칼자루에 가리지 않는가(120b-4의 꼴) ㉣ 7단 봉인(I · J)과 대각선 · 빈 줄로 갈리는가. 판정 줄만 받는다.
- 완료 확인: ㉠~㉣ 판정 줄. ㉡ ~ ㉣이 안 되면 뷰 BACKLOG 120c-3으로 넘기고 길은 빼지 않는다. ㉠에서 표지가 줄을 못 가리키면 멈추고 메인이 고른다(표지는 지금 규칙의 것 — 새 표지 0).

### C2 — 사다리 · 골든(구현자 + verifier)

- 띠 밖이면 3139의 사다리(커밋 없이 다시 재고, 안이면 그 값으로).
- 골든(3140): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\run_story_walk.ps1 -Mode base -Long -Hands always -WriteGolden` → `golden_day_diff.ps1 -MinDay 178 -SkipFrame` + 칸 견줌 → 이벤트 골든.
- 완료 확인: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\check.ps1 -Turn story120c -Budget 450 -Long` → `CHECK: OK`(storygold · storygold100 · storygold500 · storylong OK, tests ALL PASS). `git status`에 100일 · OLD14 골든 없음.
- 커밋 C2.

### C3 — 문서(메인)

- 3142의 C3 목록. 보고서 `docs/reports/120c-act2-late-tiers-b3.md`(손 표 여섯 줄 · V0 ↔ 새 · 한 번 재기 표 · 판당 수 · P1 판정 줄 · 대신 고른 것 넷).
- 완료 확인: 커밋 C3, HANDOFF 1번이 "다음은 120d".

## 완료 기준

1. 확인 ①과 C2의 `check.ps1`이 OK(C2는 `-Long`).
2. 08 8단이 178일차에 서고(T427 ① `after_tale` `ferry_3`), T113 · T136~T138 · 결정 835 안, `_sign_errors` · 어김 단언 둘이 서고, 새 포즈 · 막는 법 줄 0.
3. V1: 다른 상대 줄은 V0과 글자까지 같고 08 줄은 띠 안(또는 사다리 뒤의 수가 볼 거리에).
4. V2b: 세 판의 두 단 수와 판당 수가 보고서에 있고 띠 안(또는 사다리 · BACKLOG 120c-2).
5. 골든 견줌 ① ② OK, 이벤트 골든 OK, 100일 · OLD14 골든 그대로.
6. P1 ㉠~㉣의 판정 줄(안 되는 것은 BACKLOG로 넘겨도 완료 — ㉠ 제외).
7. 정본 여섯 줄의 `length()`가 한도 안, 소식 검사 PASS, 노트 S2가 〔판〕.
8. 작업 0ⓒ의 손 표가 보고서에 있고, 까닭보다 먼저 8단을 만나는 손이 BACKLOG 120-1에 있다(없으면 "해당 없음").

## 위험

- **W1 연계가 늦은 손** — `ferry_3` · `marketday_4`를 178일차 뒤에 만나는 손은 그 판을 8단으로 치르고 한마디(까닭)는 판 뒤에 듣는다. 두 판의 첫 문단은 8단 전의 손에게도 같은 글로 서서 고치지 않는다. 그 손도 소식(9장 첫날 + 13)이 앞이면 OK. 작업 0ⓒ가 세고 BACKLOG 120-1에 묶는다.
- **W2 서명의 첫 칸이 버릇의 첫 칸** — K의 고리 1 (왼, 하)는 검사필 빗금의 첫 타격과 같은 칸 · 같은 왼 베기 포즈다. 갈리는 것은 색(녹청 / 주황) · 예비 시작의 두 줄 표지 · 고리 2의 자리((가, 중) / (가, 상)) · 상태 글이다. 뜻으로는 맞다("빗금 대신 서명"). P1 ㉡, 볼 거리 ③. 헷갈리면 사다리 ①(`sign_l`만 남기기 — L의 첫 칸은 (오, 상))을 메인이 고른다.
- **W3 서명 가림이 드물 수 있다** — 가방 11장 가운데 2장 · 열두 길 가운데 둘(약 3%)이라 판당 수가 1 아래일 수 있다(096e3-2 · 120b-2의 꼴). 무게는 그대로, BACKLOG 120c-2.
- **W4 되돌아 치는 빈틈** — 마지막 막기가 반대쪽 끝이라 빈틈(1.0초)에 손을 가로로 다 옮긴다. 표지와 고리 1이 예비 시작에 보이므로 반응 싸움이 아니라고 보지만(원칙 4), 봇의 해냄 수가 떨어질 수 있다(띠 ③). 밖이면 사다리.
- **W5 바탕이 121 WIP 위** — 팔 · 손 스침 1칸과 손 · 다리의 새 효과가 든 트리라 V0을 다시 잰다(작업 0ⓓ). 작업 0ⓐ의 check가 FAIL이면 멈춘다. 이 계획의 커밋에 121 파일을 넣지 않는다.
- **W6 사연 한도** — `lastsheath_1` 어림 268(280). 넘으면 줄일 꼴(모양 구절을 덜고 "서명하듯 비스듬히"만 남김).
- **W7 08의 단언이 많다** — `eighth_opponent_tests.gd`의 봉인 규칙이 "7단에만"을 박았다(257행). 3138이 "7단부터"로 고치고 서명 규칙을 같은 꼴로 더한다. 나머지는 Grep 명단.
- **W8 S2가 판이 아니라 소식** — 노트의 "사본"을 소식으로 싣는다(3136). 소식은 폐점 카드의 한 줄이라 판의 사연보다 가볍다. 판으로 옮기는 일은 BACKLOG 120c-1.
- **W9 공용 겹침** — 공용 `main`이 08 · 표 파일을 고쳤으면 작업 0에서 멈춘다.

## 규칙 갈래에 알릴 파일(작업 0ⓔ — HANDOFF의 알림 줄로)

- `data/opponents/opponent_08.tres` — `tier_8`(178일차): 송곳 가림 뿌리 `root_t8`에 길 둘 "서명 가림"(`sign_k` · `sign_l` — 가림 [1, 2] · [1, 0]으로 첫 줄을 비움) · 걸음 `p_k2`. 버릇 · 기본 공격 · 판정 칸 · 121의 스침 칸 0줄. `-Tier last`로 재는 08 봇은 `tierclean` · `tierwrong`뿐이고 나머지 08 걸음은 단이 박혀 있다(`verify.ps1` 고침 0). 규칙 갈래가 08을 고치면 `tier_8`이 `tier_7`과 고유 하나만 다른 꼴(T427 ②)을 지킨다. R08f-2: 08 8단이 이 가지에 들었다.
- 의뢰 글: `data/commissions/chains/ferry_3.tres`(한마디 셋) · `chains/lastsheath_1.tres`(첫 문단 한 문장 — 버릇 귀띔 문장은 그대로). 사연을 고친 판은 T349 · T572 · T601 · T609에 걸린다.
- 소식: `data/story/news/cornelia_record.tres` · `cornelia_witness.tres`, `data/day_schedule.tres`(news 둘 · `load_steps` 427 — 합칠 때 다시 셈).
- 테스트: `tests/story_tables.gd`(`LATE_TIERS` 한 줄) · `tests/style_tests.gd` · `tests/week2_frame_tests.gd`(날 표) · `tests/eighth_opponent_tests.gd`(8단 표 · `SIGN_*` · `_sign_errors` · 봉인 "7단부터" · 항목 8) · C1b ⑥이 고친 파일. `scripts/` 0줄.

## 되돌리기

- 08: sub_resource 다섯과 `tiers`의 `tier_8`을 지우면 7단. 소식 둘(+ 일정의 네 줄), 글 두 파일, 표 · 테스트 — 모두 C1 · C2 커밋을 되돌리면 된다. 골든은 V0 사본.

## 대신 고른 것(보고서 4번의 알림)

- 3134 — 궤적 ㉥ `ferry_3` → 178일차(㉣ `marketday_4`가 아닌 까닭: 까닭을 실을 판이 셋으로 갈리고, `ferry_3` 첫 문단은 8단 전 손에게도 같은 글).
- 3135 — 08 8단의 꼴(봉인과 엇갈린 대각선 세 줄, 첫 줄만 비움 — 3타 · 길 둘, 새 걸음 하나).
- 3136 — S2를 판 사본 대신 같은 자리의 소식 둘(2장 끝으로 갈림). 판 사본은 연계 판 사본 규칙이 먼저라 BACKLOG 120c-1. **메인이 받지 않으면** 덧계획 120c2(연계 판 사본 규칙 + `lastsheath_1` 사본 — 새 테스트 하나 · `_chain_errors` 갈래 · 날 머리 확인)로 미루고 이 계획의 소식 둘은 빼고 실행할 수 있다(8단과 까닭 ① ③은 그대로 선다).
- 3137 — 까닭의 자리(`ferry_3` 한마디 셋 · 소식 둘 · `lastsheath_1` 첫 문단).
- 3139 — 띠 · 사다리(`sign_l` 빼기).

## 덧계획(범위 한 줄씩 — 120 3107 그대로)

- **120d**: 12 페루초 7단 + 놀라움(096e2-2) · 13 마르치아 7단. 120c C3 뒤 새 planner. 문서 커밋 앞에 `-Full -Long`, 그 뒤 `/clear`(다음 121 — 스토리 로드맵의 121. Codex WIP `docs/plans/121-part-strategy.md`와 번호가 겹치는지는 120d planner가 메인에게 짚는다).
