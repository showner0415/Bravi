class_name HabitData
extends Resource
## 상대의 버릇 하나. 트리거가 채워지면 다음 공격이 response로 바뀐다.

## 끝에만 추가한다(.tres의 trigger = 0이 바뀌지 않게. 계획 R05a 결정 1482).
enum Trigger { BLOCKED_STREAK, WHIFFED, CLOSE_TELLS, GRAZED_PART }

@export var trigger: Trigger = Trigger.BLOCKED_STREAK
## BLOCKED_STREAK: 공격이 연속으로 이만큼 막히면 발동한다. WHIFFED: 물러서 헛친 타격이 이만큼 쌓인 뒤의 예비 동작에 발동한다.
## CLOSE_TELLS: 밀착에서 시작한 예비 동작이 이만큼 쌓인 뒤의 밀착 예비 동작에 발동한다. 새 둘은 연속이 아니라 쌓인다.
## GRAZED_PART: 그 부위(`part`)를 스침당한 수가 이만큼 쌓인 뒤의 예비 동작에 발동한다(쌓임, 연속 아님. 계획 R05b 결정 1655).
@export var count := 3
## GRAZED_PART 전용: 셈에 드는 부위(DuelTypes.Part). -1은 어느 부위든. 호출의 부위 모름(-1)과 다르다(결정 1669).
@export var part := -1
## BLOCKED_STREAK: 참이면 상대가 스침당할 때(자세가 남은 채 닿을 때) 연속 막힘이 0으로 돌아간다.
## 받아칠 때마다 박자가 처음부터 다시 세어진다.
@export var reset_on_touched := false
## 발동했을 때 나가는 공격.
@export var response: AttackData
## 사람이 읽는 설명(대사 힌트, 디버그 표시).
@export_multiline var description := ""
