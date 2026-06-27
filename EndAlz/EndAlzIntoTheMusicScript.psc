Scriptname EndAlz:EndAlzIntoTheMusicScript extends TopicInfo

EndAlz:EndAlzTrunkCompanionScript Property CompanionScript Auto

Event OnEnd(ObjectReference akSpeakerRef, bool abHasBeenSaid)
	CompanionScript.IntoMusic = 1
endEvent