# 202b 작업 0 — Godot를 띄우지 않는 몫 (①~⑥ · ⑧; ⑦은 다른 에이전트)

## ① 상태 · 합침 · -Long 갈음
- 시작 때 `git status` 빔, 가지 art-202b, HEAD 7983b99f. 충돌 표시(`^<<<<<<<` `^>>>>>>>`, docs · tests · data · scripts) 0.
- **작업 중 `tests/golden/event_digest.txt`가 수정 상태가 됐다(mtime 15:46:44) — 이 에이전트가 쓴 것이 아니다**(다른 에이전트의 골든 쓰기로 보임). 16줄(57~72행)의 넷째 칸(data_sha)만 바뀌고 다섯째 · 여섯째 칸은 같다: 15 a86aebba1eeb · 16 51f83433f704 · 17 122a17d17a6f · 18 fdb2b3f86df8.
- 충돌 여덟 파일: 병합 바탕 dc4c6972 대비 양쪽 더함 줄이 HEAD에 남음. 글자 그대로 없는 줄은 고쳐 합친 것뿐 — BACKLOG 114-6 · 118-1(그림 쪽이 취소선으로 닫음), NO_PORTRAIT(unended_zanobi.tres 하나) · 아델레 그림 줄, impact.psd1 C 목록(양쪽 합집합, 빠짐 0), ART_PENDING = opponent_19 하나, 골든은 HEAD = 265dbbd3 판(그림 쪽 16줄은 옛 data_sha).
- **-Long 갈음 diff(265dbbd3..22181098, 8515의 명령 그대로): 비지 않음 — opponent_15~18.tres 밖의 것이 있다 → 갈음 불가, C0g 뒤 · 작업 1 앞에 -Long 한 번.** 64 files, +616 -51:
  - data/commissions/chains/debt_1.tres
  - data/commissions/chains/debt_2.tres
  - data/commissions/chains/debt_3.tres
  - data/commissions/chains/debt_4.tres
  - data/commissions/chains/ferry_1.tres
  - data/commissions/chains/ferry_2.tres
  - data/commissions/chains/ferry_4.tres
  - data/commissions/chains/inn_1.tres
  - data/commissions/chains/inn_2.tres
  - data/commissions/chains/inn_3.tres
  - data/commissions/chains/lastsheath_1.tres
  - data/commissions/chains/lastsheath_2.tres
  - data/commissions/chains/lastsheath_3.tres
  - data/commissions/chains/leaflet_1.tres
  - data/commissions/chains/leaflet_3.tres
  - data/commissions/chains/leaflet_4.tres
  - data/commissions/chains/letter_1.tres
  - data/commissions/chains/letter_2.tres
  - data/commissions/chains/letter_3.tres
  - data/commissions/chains/letter_4.tres
  - data/commissions/chains/marketday_1.tres
  - data/commissions/chains/marketday_3.tres
  - data/commissions/chains/marketday_4.tres
  - data/commissions/chains/vineyard_1.tres
  - data/commissions/chains/vineyard_3.tres
  - data/commissions/chains/vineyard_4.tres
  - data/commissions/chains/widow_1.tres
  - data/commissions/chains/widow_2.tres
  - data/commissions/chains/widow_4.tres
  - data/commissions/story/circuit_adele.tres
  - data/commissions/story/circuit_prudenza.tres
  - data/commissions/story/draft_oddone.tres
  - data/commissions/story/rite_lamberto.tres
  - data/commissions/variants/adele_agostino_declined.tres
  - data/commissions/variants/adele_agostino_failed.tres
  - data/commissions/variants/adele_agostino_kept.tres
  - data/commissions/variants/adele_pass.tres
  - data/commissions/variants/adele_record.tres
  - data/commissions/variants/cataldo_line.tres
  - data/commissions/variants/concetta_stall.tres
  - data/commissions/variants/modesto_playbill.tres
  - data/commissions/variants/nofri_harvest.tres
  - data/commissions/variants/notary_adele_declined.tres
  - data/commissions/variants/notary_adele_failed.tres
  - data/commissions/variants/notary_adele_kept.tres
  - data/commissions/variants/pasqua_shelf.tres
  - data/opponents/opponent_15.tres
  - data/opponents/opponent_16.tres
  - data/opponents/opponent_17.tres
  - data/opponents/opponent_18.tres
  - data/stages/dock.tres
  - scripts/commission/counter.gd
  - scripts/economy/settlement.gd
  - scripts/ui/ambient_motion.gd
  - scripts/ui/ambient_motion.gd.uid
  - scripts/ui/ambient_motion_data.gd
  - scripts/ui/ambient_motion_data.gd.uid
  - scripts/ui/client_motion.gd
  - scripts/ui/client_motion.gd.uid
  - scripts/ui/motion_setting_row.gd
  - scripts/ui/motion_setting_row.gd.uid
  - scripts/ui/room_motion.gd
  - scripts/ui/room_motion.gd.uid
  - scripts/ui/settings_screen.gd

### git log --oneline -15
- 7983b99f 202b: HANDOFF — 곁 문단을 202b 진행 중으로(C0m 22181098 · 계획 v1.2 93ca2393 · 사용자 답 둘 · 다음 걸음 
- 93ca2393 202b C0 계획 v1.2: 젬마의 그림(제 몸) — 곧은 옆선 · 각진 어깨의 마른 몸, 바랜 산호빛 가죽 조끼 �
- 22181098 202b C0m: 뼈대 story-130(265dbbd3 — 203 끝, 새 상대 19 젬마 · 빌린 몸 세라피나)을 art-G06e(8d4dc092)에 합침
- 265dbbd3 203: HANDOFF — 203 끝(3막 1장 — 12장 posted, C3 9cede522), 다음은 204(3막 꼬리 · S3 ㄱ — 새 planner부터). �
- 9cede522 203 C3: 문서 — 결정 3254~3261 · 실행 줄, docs/rules/commissions.md(장의 손님 단락에 12장 posted · 2807 예외�
- c0881b57 203 C2: 12장 열쇠의 봇 띠 · 사다리 한 걸음 · T486 · UI 장 셋 — tests/verify.ps1에 봇 단계 posted12 · post
- 8d4dc092 G06h: HANDOFF — G06h · G06h2 끝(C3 5f19c4db), 다음 계획은 판 G06h · G06g의 답을 기다림(막지 않음). 코드 0�
- 5f19c4db G06h · G06h2 C3: 끝 문서 — 보고서 docs/reports/G06h-parry-recoil-motion.md · 결정 8481~8497 · BACKLOG(G06f-4 닫음 
- 083ddc5e G06h C2: 열린 패리의 움직임 값(8484 기본 후보 — 튕김 팔 6 · 칼 15 · 기울기 2 / 0.06초 · 머묾 0.08초 
- 82e41a94 G06h2 C2h: 움직임은 쳐내진 팔 그림이 있고 건너뜀 목록에 없는 상대에만(8490 · 8494 — parried_moves_for
- 34f97535 203 C1: 3막 1장 「날짜가 붙은 칙령」의 데이터 · 표 · 골든 — data/story/chapter_12.tres(posted, act 3, 문 2
- 9a8b38b4 203: 계획 v1.1 — 3막 1장 「날짜가 붙은 칙령」(12장 posted — 열쇠 필경사 니노의 끌어내기 × 젬마 1
- 62aeaef8 G06h2 계획 v2: 멧돼지 빼기(쳐내진 팔 그림이 있는 상대에만 — 사용자 2026-12-29)와 T878 (다)의 새 견�
- 2199acc0 202: HANDOFF — 202 끝(새 상대 19 젬마, C3 f035a836), 다음은 203(3막 1장 — 12장, 젬마 첫 얼굴 · 끌어내기
- f035a836 202 C3: 문서 — 결정 3240~3253(3253: 띠 ④ — 다 쥐는 손의 시간 초과를 값 고침 없이 받음) · 실행 줄,

## ② 번호 · 이름 · 표정
- `^- 8(49[89]|5[01]\d)\.` DECISIONS 0 · `gemma_art` · `assets/art/opponents/gemma` · `--gm-`는 202b 계획에만 · `202b-`는 계획과 HANDOFF만 — 겹침 0. `T879`는 G06f · G06h · G07 계획 · DECISIONS · HANDOFF에 글로만 나온다(G07 로드맵이 "남은 T875~T879"로 셈 — tests/*.gd에는 없음).
- 바이블 4절 표(122~189행) + 명세 "난처"와 견줌: **첫 후보 ㄱ**이 모든 줄과 둘 이상 다르다(눈 "큰 점 + 위 눈꺼풀의 짧은 곧은 선" · 눈썹 "한쪽만 바깥 끝 들림"이 글자 그대로 같은 줄 0). 새 이름 "곧은 물음" 없음.
- 가까운 줄(눈 판정에서 볼 것): 버팀(윗속눈썹 선 얹은 작은 점 — 눈이 거의 같고 눈썹 · 입으로 가름), 깐깐함(눈썹 한쪽 높음 · 곧은 짧은 입 — 눈(안경)과 눈썹 꼴로 가름).

## ③ 해시
- `~/.codex/config.toml` SHA-256 622A40F94960F0E3DDBD7661C6D0538C0401A9B4C4AE26EDADB8F3B1AE84A011
- 그림 데이터 · 애셋 PNG 목록: `sha-before.txt`(이 폴더). `*_art.tres`는 **18개**(사람 17 + 멧돼지), 애셋 폴더 18. 젬마의 것 없음(세라피나를 빌림).

## ④ 열의 표 — `work0-col.md`
- 계획의 "열 열아홉(사람 열여덟 + 멧돼지)"은 **다름**: 그녀를 뺀 사람은 17, 열은 18.
- T166 키(바탕 로그 20261229-153245-20016, 키 e5b3140): 05 499.9 · 01 515.4 · 08 516.5 · 17 519.1 · 14 520.0 · 02 523.9 · 11 530.5 · [532.1] · 07 533.7 · 16 535.3 · 03 537.0 · 12 539.9 · 13 544.4 · 06 548.3 · 10 548.4 · 18 552.7 · 15 556.0 · 04 568.2. 532.1이면 작은 7 · 큰 10(계획대로).
- 자 ①ᵍ: **ⓑ~ⓔ를 함께 넘는 이 0**. ⓑ를 12°로만 보면 가장 가까운 이는 **코르넬리아**(ⓑⓓⓔ, ⓒ만 H/S 1.08). **자노비는 ⓔ 하나뿐**(각 25.2 · W/S 0.80 · 틈 0 · F/S 0.63) — 계획의 "가장 가까운 이는 자노비"와 다름.
- **ⓑ의 둘째 조건은 서지 않는다**: 여자 넷의 각 57.2 / 10.8 / -24.5 / -2.6, 최소 -24.5(마르치아는 오른 어깨 위 소품, 세라피나는 팔 뺀 진동 자리가 섞임). x 구간에 따라 크게 흔들린다(work0-col.md 둘째 읽기) → 8502의 ⓑ 정의 · 문턱을 메인이 다시 정해야 한다.
- 여자 넷 S 125 / 133 / 113 / 180 → 8503의 S 띠 109~129.
- 머리 가운데 바닥(사람 17) 252.7(람베르토). 로산나 neck -206 · 꼭대기 319.4 · 발끝 211.1 · 모자 350.2 · 가운데 262.7 / 굴리엘모 -200 · 327.7 · 206.0 · 354.0 · 263.8 / 디아만테 -200 · 320.2 · 215.1 · 340.0 · 260.1 / 자노비 -210 · 336.6 · 219.3 · 354.7 · 273.3.
- 디아만테 표찰 비 **1.02%**(1047 / 102712px, 상자 32×43) → x0.6 = 0.61% → **ⓔ① 넓이 띠 0.4% ~ 0.61%**(1.5% 상한은 안 걸림 — 띠가 좁다).
- 세라피나 칼: sword.png 날 186.4 · 날밑÷날 **0.349**(> 0.22라 문턱은 V0 값), arm_up 224.2 · 0.268. 대기 · 대찌르기 칼은 보는 쪽으로 줄어 그려져 날(날밑 조각 중심→끝) 31.8 · 78.9이고 날밑÷날 2.9 · 1.55(비로는 뜻 없음). 쳐내진 칼(참고) 관절→끝 325.6. 날 정의는 새로 정한 것(114b 스크립트 없음).
- 세라피나 몸통 점 = 몸통 조각 상자 가운데(`opponent_view.contact_point`), torso.png 224×455의 (112, 227.5), 간격 셋 공통. 제 몸이 되면 그녀의 torso.png 가운데가 점.
- 큰 면의 색: 조각 PNG에서 잰 값(work0-col.md), 바이블 8절 토큰은 293행 아래 `--c-* · --se-* … --vc-*`.
- 새 자의 스스로 확인(`mStraight.ps1 -SelfCheck`): 합성 도형에서 S 120 · 각 9.95(10) · W · H 120 · 틈 20 · F/S 0.667 · 장화선 @125 · 대칭 1(화소 반올림). ⓕ는 **알파만** 잰다(실루엣 안 칠을 바꿔도 같음) — 가슴 종이 상자를 뺄 필요 없음.

## ⑤ Grep
- `serafina_art`: opponent_04 · opponent_19.tres, fourth_opponent_tests(T123 — 경로 · 폴더 · 스물한 장, 모자 없는 꼭대기 "기존 세 상대보다 높음": 젬마와 무관), nineteenth_opponent_tests 27 · 177~180행(몸이 serafina_art 아니면 FAIL + ART_PENDING에 19 없으면 FAIL — 202b가 뒤집을 두 줄). `SERAFINA_ART`는 그 둘뿐.
- `opponent_19`: chapter_tests 2064 · 2078 · event_digest.gd 30 · impact.psd1 91(Art='serafina' — 바꿔야 함) · nineteenth 16 · pattern_cell 34 · second_opponent 195 · stage6 13 · story_tables 197 · ui_shots 843 · verify.ps1 421~425 · data posted_nino · milliner_sleeve.
- `ART_PENDING`: stage6_tests 13(= ["opponent_19.tres"]) · 98, 다른 시험 11~18이 "제 상대가 없어야"를 단언.
- `_art.tres`를 도는 곳(그림 단언): hit_art_tests 183~194(opponent_* 전부 — head_hit 없음 · KNOCKED_STEMS 밖이면 arm_knocked 없음; T860/861, KNOCKED_STEMS 15행), eighth 802~825(T166 키 순위, 빌린 몸은 한 번만), ninth T185(다른 그림 해시 고정 목록), stage6 97~102(바르톨로 몸 금지), opponent_breath(19까지 — COUNT 18 → 19), duel_stats(OpponentData만).
- 순위 테스트: T166은 코르넬리아(516.5)가 아래에서 3번째 안 + 518 이하. 532.1은 그녀 위라 **선다**.
- `cutarms-serafina.psd1`: `Glove` 칸 없음 → cutarms.ps1의 **살갗 검사** 갈래.
- opponent_19 포즈: pose_thrust_tell ← 찌르기 · **겹찌르기(같은 하위 자원)** · ps_1_2 · ps_1_12 · hab_close_step. pose_p_tell(armAim) ← g_p* · g4_p* · g5_p102/p021. pose_q_tell(armUp) ← g_q* · g1/g2/g4/g5_root. pose_bow_tell ← hab_close. pose_idle도 armAim. lean_deg는 pose_big_cut_tell -4 하나. pose_cut_right_tell arm_deg -88.
- `opponent_view.gd`: **armAim 그림의 칼에 포즈의 sword_deg는 닿지 않는다** — 897행은 Torso/Arm/Hand/Sword만 돌리고, 따로 그린 팔 묶음은 `_arm`의 자식(962~983행)이며 보통 팔 · Hand는 감춰진다(879~889행). 묶음은 arm_deg · lean · shoulder(894~895행)와 ArmArt.rotation_deg만 받는다 → 8507의 "`pose_p_tell` `sword_deg`를 표시 값으로 고칠 수 있다"는 **다름(효과 없음)**. `head_deg`는 898행 `Torso/Head`(머리 + 모자 + 깃털)를 돌린다.
- T869 [화면] 상한(opponent_breath_tests 261~289): 교전 기준 칼끝 5 · 손 3 · 머리 3px × DISTANCE_SCALE(0.55 / 0.85 / 1.1)/0.85, 교전 숨 ≤ 예비 첫 움직임의 1/4 · ≤ 대기→방심 차의 1/4. [데이터] 주기 3.2~4.0.
- `check.ps1 -Steps opponent,pattern -DryRun`: `steps opponent(all) pattern(all)` · CHECK: OK(dry run) — 전부라 opponent_19 포함(`$oppFiles`는 data/opponents의 opponent_*.tres 전부, 340행). 그때 트리는 골든 1경로가 바뀐 상태였다.
- 연습 화면의 무대: 의뢰 없이 상대만 고른 판은 `duel_scene.gd` DEFAULT_STAGE_PATH = **alley**(12 · 194 · 204행), 의뢰를 골랐으면 그 의뢰의 stage.
- `feel_shots.gd` 186 · 196 · 200 · 206 · 210 · 211행, `run_feel_shots.ps1` 10(끝 "= 62 in all") · 51행(M = 79) — **8509의 글과 같음**, M 번호 79 뒤 비어 있음. `fist_d` 한도는 run_feel_shots가 아니라 **feel_shots.gd 1499행 `M_FIST_LIMIT := 0.3`**(1764 · 1771행: 공유 주먹이거나 fist_d <= 0.3 × fist_w).
- `fistfix.ps1` 인자: Mode(mirror|fit) · Ref · Out · RefJoint · Units · Src · Sword · SwordJoint · SwordUnits · Scale · Dx · Dy · Repo(8509 ①과 맞음, -Out이 입력과 같으면 exit 3). `fistjudge.ps1`: Before · After · LogBefore · LogAfter · Out · Only · Values · Repo. `fistjudge-M.psd1`: 젬마 줄 없음, 마지막 27행 vincenza 끝 쉼표 없음.
- 바탕 로그의 T878(20261229-152149-1164, 키 e5b3140): `opponent_19 가장 짧은 빈틈 0.850초 (움직임의 끝 0.590)` · `가장 빠듯한 짝 root0 · c=tell · 보통칸 · 지금 22.2° 새 20.3° 여유 0.3° · t=0.367 · 띠 안 · (2)로만 통과: 예 (root2 · c=tell · 쳐내진 칸의 팔 0.4° < 문턱 1.3°)` — 지금(세라피나 몸)도 (2)로만 통과.

## ⑥ 골든
- `tests/golden/event_digest.txt` 76줄. 57~60 = opponent_15(data_sha 3815c0c9220d) · 61~64 = 16(cc336cfbb2f6) · 65~68 = 17(d808b538389a) · 69~72 = 18(74699cdfa158) · **73~76 = opponent_19(ab1ca3ab2194)**. (HEAD의 값 — ① 참고: 지금 작업 트리는 57~72가 새 값.)
- `skipped` 수 · 빠진 줄: 0b에서(Godot 필요).

## ⑧ 114b 작업 폴더
- `%TEMP%\bravi-style\114b\` · `%TEMP%\bravi-114b\` **없음**(이 컴퓨터). mAnchor · mHead · mRing · mApron · mContact · mPose · colPair 등 재기 스크립트는 TEMP · C:\godot 어디에도 없음(저장소에는 `docs/style/tools/measure.ps1` 따위만). 114b "꼴"의 자들(①ᵍ ⑤ ⑭ᵍ ⑱ᵍ ⑲ Bᵍ colPair)은 새로 써야 한다 — ①ᵍ는 `mStraight.ps1`로 썼다. `%TEMP%\bravi-202b\v0\`는 있고 비어 있었다(작업 시작 무렵).
