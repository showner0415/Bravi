# 계획 U01c 보고 — 쪽마다 그 쪽의 글만 (2026-12-10)

계획 `docs/plans/U01c-page-replace.md` v1 · 결정 7001~7007 · 새 테스트 T610 · 가지 `story-096e2`.
사용자 지시(2026-12-10): "계속 듣겠다를 누르면 말풍선이 지워진 다음 새로운 글이 나왔으면 좋겠어. 띄엄띄엄 나온다고 가독성이 올라가지 않는 거 같아". 마지막 쪽은 사용자가 "마지막 쪽만 + 다시 듣기"를 골랐다.
검토 1회차: design APPROVE · tech APPROVE(차단 0). design 제안(손맛 물음을 셋으로) · tech 제안(`_free_page_replay`는 remove_child 뒤 queue_free)을 받았다.

## 1. 한 일

- `scripts/commission/dialogue_pages.gd`: `revealed`를 지우고 `page_text` · `_trim_gaps`, `fits_small_bubble`의 기준을 앞 쪽 각각으로.
- `scripts/commission/counter.gd`: `_start_pages`를 `_start_pages` + `_open_pages`로, `_show_page` · `next_page`, 새 `_finish_pages` · `replay_pages` · `_restore_held` · `_free_page_nodes` · `_add_page_replay` · `_free_page_replay`, `reveal_all`의 인자를 없애고 끝 꼴에서도 돌게, `_flow_dialogue`의 `_flowed_once`, `_on_settings_changed`, `_shown_length` 지움, 상수 `PAGE_REPLAY_RECT` · `PAGE_REPLAY_TEXT`.
- `tests/counter_pages_tests.gd`(T601~T609 고침 · 새 T610, 도우미 `_squash` · `_tall_page_text` · `_sort_now` · `_rewrap_labels` · `_resettle_bubble`), `tests/ui_shots.gd`(새 장 `counter-pages-end`), `tests/run_ui_shots.ps1`(157장).
- 문서: DECISIONS 7001~7007, `docs/rules/day-and-reputation.md`, BACKLOG U01c-1 · 2, PROGRESS, 이 보고서.

## 2. 직접 실행해서 확인한 것 / 확인 못 한 것

확인한 것: `tests/check.ps1 -Turn u01c -Budget 450` CHECK OK(트리 8197fee, 조각 여섯 번) — 빠른 층 87 파일 ALL PASS(A 79 · B 99 · C 85 · D 139 테스트), 통계 층 9 테스트 PASS, smoke OK, counter OK(23장), storygold 42 · 100 OK, 상대 찍기 57 OK, 패턴 찍기 125 OK(hint overlaps 0), UI 찍기 157 OK. 눈 판정(sonnet, `counter-pages-mid` · `-longest` · `-end`): ㉠ 그 쪽 글만 · 넘침 없음 OK, ㉡ 끝 꼴 OK(풍선의 4할쯤 빔 — U01c-1), ㉢ 버튼 겹침 없음 OK(줄선과 가까워 높이를 28로 고침, 고친 뒤의 장은 눈으로 다시 보지 않음).
확인 못 한 것: 실제 창에서의 손맛(사용자), `bubblestat`의 새 값(읽지 않음).
경위: 첫 확인에서 T606 · T610 실패 → 테스트 고침. 그 사이 고침 에이전트의 확인 실행이 메모리 부족으로 꺼지며 차례표 자리 `u01c-fix`를 반납하지 못해 한 시간쯤 다른 세션(096e2 · 095b · q02)까지 막았고 메인이 `-Release`로 풀었다.

## 3. 설계 문서와 다르게 구현한 부분과 이유

1. `PAGE_REPLAY_RECT`는 계획의 `Rect2(1068, 86, 150, 32)`가 아니라 `Rect2(1068, 86, 150, 28)` — 버튼 아랫변이 머리 아래 줄선(약 y 113)에 거의 닿아 높이를 줄였다(y를 올리면 풍선 안쪽 여백 밖으로 나가 T606에 걸린다).
2. T610 ⑥은 `Settings.set_text_speed(&"normal")`로 흐름을 켜고 잰다(테스트의 글 속도는 즉시라 타임라인이 빈다). `_flow_after` 대역은 `TextFlow.new()`.
3. 테스트 배치 도우미 `_layout_now`가 자동 줄바꿈 라벨의 최소 크기를 다시 재고 판 크기를 다시 맞춘다 — 프레임이 안 도는 테스트에서는 게임의 `set_deferred("size")`가 돌지 않아 판이 낡은 최소 높이에 밀려 있었다(게임 코드 버그 아님, 프레임이 도는 UI 찍기는 처음부터 OK).

## 4. 사용자가 결정해야 할 것

1. 넘길 때마다 지워지는 꼴이 읽기 편한가.
2. 마지막 쪽에서 "처음부터 다시"를 스스로 찾았는가.
3. 돌아온 손님의 사연이 원문 전체로 보이는 것이 거슬리는가(BACKLOG U01c-2).
4. 끝 꼴 풍선의 빈자리(BACKLOG U01c-1).

## 5. 다음 작업 제안

사용자 손맛 판정 뒤 필요하면 덧고침 U01d. 이 가지의 다음 계획은 그대로 096e2.

## 덧고침 U01d (2026-12-11)

사용자 "끝 꼴 풍선 빈자리 줄여줘" — 4번의 ④에 대한 답. 끝 꼴의 판을 내용 높이에 맞췄다(결정 7008, `counter.gd`의 `_end_bubble_height` · `_finish_pages`, 테스트 도우미 `_check_end_form_box`로 T605 ④ · T609 ③ · T610 ②, `run_ui_shots.ps1`의 판 높이 하한 120). 확인: check.ps1 CHECK OK(트리 c04310a — 빠른 층 87 파일 · 통계 층 · smoke · counter · storygold 42 · 100 · 상대 57 · 패턴 125 · UI 157), 찍은 `counter-pages-end` 눈 판정(sonnet): 판이 y70~350쯤으로 줄고 겹침 · 넘침 없음, 조건 줄과 주문서 줄 사이 60px쯤. 계획 · 검토 없이 한 덧고침이다(작은 고침). 남은 사용자 판정은 4번의 ① ② ③.
