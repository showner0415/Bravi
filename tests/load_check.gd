extends SceneTree
## 모든 .gd를 한 번 싣는다: 고르지 않은 스크립트의 분석기 오류도 잡는다(Q02 D3). 출력 LOADFAIL,<경로> · LOADCHECK,<파일 수>,<실패 수>.

const ROOTS := ["scripts", "scenes", "tests"]
## 깨끗한 트리에서 걸린 파일만 까닭과 함께 넣는다.
const EXCLUDE: Array[String] = []
## 끝내기 전 기다리는 실시간(초). run_tests.gd의 QUIT_DELAY_MSEC와 같은 까닭(종료 때 누수 줄 방지).
const QUIT_DELAY_SEC := 1.0

var _files: Array[String] = []


func _initialize() -> void:
	for folder in ROOTS:
		_collect("res://" + folder)
	_files.sort()
	var failed := 0
	var held: Array = []
	for path in _files:
		if EXCLUDE.has(path):
			continue
		var res: Resource = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_REUSE)
		var bad := res == null
		if not bad and res is GDScript:
			var script := res as GDScript
			bad = not script.can_instantiate() and not script.is_abstract()
		if bad:
			failed += 1
			print("LOADFAIL,%s" % path)
		else:
			held.append(res)
	print("LOADCHECK,%d,%d" % [_files.size(), failed])
	held.clear()
	_finish(1 if failed > 0 else 0)


func _finish(code: int) -> void:
	await create_timer(QUIT_DELAY_SEC).timeout
	quit(code)


func _collect(dir_path: String) -> void:
	var dir := DirAccess.open(dir_path)
	if dir == null:
		return
	for sub in dir.get_directories():
		if not sub.begins_with("."):
			_collect(dir_path.path_join(sub))
	for file in dir.get_files():
		if file.ends_with(".gd"):
			_files.append(dir_path.path_join(file))
