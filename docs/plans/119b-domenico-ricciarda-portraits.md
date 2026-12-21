# 계획 119b: 2막 의뢰인 그림 둘 — 도메니코 · 리차르다 (+ 의뢰인 색 규칙 좁힘 · 변주 넷의 그림 줄)

- 버전: v1.1 (2026-12-21)
- 고침 v1.1(메인 — tech 1회차 REVISE): **T1** 8322 판 K ①에 "옛 그림 다섯은 색 두 줄을 빼고 잰다 · 색 쪽 자는 스케치 둘과 고친 사본 둘이 맡는다". **물음 ①의 답: (나)** — 부두 짐꾼은 118b로(사용자 2026-12-21). **C0b(29fdbfc) 뒤 나무와 맞춤**(차단 아님 — 아래 본문의 그 줄보다 이 줄이 앞선다): 변주 넷(`modesto_playbill` · `concetta_stall` · `cataldo_line` · `nofri_harvest`)의 그림 줄과 `PORTRAITS` 줄은 **이미 됨**(합침 뒤 T167 때문에 C0b에서 넣음, `adele_record`는 `adele_notary.png`로) — 작업 8의 의뢰는 여섯(`load_steps` Grep의 기대: 8이 다섯 + 10이 `widow_4` 하나, 변주 넷은 이미 8). 시작 수 `NO_PORTRAIT` 일곱(86행), 끝 수 하나. `counter_art_tests.gd`: `PORTRAITS` 끝 줄은 74행(변주 넷) · `}`는 75행 — 새로 넣는 것은 리차르다 · 도메니코 두 줄뿐, 주석 81행 · 83행은 C0b가 고쳤으니 83행만 "widow · lastsheath 여섯도 옮겼다"로, 119c의 `cataldo_line` · `nofri_harvest` 주석 줄은 새로 더함. 작업 0 ④: `fitk.ps1`은 어디에도 없다 — Fh만 걸릴 때 `fitclient.ps1` 위에 새로 쓰고 `task0.md` · 덧줄에 적는다.
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리(2막 로드맵 `docs/plans/097-act2-roadmap.md` 386행 119b 줄 — 로드맵의 "지네브라"는 099 결정 2780으로 리차르다가 된 이름, "곁 세션의 몫" 228~236행)의 곁 계획. 단계를 넘지 않는다. 결정은 8312(사용자 답)와 아래 물음 ①을 빼고 **메인이 대신 고름 · 임시**.
- **판 S0의 답(사용자 2026-12-21 선택창 — 본문 8316 · 8317 · 8322의 그 줄보다 이 줄이 앞선다, 덧줄 8330~8333)**: 스케치가 블라인드에 두 번 걸렸다(리차르다 "수녀 → 두건 쓴 여인 · 수도사", 칼띠 · 통 테를 못 읽음. 도메니코의 가로 칼집 "총 · 석궁 · 무기"). **8330 도메니코의 소품** — 가로로 든 빈 칼집 · 송곳 대신 **짓던 칼집과 바늘**: 반쯤 꿰맨 납작한 가죽 칼집(한쪽 솔기가 아직 벌어짐)을 한 손에, 실 꿴 바늘을 다른 손에. 금속 덩이 0 · 무기로 읽히면 안 됨은 그대로. **8331 리차르다** — 머릿것(베일) 없음: 틀어 올린 머리에 검은 리본 하나, 상중은 짙은 쪽빛 옷으로. 통 테 대신 **작은 나무 통**을 팔에 끼고, 칼띠는 다른 손에 길게 늘어뜨림. 흰 천 부류 0은 그대로. **8332 색** — 8318 그대로(쪽빛 `#62628F` · 이끼빛 `#8A8F6C`). **8333 견줌 줄** — 같은 날 무리 판 의뢰인은 넣지 않음(INFO). 자의 표지 줄(`mk-veil` · `mk-sheath` 길이 · 기울기 · 송곳 · 통 테)은 새 꼴에 맞게 고쳐 판 K의 좋은 쪽 · 나쁜 쪽을 다시 잰다(나쁜 쪽 "흰 머리두건 띠" · "칼자루" 사본은 새 스케치 위에 다시).
- 번호: 결정 **8312~8329**(계획) · 실행 덧줄은 **8330부터**(109b2가 8311까지 — DECISIONS 6270행 "다음 빈 결정 8312". 작업 0 ②가 8312~8339 Grep 0을 다시 본다). **새 테스트 ID 없음**(106b · 111b · 116b · 109b2와 같은 꼴 — T77 · T167 ③ · T866의 표와 의뢰인 찍기 수만 고친다).
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `art-119b`(머리 C0 `7ed93d2` = `art-109b2` + 뼈대 `story-119` `dc4c697` 합침). 모든 경로는 이 나무 기준. 차례표 이름 `arttools`. 작업 폴더 `%TEMP%\bravi-119b\`.
- 전제: **C0 `7ed93d2` 트리의 `check.ps1`이 OK**(메인이 돌리는 중 — 바탕 재기를 겸함). OK가 아니면 시작하지 않는다.
- 시작 수: 의뢰인 그림 마흔(`assets/art/clients/*.png`), `NO_PORTRAIT` 열하나(`tests/counter_art_tests.gd` 85행), `BLINK_BOXES` 27줄, 의뢰인 찍기 34. `scripts/` 0줄. **끝 수(물음 ① 기본)**: 그림 마흔둘, `NO_PORTRAIT` 하나(`draft_oddone`), 깜빡임 29(둘 다 붙이면), 찍기 36.

## 사용자 결정 필요 — 검토 전에 메인이 묻는다(물음 ①)

**① 「부두 짐꾼」(`data/commissions/story/draft_oddone.tres`, 10장 곁 · 늘 해냄 194일차)의 그림을 이 계획에서 그릴까요?**
- 근거: 뼈대 결정 3070(DECISIONS 6286행)은 이 사람을 일부러 이름 없는 한 판의 의뢰인으로 두고(인물 노트 · 꾸러미 없음, `tests/story_tables.gd`의 `UNNAMED`) "그림은 없어 색 도형으로 선다(BACKLOG 118-1 — 곁 세션 118b)"라 적었다. BACKLOG 118-1(1446행)은 "곁 세션 118b(생성 1장)가 그리면"이라 했다 — **그림 없이 영영 두자는 뜻이 아니라 곁 계획 118b로 미룬 것**이다.
- **(나) 기본 제안 — 이 계획은 그리지 않고 `NO_PORTRAIT`에 남긴다, 118b를 따로**: 까닭 — 꾸러미가 없어 꼴(나이 · 옷 · 한 색 · 소품 · 피할 이웃)을 사연 한 판에서 새로 짜야 하고(119b의 두 사람과 판 S0 · 견줌 줄이 따로 선다), 한 계획을 작게 둔다. 118b는 이 계획의 도구 사본 · 좁힌 색 규칙 · 판 K를 그대로 쓴다. `NO_PORTRAIT`의 줄 끝 주석에 "부두 짐꾼 — 118b(결정 3070 · BACKLOG 118-1)" 한 구절.
- (가) 셋째 그림으로 이 계획에서 그린다: 생성 첫 돌림 3장. 이 계획에 더해지는 것 — 인물의 꼴 표 한 줄(사연 `draft_oddone` 첫 문장 "부두에서 짐 지는 사람이오." · 같은 판 상대 빈첸차 · 같은 연계 없음 · 피할 이웃은 카탈도(같은 부두 · 짐꾼으로 읽힘 — 116b-2)와 작업 0이 정함), 프롬프트 하나, 판 S1c, `draft_oddone.tres` 세 줄(`load_steps` 7 → 8, 새 8행 `6_portrait`), **`tests/chapter_tests.gd` 1775행 `sc.client_portrait == null` 단언을 그림 이름 단언으로**(109b2 8309의 꼴 — 뼈대 118의 테스트), `NO_PORTRAIT` 빔, 깜빡임 · 찍기 한 줄씩(끝 수 그림 마흔셋 · 찍기 37). (가)면 이 계획을 v1.1로 고쳐 다시 검토에 낸다.

그 밖의 사용자 결정은 판 S0의 선택창(8323)과 멈춤 조건에서만 생긴다 — 끝 절 "사용자 결정 필요".

## 근거

- **사용자 답(2026-12-21, 이번 세션의 선택창)**: ① 다음 계획은 119b. ② **의뢰인 색 규칙을 좁힌다**(BACKLOG 116b-n 1505행의 답 — 034 결정 348 이후의 "모든 의뢰인 대표 면 · 큰 면끼리 색조 차 ≥ 20° 또는 Y 차 ≥ 0.08"을 같은 판에 서는 사람 · 짝 · 피할 이웃 줄끼리만으로). ③ 그림 생성에 장 수 상한 · 몫이 없다(결정 8306) — 질이 될 때까지, 돌리기 전에 메인이 장 수를 알리고 쓴 장을 적는다. 의뢰인 그림의 눈 판정에 **손가락 수 · 주먹 꼴 · 팔과 몸통의 이음**을 늘 넣는다. ④ 자를 못 넘은 장을 메인이 대신 받지 않는다 — 판을 띄우고 선택창. 꼴을 재는 자는 **블라인드 눈 판정을 수의 문턱보다 먼저**, 자는 생성 전에 좋은 쪽 장으로 시험. ⑤ 생성은 메인이 Codex CLI(`gpt-6.3-astra` · 추론 `high`를 호출마다, `run-codex.ps1`을 `&`로, `-TimeoutSec 540` 전경), 그림 준비 · 눈 판정은 `sonnet` 판 하나마다 새로, 메인은 장을 Read하지 않는다. ⑥ 허리에 단 소품은 처음부터 "띠를 갈비뼈 아래 · 소품은 팔꿈치 높이"(116b 카탈도의 교훈).
- **그림 꾸러미** `docs/style/act2-faces.md`(읽기만):
  - `## domenico` 284~306행 — 칼집 장인 · ㉦ 마지막 칼집, 60대, **작고 단단**, 키 작은 쪽, 머리 곁 계획이 정함, **가죽 앞치마 · 걷은 소매**, 한 색 **마른 이끼빛**, 소품 **빈 칼집 · 송곳**, 견줄 상대 **페루초 · 안셀모**, 피할 것 **가죽 밤색은 우고 조끼와 겹쳐 피함 · 한 색의 피할 이웃 니노 · 조반나**. 장점이 곧 약점 "고집". 판과 날(결정 3078): 「칼집 장인 도메니코」 하오체, 190 `lastsheath_1`(× 코르넬리아) · 201 `lastsheath_2`(× 마르치아) · 208 `lastsheath_3`(× 빈첸차). 단서: **칼집 끈 매듭**("칼을 뽑기 전에 한 번 풀어야 하는 칼집의 몸"), 끈에 쓸 비단, 끝 판 뒤 **끈을 매어 닫은 빈 칼집** — "소품의 빈 칼집에 끈 매듭이 보이게, 칼은 그리지 않는다".
  - `## ricciarda` 308~330행 — 통 공방 과부 · ㉧ 과부의 첫 피(11장 증인 후보), 40대, **큰 키 · 곧음**, 키 큰 쪽, 머리 **베일**, 옷 **상복 — 어두운 옷은 밝힌다(결정 204)**, 한 색 **밝힌 쪽빛 상복**, 소품 **남편의 칼띠(칼 없음)**, 견줄 상대 **루치아 · 코르넬리아**, 피할 이웃 **타데오 · 마르치아**. 장점이 곧 약점 "단호함". 판과 날(결정 3079): 「통 공방 과부 리차르다」 해요체, 185 `widow_1`(× 페루초) · 198 `widow_2`(× 로산나) · 211 `widow_4`(× 자노비), 206 `widow_3`의 의뢰인은 루치아. 단서: **통 공방**("통 하나 값" · "**통 테** 한 묶음 값"), 공방 문의 글 "칼 든 손님 사절" — "상복에 일하는 손(통 테 · 나무 망치 같은 통 공방의 물건 하나를 곁 계획이 고른다), 남편의 칼띠에는 칼이 없다".
- **데이터에서 읽은 사실**(모두 `client_portrait` 없음. 같은 `client_name`은 사람마다 그 파일들뿐이라 `RENAMED` 고침 0):

| 파일(`data/commissions/`) | `client_name` | 1행 `load_steps` | 마지막 ext_resource(행 · id) | sub | `stage =` 행 | 상대 · 무대 | 새 id · 새 행 |
|---|---|---|---|---|---|---|---|
| `chains/widow_1.tres` | 통 공방 과부 리차르다 | 7 | 7행 `5_stage` | 1 | 26 | 12 페루초 · alley | `6_portrait` · 8행 |
| `chains/widow_2.tres` | 〃 | 7 | 7행 `5_stage` | 1 | 24 | 11 로산나 · court | `6_portrait` · 8행 |
| `chains/widow_4.tres` | 〃 | 9 | **8행 `7_forbid`**(`6_` 없음) | 2 | 26 | 15 자노비 · alley | **`8_portrait` · 9행** |
| `chains/lastsheath_1.tres` | 칼집 장인 도메니코 | 7 | 7행 `5_stage` | 1 | 23 | 08 코르넬리아 · alley | `6_portrait` · 8행 |
| `chains/lastsheath_2.tres` | 〃 | 7 | 7행 `5_stage` | 1 | 24 | 13 마르치아 · court | `6_portrait` · 8행 |
| `chains/lastsheath_3.tres` | 〃 | 7 | 7행 `5_stage` | 1 | 26 | 18 빈첸차 · alley | `6_portrait` · 8행 |
| `variants/modesto_playbill.tres` | 인쇄공 모데스토 | 7 | 7행 `5_stage` | 1 | 23 | 11 로산나 · piazza | `6_portrait` · 8행 → `modesto.png` |
| `variants/concetta_stall.tres` | 광장 노점상 콘체타 | 7 | 7행 `5_stage` | 1 | 23 | 02 · piazza | `6_portrait` · 8행 → `concetta.png` |
| `variants/cataldo_line.tres` | 뱃사공 카탈도 | 7 | 7행 `5_stage` | 1 | 24 | 16 디아만테 · alley | `6_portrait` · 8행 → `cataldo.png` |
| `variants/nofri_harvest.tres` | 포도밭 소작인 노프리 | 7 | 7행 `5_stage` | 1 | 20 | 11 로산나 · court | `6_portrait` · 8행 → `nofri.png` |
| `story/draft_oddone.tres` | 부두 짐꾼 | 7 | 7행 `5_stage` | 1 | 24 | 18 빈첸차 · alley | 물음 ①이 (가)일 때만 `6_portrait` · 8행 |

  `client_name`은 변주 넷이 연계 판(`leaflet_1` · `marketday_1` · `ferry_1` · `vineyard_1`)과 글자까지 같다(Grep) — T167 ①이 같은 그림을 요구하니 변주 넷은 그 사람의 그림을 단다(생성 0). `widow_3`(루치아 `lucia.png`)는 이미 `PORTRAITS` 71행에 있다 — 0줄.
- **테스트에서 읽은 사실**: `tests/counter_art_tests.gd` — `PORTRAITS` 9~74행(73행 `"ottavia_seal.tres": … "anselmo_measure.tres": "anselmo.png",`이 끝 줄 — 탭 하나, 74행 `}`), 75~83행 주석(80행 117의 `modesto_playbill`, 81행 118의 `draft_oddone`, 82행 119의 일곱), 84행 `RENAMED`, **85행 `NO_PORTRAIT`**(열하나 + 줄 끝 주석 "# 119b 합침: …"), 86행 주석 · 87행 `NEW_THREE`(끝 `"lamberto.png"`). `tests/ambient_motion_tests.gd` 21~49행 `BLINK_BOXES`(이름순 27줄 — 29행 `"concetta.png"` · 30행 `"emilio.png"` · 46행 `"prudenza.png"` · 47행 `"sandro.png"`). `tests/client_shots.gd` 3행 머리 주석("서른넷", "… 109b2가 하나를 더했다") · 10~45행(44행 `counter-lamberto`가 끝, 45행 `]`). `tests/run_client_shots.ps1` 6 · 7 · 8행 주석(34 · thirty-four) · 27행 `$count = 34`. **이 열 판의 그림을 단언하는 다른 테스트 0**(Grep `client_portrait` — `chapter_tests.gd` 1775행은 `draft_oddone`(10장 곁)의 "그림 없음" 단언이라 물음 ① (나)면 0줄, `sequel_tests` · `pair_tests` · `hold_tests` · `modifier_tests`의 표에 이 열 판 0). `assets/MANIFEST.md` 110행 `art/clients/lamberto` · 117행 `blink/lamberto`. `docs/rules/commissions.md` 16행 끝 "… 계획 109b2가 람베르토 …를 더해 그림 마흔 — `NO_PORTRAIT`는 비었다." — 합친 나무에서는 사실과 다르다(뼈대 117~119c가 열하나를 넣음).
- **색 규칙이 적힌 자리**(Grep, 결정 8312가 고칠 곳): 규칙의 **일반 문장은 어디에도 없다** — 명세 `docs/style/STYLE_SPEC.md`의 계획마다 절에 그때의 수로 되풀이(2034 · 2068 · 2092 · 2108 · 2175 · 2302 · 2375 · 2442행, 판정 줄 1708 · 1718 · 1797행), 명세 1부 "의뢰인과 카운터"(114~117행)와 바이블 8절 머리(288~292행)에는 규칙 문장 0. **노프리 예외 표시**: 명세 240행(`--nf-vest` 줄 "**규칙 예외**") · 2443행("**규칙 예외**" 덧말), 바이블 194행(4절 의뢰인 문단 "색 규칙 예외") · 409행(`--nf-vest` 줄 "**색 규칙 예외**") · 798행(13.8 "색 규칙을 못 넘는 색 칸은 …" — BACKLOG 116b-n을 가리킴). `docs/rules/art-and-folders.md`에는 의뢰인 그림 줄(32행)만 있고 색 규칙 0. **저장소의 도구 · 테스트에 이 규칙을 재는 줄 0**(Grep — `docs/style/tools/lib056.ps1` 347행 `HueDiff` 함수뿐, 의뢰인끼리 견주는 도구 · 테스트 없음): 규칙은 작업 폴더의 사본 `%TEMP%\bravi-116b\color35.ps1` · `window-scan.ps1`(표 `table37.txt`)만 쟀다.
- **선례**: `docs/plans/116b-nofri-cataldo-portraits.md` v1.1과 보고서(꼴 · 한 장 길 · 판 S0 · 칠 옮김 · 감은 눈 · 데이터 · 테스트 · 커밋 — 이 계획이 "116b의 그 절"이라 적은 곳은 그 절을 그대로 따른다), `docs/plans/109b2-lamberto-client-portrait.md` v2.1과 보고서(판 K 자 시험 · 블라인드 → 뜻을 알려 준 물음 · 0장 손질의 사다리 · 멈춤 조건 · 상한 없앰 8306 · 받음 8307). 그 뒤에 배운 것:
  - ① 눈은 코 중간보다 낮지 않게(116b 8264 — 굳은 확인).
  - ② 소품은 실제로 쓰이는 꼴로(8145), 허리의 것은 갈비뼈 아래 띠 · 팔꿈치 높이(116b 카탈도 — 주머니가 두 번 카운터 윗선 아래로).
  - ③ 앞치마는 직업 표지가 세다 — 블라인드가 "가죽 앞치마의 대장장이 · 장인"으로 읽는다(바이블 794행 · 114b 8253). **도메니코는 장인이라 이 읽힘이 맞는 쪽이다** — 막는 것은 "칼잡이 · 군인"(빈 칼집이 칼로 읽힘).
  - ④ 굽은 몸은 생성이 곧게 편다(13.8) → 굽은 몸을 표지로 두지 않는다.
  - ⑤ 자는 생성 전에 좋은 쪽 장으로 시험(101b2 · 109b2 판 K). 109b2 셋째 장의 근소 넷(BACKLOG 109b2-4)처럼 자가 좋은 장을 막을 수 있다.
  - ⑥ 블라인드는 손에 든 것을 둘째 후보까지 적게 한다(109b2-1 — 지팡이의 둘째 후보가 몽둥이 · 칼집).
  - ⑦ 116b 5행의 작은 규칙들(도구 사본의 박힌 경로 Grep 0 · `gen.ps1` 호출 폴더 이름에 계획 이름 · 문서는 Edit로만 · 감은 눈 선 굵기 5~8px · Codex 호출마다 `-m gpt-6.3-astra -c model_reasoning_effort=high -s read-only` · `check.ps1 -Budget 300` 전경).
- **곁 세션의 몫**(097 228~236행 "새 의뢰인 여덟에 몫 16")은 사용자 답 8306으로 닫혔다(BACKLOG 116b-2 끝) — 이 계획은 몫을 세지 않고 쓴 장만 적는다.

## 목표와 범위

**확인할 결과**:

1. **색 규칙이 좁혀진다**(8312): 의뢰인 대표 면 · 큰 면의 "서로 갈림"(색조 20° 또는 Y 0.08)은 그 사람의 **견줌 줄**(아래 절)끼리만 굳은 확인이고, 견줌 줄 밖은 INFO다. 일반 문장이 명세 1부 · 바이블 8절 · `docs/rules/art-and-folders.md`에 한 번 서고, 노프리 조끼의 "규칙 예외" 표시가 잰 값으로 규칙 안으로 돌아간다(8313 — 견줌 줄에 걸리는 사람이 남으면 그 이름만 남긴 좁은 예외).
2. 185~211일차 ㉦ · ㉧에 색 도형으로 서던 여섯 의뢰(`widow_1 · 2 · 4`, `lastsheath_1 · 2 · 3`)가 제 사람의 그림으로 서고, 그림이 이미 있는 사람의 변주 넷(`modesto_playbill` · `concetta_stall` · `cataldo_line` · `nofri_harvest`)이 그 그림을 단다(생성 0). `NO_PORTRAIT`에는 `draft_oddone` 하나만 남는다(물음 ① 기본).
3. 도메니코가 빈 칼집(끈 매듭)과 송곳을 든, 작고 단단한 늙은 칼집 장인으로 읽히고 — **칼잡이 · 군인으로 읽히지 않고** — 견줌 줄(페루초 · 안셀모 · 니노 · 조반나 · 우고 · 같은 판의 코르넬리아 · 마르치아 · 빈첸차)과 한눈에 갈린다. 표정이 "굽히지 않는 사람"으로 읽힌다.
4. 리차르다가 베일을 쓴 키 크고 곧은 과부로, 남편의 빈 칼띠와 통 테를 든 통 공방 주인으로 읽히고 — **수녀로 읽히지 않고** — 견줌 줄(루치아 · 코르넬리아 · 타데오 · 마르치아 · 같은 판의 페루초 · 로산나 · 자노비)과 한눈에 갈린다. 표정이 "단호한 사람"으로 읽힌다.
5. 두 사람의 손이 손가락 수 · 주먹 꼴 · 팔과 몸통의 이음에서 눈 판정을 넘는다(사용자 답 ③).
6. 감은 눈 장(0장 — 덮개)이 붙어 깜빡인다(걸리면 그 사람만 뺀다).
7. 판정 · 채점 · 일정 · 사연 글 · `scripts/` 0줄. check.ps1 OK, 마지막 트리의 `-Full` OK, 의뢰인 찍기 34 → 36.

**범위 밖**: 사연 · 한마디 · 의뢰의 다른 칸, `docs/story/` · `act2-faces.md`의 꾸러미 본문(읽기만 — "쓰는 파일" 줄 끝의 한 구절만 C3에서 더함, 116b의 꼴), 이미 받은 그림 서른아홉의 다시 재기(노프리 하나만 — 8313), 저장소 도구(`docs/style/tools/`) 고침(106b-8 — 규칙은 작업 폴더의 사본이 잰다), `CLAUDE.md` · 로드맵 097의 끝 표시(뼈대가 합칠 때), `draft_oddone`의 그림(물음 ① 기본 — 118b), 빈첸차의 의뢰인 그림(BACKLOG 114b-10 — 그녀가 의뢰인으로 서는 판 0).

## 의뢰 → 그림 표(결정 8314)

| 의뢰 파일 | 그림 파일 | 생성 |
|---|---|---|
| `chains/widow_1.tres` · `widow_2.tres` · `widow_4.tres` | `ricciarda.png`(새) | 1장부터 |
| `chains/lastsheath_1.tres` · `lastsheath_2.tres` · `lastsheath_3.tres` | `domenico.png`(새) | 1장부터 |
| `variants/modesto_playbill.tres` | `modesto.png` | 0 |
| `variants/concetta_stall.tres` | `concetta.png` | 0 |
| `variants/cataldo_line.tres` | `cataldo.png` | 0 |
| `variants/nofri_harvest.tres` | `nofri.png` | 0 |

## 견줌 줄(결정 8312 — 좁힌 색 규칙이 견주는 사람)

새 의뢰인 X의 **견줌 줄** = ⓐ **같은 판의 상대**(X의 의뢰마다의 `opponent` — 결투 전신 `docs/style/basis/<이름>-front.png`의 대표 면 + 점유 10% 이상의 큰 면) ⓑ **같은 연계의 다른 의뢰인** ⓒ **꾸러미의 견줄 상대(짝)와 피할 이웃** ⓓ **같은 날의 고정 판 의뢰인**(X의 판이 서는 날에 첫날이 같은 연계 판 · 한 번뿐인 판 · 장의 판 · 이야기 손님 — 작업 0 ⑤가 `data/days/day_NNN.tres`의 `300_head` · `data/tales/` · `tests/chain_tests.gd`의 날 표 · `data/story/`에서 센다) ⓔ 같은 계획에서 함께 그리는 사람. **같은 날 무리 판(`variants/`의 하루 손님 — 날마다 뽑힘)의 의뢰인은 INFO**(1막 단골이 날마다 섞여 넣으면 다시 거의 모두가 된다 — 판 S0 ③에서 물음). 견줌은 X의 면 → 줄의 면 한 방향이다(이미 받은 그림끼리는 다시 재지 않는다).

| X | ⓐ 같은 판의 상대 | ⓑ 같은 연계 | ⓒ 짝 · 피할 이웃 | ⓓ 같은 날 | ⓔ |
|---|---|---|---|---|---|
| **리차르다** | 페루초(12 — `widow_1`) · 로산나(11 — `widow_2`) · 자노비(15 — `widow_4`) | 루치아(`widow_3`) | 짝 루치아 · 코르넬리아 / 피할 타데오 · 마르치아 | 185 · 198 · 211일차 — 작업 0 ⑤ | 도메니코 |
| **도메니코** | 코르넬리아(08 — `lastsheath_1`) · 마르치아(13 — `lastsheath_2`) · 빈첸차(18 — `lastsheath_3`) | 없음(㉦은 셋 다 그) | 짝 페루초 · 안셀모 / 피할 니노 · 조반나(한 색) · 우고(가죽 밤색 — 결투 상대라 `ugo-front.png`) | 190 · 201 · 208일차 — 작업 0 ⑤ | 리차르다 |
| **노프리**(다시 잼 — 8313) | 디아만테(16 — `vineyard_1 · 4`) · 람베르토(17 — `vineyard_3`) · 로산나(11 — `nofri_harvest`) | 라파엘레(`vineyard_2`) | 짝 · 피할 토마소 | 152 · 175 · 183일차와 `nofri_harvest`의 날 — 작업 0 ⑤ | — |

짝의 그림: 의뢰인 그림이 있으면 그것(`ferruccio.png` · `anselmo.png` · `nino.png` · `giovanna.png` · `lucia.png` · `cornelia.png` · `taddeo.png` · `raffaele.png` · `tomaso.png`), 없으면 결투 전신(`marzia-` · `ugo-` · `rosanna-` · `zanobi-` · `vincenza-` · `diamante-` · `lamberto-front.png`). 코르넬리아 · 페루초는 의뢰인 그림과 결투 전신을 둘 다 잰다.

## 인물의 꼴 — 스케치가 정하는 시안(결정 8316 · 8317)

사람마다 **한 장**(후보 a · b 없음 — 116b 8259의 꼴). 생성 차례는 게임에서 먼저 서는 사람부터: **리차르다(`widow_1` 185일차) → 도메니코(`lastsheath_1` 190일차)**.

| 사람 | 실루엣 · 몸 · 옷 | 소품 · 몸짓 | 표정(새 줄 시안 — 8319) | 견줌 줄과 가르는 것 |
|---|---|---|---|---|
| **리차르다**(통 공방 과부, 단호함) | 마흔다섯 안팎의 **키 크고 곧은** 여자 — 긴 목, 곧은 어깨, 긴 얼굴과 곧은 콧날(나이는 면으로 — 주름 선 0). **같은 칠의 부드러운 상복 베일**이 머리 위를 덮고 어깨까지 곧게 떨어진다(이마 위에 짙은 머리털이 조금 보임 — 흰 머리두건 · 흰 깃 · 턱 아래 천 없음: 수녀로 읽힘을 막음). **밝힌 쪽빛 모직 상복**(둥근 목둘레 · 긴 소매, 손목까지, 대표 면 — 베일과 한 칠, 8318). 앞치마 없음 | 보는 쪽 **왼손**이 가슴 아래(팔꿈치 높이)에서 **남편의 칼띠를 둥글게 감아** 쥔다 — 짙은 가죽 띠, 위로 보이는 작은 놋 버클 하나와 **빈 칼걸이 고리** 하나가 손 아래로 짧게 늘어진다(칼 · 칼집 없음). 보는 쪽 **오른손**은 **나무 통 테 하나**(가늘게 쪼갠 나무를 둥글게 휜 고리 — 지름 ≈ 어깨 폭의 0.6)를 옆구리에 세워 그 윗가장자리를 쥔다 — 테의 위 반원이 팔꿈치 높이 위로 보인다. 둘 다 얼굴 상자 밖 · 틀 안 | **단호함** — 길고 가는 곧은 수평 막대 둘이 눈에서 조금 떨어져(안쪽 · 바깥 끝 높이 같음) / 정면을 보는 둥근 점 둘, 그 바로 아래 짧은 곧은 아래눈꺼풀 선 하나씩(높이는 코 중간보다 위 — 8320) / 곧게 다문 중간 길이의 선과 양 끝의 아주 짧은 세로 선 하나씩 | **마르치아**(피할 — 두건 · 곧은 띠 · 푸른 잿빛 원피스 `--ma-dress` 215° · 생베 앞치마) 대 어깨까지 떨어지는 베일 · 앞치마 없음 · 쪽빛(240° — 25°) · 키. **타데오**(피할 — 짙은 청회 겉옷 199° · 가방) 대 여자 · 베일 · 41°. **루치아**(같은 연계 · 짝 — 작고 마른 · 크림 머리띠 · 라일락 268°) 대 키 · 베일 · 28°. **코르넬리아**(짝 — 원통 모자 · 제복 255° Y 0.63) 대 베일 · Y 0.23. 같은 판 **자노비**(아버지의 칼띠를 **두른** 자두빛 투사) 대 칼띠를 **감아 쥔** 손 · 쪽빛 — 눈 확인 |
| **도메니코**(칼집 장인, 고집) | 예순다섯 안팎의 **작고 단단한** 남자 — 짧고 굵은 목, 넓고 두툼한 손과 굵은 팔뚝, 둥근 머리(키 작은 쪽은 그림에서 머리 꼭대기가 낮게 — INFO 8322). **짧게 깎은 쇠빛 잿빛 머리**(이마가 조금 벗어짐)와 **짧고 숱 많은 잿빛 콧수염**, 턱수염 없음(안셀모의 네모 수염 · 람베르토의 대머리와 흰 수염 · 노프리의 맨 얼굴과 다름). 걷은 소매의 **바랜 풀빛 잿빛 리넨 셔츠**(팔꿈치 위까지 걷음 — 굵은 맨 팔뚝) 위에 **마른 이끼빛으로 물들인 가죽 가슴받이 앞치마**(대표 면 — 목끈과 허리끈, 무늬 없음, 갈비뼈 아래 허리끈) | 두 손이 가슴 높이에서 **빈 칼집**을 가로로 비스듬히(가로에서 ≤ 30°) 든다 — 보는 쪽 **왼손**이 칼집 입 쪽을 쥐고 입은 보는 쪽 왼쪽 위를 향해 **빈 구멍(짙은 타원)이 보이며**, 입 바로 아래에 **칼집 끈이 두세 번 감겨 한 매듭**으로 묶였다. 보는 쪽 **오른손**은 칼집 가운데를 받치며 그 손가락 사이에 **짧은 송곳**(둥근 나무 손잡이 · 짧고 가는 쇠끝 — 끝은 매듭 쪽)을 쥔다. 칼자루 · 날밑 · 칼날 · 칼집 끝 쇠 장식 없음. 칼집은 얼굴 상자 밖 · 틀 안 | **옹고집** — 굵고 짧은 수평 막대 둘이 눈 바로 위에 낮게(안쪽 · 바깥 끝 높이 같음) / 작고 단단한 둥근 점 둘, 정면(높이는 코 중간보다 위) / 콧수염 아래 꽉 다문 짧은 곧은 선과 그 아래 아주 짧은 가로 그림자 선 하나(턱을 내밂) | **니노**(피할 — 이끼빛 저고리 `--ni-coat` 124° Y 0.36) · **조반나**(피할 — 짙은 올리브 드레스 `--gi-dress` 83° Y 0.36) 대 **밝고 마른** 이끼빛(Y 0.55 — 둘과 Y 0.19) · 앞치마 · 콧수염. **우고**(피할 — 바랜 가죽 밤색 조끼 `--ug-vest` 28°) 대 이끼빛 가죽(41°) · 칼 · 모자 없음. **페루초**(짝 — 학생 모자 · 가운 24°) · **안셀모**(짝 — 자줏빛 예복 · 잿빛 네모 수염) 대 작은 몸 · 앞치마 · 콧수염 · 칼집. 같은 판 **코르넬리아** · **마르치아**(생베 앞치마!) · **빈첸차**(돛천 앞치마!) — 앞치마 셋이 같은 줄에 서니 앞치마 색(이끼빛 대 생베 37° · 녹주황 20°)과 가슴받이 꼴 · 남자 · 콧수염으로 가른다 |

- 얼굴이 가려지지 않는다(G8): 칼집 입 · 송곳 끝 · 통 테 윗가장자리 · 든 손은 얼굴 상자(눈썹 윗줄 아래 — 111b 8125) 밖.
- 둘 다: 칼 · 칼날 · 칼자루 · 피 · 상처 · 붕대 · 글자 · 십자 · 문장 · 배지 · 보석 · 장갑 · 모자를 그리지 않는다. 붉은 덩이 0(색조 345~15° · S ≥ 55%).
- 리차르다에게 앞치마 · 흰 머리두건 · 흰 깃 · 묵주 · 십자 · 망치 · 칼집 · 칼을 두지 않는다(통 공방의 물건은 테 하나). 도메니코에게 칼 · 칼자루 · 날밑 · 모자 · 망치 · 집게 · 모루 · 턱수염 · 밤색 가죽을 두지 않는다.
- 허리의 것(사용자 답 ⑥): 도메니코의 앞치마 허리끈은 **갈비뼈 아래**, 두 사람 모두 **든 것과 든 손은 팔꿈치 높이 위**(카운터 윗선 자 — 8322).

## 설계 결정

8312는 사용자 답, 나머지는 **메인이 대신 고름 · 임시**. 실행 중에 정한 값은 덧줄(`8318a` 꼴)이나 8330부터의 실행 줄로 DECISIONS에 적는다.

8312. **의뢰인 색 규칙을 견줌 줄로 좁힌다**(사용자 답 2026-12-21 — BACKLOG 116b-n). 일반 문장(C1이 세 곳에 같은 뜻으로 쓴다):
- 문장: "의뢰인 그림의 대표 면과 점유 10% 이상의 큰 면은 모두 S ≤ 40% · Y ≥ 0.30 · 신호 구역(S ≥ 55%이면서 V ≥ 85%) 밖이다. **서로 갈림**(색조 차 ≥ 20° 또는 Y 차 ≥ 0.08, 목표 30° 또는 0.10)은 새 사람의 **견줌 줄** — 같은 판의 상대 · 같은 연계의 다른 의뢰인 · 꾸러미의 짝과 피할 이웃 · 같은 날의 고정 판 의뢰인 · 같은 계획에서 함께 그리는 사람 — 과만 굳은 확인이고, 견줌 줄 밖의 의뢰인과는 INFO(가장 가까운 셋을 판에 적는다). 견줌은 새 사람 → 줄 한 방향이고 이미 받은 그림끼리는 다시 재지 않는다. 색 말고의 가름(실루엣 · 머리 · 소품)은 눈 확인이 진다(계획 119b 결정 8312 — 034 결정 348 이후의 '모든 의뢰인끼리'를 좁힘)."
- 자리: ① 명세 1부 "의뢰인과 카운터" 116행 뒤 한 줄(위 문장 그대로) ② 바이블 8절 292행(신호색 문단) 뒤 한 문단(같은 문장) + 13.6 판정 목록 표의 H8 줄(708행) 뒤에 한 줄 `| CL | 의뢰인 큰 면의 색 갈림 | 견줌 줄과 색조 ≥ 20° 또는 Y ≥ 0.08(밖은 INFO), S ≤ 40% · Y ≥ 0.30 | 작업 폴더의 사본(`color35` · `window-scan`) | 굳음(견줌 줄) | 명세 1부 "의뢰인과 카운터", 결정 8312 |` + 13.8 798행 끝에 "→ 계획 119b가 견줌 줄로 좁혔다(결정 8312 · 8313)" ③ `docs/rules/art-and-folders.md` 32행 뒤 한 줄("의뢰인 그림의 색 갈림은 견줌 줄끼리만 굳은 확인이다 — 문장과 견줌 줄의 정의는 명세 1부 '의뢰인과 카운터'(계획 119b 결정 8312, 사용자 2026-12-21)"). 명세의 옛 계획 절(2034 · 2068 · 2092 · 2108 · 2175 · 2302 · 2375 · 2442행)의 규칙 문장은 그 계획의 기록이라 고치지 않는다.
- **도구 · 테스트**: 저장소에 이 규칙을 재는 도구 · 테스트가 없다(근거 — Grep). 그래서 고칠 저장소 도구 · 테스트 0줄이고, 작업 폴더의 사본(`%TEMP%\bravi-116b\color35.ps1` · `window-scan.ps1`을 `%TEMP%\bravi-119b\`로)에 **견줌 줄 목록을 받는 인자**(`-Row 'name,name,…'` — 그 이름의 줄만 굳게 보고 나머지는 INFO 열)를 더한다. 저장소 도구(`docs/style/tools/`)는 고치지 않는다(106b-8). 새 테스트 ID를 만들지 않는 까닭: 규칙은 생성 판의 판정이고 게임이 읽는 칸이 아니다(T 줄은 데이터 · 게임의 사실만 본다 — 지금까지의 꼴).
- 되돌리기 쉽다 — 세 곳의 문장 · 표 한 줄을 지우면 옛 규칙(모든 의뢰인끼리)으로 돌아간다. 이 계획의 두 사람은 시안이 옛 규칙의 표(`table37` + 람베르토)로도 어림 통과하게 골랐다(8318 — 작업 0 ⑤가 둘 다 잰다).

8313. **노프리 조끼의 "규칙 예외"를 규칙 안으로**(8312의 뒤처리, 0장): 작업 0 ⑤가 `nofri.png`의 잰 조끼(`#8C6257` · 그림자 `#77534A` — 116b 칠 옮김 뒤 값)와 그 큰 면을 노프리의 견줌 줄(위 절의 표 — 디아만테 · 람베르토 · 로산나 · 라파엘레 · 토마소 · 같은 날의 고정 판)에 잰다.
- **(A) 다 통과**: 예외 표시를 지운다 — 명세 240행 `--nf-vest` 줄의 "(판 116b-S0 ① 사용자 답 — **규칙 예외**)"를 "(판 116b-S0 ① 사용자 답 — 계획 119b가 좁힌 규칙(결정 8312)으로 견줌 줄 통과, 결정 8313)"로, 같은 줄 끝의 "규칙에 6개가 걸린다(…)" 문장 끝에 "— 모두 견줌 줄 밖(INFO)" 한 구절, 2443행 "**규칙 예외**"를 "**견줌 줄 통과**(8313 — 옛 규칙의 예외는 닫힘)"로, 바이블 194행 "색 규칙 예외"를 "견줌 줄 통과 — 결정 8313"으로, 409행 "**색 규칙 예외**"를 "**견줌 줄 통과**(결정 8313)"로. 다른 칸 · 값 0.
- **(B) 견줌 줄의 누군가와 걸림**: 칠을 옮기지 않는다(사용자가 고른 색 — 8274). 위 다섯 자리의 "예외"를 "**좁은 예외** — 견줌 줄에서 <이름> 하나(둘)와만 걸림(8313)"으로 고치고, 걸린 쌍과 여유를 판 119b의 물음 ④에 적는다(막지 않음 — 칠을 옮길지는 사용자가 판 119b에서).
- 그림자 `#77534A`는 점유 10% 아래라 견줌 줄에서도 INFO(116b와 같음). `docs/style/GENERATION.md` 1340행 · DECISIONS 8274는 그때의 기록이라 고치지 않는다. BACKLOG 116b-n은 C3에서 닫는다(취소선 + "119b 8312 · 8313으로 닫음 — (A) / (B)").

8314. **범위 — 새 그림 둘 · 의뢰 여섯, 변주 넷의 그림 줄(0장), `draft_oddone`은 남김(물음 ① 기본)**: 위 "의뢰 → 그림 표". 같은 사람의 의뢰는 같은 그림(T167 ①), `RENAMED` 고침 0. 되돌리기 쉽다 — 한 사람을 빼면 그 그림 · `.import` · 원본 · 감은 눈 장 · 덮개 · MANIFEST · `basis/README.md` 줄, 그 의뢰의 세 줄씩, `PORTRAITS` 줄을 `NO_PORTRAIT`로, `NEW_THREE` · `BLINK_BOXES` · 찍기 한 줄. 변주 넷은 그림이 이미 게임에 있는 사람이라 줄만 단다 — 빼면 그 세 줄과 `PORTRAITS` 한 항목.

8315. **장 수 · 알림 · 차례**(사용자 답 ③ — 상한 · 몫 없음, 8306):
- **첫 돌림 2장**(사람마다 1 — 리차르다 → 도메니코). 물음 ① (가)면 3장(부두 짐꾼이 셋째).
- 메인이 **호출마다 그 앞에** 사용자에게 한 줄로 알린다("이번 1장 — <사람> <몇째>, 이 계획에서 쓴 장 n, 모델 `gpt-6.3-astra` · 추론 `high`"). 첫 알림은 판 S0의 선택창 자리(8323)에서 한다. 호출마다 `%TEMP%\bravi-119b\gen-log.md`에 이번 · 쓴 장을 먼저 적는다.
- 막힌 호출(거름)은 장으로 세지 않는다 — 같은 프롬프트로 `-Try 2` 한 번, 또 막히면 멈춤 조건 ③.
- 다시 그리기는 걸린 줄의 `Change:` 문장만 고친 온 프롬프트(`119b-<이름>-2.txt` · `-3` …, 116b-cataldo-2의 꼴 — 그 호출 **전에** 덧커밋 C1b · C1c …). **한 사람에 연속 세 장이 걸리면** 메인은 넷째를 돌리지 않고 멈춤 조건 ②로 묻는다(자가 틀렸을 수 있다 — 109b2 셋째 장의 근소 넷).
- 생성이 도는 동안 저장소를 고치지 않는다(호출 전후 `git status` 깨끗 · `~/.codex/config.toml` 해시 같음).

8316. **리차르다 — 새 얼굴(한 장 길)**: 위 "인물의 꼴" 표. 본보기 `docs/style/prompts/111b-concetta.txt`(여자 의뢰인의 가장 새 한 장 길), 넣는 그림은 스케치 `docs/style/generated/in/119b-in-client-ricciarda.png` 하나. `She` / `Her`.
- 대표 면은 **상복과 베일 한 칠**이다(큰 면이 하나 — 규칙에 걸리는 면을 줄임, 파스콰의 "머릿수건 + 앞치마 한 칠"의 꼴).
- 통 공방의 물건은 **통 테**다 — 한마디의 "통 테 한 묶음 값"과 맞고, 칼띠(감은 가죽)와 꼴이 갈린다. 버린 길: 나무 망치(083b 목록의 `hammer` · `mallet` — 무기로 읽힘), 통널(판자 — 노프리의 물꼬 판자와 겹침), 칼띠를 제 허리에 두름(허리가 카운터 아래로 묻히고 같은 판 자노비의 "두른 칼띠"와 같은 몸짓 — 감아 쥔 손이 "남편의 것"을 보인다), 흰 머리두건(수녀), 검은 상복(결정 204 — 어두운 옷은 밝힌다).
- S0의 고침(0장, 고치면 덧줄 8316a): 통 테가 화환 · 탬버린 · 방패 테로 읽히면 테를 더 가늘고 크게 · 나무 결 짧은 선 둘. 칼띠가 채찍 · 뱀으로 읽히면 감은 고리를 더 넓고 납작하게 · 버클을 위로. 베일이 수녀로 읽히면 이마의 머리털을 더 보이고 베일 끝을 어깨 위에서 끊는다.

8317. **도메니코 — 새 얼굴(한 장 길)**: 위 표. 본보기 `docs/style/prompts/116b-nofri.txt`(남자 의뢰인 · 두 손에 소품 · 첫 장 통과), 넣는 그림은 `119b-in-client-domenico.png` 하나. `He` / `His`.
- 대표 면은 **마른 이끼빛 가죽 가슴받이 앞치마**다 — 꾸러미의 "가죽 앞치마"와 "한 색 마른 이끼빛"을 한 면에 담고, "가죽 밤색은 우고 조끼와 겹쳐 피함"을 색으로 지킨다. 장인의 앞치마라 블라인드의 "가죽 앞치마의 장인" 읽힘이 맞는 쪽이다(근거 ③).
- **빈 칼집은 가로로 두 손에** 든다 — 세워 든 칼집은 칼(칼잡이)로, 허리에 찬 칼집은 칼집 찬 사람으로 읽힌다. 입의 빈 구멍 · 칼자루 없음 · 끈 매듭이 "빈 칼집"을 말한다. 송곳은 매듭을 향해 일하는 손에. 버린 길: 칼집을 세워 듦(칼), 송곳을 귀에 꽂음(얼굴 상자 — G8), 송곳만 든 손(칼 · 단검으로 읽힘), 앞치마 없는 저고리(꾸러미와 다름).
- S0의 고침(0장): 칼집이 칼 · 지팡이로 읽히면 더 납작하고 넓게 · 입의 빈 구멍을 더 크게, 기울기를 가로 쪽으로. 송곳이 칼로 읽히면 쇠끝을 더 짧게 · 손잡이를 둥글게. 앞치마가 초록 옷으로 읽히면 목끈 · 허리끈을 짙게 · 가슴받이 위 가장자리를 곧게.

8318. **색**(규칙 8312 — 견줌 줄. 시안의 여유는 바이블 8절 팔레트 값으로 셈한 어림이고 작업 0 ⑤가 잰 값으로 다시 셈한다 — 계획의 수를 믿지 않는다, 085b 2449a. 새 사람 쪽도 점유 10% 이상의 면만):
- **리차르다 대표 면(상복 · 베일)** 시안 **밝힌 쪽빛** `#62628F`(240° · S 31 · Y 0.397), 그림자 `#525278`. 견줌 줄 여유(어림): 마르치아 `--ma-dress` 215° 25°(Y 0.06), 타데오 `--td-coat` 199° 41°, 루치아 `--lu-dress` 268° 28°, 코르넬리아 `--co-coat` 255° 15° · **Y 0.23**, 페루초 양말 212° 28°, 로산나 · 자노비(자두 · 포도주 쪽) 100° 이상. 창(어림): 색조 235~248°(마르치아 · 루치아) — 생성이 옮기면 칠 옮김(8327 ②). 옛 규칙의 INFO: 오타비아 `484E63`(226.7° · 0.307) 13° · Y 0.09, 116b의 "짙은 남빛" 대안과 같은 값 — 보라로 읽히면 판 119b에서.
- **도메니코 대표 면(앞치마)** 시안 **마른 이끼빛** `#8A8F6C`(69° · S 25 · Y 0.547), 그림자 `#757A5B`. 여유(어림): 조반나 `--gi-dress` 83° 14° · **Y 0.19**, 니노 `--ni-coat` 124° 55°, 우고 `--ug-vest` 28° 41°, 우고 셔츠 37° 32°, 페루초 가운 24° · 셔츠 37° 32°, 안셀모 298°, 코르넬리아 255°, 마르치아 앞치마 37° 32°, 빈첸차 앞치마 20° 49° · 생베 `--vc-linen` 48° 21° · Y 0.14. 옛 규칙의 INFO: 콘체타 앞치마 `--cc-apron` 61° · Y 0.79(8° · 0.24), 피포 웃옷 `--pi-jacket` 50° · Y 0.32(19° · 0.23), 디아만테 조끼 46° · 0.52(23°).
- **도메니코 셔츠** 시안 `#A4AA98`(80° · S 11 · Y 0.657), 그림자 `#8D9282` — **점유 10% 아래가 목표**(가슴받이가 가슴을 덮고 걷은 소매라 어깨 · 위팔만). 10% 넘으면 규칙에 든다: 빈첸차 생베 48° 32°(S 11이라 색조가 흔들린다 — Y 0.03이라 색조로만 갈림, 작업 0 ⑤의 창이 이 칸을 다시 고른다).
- **소품 · 작은 면(규칙 밖)**: 리차르다 칼띠 `#5A4636` / `#4A392C`(람베르토 지팡이의 값), 버클 `--co-brass`, 통 테 `#B59A6E` / `#9C8259`, 이마의 머리털 `#5A4A40`. 도메니코 칼집 `#5E4636` / `#4E3A2D`(`--vc-vest`의 값 — 밤색 아닌 짙은 잿밤빛), 끈 `#C9B98E`, 송곳 손잡이 `#A58A66` · 쇠끝 `#7F7B74`, 머리털 · 콧수염 `#6F6A66` / `#5E5A57`(안셀모 `--an-hair` `#8E8A84`보다 짙다).
- 새 색은 명세 팔레트에 먼저(`--rc-dress` / `-sh` · `--rc-belt` · `--rc-hoop` / `-sh` · `--rc-hair` · `--dm-apron` / `-sh` · `--dm-shirt` / `-sh` · `--dm-sheath` / `-sh` · `--dm-cord` · `--dm-hair` / `-sh`. 접두 `--rc-` · `--dm-`는 Grep 0 — 작업 0 ②), 바이블 8절 팔레트(`--nf-vest` · `--cd-tunic` 줄 뒤 — Grep)에 옮긴다(결정 195).

8319. **표정 새 줄 둘**(시안은 위 표 — 단호함 · 옹고집):
- 표의 모든 줄(바이블 4절 표 + 명세만의 줄 — 116b 8276의 47 + 116b의 둘 = 어림 49, 작업 0 ⑥이 센다)과 새 둘끼리 **눈썹 · 눈 · 입 가운데 둘 이상이 다르다**(067 1710). 새 둘끼리는 셋 다 다르다(단호함 `bar-long-thin-raised|dot-front+lowlid|line+ticks2` · 옹고집 `bar-short-thick-low|dot-small-front|line+chin`).
- 가까운 줄(작업 0 ⑥이 줄마다 다른 칸 수를 표로): **단호함** — 지켜봄(높은 막대 · 작은 점 · 짧은 선 — 눈 · 입이 다름), 따짐(굵은 막대 높이 차 · 정면 점 · 한쪽 세로 주름 — 눈썹 · 눈 · 입), 근엄 · 버팀 · 담담함. **옹고집** — 버팀(낮은 막대 · 속눈썹 점 · 넓은 선 + 턱 그림자 — 눈 · 입 폭이 다름, 가장 가깝다), 뚝심(이어진 굵은 막대 · 눈가 주름 · 넓은 선), 머뭇거림(가는 낮은 막대 · 비낀 점 · 문 입술 + 아래 선), 근엄. 둘 이상이 안 갈리면 S0에서 시안을 고친다(0장, 덧줄 8319a — 예: 옹고집의 눈을 "작은 점 + 짧은 윗눈꺼풀 선"으로).
- 단호함의 아래눈꺼풀 선이 눈 밑 그늘 · 피곤 · 울음으로 읽히면 지우고 입의 양 끝 선을 굵게(S0 0장 / 생성 뒤면 `Change:`). 옹고집이 화남 · 토라짐으로 읽히면 턱 아래 선을 지운다.
- **눈썹 들림은 굳은 확인**(085b 2450a · 116b 8263): 막대마다 안쪽 끝이 바깥 끝보다 높은 양 ≤ 0.03 Fh(스케치 ≤ 0.025 Fh). 눈썹이 V자가 아니다. 화남은 쓰지 않는다. **두 사람 모두 뜬 눈(점)** — 깜빡임을 붙인다(7442). 이름 "단호함" · "옹고집"이 표에 없는지 Grep 0(바이블 168 · 174행의 "고집"은 설명 낱말이라 줄 이름이 아니다 — 있으면 다른 이름, 8319a). 명세 표정 표에 먼저, 바이블 4절 표(마지막 줄 뒤)와 설명 한 줄에 옮긴다(C1).

8320. **눈 높이 — 굳은 확인**(116b 8264 그대로): 450×675 손질본에서 두 눈 점 가운데 y의 평균 E ≤ 코 덩이 세로 가운데 y N_mid, 스케치는 E ≤ N_mid − 4px. 눈썹 아랫끝 ~ 눈 점 윗끝 사이는 INFO(116b-2 — 0.13 Fh면 멍해 보일 수 있다). 걸리면 생성 뒤 `Change:`(`Her/His eyes sit higher, level with the middle of the nose.`) — 0장으로 눈을 옮기지 않는다(111b2 8172b · j).

8321. **프롬프트**:
- 파일 둘: `docs/style/prompts/119b-ricciarda.txt`(본보기 `111b-concetta.txt`) · `119b-domenico.txt`(본보기 `116b-nofri.txt`), 한 장 길. 바꾸는 줄은 116b 8265의 목록(`Subject:` · 구도 둘째(손의 자리) · 셋째(소품이 틀 안) · 표정 문장 · 디테일 · 칠 · Do not add · 색 첫째 줄 — `116b-nofri.txt`는 5 · 9 · 10 · 14 · 15 · 17 · 19 · 22행)이고 **작업 3이 두 본보기의 실제 줄 번호를 다시 세어** 굳힌다. 바꾸지 않은 줄은 본보기와 글자까지 같다(diff). 영어 · ASCII · 큰따옴표 없음, F11의 세 구절, 게임 · 작가 · 다른 작품 이름 없음. `Subject:`에 사연(결투 · 칙령 · 판 · 죽음의 까닭)을 쓰지 않는다(034).
- 굵은 구절(시안 — 작업 3이 다듬되 아래 "없어야 할 말"로 이미 걸렀다, 다듬은 뒤 다시 Grep):
  - 리차르다 `Subject:` `Ricciarda, a tall, straight-backed widow of about forty-five who keeps a cooper's workshop in a Renaissance-era Italian town, with a long face and a straight nose, seen from the front. Her neck is long and her shoulders are straight and level. A soft mourning veil of the same dyed cloth as her dress covers the top of her head and falls straight down to her shoulders; a little of her dark hair shows at her forehead, and nothing else covers her head or her neck. She wears a plain long-sleeved mourning dress of brightened, faded indigo wool with a round neck, the sleeves down to her wrists. Her hand on the viewer's left holds her late husband's leather sword belt, rolled up into a flat coil, at the height of her lower chest: a small brass buckle shows on top, and one empty leather loop hangs a little below her hand; nothing hangs from the belt. Her other hand, on the viewer's right, holds a single plain wooden barrel hoop, a circle of thin bent wood, upright against her side by its upper rim, so the upper half of the hoop shows above her elbow. The whole coil and the upper half of the hoop stay inside the picture with a margin.`
  - 도메니코 `Subject:` `Domenico, a short, sturdy old scabbard maker of about sixty-five in a Renaissance-era Italian town, with a round head and a broad face, seen from the front. His neck is short and thick, and his forearms and hands are broad and strong. His iron-grey hair is cropped short and a little thin above the forehead, and he has a short, thick grey moustache and no beard; nothing covers his head. He wears the plain working clothes of a leather craftsman of this town and time: a faded grey-green linen shirt with the sleeves rolled up above the elbows, so his thick forearms are bare, and over it a plain bib apron of dry moss-green leather, held by a strap around his neck and a strap tied at the waist just below the ribs. With both hands at the height of his chest he holds an empty leather scabbard crosswise, tilted a little: his hand on the viewer's left holds it near its open mouth, which points up toward the viewer's left so the empty dark opening shows, and just below the mouth a silk cord is wound two or three times and tied in one knot. His other hand, on the viewer's right, supports the middle of the scabbard and holds a short awl with a round wooden handle and a short thin point aimed at the knot. The scabbard is empty: nothing sticks out of its mouth. The whole scabbard stays inside the picture with a margin.`
  - 표정 문장: 단호함 `Her eyebrows are two long, thin, straight level bars set a little above her eyes, both ends at the same height. Her eyes are round dots looking straight at the viewer, set level with the middle of her nose, each with one short straight lower-lid line just beneath it. Her mouth is a closed straight line of middle length with one very short upright line at each corner. Her character shows in the expression: resolute and composed, firm about what she has decided, not sad, not tired, not angry and not crying.` 옹고집 `His eyebrows are two short, thick, straight level bars set low, close above his eyes, both ends at the same height. His eyes are small solid round dots looking straight at the viewer, set level with the middle of his nose. Under his moustache his mouth is a short, tightly closed straight line, with one very short level shadow line below it where his chin juts forward. His character shows in the expression: stubborn and proud of his craft, not angry, not sulking and not sad.`
  - 구도 둘째 항목(손의 자리)에 두 사람 모두 `Both hands and everything they hold are at the height of the elbows or higher.`을 넣는다(사용자 답 ⑥).
- **없어야 할 말**(바꾼 줄에서 Grep — 막는 구절 `No …` · `nothing …` · `no <말>` · `not <말>` · Do not add 목록 안 · 칠 줄의 hex는 세지 않는다, **낱말 앞머리로**):
  - 둘 다: 116b 8265의 공통(`seal` · `wax` · `flame` · `fire` · `lantern` · `lamp` · `glow` · `blood` · `red` · `crimson` · `scarlet` · `knife` · `blade` · `glove` · `judge` · `duel`)과 083b 목록(명세 2063행 — `hammer` · `mallet` 포함), 그리고 `weapon` · `spear` · `lance` · `axe` · `club` · `mace` · `staff` · `stick` · `cane` · `dagger` · `hilt` · `pommel` · `guard` · `soldier` · `hat` · `cap` · `hood` · `coin` · `gold` · `silver` · `jewel` · `ring` · `earring` · `chain` · `rope` · `bead` · `tattoo` · `bandage` · `scar` · `wound` · `black` · `purple` · `violet` · `pink` · `chestnut` · `tan`.
  - 리차르다: `sword`는 `sword belt` 한 구절에만(예외 하나 — 다른 자리의 `sword` 0), `sheath` · `scabbard` · `cross` · `nun` · `wimple` · `habit` · `apron` · `whip` · `wreath` · `crown` · `shield` · `tambourine` · `navy` · `grey-blue` · `slate` · `child`. (`veil` · `widow` · `mourning` · `indigo` · `belt` · `buckle` · `brass` · `hoop` · `barrel` · `cooper`는 그녀의 꼴이라 쓴다.)
  - 도메니코: `sword` 0(빈 칼집은 `empty leather scabbard`로만), `smith` · `forge` · `anvil` · `tongs` · `brown`(칼집은 칠 줄의 hex와 `dark grey-brown`만 — 예외 한 구절) · `beard`는 `no beard`(막는 구절)만 · `olive` · `belt`(앞치마 끈은 `strap`) · `pocket` · `tool`. (`scabbard` · `awl` · `cord` · `silk` · `knot` · `apron` · `leather` · `moss` · `moustache` · `strap` · `crosswise`는 그의 꼴이라 쓴다. 끈의 칠 말은 `pale straw`로 — 공통의 `gold`를 막는다.)
- 일곱째 Do not add(시안): 리차르다 `a white wimple, a white collar, a nun's habit, a cross, a rosary, an apron, a hat, a sword, a scabbard, any weapon, a hammer, a mallet, a whip, a badge, an emblem, armor, gloves, jewelry, a ring, lettering, a wax seal, a flame, blood, a rope`. 도메니코 `a sword, a sword hilt, a knife, a dagger, any weapon, a hammer, tongs, an anvil, a fire, a hat, a cap, a beard, gloves, armor, a badge, an emblem, jewelry, metal fittings on the scabbard, lettering, a wax seal, a flame, blood, a rope`.
- 명세 끝(109b2의 줄 뒤)에 "계획 119b의 줄" 절(좁힌 규칙 한 줄의 가리킴 · 견줌 줄 표 · 사람마다 바꾸는 줄 · 새 색 · 표정 둘 · 판정 줄의 수치). 바이블 13.3 표의 "의뢰인" 줄 그대로(새 블록 없음).

8322. **자(굳은 확인)와 판정의 차례**(사용자 답 ④ — 블라인드 먼저, 자는 생성 전에 시험):
- **판정의 차례**(생성 장마다): ① **블라인드**(이름 · 직함 · 사연 · 꾸러미를 주지 않은 새 sonnet, 카운터 합성 한 장): "나이 · 직업 · 성격 한 줄, 손에 든 것마다 첫째 · 둘째 후보" → ② **뜻을 알려 준 물음**(다른 새 sonnet — 꼴 표 · 견줌 줄의 짝 줄 · 손질본 · 카운터 합성) → ③ **수의 자**(그림 준비 sonnet — `measure-<판>.txt`). ①이나 ②가 걸리면 ③을 돌리지 않고 다시 그리기의 `Change:`로 간다(8327 ③). ③만 걸리면 0장 손질의 사다리(8327 ①②) 뒤 다시 재고, 그래도 걸리면 다시 그리기.
- **블라인드의 굳은 줄**: 리차르다 — 수녀 · 수도자로 읽힘, 손에 든 것이 무기 · 채찍(첫째 후보)이면 걸림. 직업이 과부 · 상중의 여자 · 장인의 아내 · 공방 주인 · 가게 안주인 쪽이면 좋음. 통 테가 화환 · 탬버린 · 방패 테로 첫째 후보면 걸림(둘째면 판에 적음). 도메니코 — 군인 · 칼잡이 · 결투사 · 칼 장수로 읽히거나 든 것이 칼 · 칼이 든 칼집(첫째 후보)이면 걸림. 장인(가죽 · 칼집 · 마구 · 구두 · 대장장이 · 목수) 쪽이면 좋음.
- **뜻을 알려 준 물음의 굳은 줄**(늘 — 사용자 답 ③): **손가락 수**(보이는 손마다 엄지 하나 · 손가락 넷, 여섯 이상 · 셋 이하면 걸림 — 물건에 가린 손가락은 "가려짐"), **주먹 꼴**(쥔 손이 물건을 둘러 감쌌는가 — 덩어리 · 벙어리장갑 꼴 · 손가락이 물건을 뚫음이면 걸림), **팔과 몸통의 이음**(어깨 → 팔꿈치 → 손목 → 손이 이어지고, 떠 있는 팔 · 셋째 팔 · 몸 뒤에서 나온 손 없음). 더해: 꼴 표의 옷 · 소품 · 머리가 맞는가, 칼 · 피 · 글자 · 모자 없음, 표정이 시안의 뜻으로 읽히는가(8319의 걸림 읽힘), 견줌 줄과 섞이지 않는가, 소품이 실제로 쓰이는 꼴인가(8145 — 칼집이 빈 칼집으로 · 송곳이 송곳으로 · 칼띠가 감은 띠로 · 통 테가 통의 테로).
- **공통의 수의 자**(450×675 손질본, 109b2 8290의 꼴): 틀(T167 ③ — 위 두 모서리 알파 0, 위 4줄 · 위쪽 450행 좌우 4열 불투명 0, 소품 포함 · 여유 ≥ 16px), **Fh 153.4~207.6**, 얼굴 상자 안 소품 0(G8), d2 20화소 이상 덩이 0(T176 — `cutpocket.ps1`), 바탕 색 불투명 0(056-6), 눈 높이(8320), 눈썹 들림 ≤ 0.03 Fh, 붉은 덩이 0 · 신호 구역 덩이 0, **카운터 윗선 자**(든 것과 쥔 손 덩이마다 가운데 y ≤ 590 · 덩이 화소의 70% 이상이 y < 630 — 스케치는 ≤ 560), 대표 면 잰 색이 8318의 시안 ± (색조 4° · Y 0.03)(밖이면 칠 옮김), **견줌 줄 규칙**(8312 — 칠 옮김 뒤 잰 색으로, 작업 폴더의 `color35 -Row`).
- **사람마다의 표지**(가장 가까운 부류가 이긴다 — 106b-6, 살빛 · 나무와 겹치는 부류는 그 확인에서 빼고 덧줄에 적는다 — 085b 2452a):
  - **리차르다**: 마르치아 부류(`--ma-dress` · `--ma-scarf` · `--ma-apron`) · 타데오 부류(`--td-coat`) 덩이 0. **베일**: 대표 면 부류 덩이가 머리 윗선 위에 있고 얼굴 상자 좌우 양쪽에서 어깨선까지 이어진다. **수녀 막음**: 흰 · 크림 천 부류(`--gu-apron` `#F0ECE2` · `--cl-ribbon` `#E2D3B4`) 덩이가 얼굴 상자 둘레 0.3 Fh 안에 0. **칼띠**: 칼띠 부류 덩이 1 + 놋 부류 덩이 ≥ 1(작음) · 금속 회색 부류(`--c-steel` `#CFC8BA` ± 24) 덩이 0. **통 테**: 테 부류 덩이 1 · 고리 꼴(덩이 바운딩 상자 가운데 30% 상자 안의 테 화소 ≤ 10%) · 630행 위로 보이는 폭 ≥ 0.6 Fh. 앞치마 없음: 몸통 앞 크림 · 생베 부류 덩이 0. 키: 머리 꼭대기 y INFO(목표 ≤ 40 — 큰 쪽).
  - **도메니코**: 니노(`--ni-coat`) · 조반나(`--gi-dress`) · 우고(`--ug-vest`) 부류 덩이 0. **가슴받이**: 앞치마 부류 맨 윗행 ≤ 어깨선 + 0.4 Fh. **걷은 소매**: 어깨 아래 살 덩이 ≥ 2이고 그 둘의 세로 ≥ 0.5 Fh(팔뚝 + 손). **콧수염**: 코 아래 · 입 위의 머리털 부류 덩이 1(폭 ≥ 0.3 Fw), **턱수염 없음**: 턱 아래 머리털 부류 0, 머리 위 머리털 부류 밖 덩이 0(모자 없음). **빈 칼집**: 칼집 부류 덩이 1 · 길이 ≥ 1.2 Fh · 가로에서 기울기 ≤ 30° · 끈 부류 덩이 ≥ 1이 칼집 덩이에 닿음. **칼 없음**: 금속 회색 부류 덩이 0 — 송곳 쇠끝(쥔 손 상자 안 · 넓이 ≤ 0.01 Fh²) 하나만 뺀다. 키: 머리 꼭대기 y INFO(목표 ≥ 60 — 작은 쪽).
  - 짝 줄의 INFO: 견줌 줄 밖 가장 가까운 셋(색), 노프리의 다시 잼 결과(8313).
- **판 K — 자 시험**(작업 2, 0장 — 109b2의 판 K): ① **좋은 쪽** — 이미 받은 그림 `nofri.png` · `cataldo.png` · `lamberto.png`(사용자 답 8147 뒤의 그림)에 공통의 자 전부가 PASS(람베르토의 근소 넷은 그 사람의 표지라 공통 자에 없음 — 109b2-4), 여자 쪽은 `concetta.png` · `pasqua.png`에 눈 높이 빼고 PASS(눈 높이는 8147 앞의 그림이라 INFO). **옛 그림 다섯은 색 두 줄(대표 면의 시안 ± (4° · 0.03) · 견줌 줄 규칙 `color35 -Row`)을 빼고 잰다**(v1.1 T1 — 시안은 리차르다 · 도메니코에게만 있고, 노프리의 견줌 줄은 8313의 (A)/(B) 결과로만 기록해 판 K의 합격 여부 · 멈춤 조건 ④에 넣지 않는다). 견본 스케치 둘(R-b)에 공통(스케치 값) + 사람마다의 표지 전부 PASS. **색 쪽 자의 시험은 견본 스케치 둘(좋은 쪽)과 아래 ②의 고친 사본 둘(`--ug-vest` · `--ma-dress` 칠 — 나쁜 쪽)이 맡는다.** ② **나쁜 쪽**(스케치를 0장으로 고친 사본) — 도메니코 칼집 입에 칼자루(쇠빛 날밑 + 짙은 손잡이)를 그린 장 → "칼 없음" FAIL, 앞치마를 `--ug-vest`로 칠한 장 → 우고 부류 · 견줌 줄 FAIL, 리차르다 얼굴 둘레에 흰 머리두건 띠를 그린 장 → 수녀 막음 FAIL, 상복을 `--ma-dress`로 칠한 장 → 마르치아 부류 · 견줌 줄 FAIL. 좋은 쪽이 걸리거나 나쁜 쪽이 통과하면 **자가 틀렸다** — 자를 고치고(덧줄 8330~) 다시, 고칠 수 없는 자는 눈 확인 줄로 옮긴다(멈춤 조건 ④).
- 재기는 `docs/style/tools/clientmeasure.ps1`(표에 없는 사람은 `-Pal`), 손질은 `cutpocket.ps1`(닫힌 틈 — 리차르다의 테 안 · 감은 띠와 팔 사이, 도메니코의 칼집과 두 팔 · 가슴 사이) · `fitclient.ps1`(1024×1536 → 450×675). 작업 도구는 `%TEMP%\bravi-109b2\`(`gen.ps1` · `run-codex-109b2.ps1` · `recolor-111b.ps1` · `boards-g3.ps1` · `hands-g3.ps1` · `eye.ps1` · `w2.ps1` · `w3.ps1`)와 `%TEMP%\bravi-116b\`(`color35.ps1` · `window-scan.ps1` · `table37.txt` · `boards-s0-116b.ps1` · `boards-s1-116b.ps1` · `s2\ms2.ps1` · `sketch\render.ps1`)를 `%TEMP%\bravi-119b\`로 복사해 이름 · 경로 · 사람 · 표지만 바꿔 쓴다. 복사한 뒤 박힌 `bravi-109b2` · `bravi-116b` 경로 Grep 0, `gen.ps1`의 호출 폴더 이름은 `ricciarda-1-plan119b` 꼴. 표지의 자는 사람마다 새로 쓴다(111b-9). 사본이 지워졌으면 저장소 `clientmeasure.ps1` 위에 새로 쓰고 `task0.md`에 적는다.
- 그림 준비(지우기 · 손질 · 재기 · 칠 옮김 · 판 합성)와 눈 판정은 `sonnet` 하위 에이전트가 **판 하나마다 새로**. 재기 출력은 `%TEMP%\bravi-119b\measure-<판>.txt`로 돌려 판정 줄만 받는다. 지시문에 "문서는 Edit로만"(106b2-3). **메인은 장을 Read하지 않는다** — 사용자에게 보일 장은 `start`로 HTML 판을 띄운다.

8323. **판 S0(생성 전 — 선택창 하나) · 판 119b(생성 · 넣기 뒤 — 막지 않음)**:
- **판 S0**(작업 2 뒤): `%TEMP%\bravi-119b\board-S0.html` 한 장 — 스케치 둘, 카운터 합성(게임 크기 — 의뢰인 자리 (80, 120) 300×450), 사람마다 견줌 줄의 짝 줄(의뢰인 그림 · 결투 전신), 큰 면 색조 × Y 점 그림(견줌 줄은 진하게 · 밖은 옅게, 두 시안과 노프리의 자리), 표정 둘과 가장 가까운 줄, 판 K 요약, 노프리의 다시 잼 결과(8313 (A)/(B)), 사연 첫 문장. 메인이 `start`로 띄우고 **선택창 하나**로 묻는다(물음 셋 — 기본 권함): ① 두 사람의 꼴 · 소품 · 표정 — 기본 "이대로" ② 색 — 기본 리차르다 밝힌 쪽빛 · 도메니코 마른 이끼빛 ③ 견줌 줄 ⓓ에 같은 날의 무리 판 의뢰인을 넣을지 — 기본 "넣지 않음(INFO)". 같은 자리에서 생성 알림(8315 — 첫 돌림 2장). 답이 오면 C1 → 생성. 반대(①②)면 스케치를 0장으로 고쳐 다시 띄운다. ③이 "넣음"이면 작업 0 ⑤의 같은 날 무리 판 의뢰인을 견줌 줄에 더해 시안 · 노프리 판정을 다시 셈한다(덧줄 8312a — 0장).
- **판 119b**(작업 5 뒤, 막지 않음): `%TEMP%\bravi-119b\board-119b.html` — 사람마다 카운터 합성 · 450 장 · 짝 줄, 굳은 확인 요약(PASS 수 · 칠 옮김 · 쓴 장), 블라인드 한 줄, 손 셋의 판정, 잰 색 겹침, 감은 눈 나란히(작업 7 뒤 채워 다시 띄움), 맨 아래 마흔둘 한 줄. 띄우고 기다리지 않는다. 물음(기본 모두 "이대로"): ① 리차르다 ② 도메니코 ③ 손 · 소품 ④ 노프리의 색(8313 (B)이면 걸린 쌍 — 칠을 옮길지). 답에 따라: 색이면 0장 덧계획 119b2, 꼴 · 얼굴 · 손이면 새 장(장 수는 사용자가 — 8306).

8324. **데이터 · 테스트**(아래 "테스트" 절):
- 의뢰 열 개마다 세 줄 — 1행 `load_steps`를 하나 올림(**`widow_4`만 9 → 10, 나머지 아홉은 7 → 8**, 숫자와 `format` 사이 띄어쓰기 하나 — 085b 2457a), 마지막 ext_resource 줄 바로 다음에 `[ext_resource type="Texture2D" path="res://assets/art/clients/<그림>.png" id="<N>_portrait"]`(근거 표의 "새 id · 새 행" — **`widow_4`는 8행 `7_forbid` 다음 새 9행 `8_portrait`**, 나머지는 7행 `5_stage` 다음 새 8행 `6_portrait`), `[resource]`의 `stage = ExtResource("5_stage")` 줄 바로 다음에 `client_portrait = ExtResource("<N>_portrait")`. 다른 칸 0줄.
- 새 테스트 ID 없음. T77 · T167 ③의 표와 주석, T866 `BLINK_BOXES` 줄(8325), 의뢰인 찍기 34 → 36.
- **판정 · 뇌 · 채점 · 일정 · 상대 파일(`data/opponents/`) · 날 파일(`data/days/`) · 이야기(`data/tales/`) · 장(`data/story/`) · `data/day_schedule.tres` · `scripts/` · `tests/chapter_tests.gd`(물음 ① 기본) · `tests/story_tables.gd` · `tests/duel_stats.gd` · `tests/impact.psd1` · 골든 · 노트 0줄.** 검토는 tech 하나로 넉넉하다 — 판정 · 조건 · 일정에 닿는 줄 0(데이터는 `client_portrait` 칸뿐, 그 칸은 카운터 · 정산 화면의 그림만 바꾼다 — T77).

8325. **깜빡임 — 넣는다**(G10의 길, 0장 — 116b 8269 · 109b2 8295와 같은 까닭: 두 사람 모두 뜬 점 눈):
- 꼴: 7442 · 7443, 굵기 6에서 시작 · 선 색은 눈 점의 가장 어두운 쪽 화소(111b-7). **리차르다는 아래눈꺼풀 선**이 눈 상자 바로 아래라 `-Protect`로 지키고, 감은 선이 그 선과 겹쳐 두 줄로 보이지 않는지 W2의 ⓓ. **도메니코는 낮은 굵은 눈썹**이 눈 바로 위라 덮개 상자를 두 눈 따로 잡아 눈썹이 상자에 들지 않게(116b 카탈도의 길). 손질본의 눈 점이 지름 4px 아래면 W1을 돌리지 않고 없음(덧줄 8325a).
- 차례: 그림을 게임에 넣은 뒤(작업 6) W1(덮개 · `-Verify`) → W2(다른 새 sonnet, G10 계획 70~81행의 ⓐ~ⓔ + ⓓ 덧물음 — 리차르다 "아래눈꺼풀 선과 감은 선이 두 줄 · 우는 눈으로 읽히지 않는가", 도메니코 "눈썹과 감은 선이 붙어 찡그림으로 읽히지 않는가") → 고침 한 번(W3) → 두 번 걸리면 그 사람은 **깜빡임 없음**(BACKLOG 119b-n). 생성으로 고치지 않는다.
- 파일: `docs/style/tools/blink-<ricciarda|domenico>.psd1`, `assets/art/clients/blink/<이름>.png`(저장소 경로의 덮개로 다시 돌린 `final.png`가 W2가 본 장과 sha256 같음), `BLINK_BOXES`에 이름순 — `"domenico.png"`는 29행 `"concetta.png"` 뒤, `"ricciarda.png"`는 46행 `"prudenza.png"` 뒤 — `Rect2i(x0, y0, x1 − x0 + 1, y1 − y0 + 1)`(W1 allow 합), MANIFEST blink 줄은 117행 `blink/lamberto` 뒤.

8326. **확인 — Q01의 꼴**(아래 "확인" 절): 메인이 `$env:BRAVI_CHECK_FG_SEC='480'` 뒤 `tests\check.ps1 -Turn arttools -Budget 300`을 **전경으로**, `PARTIAL`이면 같은 명령을 다시. 새 PNG의 `.import`(그림 둘 · 감은 눈 둘)는 첫 check의 가져오기가 만들고, `.import`가 든 트리에서 `-Full`을 한 번 더. 의뢰인 찍기는 V2(verifier — `RESULT:` 줄과 `portrait,` 줄 수만) 한 번 + 그 찍기 폴더의 `counter-ricciarda.png` · `counter-domenico.png`(와 116b-6 · 109b2-5가 못 본 `counter-nofri` · `counter-cataldo` · `counter-lamberto`)를 새 sonnet이 눈으로 본다(창 판정 — 막지 않음, INFO). UI 장은 이 의뢰들을 세우지 않으니 SAME이어야 한다(작업 0 ①이 `tests/ui_shots.gd`에 `widow` · `lastsheath` · 변주 넷 0을 Grep — 있으면 그 장만 DIFF가 기대값). 봇 · `-Long` · 녹화는 돌리지 않는다(그림 칸은 걷기 · 기록에 닿지 않는다).

8327. **걸리면**(아래 "멈춤 조건"과 함께):
- ① 지우기 · `cutpocket.ps1`(닫힌 틈) → ② **칠 옮김**(대표 면의 **잰 색만** 걸리고 꼴은 통과일 때 — `recolor-111b.ps1`의 사본 `recolor-119b.ps1`에 색 값만, 0장. 테두리 · 살 · 머리털 · 눈 · 눈썹 · 소품은 건드리지 않는다. 옮긴 뒤 같은 판을 다시 잰다) → ③ **배율 손질**(Fh만 걸릴 때 — 109b2 8290 ③의 `fitk.ps1`, k′ ∈ [0.85, 1.25], 덧줄 8330~).
- ④ 아니면 **다시 그리기**(8315 — 직전 그림을 넣는 그림으로 더하지 않고 같은 스케치 + 걸린 줄의 `Change:` 한 문장을 고친 온 프롬프트, `Change:` 줄도 8321의 없어야 할 말을 Grep). 줄마다의 문장 — 리차르다: 수녀로 읽힘 → `Her veil is soft, of the same faded indigo as her dress, with a little of her dark hair showing; there is no white cloth around her face or neck.`, 칼띠가 채찍 · 뱀 → `The belt is rolled into a flat, neat coil in her hand, with the small buckle on top.`, 테가 화환 · 방패 → `The hoop is a plain thin circle of bent wood, bigger than her head.`, 슬픔 · 울음 → `She looks resolute and composed, not sad.`, 키가 작아 보임 → `She is tall and holds herself very straight; her head is near the top of the picture.`. 도메니코: 칼로 읽힘 → `The scabbard is plainly empty: its dark open mouth shows and nothing sticks out of it.`, 칼집을 세워 듦 → `He holds the scabbard crosswise with both hands, almost level.`, 송곳이 칼 → `The awl is tiny: a round wooden handle with a short thin point.`, 턱수염이 생김 → `He has only a short grey moustache; his chin is clean-shaven.`, 화남 → `He looks stubborn and proud, not angry.`, 키가 커 보임 → `He is short and stocky; there is clear space above his head.`. 둘 다: 눈이 낮음 → 8320의 문장, 손 셋이 걸림 → `Each hand has one thumb and four fingers that wrap around what it holds, and each arm joins the shoulder naturally.`, 카운터 윗선 → `Both hands and everything they hold are at the height of the elbows or higher.` 가를 이웃(견줌 줄)의 그림은 넣는 그림으로 넣지 않는다(닮게 끌린다).
- ⑤ 넘지 못한 사람은 그림을 두지 않는다 — 그 의뢰는 `NO_PORTRAIT`에 남고 찍기 줄도 그대로, BACKLOG 119b-n. 다른 사람과 변주 넷 · 규칙 좁힘은 그대로 넣는다.

8328. **커밋의 차례**: C0p(계획 — 메인) → [판 S0의 선택창 답] → C1(견본 스케치 · 명세 · 바이블 · `art-and-folders.md` 한 줄(8312) · 노프리 예외 고침(8313) · 프롬프트 둘, 생성 0 · Godot 0) → [생성 — 호출 전후 `git status` 깨끗] → C1b · C1c …(다시 그리기 프롬프트 — 쓸 때만, **그 호출 전에**) → C2(그림 · 감은 눈 장 · `.import` · 원본 · 덮개 · 기록 · 의뢰 열 · 테스트 — V3 `-Full` OK 트리) → C3(문서). 넣기 · 깜빡임 · 데이터 · 테스트(작업 6~8)는 모든 생성 · 손질이 끝난 뒤. 판 S0의 답이 색을 바꾸면 C1의 프롬프트 · 명세 · 바이블 팔레트가 그 값으로 들어간다(C1 앞이라 덧커밋 없음).

8329. **애셋 기록**: `assets/MANIFEST.md` 의뢰인 절 — 110행 `art/clients/lamberto` 뒤에 두 줄(파일 · 쓰는 의뢰 · 450×675 · `generated` · 원본 `docs/style/basis/client-<이름>.png` · 프롬프트 · thread · 손질(칠 옮김 · k′) · sha256 · 굳은 확인의 PASS · 블라인드 한 줄 · 밉맵 끔), blink 줄 둘은 117행 `blink/lamberto` 뒤(상태 `edited`, 원 그림 + `facetouch.ps1` + 덮개, sha256, "눈 상자 밖 바뀐 화소 0 · 알파 같음 · 깜빡임 장(119b)"). 원본 둘을 `docs/style/basis/`에 올리고 `basis/README.md`에 한 줄씩("메인이 대신 고름 — 119b"). `docs/style/GENERATION.md` 끝에 "### 계획 119b"(쓴 장 · 호출 · 판 K · 재기 · 칠 옮김 · 견줌 줄 · 배운 것 — `gen-log.md`에서). 바이블 4절 "의뢰인" 문단 끝에 둘의 한 구절, 표정 설명 한 줄, 8절 팔레트에 새 색, 쓸 만한 배운 것이 있으면 13.8에 한 줄. `docs/style/tools/README.md`는 고치지 않는다(106b-8). `docs/style/act2-faces.md` 306행 · 330행 "쓰는 파일" 줄 끝에 "— **119b 끝**(결정 8314, 그림 `domenico.png` / `ricciarda.png`)" 한 구절씩(C3, 덧붙임만 — 116b의 꼴).

## 판

작업 폴더 `%TEMP%\bravi-119b\`. 판의 장 · 재기는 sonnet 그림 준비 에이전트가(판 하나마다 새로, 출력은 파일, 판정 줄만), 메인은 판정 줄만 받는다.

| 판 | 무엇을 | 굳은 확인(수) | 눈 확인(새 sonnet) |
|---|---|---|---|
| **K** 자 시험(작업 2, 0장) | 좋은 쪽 — 받은 그림 다섯 · 스케치 둘, 나쁜 쪽 — 고친 스케치 넷(8322) | 좋은 쪽 전부 PASS · 나쁜 쪽 그 줄 FAIL | 없음 |
| **S0** 스케치(작업 2, 0장) | 스케치 둘의 카운터 합성 · 견줌 줄의 짝 줄 · 색 점 그림 · 표정 | 공통의 자(스케치 값) + 표지 + 견줌 줄 규칙(8318 시안) + 표정 둘 이상 다름(8319) | 블라인드(8322) → 뜻을 알려 준 물음(손 셋은 스케치라 INFO) |
| **판 S0** 띄움(8323) | `board-S0.html` | — | 메인이 `start` · 선택창, 답 뒤 C1 |
| **G** 생성 장(작업 5, 사람마다 · 장마다 — `G-ricciarda-1` 꼴) | 원본 · 지운 장 · 450 손질본 · 카운터 합성 · 짝 줄 | 블라인드 → 뜻 → 공통의 자 + 표지 + 견줌 줄, 0장 손질 뒤(8327) | 8322의 차례 그대로 |
| **판 119b** 띄움(8323) | `board-119b.html` | — | 메인이 `start`, 기다리지 않음 |
| **W1 · W2** 감은 눈(8325) | G10 계획 70~81행 그대로 | `-Verify` `outside_changed=0 · foreign_color=0 · allow_hits=other:0,protect:0` | ⓐ~ⓔ + 덧물음. 붙임 / 고침 / 뺌 |
| **S5** 찍기(V2) | 의뢰인 찍기 서른여섯(창) | `RESULT: OK (CLIENT SHOTS OK 36, 1280x720, …)`, `portrait,` 36줄이 (80, 120) 300×450 ± 2 | 찍은 장 다섯(8326) — INFO |

## 테스트(결정 8324 — 새 ID 없음)

줄 번호는 C0 트리의 것이다 — 구현자는 줄 번호가 아니라 **이웃 줄 · 상수 이름**으로 자리를 찾는다(82행 뒤에 한 줄을 넣으면 그 아래가 하나씩 밀린다).

| ID · 파일 | 고침 |
|---|---|
| T77 · `tests/counter_art_tests.gd` `PORTRAITS`(9~74행) | 73행(`"ottavia_seal.tres": …`) 뒤 · 74행 `}` 앞에 세 줄(탭 하나로 들여 씀): `"widow_1.tres": "ricciarda.png", "widow_2.tres": "ricciarda.png", "widow_4.tres": "ricciarda.png",` / `"lastsheath_1.tres": "domenico.png", "lastsheath_2.tres": "domenico.png", "lastsheath_3.tres": "domenico.png",` / `"modesto_playbill.tres": "modesto.png", "concetta_stall.tres": "concetta.png", "cataldo_line.tres": "cataldo.png", "nofri_harvest.tres": "nofri.png",  # 119b(8314)` |
| T77 · 같은 파일 80 · 82 · 85행 | 80행 끝 "(결정 3063 — 111b가 모데스토 그림을 그리면 PORTRAITS로)." → "(결정 3063 — 119b가 그림 줄을 넣어 PORTRAITS로 옮겼다, 8314)." 82행 → `## 119가 리차르다 · 도메니코 · 콘체타의 일곱(widow_1 · 2 · 4, lastsheath_1 · 2 · 3, concetta_stall)을 그림 없이 더했고 119b가 그림을 넣어 PORTRAITS로 옮겼다(결정 3087 · 8314).` 82행 뒤에 새 줄 `## 119c가 카탈도 · 노프리의 두 판(cataldo_line · nofri_harvest)을 그림 없이 더했고 119b가 그림 줄을 넣어 PORTRAITS로 옮겼다(결정 3096 · 8314).` `NO_PORTRAIT` 줄(지금 85행) → `const NO_PORTRAIT: Array[String] = ["draft_oddone.tres"]  # 부두 짐꾼 — 곁 계획 118b(결정 3070 · BACKLOG 118-1)`(타입 그대로) |
| T167 ③ · 같은 파일 86 · 87행 | `NEW_THREE` 끝(`"lamberto.png"` 뒤)에 `, "ricciarda.png", "domenico.png"`. 86행 끝 "… 109b2의 하나(람베르토 — 결투 그림을 기준으로 생성)." → "… 109b2의 하나(람베르토 — 결투 그림을 기준으로 생성), 119b의 둘(리차르다 · 도메니코)." |
| T167 ① · 84행 `RENAMED` · T176 · T198 ⑨ | 고침 0 — 폴더의 PNG를 다 보고(d2), `NO_PORTRAIT` 밖의 열이 그림으로 센다. `PORTRAITS + NO_PORTRAIT` 합(T77의 수 검사)은 그대로 |
| T866 · `tests/ambient_motion_tests.gd` `BLINK_BOXES`(21~49행) | 붙인 사람만 이름순 한 줄씩(8325): `"domenico.png": Rect2i(…),`는 29행 `"concetta.png"` 뒤, `"ricciarda.png": Rect2i(…),`는 46행 `"prudenza.png"` 뒤. 붙이지 않으면 고침 0 |
| 찍기 · `tests/client_shots.gd` | 44행(`counter-lamberto`) 뒤 두 줄 — `["counter-ricciarda", "res://data/commissions/chains/widow_1.tres"],` · `["counter-domenico", "res://data/commissions/chains/lastsheath_1.tres"],`. 3행 머리 주석 "의뢰인 서른넷" → "의뢰인 서른여섯", "… 109b2가 하나를 더했다" → "… 109b2가 하나를, 119b가 둘을 더했다" |
| 찍기 · `tests/run_client_shots.ps1` | 27행 `$count = 36`. 6행 "(34 shots … plan 109b2 one)" → "(36 shots … plan 109b2 one, plan 119b two)", 7행 "CLIENT SHOTS OK 34" → "36" · "thirty-four" → "thirty-six", 8행 "thirty-four" → "thirty-six"(ASCII · BOM 없음) |
| `tests/chapter_tests.gd` 1775행 | 물음 ① 기본이면 **고침 0**(`draft_oddone`은 그림 없이 남는다). (가)면 `sc.client_portrait != null and sc.client_portrait.resource_path.get_file() == "<그림>"` 꼴로(109b2 8309) |

## 작업 목록

차례대로 한다. 완료 확인은 메인의 diff · 파일 읽기, 재기 도구의 판정 줄, check.ps1의 요약이다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기**(고치지 않는다 — sonnet 하나, 기록 `%TEMP%\bravi-119b\task0.md`). ① 가지 `art-119b`, `git status` 깨끗, 머리 `7ed93d2` 또는 그 뒤의 C0p, 전제의 check OK 요약 줄, `git log --oneline --first-parent -10`. 근거 표의 열한 파일을 다시 Grep(`client_name` · `load_steps` · ext_resource id · sub_resource 수 · `stage =` 줄 — 특히 `widow_4`의 `7_forbid`), `tests/ui_shots.gd`에 이 열 판 0인지. ② 이 나무와 공용 `stage6-content`(`git grep` — 읽기만)에서 결정 8312~8339 · `ricciarda.png` · `domenico.png` · `--rc-` · `--dm-` · `119b-` · `단호함` · `옹고집`이 없는가. ③ `~/.codex/config.toml`의 해시, 의뢰인 마흔 · `basis/` 짝 전신(코르넬리아 · 마르치아 · 빈첸차 · 페루초 · 로산나 · 자노비 · 우고 · 디아만테 · 람베르토)의 SHA-256. ④ 도구 사본(8322)과 박힌 경로 Grep 0, `color35` · `window-scan` 사본에 `-Row` 인자(8312), 감싸개는 넣는 그림의 해시 · `git-before.txt` · `git-after.txt`를 남기고 안에서 `docs/style/tools/run-codex.ps1`을 `&`로. ⑤ **견줌 줄과 색**: 같은 날 고정 판 의뢰인(8312 ⓓ — 리차르다 185 · 198 · 211, 도메니코 190 · 201 · 208, 노프리 152 · 175 · 183 · `nofri_harvest`의 날)과 같은 날 무리 판 의뢰인(INFO · 판 S0 ③용)을 센다. `table37.txt`(해시가 ③과 같으면 그대로) + `lamberto.png` + 견줌 줄의 결투 전신 큰 면을 재어 표로. 8318 시안 다섯(쪽빛 · 그림자 · 이끼빛 · 그림자 · 셔츠)의 견줌 줄 판정(굳음)과 옛 규칙(마흔 전부 — INFO), `window-scan -Row`로 리차르다(색조 200~280° × Y 0.30~0.60) · 도메니코(색조 40~110° × Y 0.30~0.80) · 셔츠의 통과 창, 가장 얇은 여유, 표지의 문턱. **노프리 다시 잼**(8313 (A)/(B)). ⑥ 바이블 4절 표 · 명세에만 있는 표정 줄을 센다(어림 49), 단호함 · 옹고집과 줄마다 다른 칸 수. ⑦ `check.ps1 -DryRun`("확인" 절) | `task0.md` | 일곱 답이 기록에 있다. ⑤가 시안을 옮기면 옮긴 값과 까닭(덧줄 8318a). 견줌 줄로도 창이 없으면 멈춤 조건 ⑦. 노프리의 (A)/(B)가 정해진다 |
| 1 | **견본 스케치**(0장). `docs/style/samples/119b-clients.html` — 스케치 둘(리차르다는 `111b-clients.html`의 콘체타 몸을 길고 곧게 · 머릿수건을 어깨까지 떨어지는 베일로, 도메니코는 `116b-clients.html`의 카탈도 굵은 팔을 작고 단단한 몸에 · 가슴받이 앞치마, 220×390 틀) + 칠 토글(판 S0 ②의 대안이 나오면). `docs/style/tools/bake026.ps1`로 `docs/style/generated/in/119b-in-client-<ricciarda\|domenico>.png`(1024×1536, 바탕 `#D8D8D8`, 로컬 — 커밋하지 않음) | 견본 하나, 로컬 in 둘 | 구운 장의 크기 · 바탕(그림 준비 sonnet의 판정 줄) |
| 2 | **판 K → 판 S0 → 판 S0 띄움**(0장 — 8322 · 8323). 판 K의 좋은 쪽 · 나쁜 쪽(나쁜 쪽 사본은 작업 폴더에만), 걸리면 자를 고쳐 다시(덧줄 8330~). 판 S0(그림 준비 sonnet + 블라인드 + 뜻을 알려 준 물음 — 각각 새 sonnet), 걸리면 스케치 고침(0장, 8316 · 8317의 S0 고침). 그 뒤 `board-S0.html`을 만들어 메인이 `start`로 띄우고 선택창(물음 셋 + 생성 알림) | `measure-K.txt` · `measure-S0.txt` · `board-S0*.png` · `board-S0.html` | 판 K: 좋은 쪽 전부 PASS · 나쁜 쪽 그 줄 FAIL. 판 S0의 굳은 확인 · 블라인드 · 눈 확인을 스케치 둘이 넘는다. 선택창의 답이 `gen-log.md`에 있다 |
| 3 | **규칙 문서 · 명세 · 바이블 · 프롬프트**. ① 8312의 세 자리(명세 1부 116행 뒤 · 바이블 8절 292행 뒤 + 13.6 표 한 줄 + 13.8 798행 끝 · `docs/rules/art-and-folders.md` 32행 뒤) ② 8313의 다섯 자리((A)/(B) — 작업 0 ⑤의 결과) ③ 명세 팔레트 표(`--cd-tunic` 줄 뒤 — Grep)에 새 색(판 S0 ②의 답 값), 명세 끝(109b2의 줄 뒤)에 "계획 119b의 줄"(8321 끝), 바이블 4절 표 두 줄 · 설명 한 줄 · "의뢰인" 문단 끝의 둘, 8절 팔레트에 새 색 ④ 프롬프트 둘(8321). 마른 실행(사본 `gen.ps1 -DryRun` — 호출 0) | `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md` · `docs/rules/art-and-folders.md` · `docs/style/prompts/119b-ricciarda.txt` · `119b-domenico.txt` | ASCII · 큰따옴표 0 · 금지 이름 0 · 8321의 없어야 할 말 0(낱말 앞머리 Grep — 적어 둔 예외 `sword belt` · `dark grey-brown` · `no beard`만). 바꾸지 않은 줄이 본보기와 글자까지 같다(diff가 8321의 줄뿐). F11 세 구절. `docs/style/tools/check027.ps1`의 못 찾은 수가 HEAD와 같다. 마른 실행 명령에 `gpt-6.3-astra` · `high` · `read-only`, `--image` 하나(in 해시가 작업 1과 같음), `{WORKDIR}` 남음 0. 8312 문장이 세 곳에서 같은 뜻이다(메인이 diff로) |
| 4 | **C1 커밋** — 1 · 3의 파일(생성 0 · Godot 0) | — | `git status` 깨끗 — 생성 전 조건 |
| 5 | **생성**(8315 — 리차르다 → 도메니코). 호출마다 메인이 한 줄 알리고 `gen-log.md`에 먼저 적은 뒤, 사본 `gen.ps1`(`-Plan 119b -G <이름> [-Try n] -TimeoutSec 540` — 안에서 `run-codex.ps1`을 `&`로, 모델 `gpt-6.3-astra` · 추론 `high`를 호출마다 명시)을 **전경으로**. 장마다 지우기 → 판 G(블라인드 → 뜻 → 수의 자, 8322) → 0장 손질의 사다리(8327) → 다시 잼. 걸리면 `119b-<이름>-2.txt`(8327 ④의 문장) → **C1b** → 다음 장. 한 사람에 연속 세 장이 걸리면 멈춤 조건 ①. 두 사람이 끝나면 `board-119b.html`을 만들어 메인이 띄운다(기다리지 않음) | 로컬 `docs/style/generated/119b-<이름>(-n).png`, 작업 폴더의 손질본 · `measure-G-<이름>-n.txt` · `board-G-*.png` · `gen-log.md` · `board-119b.html` | 사람마다 받은 장 하나가 판 G의 굳은 줄 전부 PASS(블라인드 · 손 셋 포함). 호출 전후 `git status` 깨끗 · 설정 해시 같음. 쓴 장이 `gen-log.md`와 알림 수와 같다 |
| 6 | **그림을 게임에**. 손질본 → `assets/art/clients/<ricciarda\|domenico>.png`(판 G에서 본 장과 같은 해시), 원본 → `docs/style/basis/client-<이름>.png`, `basis/README.md` 두 줄, `assets/MANIFEST.md` 두 줄, `gen-log.md`를 `docs/style/GENERATION.md` "### 계획 119b"로(8329) | 위 파일 | 해시 대조. 다른 의뢰인 마흔 · 짝 전신의 해시가 작업 0 ③과 같다 |
| 7 | **감은 눈 장**(8325 — W1 → W2 → 필요하면 W3, 0장). 붙인 사람만 덮개 · 장 · MANIFEST blink 줄 | `docs/style/tools/blink-<이름>.psd1`, `assets/art/clients/blink/<이름>.png`, MANIFEST | `-Verify` 세 값 0, W2 "붙임"(아니면 없음과 까닭을 `gen-log.md`에). 저장소 경로로 다시 돌린 장의 sha256이 W2가 본 장과 같다 |
| 8 | **데이터 · 테스트**(구현자 — Sonnet, Edit로만, 다시 읽지 않기, 세션 폴더 밖이라 고칠 범위를 한 번 Read, 새 이름 Grep). 의뢰 열 개(8324의 세 줄 — 지시문에 파일마다의 `load_steps` 새 값(`widow_4`만 10, 나머지 8) · 새 줄의 자리(`widow_4`는 9행, 나머지 8행) · id(`widow_4`는 `8_portrait`, 나머지 `6_portrait`) · 그림 파일(근거 표)을 못박고, "숫자와 `format` 사이 띄어쓰기 하나", "`client_portrait`는 `stage =` 줄 바로 다음"), "테스트" 절의 표 | `data/commissions/chains/widow_1 · 2 · 4.tres` · `lastsheath_1 · 2 · 3.tres`, `data/commissions/variants/modesto_playbill · concetta_stall · cataldo_line · nofri_harvest.tres`, `tests/counter_art_tests.gd` · `ambient_motion_tests.gd`(붙였을 때) · `client_shots.gd` · `run_client_shots.ps1` | 의뢰마다 diff 세 줄, 1행을 메인이 `load_steps=(8\|10) format=3`으로 Grep(열 — 10은 `widow_4` 하나), `_portrait` id가 파일 안에 둘씩(정의 · 쓰임 — Grep). 테스트 diff가 표 · 주석 · 찍기 줄뿐. `run_client_shots.ps1`은 ASCII · BOM 없음. `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `tests/golden/` · `tests/chapter_tests.gd` · `tests/story_tables.gd` · `tests/impact.psd1` diff 0 |
| 9 | **V1 → `.import` 봄 → V2(S5) → V3 `-Full` → C2 커밋**("확인" 절). C2 = 그림 둘 · 감은 눈 장(붙인 만큼) · `.import` · 원본 둘 · 덮개 · `basis/README.md` · MANIFEST · GENERATION.md · 의뢰 열 · 테스트(다시 그리기 프롬프트는 C1b …에 이미). V3 뒤에 트리를 고치면 V3를 다시 | — | "확인" 절의 기대 요약. C2의 트리가 V3가 OK를 낸 트리와 같다 |
| 10 | **문서 → C3 커밋 → 멈춤**. 아래 "커밋" 절의 C3. 곁 세션의 HANDOFF에 "합칠 수 있음 · 끝 커밋"을 적고, 다음 곁 계획은 사용자가 고른다(118b(부두 짐꾼) · 114b2 · 109b4 · G06b · 판 119b의 답이 부르면 119b2) | 문서 | `check027.ps1`의 못 찾은 수가 C1 때와 같다. 10장 형식의 보고. `git status` 깨끗 |

## 확인(결정 8326)

명령은 모두 `C:\godot\bravi-arttools`에서, 매 명령 앞에 `$env:BRAVI_CHECK_FG_SEC='480'`, check.ps1은 전경(PowerShell timeout 600000)이고 요약만 읽는다.

- **작업 0 ⑦**: `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -DryRun` → Godot 0. `check:` 줄의 바탕(전제의 합친 트리 check)과 바뀐 경로를 적는다.
- **V1**(작업 8 뒤): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Budget 300` → 기대: `import: OK`, 고른 테스트 ALL PASS(`counter_art_tests`(T77 · T167 · T176) · `stage6_tests`(T198 ⑨) · `ambient_motion_tests`(T866 · T875) · 의뢰 폴더를 읽는 테스트 — 수는 그 실행의 고름 줄 그대로), 걷기 골든 SAME, UI SAME, `CHECK: OK`. `PARTIAL`이면 같은 명령을 다시. 끝나면 `git status`로 새 `.import`(그림 둘 · 감은 눈 장)를 보고 `uid=` · `mipmaps/generate=false`를 Grep(`lamberto.png.import`와 같은 꼴).
- **V2 = 판 S5**(verifier): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 이름을 넘긴다. verifier는 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_client_shots.ps1 -Shots %TEMP%\bravi-119b\shots`를 한 번 돌려 `RESULT:` 줄과 `portrait,` 줄 수만 본다. 끝나면(실패해도) `-Release`. `sleep` 폴링 없음. `RESULT:`가 실패면 C2 전에 고친다(찍기 표 · 데이터 안). 그 뒤 새 sonnet이 `shots\counter-ricciarda.png` · `counter-domenico.png` · `counter-nofri.png` · `counter-cataldo.png` · `counter-lamberto.png`를 본다(이름 글 · 말풍선과 다툼, 소품 · 쥔 손이 카운터 앞 띠(y 540)에 묻힘, 눈이 코 중간보다 낮아 보임 — INFO, 걸린 것은 그림을 바꾸지 않고 HANDOFF_BOARDS 판 119b 줄 · BACKLOG 116b-6 · 109b2-5에 덧붙임). 창을 못 띄우면 막지 않고 BACKLOG 119b-n.
- **V3**(C2 직전, `.import`가 든 마지막 트리): `… check.ps1 -Turn arttools -Full -Budget 300`을 OK까지(PARTIAL이면 다시) → 기대: 테스트 ALL PASS(수는 전제의 합친 트리 check와 같음 — 새 ID 0) · 스모크 · 카운터 · 걷기 골든 SAME · 상대 · 패턴 · UI SAME · `CHECK: OK`. C3는 문서만이라 더 돌리지 않는다.
- 다르면: 테스트 FAIL은 `fail:` 줄과 `logs:`의 걸음 로그로 좁혀 그림 · 데이터 · 테스트 표 안에서 고친다(109b2가 놓친 T470 [③]의 꼴 — 이 열 판의 그림을 단언하는 줄이 더 있으면 그 줄을 그림 이름 단언으로, 덧줄에). 골든 · UI가 다르면 멈춘다.

## 멈춤 조건(메인이 대신 받지 않고 사용자에게 선택창으로 묻는다)

1. **한 사람에 연속 세 장이 걸림**(8315): 메인은 넷째를 돌리지 않는다. 판(`board-G-<이름>.html` — 세 장의 카운터 합성 · 걸린 줄 · 블라인드 · 손 셋)을 띄우고 묻는다: 한 장 더(어떤 `Change:`로) / 걸린 줄을 적고 한 장을 받음 / 자를 고침(어느 줄을 어떻게) / 그 사람은 그림 없이(그 의뢰는 `NO_PORTRAIT`, 8327 ⑤).
2. **자 · 눈 판정을 못 넘은 장을 받고 싶을 때**(근소한 수의 자 등): 메인이 넘김으로 받지 않는다 — 같은 판으로 묻는다. 넘기는 것은 INFO 줄뿐.
3. **생성 도구의 거름에 막힘** — 같은 프롬프트로 `-Try 2` 한 번(장으로 안 셈), 또 막히면 멈춤.
4. **판 K에서 자를 고쳐도 좋은 쪽이 걸리거나 나쁜 쪽이 통과** — 생성 전에 멈춘다(그 줄을 눈 확인으로 옮길지 묻는다).
5. **check.ps1이 백그라운드로 넘어가 꺼짐** — 백그라운드로 다시 걸지 않고 전경 명령을 그대로 다시. 메모리 부족으로 거듭 꺼지면 멈춰 보고한다.
6. 골든 · UI 장이 달라짐(V1 · V3).
7. **작업 0 ⑤에서 견줌 줄로도 대표 면의 창이 없음** — 판 S0의 물음 ②를 막는 물음으로(그 사람의 색 대안 둘을 스케치 칠로 나란히, 답 전에는 C1 · 생성 0).

## 커밋

- C0p — 계획(메인).
- C1 — 견본 스케치 · 명세 · 바이블 · `docs/rules/art-and-folders.md` 한 줄 · 노프리 예외 고침 · 프롬프트 둘(생성 0 · Godot 0). 판 S0의 답 뒤.
- C1b · C1c … — 다시 그리기 프롬프트(쓸 때만, 그 호출 전에).
- C2 — 그림 · 감은 눈 장 · `.import` · 원본 · 덮개 · 기록 · 의뢰 열 · 테스트. V3(`-Full`) OK 트리.
- C3 — 문서:
  - `docs/DECISIONS.md` 끝에 "계획 119b" 절 8312~8329(+ 덧줄 · 8330부터의 실행 줄 — 판 S0의 답, 쓴 장, 판 K에서 고친 자, 잰 색 · 칠 옮김, 견줌 줄의 ⓓ, 노프리 (A)/(B), 깜빡임 붙임/뺌, V1 · V3 요약, 합치는 쪽에 알릴 것, 다음 빈 결정).
  - 보고서 `docs/reports/119b-domenico-ricciarda-portraits.md`(4번에 "메인이 대신 고른 것"과 판 119b의 물음).
  - `docs/rules/commissions.md` 16행 — 표 칸 끝(마지막 ` |` 앞)의 "… 그림 마흔 — `NO_PORTRAIT`는 비었다." 뒤에 " 뼈대 117 · 118 · 119 · 119c가 열하나를 `NO_PORTRAIT`에 넣었고(그림이 있는 사람의 변주 넷 포함) 계획 119b가 도메니코 · 리차르다를 더하고 변주 넷에 그림 줄을 달아 그림 마흔둘 — `NO_PORTRAIT`에는 `draft_oddone`(부두 짐꾼 — 118b) 하나가 남았다." 한 문장(덧붙임만).
  - `docs/HANDOFF_BOARDS.md` — 판 119b-S0(물음 셋 · 답)과 판 119b(물음 넷 · 기본값 · 띄운 HTML 경로)의 줄.
  - `docs/BACKLOG.md` — 116b-n 닫음(취소선 + "119b 결정 8312 · 8313으로 닫음 — (A)/(B)"), 새 줄 `119b-1~`(넘긴 INFO · 깜빡임을 뺀 사람 · 넘지 못한 사람 · 창 찍기 눈 판정의 걸림), **`119b-n`**(아래 "합치는 쪽에 알릴 것"), 118-1에 "119b가 남김 — 다음 곁 계획 118b(물음 ①)" 한 구절.
  - `docs/style/act2-faces.md` 306 · 330행 "쓰는 파일" 줄 끝(8329).
  - `docs/PROGRESS.md` 끝, 이 곁 세션 폴더의 `docs/HANDOFF.md`(그림 곁 문단 — "119b 끝 · 가지 `art-119b` 끝 커밋 · 합칠 수 있음 · 판 119b 열림 · 다음 빈 결정") · `docs/HANDOFF_HISTORY.md`.
  - `CLAUDE.md` · 로드맵 097은 고치지 않는다(뼈대가 합칠 때).

넘지 못한 사람이 있으면(8327 ⑤) 그 사람의 줄만 C2에서 빠지고 `NO_PORTRAIT`에 그 의뢰가 남는다(C3의 수도 그만큼).

## 합치는 쪽에 알릴 것(뼈대 — C3의 HANDOFF 문단과 BACKLOG `119b-n`에 옮긴다)

- **이 가지가 담는 것**: `art-119b`는 `art-109b2`(→ `art-116b` → `art-114b` …가 담은 곁 계획 전부)와 뼈대 `story-119`(`dc4c697` — 119 · 119c까지)를 통째로 담고(C0 `7ed93d2`), 그 위에 이 계획의 C0p~C3을 더한다. 뼈대가 이미 앞의 곁 가지를 합쳤다면 그만큼은 같은 커밋이라 겹치지 않는다.
- **새 그림 규칙**(뼈대는 그림을 그리지 않지만 다음 곁 계획 · 3막에 닿는다): 의뢰인 색 갈림은 **견줌 줄끼리만** 굳은 확인(결정 8312 — 명세 1부 "의뢰인과 카운터" · 바이블 8절 · `docs/rules/art-and-folders.md`). 새 의뢰인의 꾸러미(`act2-faces.md` 꼴)에 "견줄 상대 · 피할 이웃"을 적으면 그것이 견줌 줄의 ⓒ가 된다.
- **겹칠 수 있는 파일**(이 계획은 `story-119` 위에서 고쳤다). 메인이 C3 전에 볼 명령(읽기만, 결과는 HANDOFF 문단에 한 줄로) — 먼저 `git -C C:\godot\bravi-096e2 branch --list "story-12*"`로 뼈대의 지금 가지를 보고:
  `git -C C:\godot\bravi-arttools diff --stat dc4c697 <뼈대의 지금 가지> -- data/commissions/chains/widow_1.tres data/commissions/chains/widow_2.tres data/commissions/chains/widow_4.tres data/commissions/chains/lastsheath_1.tres data/commissions/chains/lastsheath_2.tres data/commissions/chains/lastsheath_3.tres data/commissions/variants/modesto_playbill.tres data/commissions/variants/concetta_stall.tres data/commissions/variants/cataldo_line.tres data/commissions/variants/nofri_harvest.tres tests/counter_art_tests.gd tests/ambient_motion_tests.gd tests/client_shots.gd tests/run_client_shots.ps1 assets/MANIFEST.md docs/style/STYLE_SPEC.md docs/STYLE_BIBLE.md docs/style/GENERATION.md docs/rules/commissions.md docs/rules/art-and-folders.md docs/style/act2-faces.md`
  - 데이터: 열 의뢰의 그림 줄 셋. 뼈대가 이 파일에 ext_resource를 더했으면 합칠 때 `load_steps`를 ext_resource + sub_resource + 1로 다시 세고 id가 겹치지 않게 한다(`widow_4`는 `7_forbid` 다음이라 `8_portrait`). 글 줄은 3방향(097 414행).
  - `tests/counter_art_tests.gd`: `PORTRAITS`(덧붙임 — 두 쪽 다 남김), `NO_PORTRAIT`(**합친 나무에서 다시 셈** — 119b가 뺀 열 말고 뼈대가 120 뒤에 그림 없이 더한 것은 남긴다, `draft_oddone`은 118b까지 남음), 80 · 82행 주석과 새 주석 줄은 낱말 단위 3방향, `NEW_THREE`(덧붙임). 줄 번호가 아니라 상수 이름으로 맞춘다.
  - `tests/ambient_motion_tests.gd` `BLINK_BOXES`(덧붙임), `tests/client_shots.gd` · `run_client_shots.ps1`(찍기 수 — 합친 나무에서 다시 셈).
  - 그림 · 기록: `assets/art/clients/ricciarda.png` · `domenico.png` · `blink/`(+ `.import`), `assets/MANIFEST.md`, `docs/style/`(명세 · GENERATION · prompts · samples · basis · tools의 덮개 · `act2-faces.md` 두 줄 끝), `docs/STYLE_BIBLE.md` 4 · 8 · 13.6 · 13.8절, `docs/rules/art-and-folders.md`(한 줄), `docs/rules/commissions.md` 16행 — 덧붙임끼리는 두 쪽을 다 남긴다.
- **합칠 때 달 것**(이 계획은 0줄로 둔다): `CLAUDE.md` 9장의 119b 끝 표시, 로드맵 097의 119 줄 "곁 119b" · 386행(곁 계획 표)의 119b 끝 표시.
- **글(뼈대의 뒤 판 · 2막 장 · 11장 증인)**: 두 사람을 글로 그릴 때 그림의 꼴을 따른다 — 리차르다는 키 크고 곧은 몸, 어깨까지 떨어지는 쪽빛 상복 베일(흰 두건 없음), 감아 쥔 남편의 빈 칼띠, 통 테. 도메니코는 작고 단단한 몸, 짧은 잿빛 머리와 짧은 콧수염, 마른 이끼빛 가죽 가슴받이 앞치마와 걷은 소매, 가로로 든 빈 칼집(입 아래 끈 매듭)과 송곳.
- 0줄: `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `tests/duel_stats.gd` · `tests/impact.psd1` · `tests/chapter_tests.gd` · `tests/story_tables.gd` · 골든 · UI 장.

## 위험

- **R1 리차르다가 수녀로 읽힌다**(베일 + 수수한 상복): → 흰 머리두건 · 흰 깃 없음 · 이마의 머리털 · 베일과 옷 한 칠, 흰 천 부류 0(굳은 확인), 블라인드의 굳은 줄, Do not add `a white wimple` · `a nun's habit`, 다시 그리기 문장(8327 ④).
- **R2 도메니코의 빈 칼집이 칼(칼잡이)로 읽힌다**: → 가로로 두 손에 · 입의 빈 구멍 · 끈 매듭 · 칼자루 없음, 금속 회색 덩이 0(송곳 끝만 뺌), 판 K의 나쁜 쪽(칼자루를 그린 사본)이 그 자를 시험, 없어야 할 말 `sword` 0 · `hilt`, 블라인드의 둘째 후보까지(109b2-1).
- **R3 리차르다의 쪽빛 창이 좁다**(색조 235~248° — 마르치아 · 루치아 사이): → 칠 옮김(0장)이 기본 길, 판 G의 표지가 창을 수로 잰다. 보라로 읽히면 판 119b ①.
- **R4 견줌 줄 ⓓ의 정의**(같은 날 무리 판을 INFO로 둠)가 사용자 뜻과 다르다: → 판 S0 ③으로 묻는다(기본 INFO). "넣음"이면 덧줄 8312a로 다시 셈(0장).
- **R5 노프리를 다시 재도 견줌 줄의 누군가와 걸린다**: → 8313 (B) — 칠은 옮기지 않고 좁은 예외로 이름만 남기고 판 119b ④.
- **R6 도메니코 셔츠가 점유 10%를 넘어 빈첸차 생베와 걸린다**: → 가슴받이가 가슴을 덮는 꼴(굳은 표지), 셔츠 창은 작업 0 ⑤가 다시 고름, 걸리면 칠 옮김(셔츠만).
- **R7 앞치마 셋이 한 줄에 선다**(도메니코 대 같은 판의 마르치아 · 빈첸차): → 이끼빛 대 생베 · 녹주황(색조 32° · 49°), 남자 · 콧수염 · 가슴받이 꼴, 짝 줄 눈 확인.
- **R8 통 테가 화환 · 방패 · 탬버린으로, 칼띠가 채찍으로 읽힌다**: → 고리 꼴 자 · 블라인드 첫째 후보 굳음, S0 고침(8316)과 `Change:` 문장.
- **R9 손 셋이 걸린다**(두 손이 다 물건을 쥠 — 칼집과 송곳을 한 손에): → 뜻을 알려 준 물음의 굳은 줄, `Change:`(8327 ④), 연속 세 장이면 멈춤 ①.
- **R10 든 것이 카운터 앞 띠에 묻힌다**(116b 카탈도): → 프롬프트 첫 장부터 "팔꿈치 높이 위", 카운터 윗선 자(스케치 ≤ 560), V2 뒤 눈 확인.
- **R11 키 표지가 Fh 창 · 틀과 부딪힌다**(작은 도메니코의 머리를 낮추면 Fh가 줄고, 큰 리차르다의 베일 꼭대기가 위 4줄에 닿음): → 키는 INFO, 틀 · Fh가 굳음이 앞선다.
- **R12 구현자가 `load_steps` · id를 잘못 쓴다**(`widow_4`의 `7_forbid`): → 지시문에 파일마다 못박고 메인이 V1 전에 Grep.
- **R13 뼈대와 겹친다**: 위 "합치는 쪽에 알릴 것".

## 되돌리기

- 쉽다. 한 사람을 빼면 8314의 되돌리기. 둘을 다 빼면 C2를 되돌리고 `NO_PORTRAIT`에 여섯(또는 변주 넷까지 열)이 돌아온다.
- 규칙 좁힘(8312)만 되돌리려면 C1의 세 자리 문장 · 13.6 한 줄 · 8313의 다섯 자리를 되돌린다(그림은 그대로 — 두 시안은 옛 규칙으로도 어림 통과하게 골랐다, 작업 0 ⑤가 잼).
- 색만 바꾸는 것(판 119b)은 칠 옮김 0장 — 그림 파일 · 감은 눈 장(같은 덮개로 다시 돌림) · MANIFEST sha256 · 팔레트 줄을 바꾸는 덧계획 119b2.

## 사용자 결정 필요

- **물음 ① — 부두 짐꾼(`draft_oddone`)을 이 계획에서 그릴까**(검토 전에 메인이 묻는다 — 머리의 절): 기본 (나) 남기고 118b로 / (가) 셋째 그림. 답에 따라 달라지는 것: 첫 돌림 2 → 3장, `NO_PORTRAIT` 하나 → 0, `chapter_tests.gd` 1775행 0줄 → 그림 이름 단언, 찍기 36 → 37, 계획 v1.1.
- **판 S0의 선택창(생성 전)**: ① 꼴 · 소품 · 표정 이대로 ② 색(밝힌 쪽빛 · 마른 이끼빛) ③ 견줌 줄 ⓓ에 같은 날 무리 판을 넣을지(기본 INFO). 같은 자리의 생성 알림(첫 돌림 2장 — 사람마다 1, `gpt-6.3-astra` · `high`). 멈춤 조건 ⑦이면 ②가 막는 물음.
- **멈춤 조건 ①~⑦**: 생기면 그때 선택창.
- **판 119b(막지 않음 — 답이 없으면 기본값)**: ① 리차르다 ② 도메니코 ③ 손 · 소품 ④ 노프리의 색(8313 (B)이면) — 기본 모두 이대로. 색이면 0장 덧계획 119b2, 꼴 · 얼굴 · 손이면 새 장(장 수는 사용자가).
- 단계: 9장의 단계를 넘지 않는다(진행 중 ① 2막 로드맵의 곁 계획).
