extends Resource
## 검술별 첫 자세의 반격 부위. 방향별(왼쪽, 가운데, 오른쪽) 세 높이, 고유 동작 세 높이, 높이 없는 동작 순서.
## 각 묶음은 상·중·하 순서다. 몸통 4, 팔 8, 다리 32를 더한다. 몸통·팔 12, 팔·다리 40, 몸통·다리 36.
@export var styles: Dictionary[String, PackedInt32Array] = {}

const SIGNATURE := 3
const FLAT := 12


func lookup(style: String, direction: int, height: int, signature: bool) -> int:
	if not styles.has(style):
		return 0
	var row := styles[style]
	var group := SIGNATURE if signature else direction
	var index := FLAT if height < 0 else group * 3 + height
	return row[index] if index < row.size() else 0
