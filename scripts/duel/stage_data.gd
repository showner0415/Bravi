class_name StageData
extends Resource
## 결투 무대 하나(결정 294). 표시만 하고 판정에 쓰지 않는다. 의뢰의 stage 칸이 가리킨다.

@export var stage_name := ""
## 16:9로 잘라 둔 무대 그림(assets/art/stages/, 결정 296). 결투 씬이 비율을 지켜 화면을 덮는다.
@export var texture: Texture2D
## 비면 무대 파일 이름이 환경음 자리, 다른 무대의 소리를 빌릴 때만 채운다(6132).
@export var ambience: StringName = &""


## 6132: 결투의 환경음 자리. null · 경로 없는 무대는 없음.
static func place_of(stage: StageData) -> StringName:
	if stage == null:
		return &""
	if stage.ambience != &"":
		return stage.ambience
	if stage.resource_path == "":
		return &""
	return StringName(stage.resource_path.get_file().get_basename())
