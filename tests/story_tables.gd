extends RefCounted
## 연계 계획이 줄을 더하는 표 둘의 자리(결정 2009 · 2010).

## 이야기 id → {"who": [의뢰인 이름 또는 상대 파일 이름], "decision": 결정 번호}. 되풀이 인물과 겹치는 까닭이 있는 이야기만.
## 076(결정 2079): 연계 판 여덟 — 되풀이 의뢰인 · 상대가 판의 까닭이다(2074 · 2075 표). 아고스티노 · 베아트리체 · 굴리엘모는 되풀이 인물이 아니라 줄에 없다.
const CROSSOVER := {
	"dojo_1": {"who": ["opponent_03.tres"], "decision": 2079},
	"dojo_2": {"who": ["무용 교사 오르솔라"], "decision": 2079},
	"dojo_3": {"who": ["대금업자 비토리오"], "decision": 2079},
	"dojo_4": {"who": ["opponent_03.tres"], "decision": 2079},
	"fathers_sword_1": {"who": ["바르톨로의 누이 이네스", "opponent_02.tres"], "decision": 2079},
	"fathers_sword_2": {"who": ["노름꾼 가스파로"], "decision": 2079},
	"fathers_sword_3": {"who": ["노름꾼 가스파로", "opponent_01.tres"], "decision": 2079},
	"fathers_sword_4": {"who": ["바르톨로의 누이 이네스", "opponent_01.tres"], "decision": 2079},
}
## 한 조합 열쇠를 나눠 쓰는 의뢰 파일 쌍(파일 이름 정렬, 결정 번호).
const PAIRED := [[["first_blood.tres", "first_blood_poor.tres"], 813], [["throw_bet.tres", "throw_match.tres"], 813]]
