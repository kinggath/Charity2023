Scriptname EndAlz:EndAlzRecruitScript extends TopicInfo
EndAlz:EndAlzTrunkCompanionScript Property CompanionScript Auto

Event OnEnd(ObjectReference akSpeakerRef, bool abHasBeenSaid)
	CompanionScript.SetTrunkCompanion()
endEvent
