class_name AbstractDecisionContainer

var decisions=[]

func are_all_decisions_valid()->bool:
	for decision:AbstractDecision in decisions:
		if(!decision.is_valid()):
			return false
	return true
