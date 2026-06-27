Scriptname EndAlz:EndAlzTrunkCompanionScript extends Quest Conditional

ReferenceAlias Property EndAlzCompanionAlias Auto Const
int Property ImHired Auto Conditional
int Property IntoMusic Auto Conditional
Actor CompanionActor
Quest Property BlackBookQuest Auto Const Mandatory
WorkshopParentScript Property WorkshopParent Auto Const Mandatory
GlobalVariable Property EndAlz_TrunkDiamondCityAIEnabled Auto Const Mandatory
Faction Property CurrentCompanionFaction Auto Const Mandatory
Faction Property HasBeenCompanionFaction Auto Const Mandatory

Function SetTrunkCompanion()
	ImHired = 1
	CompanionActor = EndAlzCompanionAlias.GetActorRef()
	CompanionActor.SetPlayerTeammate(True, True, True)
	CompanionActor.IgnoreFriendlyHits()
	CompanionActor.AddToFaction(CurrentCompanionFaction)
	CompanionActor.RemoveFromFaction(HasBeenCompanionFaction)
	
	EndAlz_TrunkDiamondCityAIEnabled.SetValueInt(0)
	CompanionActor.EvaluatePackage()
EndFunction

Function DismissTrunk()
	ImHired = 0
	CompanionActor = EndAlzCompanionAlias.GetActorRef()
	CompanionActor.SetPlayerTeammate(False)
	CompanionActor.IgnoreFriendlyHits(False)
	CompanionActor.RemoveFromFaction(CurrentCompanionFaction)
	CompanionActor.AddToFaction(HasBeenCompanionFaction)
	
	Location WorkshopHome = WorkshopParent.AddPermanentActorToWorkshopPlayerChoice(CompanionActor)
	if(WorkshopHome == None)
		; Send back to DC instead
		EndAlz_TrunkDiamondCityAIEnabled.SetValueInt(1)
	else
		EndAlz_TrunkDiamondCityAIEnabled.SetValueInt(0)
	endif
	
	CompanionActor.EvaluatePackage()
EndFunction

Event OnStageSet(int auiStageID, int auiItemID)
	if(auiStageID == 100)
		BlackBookQuest.Start()
	elseif auiStageID == 200
		SetTrunkCompanion()
	endif
EndEvent