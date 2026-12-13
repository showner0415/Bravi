# 화풍 판정 도구

`docs/STYLE_BIBLE.md` 13.5·13.6이 쓰는 PowerShell 도구다(계획 028에서 저장소로 올렸다. 결정 249·250). Godot은 이 폴더를 가져오지 않는다(`docs/style/.gdignore`).

| 도구 | 하는 일 | 바이블의 판정 | 주요 인자 |
|---|---|---|---|
| `paths.ps1` | 저장소 뿌리·작업 폴더·견본 URL을 정한다. 다른 도구가 읽는다 | — | 환경 변수 `BRAVI_STYLE_WORK` |
| `run-codex.ps1` | Codex CLI로 그림 한 장을 만들고 막는 장치를 확인한다 | 생성의 막는 장치(13.5) | `-Plan -G -Name -Images -Phrases`, `-DryRun`(명령만 만든다), `-Try` |
| `bake025.ps1` · `bake026.ps1` | 견본 HTML을 Edge headless로 굽는다(026은 `-Size`) | 견본의 장 | `-Page -OutDir -Budget 5000 -Shots '<id>+<키>=<값>'`, `-DumpDom` |
| `measure.ps1` | 바탕 지우기(허용 차 28), 칠·그림자의 Y | H3·H5·H8, A-1a·A-3 | `-Src -Cut`, `-Cut -Regions 'name,x0,y0,x1,y1;…'` |
| `scan.ps1` | 가로줄·세로줄의 경계(관절, 폭) | H9·H10, A-4 | `-Img -Rows -Cols` |
| `kmeasure.ps1` | K1·K2·K3′·K5의 셈(다른 도구가 읽는다) | K1·K2′·K3′·K5·H11 | — |
| `calib024.ps1` · `calib026.ps1` | 파츠 시트·팔 시트의 화풍 판정, `-Calib` 기준 맞추기 | K1·K2′s·K3′, A-2 | `-SheetPath -Ppu -J -R`, `-Sleeves` |
| `lum.ps1` | 무대 가운데의 밝기. `-Stage`는 H7 판정 · H6 알림 · 조용한 구역 · 290~990 띠 · 밝은 가장자리(G03 ⓒ) · 위아래 회색 띠(ⓓ)를 key=value로(1280×720이 아니면 줄여서, 결정 7358) | H5 · H7(H6은 눈) | `-Img -Rects 'name,x0,y0,x1,y1;…'`, `-Img -Stage` |
| `tintpair.ps1` | 상태 색을 켠 장과 끈 장을 견준다 | T1·T2 | — |
| `sil026.ps1` · `r026.ps1` | 한 색 실루엣을 세고 R1·R2·R4를 낸다 | R1·R2·R4 | `-Col -Curve -Bake -Tag` |
| `blobs026.ps1` | 이어진 덩이를 센다 | A-1b, HP1 | `-Img -Min` |
| `check027.ps1` | 바이블에 옮긴 값이 원문과 같은지 대조한다 | 바이블 1절 | `-Target -Sources -Only` |
| `cutstage.ps1` | 무대 기준 그림을 줄이지 않고 16:9로 잘라만 둔다(`assets/art/stages/`, 계획 031 결정 296). `-Verify`는 잘린 장과 원본 상자를 화소마다 견준다 | — | `-Sheet -X -Y -W -H -Out`, `-Verify` |
| `upstage.ps1` | 결투 무대를 기준 그림에서 잘라 1920×1080으로 키우고 경계를 다시 세운다(계획 031b 결정 339). `-Verify -Old`는 새 장을 옛 크기로 되줄여 화소 차를 낸다(결정 344) | 무대 그림 | `-Sheet -X -Y -W -H -Amount 1.0 -Out`, `-Verify -Out -Old` |
| `fitclient.ps1` | 바탕을 지운 의뢰인 그림(1024×1536)을 미리 곱한 알파로 줄여 게임 크기(450×675)로 둔다. 지운 가장자리에 회색 테가 남지 않는다(계획 034 결정 346) | — | `-Src -Out -W 450 -H 675` |
| `clientmeasure.ps1` | 의뢰인 그림의 자를 한 장에 잰다(계획 057 결정 969 — 054 · 056의 작업 폴더 자를 옮겼다). 얼굴 상자(살을 7×7로 연 상자)와 클라라 · 비토리오에 견준 높이, 첫 불투명 줄 · 틀, 머리 위 덩이(7×7로 연 덩이)의 솟음 · 꼭대기 폭 비, 몸통의 어깨(팔과 몸 사이가 틈으로 갈린 팔은 빼고, 팔이 몸의 선을 떠나 넓어지면 그 위 줄 — 054 배운 것 ③), 굵은 쪽 팔뚝(결정 867d), 눈썹 기울기, 렌즈의 원, 소품의 긴 축 · 채움, 짙은 소품 덩이, 가발의 볼록 껍질 채움, 허용 상자 밖의 구멍(`-Pockets`), d2(결정 970)의 덩이와 상자, 대표 면의 색. 원본(1024×1536)을 주면 작업 폴더에서 지우고(네 가장자리 / 표의 `nobottom`) 줄인 뒤 잰다. 054의 얼굴 상자로 잰 값은 `_lit`로 함께 낸다. G01(결정 7303~7306): 옛 키는 그대로이고 CSV 끝에 턱 잇기 `chin_join` · `Fb_j` · `Ft_j` · `Fh_j` · `Fh_j_ratio` · `rise_j`(안 B — 눈 줄에 건 안 A는 서른하나 보정에서 11/20이라 채택 못 함), `-Hint 'chin=<행>;top=<행>'`은 새 키만 덮고 `hint`에 적는다. `brow_lift`(눈썹 들림 `왼/오른` Fh, 안쪽 끝이 높으면 +)는 값만 낸다 — 문턱은 인물의 표정 줄마다 계획이 정한다(결정 7359) | 의뢰인 판(C0 · C1 · D0~D3의 굳은 확인) | `-Img -Out [-Name -Pal -CutMode -Pockets -Hint]` → ASCII CSV `name,key,value` |
| `cutpocket.ps1` | 바탕 지우기가 남긴 닫힌 틈의 회색(d2 — 결정 970의 정의 하나)을 지운다(계획 057 결정 970, BACKLOG 056-6). 씨앗마다 4-연결 d2 덩이와 둘레 한 겹(8-이웃이고 세 채널 모두 `-Bg`와 `-Tol` 안)을 그 그림의 투명 화소로 쓴다. 다른 화소는 바이트 그대로다(되읽어 센다). `-Report`는 주머니마다 덩이 · 둘레 · 지운 수 · 상자 · 구멍 자의 셈을 낸다 | 의뢰인 그림의 손질 | `-Src -Out -Seeds 'x,y;…' -Tol 28 -Bg '#D8D8D8' -Report [-ReportCsv]` |
| `facetouch.ps1` | 의뢰인 그림 · 상대 머리의 얼굴 획(눈 · 눈썹 · 입)만 지우고 다시 그리거나 생성 장의 획을 얹는다(`Stamp.Crop`은 생성 장을 상자로 먼저 자른다 — 계획 G06 결정 7375). `-Verify`는 허용 상자 밖 바뀐 화소 · 낯선 색 · 허용 상자가 밟은 화소를 센다(계획 G05 결정 7362) | 의뢰인 표정 손질 | `-Src -Overlay -Out`, `-Verify -Base -Img -Allow -Line -Fill -Shade` |
| `patchwall.ps1` | 방 그림의 상자들을 같은 행의 깨끗한 벽 띠에서 옮긴 화소로 덮는다(계획 067 결정 1703 — 종이 결이 옆으로만 움직인다). `-Band`는 왼쪽 가장자리의 빗금 띠를 선반 잉크 없는 행으로 이어 둔다. `-Verify`는 상자 밖 화소의 바이트 같음, 상자 안이 옮긴 자리의 화소와 같음, 이음매 양쪽 4열의 평균 Y 차 ≤ 0.01을 본다. 원본은 쓰지 않는다 | 방 손질(작업 1), 위험 R3 | `-Src -Out -Boxes 'x0,y0,x1,y1;…' -Donor <x> -Band 'bx0,bx1,sy0,sy1'`, `-Verify` |
| `airmask.ps1` | 무대 그림에서 빛(R) · 물(G) · 안개(B) 가림 장(640×360)을 덮개 `air-<무대>.psd1`의 `Regions`(채널 · 상자 · 색 · 문턱 · Feather)로 칠한다. 가운데 띠(`-Calm`, 기본 393,887)는 0, 한 화소에 두 채널이면 큰 쪽만 남긴다. 미리 보기 · `cover_*` · `D_*` · `bound_max` · `bound_mean`을 낸다(T871과 같은 7×7 창, 차 > 0.01이면 창이 다른 것 — 계획 G11 결정 7455 · 7456) | 무대 빛과 공기(G11) | `-Stem -Spec -Out -Preview [-Calm 393,887]` |
| `airdiff.ps1` | 두 1280×720 장의 루마 차 `diff_max` · `diff_mean_pct` · `diff_px` · `calm_max`(가운데 띠 안의 가장 큰 차)를 낸다(계획 G11 결정 7456) | 무대 빛과 공기(G11) | `-Base -Img [-Calm 393,887]` |
| `cutpair.ps1` | 한 시트에 나란히 그린 같은 물건의 두 모습(왼쪽 · 오른쪽)을 같은 크기의 게임 그림 둘로 만든다(계획 067 결정 1704): 바탕 지우기 → 가장 큰 덩이 둘 → 공통 상자 하나(각자의 가운데 줄 · 윗줄 기준) → 미리 곱한 알파로 줄임 → **사방 4px 투명 여백**(높이 600은 여백 포함). `-Verify`는 같은 인자로 다시 만든 해시 · 두 크기 같음 · 바깥 4px 테의 알파 최댓값 0 · 네 모서리 알파 0 · 불투명 높이 차 ≤ 2%를 낸다 | 칼집 시트(K1a) | `-Sheet -OutTied -OutUntied [-Height 600 -Pad 4 -Tol 28 -MinBlob 3000]`, `-Verify` |
| `cutui.ps1` | 그린 질감 그림 셋을 손질한다(계획 033b 결정 490). `-Kind paper`: 가운데에서 16:9로 자르고 `-Flatten f`로 밝기를 평균 쪽으로 누른다(결정 491). `-Kind frame`: 흰 바탕의 잉크를 알파로 풀고(`-OnPaper`면 양피지 위의 잉크를 밝기 차로 뗀다, 죽은 구간 0.08) 잉크 상자로 자른 뒤 `K` 배율로 9조각 원본(모서리 36, 변 `-Edge`)으로 다시 깐다. `-Kind button`: 테두리에서 채워 바탕 색을 지우고(`-Tol`·`-Ring`) 높이 84로 줄인다. `-Mean L`(종이·버튼): 밝기 평균을 L로 옮긴다. `-Verify`: 같은 인자의 해시를 견준다. 잰 값을 한 줄로 낸다. |
| `cuthand.ps1` | 내 손 그림을 자른다(계획 032 v4): 바탕 지우기(허용 차 28) → 바깥 선을 화소로 두껍게(`-Grow`, 결정 310) → 비스듬한 소매를 한 행을 되풀이하며 기울기대로 늘이기(`-Extend` 화소, `-Slope` 화소/행, 결정 305) → 알파 상자 + 2로 자르기. 관절(자루 윗끝 가운데, 결정 303)을 낸다. `-Verify`는 손질하지 않은 화소가 원본의 옮긴 자리와 같은지 센다 | — | `-Sheet -Out -Grow -Extend -Slope -K`, `-Verify` |
| `cutparts.ps1` | 기준 시트에서 파츠를 잘라 `assets/art/opponents/<상대>/`에 둔다. `-Sheet`·`-Out`은 고르기 전의 시트를 저장소 밖에 자를 때(계획 030b 결정 281) . `-Layout <.psd1>`(계획 035 결정 361)은 파츠 열·k·시트·출력을 덮는다(브루노는 `cutparts-bruno.psd1`, 로렌초는 `cutparts-lorenzo.psd1`, 세라피나는 `cutparts-serafina.psd1`, 아고스티노는 `cutparts-agostino.psd1` — 다리의 상자 하나가 다리와 따로 선 지팡이를 한 장으로 담는다, 베아트리체는 `cutparts-beatrice.psd1` — 다리 파츠가 치마이고 몸통은 가로 배율 0.85, 치마는 가로 0.615 · 세로 0.643, 바스티아노는 `cutparts-bastiano.psd1` — 망토가 몸통 조각에 들고 k 0.6597, 계획 069b) | — | `-Grow 'name=l,t,r,b;…'`, `-Sheet -Out` |
| `cutarms.ps1` | 팔 시트에서 따로 그린 팔을 자르고(주먹을 소매에서 가른다) 다시 맞춘다(계획 030). `-Layout`은 팔마다의 값(`Kind` up·forward, 행, 날밑 타원과 기울기, 칼날 상자, 고를 때만 `Cuts`·`BladeLine`)을 담은 `.psd1`이고, 없으면 `bartolo-arms.png`의 두 팔 일곱 장이다(계획 030c 결정 292). 지금 게임의 열한 장은 `cutarms-030c.psd1`(`bartolo-arms2.png`, 값의 까닭은 `basis/README.md`). `.psd1`의 `K`(계획 035)는 배율을 덮는다(브루노는 `cutarms-bruno.psd1`, K 0.3937. 로렌초는 `cutarms-lorenzo.psd1`, K 0.418. 세라피나는 `cutarms-serafina.psd1`, K 0.42. 아고스티노는 `cutarms-agostino.psd1`, K 0.413. 베아트리체는 `cutarms-beatrice.psd1`, K 0.42. 바스티아노는 `cutarms-bastiano.psd1`, K 0.38 — 계획 069b). 값 파일 맨 위의 `Glove` 칸(`r0,r1,g0,g1,b0,b1` 여섯 또는 `…,y0,y1` 여덟)이 소매 끝 검사를 살갗에서 장갑 상자로 바꾼다 — 로산나 `cutarms-rosanna.psd1`(크림 장갑 여섯), 우고 `cutarms-ugo.psd1`(가죽 장갑 여덟). 칸이 없으면 살갗. 상자를 맞춰 볼 때는 값 파일 사본을 쓴다(G01, 결정 7302) | — | `-Sheet -Rows 'upgrip=<y>;upcuff=<y>;thrustcuff=<y>'`, `-Layout <.psd1>`, `-Out` |
| (옛 `cutarms-glove.ps1` · `cutarms-ugo-glove.ps1`) | G01에서 `cutarms.ps1` + 값 파일의 `Glove` 칸으로 합침(출력 바이트 같음, 결정 7302) | — | — |
| `cutparts-ferruccio.psd1` · `cutarms-ferruccio.psd1` | 페루초(계획 082b)의 값 파일 둘 — `cutparts.ps1 -Layout cutparts-ferruccio.psd1`(K 0.5308, 머리 배율 1.11, 시트 `basis/ferruccio-parts.png`, 출력 `assets/art/opponents/ferruccio`)와 `cutarms.ps1 -Sheet docs/style/basis/ferruccio-arms.png -Layout cutarms-ferruccio.psd1 -Out assets/art/opponents/ferruccio`(K 0.32, 맨손이라 glove 사본 아님). 파일 머리 주석의 `HatAt -103` · 칼 쪽 어깨 관절 x -58은 자르기 도구가 아니라 작업 폴더의 조립 스크립트와 다음 작업의 `ferruccio_art.tres`가 쓴다 | — | — |
| `cutparts-marzia.psd1` · `cutparts-marzia-heads.psd1` · `cutarms-marzia.psd1` · `recolor-marzia.ps1` | 마르치아(계획 084b)의 값 파일 셋과 색 옮김 스크립트 — `recolor-marzia.ps1`이 `basis/marzia-parts.png`(P1a 원본)의 D · A · R 칠과 그림자를 명세 hex로 옮겨 사본을 쓰고(0장), `cutparts.ps1 -Layout cutparts-marzia.psd1`이 그 사본에서 몸 조각을(K 0.5679, 머리 배율 0.8623), `cutparts.ps1 -Layout cutparts-marzia-heads.psd1`이 `basis/marzia-parts-heads.png`(P1b 원본)에서 머리 셋을(배율 0.8133), `cutarms.ps1 -Sheet docs/style/basis/marzia-arms.png -Layout cutarms-marzia.psd1`이 팔 열한 조각을 자른다(K 0.295, 맨주먹). 출력은 모두 `assets/art/opponents/marzia`. 몸 값 파일의 `Sheet`는 사본(작업 폴더 `accepted/`)을 가리킨다 | — | — |
| `cutparts-ugo.psd1` · `cutarms-ugo.psd1` · `recolor-ugo.ps1` | 우고(계획 086b)의 값 파일 둘과 도구 하나 — `recolor-ugo.ps1`이 `basis/ugo-parts.png`(P1b 원본)의 몸통 칸 조끼 V · 망토 C 칠과 그림자를 명세 hex로 옮겨 사본을 쓰고(0장), `cutparts.ps1 -Layout cutparts-ugo.psd1`이 그 사본에서 열 조각을(K 0.5417, 머리 배율 0.9307), `cutarms.ps1 -Sheet docs/style/basis/ugo-arms.png -Layout cutarms-ugo.psd1`이 팔 열한 조각을 자른다(K 0.295, 짙은 가죽 장갑 — `Glove` 칸). 출력은 모두 `assets/art/opponents/ugo`. 몸 값 파일의 `Sheet`는 사본(작업 폴더 `accepted/`)을 가리킨다 | — | — |
| `outline.ps1` | 손 그림의 바깥 윤곽선 다각형(화소 모서리를 따라 돌고 줄인다)을 낸다 | S7 | `-Png -Eps 1.5` |
| `pixrule.ps1` | 상태 색 짝의 모든 화소를 셰이더 규칙과 대조한다(PASS: 맞음 ≥ 97%, 어두운 화소의 바뀜 ≤ 1%) | S3 | `-Off -On -Sig '#RRGGBB'` |
| `rgame.ps1` | 게임 렌더의 실루엣(찍기 `-Sil` 28장)으로 R1·R2·R4, 견본과의 칼 팔 IoU | R1·R2·R4, S10 | `-Dir -Sample -SampleTag` |

## 쓰는 법

- **작업 폴더**: 굽기·자르기·호출의 중간 파일은 `BRAVI_STYLE_WORK`(없으면 `%TEMP%\bravi-style`)에 생긴다. 저장소 안을 가리키면 도구가 멈춘다.
- **생성 그림**은 `docs/style/generated/`(로컬만, git이 무시한다. 결정 189)에 생긴다. 고른 것만 `docs/style/basis/`로 올린다.
- 한글이 든 `.ps1`은 UTF-8 BOM이 있어야 PowerShell 5.1이 읽는다. 고친 뒤 첫 세 바이트(`EF BB BF`)를 본다.
- 배열 인자는 `-File`이 아니라 `-Command "& '…\bake026.ps1' -Shots 'a','b'"`로 넘긴다. 큰따옴표로 싼 `-Command`에 `$`를 쓰면 부르는 셸이 먼저 펼친다. 복잡한 명령은 작은 감싸개 `.ps1`에 적고 `-File`로 띄운다.
- 파일 인자는 절대 경로로 쓴다(도구 안의 `new Bitmap(...)`은 .NET의 현재 폴더를 따른다).
- 같은 PowerShell 프로세스에서 `Add-Type`의 형 이름이 같은 다른 사본(예: 로컬의 옛 도구)과 섞지 않는다.
