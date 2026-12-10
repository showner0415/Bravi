extends RefCounted
## 테스트 스크립트가 끝나기 전에 소리 재생기를 놓는다. 진짜 소리 파일이 든 뒤로 재생기가 스트림을 쥔 채 끝나
## "resources still in use at exit"가 찍혔다(A02b). 오디오 서버가 놓을 시간은 실시간 1초.

const SETTLE_SEC := 1.0


static func hush(root: Node) -> void:
	for n in root.find_children("*", "", true, false):
		if n is AudioStreamPlayer or n is AudioStreamPlayer2D:
			n.call("stop")
			n.set("stream", null)
	var snd: Node = root.get_node_or_null("Sound")
	if snd != null:
		snd.call("_exit_tree")


## hush 뒤 실시간 1초를 기다려 끝낸다. 부르는 쪽은 await 없이 부르고 곧바로 return한다(그 사이 set_process(false) 해 둘 것).
static func finish(tree: SceneTree, code: int) -> void:
	hush(tree.root)
	await tree.create_timer(SETTLE_SEC).timeout
	tree.quit(code)
