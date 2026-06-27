Scriptname EndAlz:EndAlzDismissScript extends TopicInfo

EndAlz:EndAlzTrunkCompanionScript Property CompanionScript Auto

Event OnEnd(ObjectReference akSpeakerRef, bool abHasBeenSaid)
	CompanionScript.DismissTrunk()
endEvent