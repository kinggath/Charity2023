Scriptname EndAlz:EndAlzVendorScript extends TopicInfo

Actor Property MoeCronin Auto Const

Event OnEnd(ObjectReference akSpeakerRef, bool abHasBeenSaid)
	if utility.IsInMenuMode() == false
		If akSpeakerRef == Game.GetPlayer()
			Utility.Wait(0.2)
			MoeCronin.ShowBarterMenu()
		Else
			;wait a second to allow the audio to finish
			Utility.Wait(0.2)
			MoeCronin.ShowBarterMenu()
		EndIf
	endif
endEvent