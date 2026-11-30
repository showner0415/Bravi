extends RefCounted
## 패턴·높이·빈틈의 확률·부위별 반격을 끈 옛 규칙 사본. 하루의 상대로 다른 규칙을 보는 테스트가 난수 차례를 지키려고 쓴다(결정 416·426·907).

const COMMON_DESCRIPTION := "공격이 연속 3회 막히면 성질을 못 이기고 크게 휘두른다."


static func of(opponent: OpponentData) -> OpponentData:
	var copy := opponent.flat()
	copy.opening_chance = 1.0
	copy.part_effects = null
	var singles: Array[AttackData] = []
	var removed_big: AttackData = null
	for atk in opponent.attacks:
		# 뛰어들기도 버린다: 옛 규칙의 상대는 뛰어들지 않는다(결정 457).
		if not atk.chain.is_empty() or atk.dive:
			continue
		# 큰 베기가 가방으로 간 상대(R05b)는 옛 규칙에서 다시 버릇의 반응이 된다(결정 1668).
		if atk.needs_raised_guard:
			if removed_big == null:
				removed_big = atk
			continue
		singles.append(atk)
	copy.attacks = singles
	# 새 트리거는 옛 규칙이 아니다(결정 1668). 걷을 것이 없으면 habits는 그대로다.
	var kept: Array[HabitData] = []
	var changed := false
	for habit in opponent.habits:
		# 식히는 연속 막힘도 옛 규칙이 아니다 — 큰 베기가 가방에 있으면 아래서 공통 버릇이 되살아난다(결정 1956).
		var cooling: bool = habit != null and habit.trigger == HabitData.Trigger.BLOCKED_STREAK and habit.reset_on_touched
		if habit != null and (habit.trigger == HabitData.Trigger.GRAZED_PART or cooling):
			changed = true
		else:
			kept.append(habit)
	var has_blocked := false
	for habit in kept:
		has_blocked = has_blocked or (habit != null and habit.trigger == HabitData.Trigger.BLOCKED_STREAK)
	if removed_big != null and not has_blocked:
		var common := HabitData.new()
		common.trigger = HabitData.Trigger.BLOCKED_STREAK
		common.count = 3
		common.reset_on_touched = false
		common.response = removed_big
		common.description = COMMON_DESCRIPTION
		kept.push_front(common)
		changed = true
	if changed:
		copy.habits = kept
	return copy
