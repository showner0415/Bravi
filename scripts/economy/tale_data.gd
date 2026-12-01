class_name TaleData
extends Resource
## 이야기 손님 하나(계획 R03b 결정 1221). 첫날의 자리는 그날의 목록이 정하고, 이 칸은 그 뒤의 "언제부터 · 언제까지"만 맡는다.
## 조건은 의뢰의 requires_flags · excluded_flags 그대로다.

## 소문자 · 숫자 · 밑줄, 40자까지. 파일 이름과 같다. 저장되는 표시(tale_later.<id>.<날>[.<횟수>] · tale_closed.<id>)에 들어간다.
@export var id: StringName = &""
@export var commission: Commission
## 처음 서는 날.
@export var from_day := 1
## 마지막 날. 0이면 마감 없음(결정 1229).
@export var until_day := 0
## 돌려보낸 뒤 더 찾아오는 횟수. 0이면 한 번 돌려보내면 닫힌다(결정 1280 · 1286).
@export var decline_returns := 0
## 돌려보낸 뒤 다시 올 때까지의 날. 0이면 규칙의 tale_decline_wait_days.
@export var decline_wait_days := 0
## 이 이야기가 속한 장의 id(계획 065 결정 1585). 비면 장 밖의 이야기고 첫날은 from_day다.
@export var chapter: StringName = &""
## 0이면 장의 열쇠(첫날 = 장의 첫날), 1 이상이면 곁 이야기(첫날 = 장의 첫날 + 이 값). chapter가 비면 쓰지 않는다.
@export var chapter_wait_days := 0
## 연계 id(소문자 · 숫자 · 밑줄 24자까지, 결정 2002). 같은 id의 판들이 한 연계고 비면 연계 밖이다.
@export var chain: StringName = &""
