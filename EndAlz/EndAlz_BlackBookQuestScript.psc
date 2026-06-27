; ---------------------------------------------
; EndAlz:EndAlz_BlackBookQuestScript.psc - by Sagittaurus
; ---------------------------------------------
; Reusage Rights ------------------------------
; You are free to use this script or portions of it in your own mods, provided you give me credit in your description and maintain this section of comments in any released source code (which includes the IMPORTED SCRIPT CREDIT section to give credit to anyone in the associated Import scripts below).
; 
; Warning !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
; Do not directly recompile this script for redistribution without first renaming it to avoid compatibility issues with the mod this came from.
; 
; IMPORTED SCRIPT CREDITS
; N/A
; ---------------------------------------------

Scriptname EndAlz:EndAlz_BlackBookQuestScript extends Quest


; ------------------------------------------
; Consts
; ------------------------------------------

int iTimerID_QuestStartupComplete = 100 Const

; Stages
int iStage_Started = 1 Const
int iStage_StartupComplete = 2 Const
int iStage_PlayerRefuse = 5 Const
int iStage_PlayerAgree = 10 Const
int iStage_FoundBook = 20 Const
int iStage_AtOffice = 25 Const
int iStage_BookReturned = 30 Const
int iStage_TrunkTurnin = 40 Const
int iStage_TrunkRunaway = 45 Const
int iStage_CompleteQuest = 50 Const

; Objectives
int iObjective_FindBook = 10 Const
int iObjective_ReturnBook = 20 Const
int iObjective_DropBook = 30 Const
int iObjective_ReturnToTrunk = 40 Const

; ------------------------------------------
; Editor Properties
; ------------------------------------------

Group Globals
	GlobalVariable Property PluginVersion Auto Const Mandatory
EndGroup

Group Actors
	Actor Property PlayerRef Auto Const Mandatory
	ReferenceAlias Property Trunk Auto Const Mandatory
EndGroup

Group Assets
	ReferenceAlias Property BlackBookAlias Auto Const Mandatory
	MiscObject Property EndAlz_QuestItem_TrunkTracker Auto Const Mandatory
	Scene Property EndAlz_BlackBook_02_TrunkRunAway Auto Const Mandatory
	Scene Property QuestIntroScene Auto Const Mandatory
	ReferenceAlias Property TrunkMoeMarker Auto Const Mandatory
EndGroup

Group Quests
	Quest Property TrackRobotQuest Auto Const Mandatory
EndGroup

; ------------------------------------------
; Dynamic Properties
; ------------------------------------------


; ------------------------------------------
; Vars
; ------------------------------------------

Int iLastInstalledVersion = 0

; ------------------------------------------
; Events
; ------------------------------------------

Event OnQuestInit()
	RegisterForRemoteEvent(PlayerRef, "OnPlayerLoadGame")
EndEvent

Event Actor.OnPlayerLoadGame(Actor akSender)
    Startup()
EndEvent


Event OnStageSet(Int auiStageID, Int auiItemID)
	HandleStageChanges(auiStageID, auiItemID)
EndEvent

Event OnTimer(Int aiTimerID)
	if(aiTimerID == iTimerID_QuestStartupComplete)
		if(IsRunning())
			TriggerInitialStartup()
		else
			StartTimer(2.0, iTimerID_QuestStartupComplete)
		endif
	endif
EndEvent


; ------------------------------------------
; Functions
; ------------------------------------------

Function TriggerInitialStartup()
	Startup()
	SetStage(iStage_StartupComplete)
EndFunction

Function Startup()
	; Do startup work here; every time the player loads their game	
	
	Int iPluginVersion = PluginVersion.GetValueInt()
	if(iLastInstalledVersion < iPluginVersion)
		if(iLastInstalledVersion > 0)
			InstallChanges()
		else
			iLastInstalledVersion = iPluginVersion
		endif
	endif
EndFunction


Function InstallChanges()
	; Handle any updates you need to make here
	;
	; This is a good spot to do things like update existing variables, 
	; initialize arrays, or anything else that would normally be done 
	; the first time your mod is installed, that you added after you 
	; already released the mod.
	
	; Example
	;/
		if(iLastInstalledVersion < 5) ; Player had a version older than this
			PlayerRef.AddItem(SomeNewItemProperty)
		endif
	/;
	
	
	; Finally, update our iLastInstalledVersion so we don't keep repeating the same install steps
	iLastInstalledVersion = PluginVersion.GetValueInt()
EndFunction


Function HandleStageChanges(int auiStageID, int auiItemID)
	if(auiStageID == iStage_Started)
		if(IsRunning())
			TriggerInitialStartup()
		else
			StartTimer(2.0, iTimerID_QuestStartupComplete)
		endif
	elseif(auiStageID == iStage_StartupComplete)
		Utility.Wait(0.5)
		if(PlayerRef.GetDistance(Trunk.GetRef()) < 500.0)
			QuestIntroScene.Start()
		endif
	elseif(auiStageID == iStage_PlayerRefuse) ;5
	elseif(auiStageID == iStage_PlayerAgree) ;10
		BlackBookAlias.TryToEnable()
		SetObjectiveDisplayed(iObjective_FindBook)
		SetActive()
	elseif(auiStageID == iStage_FoundBook) ;20
		PlayerRef.AddItem(EndAlz_QuestItem_TrunkTracker)
		SetObjectiveCompleted(iObjective_FindBook)
		SetObjectiveDisplayed(iObjective_ReturnBook)
	elseif(auiStageID == iStage_AtOffice) ;25
		SetObjectiveCompleted(iObjective_ReturnBook)
		SetObjectiveDisplayed(iObjective_DropBook)
	elseif(auiStageID == iStage_BookReturned) ;30
		BlackBookAlias.GetRef().BlockActivation(true, true)
		SetObjectiveCompleted(iObjective_DropBook)
		SetObjectiveDisplayed(iObjective_ReturnToTrunk)
	elseif(auiStageID == iStage_TrunkTurnin) ;40
		Utility.Wait(0.5)
		Trunk.GetActorRef().EvaluatePackage()
		EndAlz_BlackBook_02_TrunkRunAway.Start()
		SetObjectiveCompleted(iObjective_ReturnToTrunk)
	elseif(auiStageID == iStage_TrunkRunaway) ;45
		Trunk.GetActorRef().EvaluatePackage()
	elseif(auiStageID == iStage_CompleteQuest) ;50
		Trunk.TryToDisable()
		CompleteAllObjectives()
		CompleteQuest()
		TrackRobotQuest.Start()
		Utility.Wait(3.0)
		TrackRobotQuest.SetStage(20)
		UnregisterForAllEvents()
		Stop()
		
	endif
EndFunction