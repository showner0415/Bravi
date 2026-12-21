# 아트와 사운드 규칙의 세부 (CLAUDE.md 7장)

> CLAUDE.md에서 옮긴 세부(2026-11-30, 토큰 줄이기). 이 파일이 원본이다 — 설계가 바뀌면 여기를 고치고, CLAUDE.md의 요약이 달라지면 그 줄도 고친다.


- **현재 단계에서는 애셋을 만들지 않는다.** 모든 그래픽은 색 사각형·도형과 텍스트 라벨, 소리의 기준은 `docs/style/SOUND_BIBLE.md`다. 소리는 2026-12-09부터 처음부터 새로 짠다(결정 6001) — 옛 합성 소리 · 열쇠 표는 근거로 쓰지 않고 A03이 걷어 냈다. 소리 파일은 ElevenLabs로 만들어 `tools/sound/build_audio.ps1`(표 `audio_table.txt`)로 손질해 넣는다(94개, 계획 A02b — 원본 · 생성 기록은 저장소 밖 `C:\godot\bravi-sound-samples\`). 파일이 없는 열쇠가 있으면 게임은 조용하다. 무대의 환경음은 `assets/audio/ambience/amb_<무대 파일 이름>.ogg` — 제 파일이 없으면 `StageData.ambience`로 다른 자리를 빌린다(6132).
- 상대는 처음부터 **파츠 분리 구조**(머리, 모자, 몸통, 팔, 손, 칼, 다리)로 만든다. 나중에 같은 파츠 이름으로 일러스트를 교체하고, 파츠 노드를 관절에서 돌려(컷아웃) 움직인다. 파츠를 굽혀야 할 때 Skeleton2D를 쓴다(결정 255).
- 예비 동작은 애니메이션 없이도 읽히게 한다: 파츠 이동, 색 변화, 텍스트 표시로 먼저 검증한다.
- 필요한 애셋은 생길 때마다 `assets/MANIFEST.md`에 기록한다 (파일명, 용도, 크기, 상태: placeholder / generated / final).
- 화풍과 프롬프트 기준은 `docs/STYLE_BIBLE.md`(규칙·판정·만드는 길)에 고정했고, 값의 원본과 프롬프트 블록의 원문은 `docs/style/STYLE_SPEC.md`에 있다(계획 027). 이미지 생성은 3단계의 견본(계획 021)부터 메인이 Codex CLI로 하고, 돌리기 전에 장 수를 사용자에게 알린다. 그림을 만드는 Codex 호출은 모델 `gpt-6.3-astra`, 추론 `high`로만 하고, 사용자의 Codex 설정은 바꾸지 않고 호출마다 명시한다(사용자 지시 2026-11-21). 생성 그림은 `docs/style/generated/`에 로컬로 두고 고른 것만 올린다(`docs/style/basis/`). 그림 준비(스케치 · 굽기 · 재기 · 프롬프트)를 맡기는 하위 에이전트는 `sonnet`으로, 판 하나마다 새로 부르고(같은 판의 작은 고침은 5분 안이면 이어 시킨다 — 11장 "다시 깨우기"), 재는 도구의 출력은 파일로 돌려 판정 줄만 읽는다(`docs/STYLE_BIBLE.md` 13.5 "그림 준비를 맡기는 법", 사용자 지시 2026-11-30).
- 참고 자료(다른 게임의 스크린샷)는 느낌만 참고한다: 따라 그리거나 잘라 쓰지 않고, 두 게임의 인물·UI·글꼴을 옮기지 않고, 이미지 생성에 참고 이미지를 넣지 않고(우리 그림은 넣어도 된다. 결정 186. 예외 둘: 계획 032의 손 모양 사진과 계획 032b의 칼날 사진 `rapier.png`, 사용자 지시 2026-11-23), 프롬프트에 게임·작가 이름을 쓰지 않는다. 참고 스크린샷은 `docs/style/reference/`에 두고 저장소에 올리지 않는다(결정 178·179). 소리도 같다(SOUND_BIBLE 3절).
- 3단계의 견본과 참고 색인은 `docs/style/`에 둔다(`.gdignore`로 Godot이 가져오지 않는다).
- UI의 그린 질감(계획 033b): 종이·테두리·버튼은 그림이고 테마의 StyleBox 칸에 건다. 짧은 변 160 미만의 작은 판은 바깥 선만. 헤진 가장자리는 화면에 뜬 UI 창의 30%를 판의 고정된 이름으로 골라 큰 판에만, 글이 없는 바깥 띠에만 깎는다. 버튼·결투 HUD·벽은 늘 깨끗하다.
- 버튼의 포커스(계획 040b): 키보드로 고른 버튼에 강조색 테두리가 보인다(테마의 StyleBox 값, 그림 아님). 모든 화면의 버튼에 걸린다.

## 폴더 구조 (CLAUDE.md 8장)

```
res://
  scenes/        counter/, duel/, settlement/, ui/
  scripts/       duel/ (타격감: hit_feel.gd 값, hit_feel_data.gd 맞은 포즈의 데이터, feel_fx.gd 불꽃·비네트·잔상, duel_sounds.gd 결투 사건 → 소리 열쇠 — 계획 A03), ai/, commission/ (disarm_condition.gd 무장 해제 — 받아넘긴 틈을 기록에서 가르는 셈 `chances()`, 계획 R04), economy/ (tale_data.gd 이야기 손님의 칸, tale_line.gd 그날의 줄에 이야기를 끼우고 닫는 셈 — 순수 함수), story/ (메인 스토리의 장 — story_chapter.gd · story_branch.gd 자원, story_line.gd 문 · 표시 · 끝의 셈, 계획 065. story_text.gd 화면의 글 짓기 · 한도, prologue_panel.gd 첫머리 글 판, 계획 065a), ui/ (필사본 StyleBox와 결 텍스처, settings_screen.gd 설정 화면, help_book.gd · help_screen.gd 도움말), save_store.gd (저장 파일의 읽기와 쓰기), settings.gd (자동 로드 Settings — 설정 파일, 영업 세이브와 따로), sound.gd (자동 로드 Sound — 버스 · 숙임 · 재생 · 음악 · 목소리 길, 계획 A03 · A04), murmur.gd (자동 로드 Murmur — 글 흐름에 웅얼거림 음절을 건다, 계획 A04), voice_book.gd (VoiceBook — 목소리 표 `data/voice_book.tres`의 꼴 · 찾기 · 기본 목소리, 계획 A04), sound_keys.gd (SoundKeys — 열쇠 56의 표 · 경로 · 화면 코드가 부르는 정적 감싸개), controls.gd (조작의 부호·이름·예약), display.gd (화면의 셈 — 창 크기 목록·검은 띠·좌표)
  data/          hit_feel.tres (맞은 포즈, 상대 그림별 배율), swing_motion.tres (휘두름의 값 — 갈래별 곡선과 궤적, 계획 R02c), attacks/ (아직 주인이 없는 공격), commissions/ (변형 의뢰는 commissions/variants/, 장의 의뢰는 commissions/story/, 연계 의뢰는 commissions/chains/ — 계획 076), opponents/ (상대의 그림 데이터 `*_art.tres`와 부위별 반격 사본 `*_part_effects.tres`도), stages/ (결투 무대), player/ (내 손 그림 데이터), weapons/, days/, tales/ (이야기 손님 — 계획 R03b), upgrades/
                 part_effects.tres (부위별 반격의 값), duel_rules.tres, economy_rules.tres, reputation_rules.tres, upgrade_catalog.tres, day_schedule.tres (data/ 바로 아래)
  assets/        art/, audio/ (새 갈래 sfx · music · ambience · voice — SOUND_BIBLE 9.5절. 옛 파일은 A03이 걷어 냈다), fonts/ (글꼴 원본과 라이선스 글), ui/ (프로젝트 테마와 글꼴 변형), MANIFEST.md
  tests/         헤드리스 테스트와 확인 도구(fixtures/bastiano/ — 069의 시험용 의뢰, data/ 밖이라 의뢰 목록에 들지 않는다) (tests/verify.ps1 하나로 전부 돈다)
play.ps1         게임 실행 (클래스 캐시 갱신 뒤 켠다)
tools/sound/   소리 손질 도구(build_audio.ps1 · audio_table.txt · measured.txt — 계획 A02b)
docs/            STYLE_BIBLE.md, DECISIONS.md, BACKLOG.md, plans/, style/ (samples/, prompts/, STYLE_SPEC.md, GENERATION.md, REFERENCES.md, basis/, tools/, 로컬만인 reference/·generated/)
.claude/agents/  planner.md, design-reviewer.md, tech-reviewer.md, verifier.md, playtester.md
```

- 같은 사람의 새 그림(의뢰인 그림 등)은 **파츠 합성이 먼저**다(사용자 2026-12-11 판 S-P 답 "이미지를 만들때는 사람의 체형을 그대로 사용해야해", 결정 7344, 계획 G02). 이미 그림이 있는 인물은 기존 파츠 · 그림의 몸 · 머리 · 옷을 그대로 쓰고(`docs/style/tools/partsclient.ps1`) 표정 · 소품만 손질하며, 생성은 그것으로 안 될 때만 쓴다. 굳은 확인은 기존 그림과의 견줌(허용 상자 밖 바뀐 화소 · 파츠 폭 · 머리털 겹침 · 옷의 부분 수 · 눈썹 들림의 부호)과 눈 확인의 "다른 곳을 모두 적어라" 물음이다.
- 의뢰인 그림의 색 갈림은 견줌 줄끼리만 굳은 확인이다 — 문장과 견줌 줄의 정의는 명세 1부 "의뢰인과 카운터"(계획 119b 결정 8312, 사용자 2026-12-21).
