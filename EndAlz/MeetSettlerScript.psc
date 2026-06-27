; ---------------------------------------------
; EndAlz:MeetSettlerScript.psc - by Sagittaurus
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

Scriptname EndAlz:MeetSettlerScript extends Quest

; ------------------------------------------
; Consts
; ------------------------------------------

int iTimerID_QuestStartupComplete = 100 Const

; Stages
int iStage_Started = 1 Const
int iStage_StartupComplete = 2 Const
int iStage_ReachedSettlers = 10 Const
int iStage_FinishedIntro = 20 Const
int iStage_TrunkAppears = 30 Const
int iStage_LetThemLive = 40 Const
int iStage_Fight = 50 Const
int iStage_SettlersDead = 60 Const
int iStage_GetGear = 65 Const
int iStage_TrunkAfter = 70 Const
int iStage_GetLocation = 75 Const
int iStage_GotGear = 80 Const
int iStage_PlayerStory = 90 Const
int iStage_VertibirdAttack = 95 Const
int iStage_CompleteQuest = 100 Const

; Objectives


; ------------------------------------------
; Editor Properties
; ------------------------------------------

Group Globals
	GlobalVariable Property PluginVersion Auto Const Mandatory
EndGroup

Group Assets
	Sound Property StealthBoySFX Auto Const Mandatory
	Holotape Property DadHolotape Auto Const Mandatory
	Faction Property EndAlz_Faction_EnclaveSettler Auto Const Mandatory
EndGroup

Group References
	Actor Property PlayerRef Auto Const Mandatory
	ReferenceAlias Property Trunk Auto Const Mandatory
	ReferenceAlias Property EnclaveColonel Auto Const Mandatory
	ObjectReference Property StartingPointRef Auto Const Mandatory
	
	ReferenceAlias Property EliCottage Auto Const Mandatory
	GlobalVariable Property ENDALZCraftableGlobal Auto Const Mandatory
EndGroup

Group Quests
	Quest Property TrackRobotQuest Auto Const Mandatory
	Quest Property VertibirdQuest Auto Const Mandatory
	Quest Property DadsLabQuest Auto Const Mandatory
	Quest Property CompanionQuest Auto Const Mandatory
EndGroup

Group Scenes
	Scene Property MeetSettler_Intro Auto Const Mandatory
	Scene Property MeetSettler_Confrontation Auto Const Mandatory
	Scene Property MeetSettler_ColonelAfter Auto Const Mandatory
	Scene Property MeetSettler_TrunkAfter Auto Const Mandatory
	Scene Property MeetSettler_TrunkCurious Auto Const Mandatory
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

Event OnDistanceLessThan(ObjectReference akObj1, ObjectReference akObj2, float afDistance)
	if(akObj1 == EnclaveColonel.GetActorRef())
		SetStage(iStage_ReachedSettlers)
		UnregisterForDistanceEvents(akObj1, akObj2)
	endif
EndEvent

Event ObjectReference.OnCellLoad(ObjectReference akSender)
	SetStage(iStage_PlayerStory)
	UnregisterForRemoteEvent(EliCottage.GetRef(), "OnCellLoad")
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
		RegisterForDistanceLessThanEvent(EnclaveColonel.GetActorRef(), PlayerRef, 500.0)
		EnclaveColonel.GetActorRef().MoveTo(StartingPointRef)
		EnclaveColonel.TryToEnable()
		TrackRobotQuest.SetObjectiveDisplayed(120)
	elseif(auiStageID == iStage_ReachedSettlers) ;10
		MeetSettler_Intro.Start()
	elseif(auiStageID == iStage_FinishedIntro) ;20
		Utility.Wait(0.5)
		SetStage(iStage_TrunkAppears)
	elseif(auiStageID == iStage_TrunkAppears) ;30
		Trunk.GetActorRef().MoveTo(EnclaveColonel.GetActorRef())
		Trunk.TryToEnable()
		StealthBoySFX.Play(Trunk.GetRef())
		Trunk.GetActorRef().DispelAllSpells()
		MeetSettler_Confrontation.Start()
	elseif(auiStageID == iStage_LetThemLive) ;40
		Utility.Wait(1.0)
		MeetSettler_ColonelAfter.Start()
		TrackRobotQuest.SetObjectiveCompleted(120)
		TrackRobotQuest.SetObjectiveDisplayed(140)
	elseif(auiStageID == iStage_Fight) ;50
		TrackRobotQuest.SetObjectiveCompleted(120)
		TrackRobotQuest.SetObjectiveDisplayed(130)
		;Make them fight
		EnclaveColonel.GetActorRef().StartCombat(PlayerRef)
		Trunk.GetActorRef().StartCombat(EnclaveColonel.GetActorRef())
		EndAlz_Faction_EnclaveSettler.SetPlayerEnemy(true)
	elseif(auiStageID == iStage_SettlersDead) ;60
		;they're dead
		TrackRobotQuest.SetObjectiveCompleted(130)
		SetStage(iStage_GetGear)
	elseif(auiStageID == iStage_GetGear) ;65	
		TrackRobotQuest.SetObjectiveDisplayed(140)
		CompanionQuest.SetStage(200)
	elseif(auiStageID == iStage_TrunkAfter) ;70
		MeetSettler_TrunkAfter.Start()
	elseif(auiStageID == iStage_GetLocation) ;75
		TrackRobotQuest.SetStage(120)
		TrackRobotQuest.SetObjectiveCompleted(140)
		DadsLabQuest.Start()
		RegisterForRemoteEvent(EliCottage.GetRef(), "OnCellLoad")
		
		
	elseif(auiStageID == iStage_GotGear) ;80
		ENDALZCraftableGlobal.SetValueInt(1)
		SetStage(iStage_TrunkAfter)
		
	elseif(auiStageID == iStage_PlayerStory) ;90
		Utility.Wait(2.0)
		MeetSettler_TrunkCurious.Start()
	elseif(auiStageID == iStage_VertibirdAttack) ;95
		VertibirdQuest.Start()
	elseif(auiStageID == iStage_CompleteQuest) ;100		
		CompleteAllObjectives()
		CompleteQuest()
		Utility.Wait(5.0)
		DadsLabQuest.SetObjectiveDisplayed(20)
		UnregisterForAllEvents()
		Stop()
		
	endif
EndFunction