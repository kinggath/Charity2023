; ---------------------------------------------
; SimSettlementsV2:Templates:Template_BasicQuest.psc - by Sagittaurus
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

Scriptname EndAlz:EndAlz_DadsLabQuestScript extends Quest

import SimSettlementsV2:UtilityFunctions
import SimSettlementsV2:DataStructures
import WorkshopFramework:Library:DataStructures
import WorkshopFramework:Library:UtilityFunctions
import WorkshopFramework:WorkshopFunctions

; ------------------------------------------
; Consts
; ------------------------------------------

int iTimerID_QuestStartupComplete = 100 Const

; Stages
int iStage_Started = 1 Const
int iStage_StartupComplete = 2 Const
int iStage_StartAttack = 6 Const
int iStage_CuriousSceneComplete = 7 Const
int iStage_ArrivedInside = 10 Const
int iStage_HaveHolotape = 15 Const
int iStage_CompleteQuest = 30 Const

; Objectives


; ------------------------------------------
; Editor Properties
; ------------------------------------------

Group Globals
	GlobalVariable Property PluginVersion Auto Const Mandatory
	Quest Property EndAlz_04_MeetSettlersQuest Auto Const Mandatory
	Quest Property EndAlz_05_VertibirdQuest Auto Const Mandatory
EndGroup

Group References
	Actor Property PlayerRef Auto Const Mandatory
	ReferenceAlias Property DoorAlias Auto Const Mandatory
	Scene Property CuriousScene Auto Const Mandatory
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

Event Quest.OnStageSet(Quest akSender, Int auiStageID, Int auiItemID)
	if(akSender == EndAlz_05_VertibirdQuest)
		if(auiStageID == 30)
			SetObjectiveCompleted(20)
			DoorAlias.GetRef().Unlock(true)
			SetObjectiveDisplayed(10, true, true)
		endif
	endif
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

Event ObjectReference.OnActivate(ObjectReference akSender, ObjectReference akActivatedBy)
	Bool bCuriousSceneComplete = GetStageDone(iStage_CuriousSceneComplete)
	Bool bCuriousScenePlaying = CuriousScene.IsPlaying()
	if(akSender == DoorAlias.GetRef() && akActivatedBy == PlayerRef && !bCuriousSceneComplete && !bCuriousScenePlaying)
		CuriousScene.Start()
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
		RegisterForRemoteEvent(EndAlz_05_VertibirdQuest, "OnStageSet")
		SetObjectiveDisplayed(10)
		SetActive()
		MonitorDoor()
	elseif(auiStageID == iStage_StartAttack)
		EndAlz_04_MeetSettlersQuest.SetStage(95)
		elseif(auiStageID == iStage_CuriousSceneComplete)
		EndAlz_04_MeetSettlersQuest.SetStage(100)
	elseif(auiStageID == iStage_ArrivedInside)
		SetObjectiveCompleted(10)
		SetObjectiveDisplayed(30)
	elseif(auiStageID == iStage_HaveHolotape)
		SetObjectiveCompleted(30)
		SetObjectiveDisplayed(40)
	elseif(auiStageID == iStage_CompleteQuest)
		CompleteAllObjectives()
		CompleteQuest()
		UnregisterForAllEvents()
		Stop()
		
	endif
EndFunction

Function MonitorDoor()
	RegisterForRemoteEvent(DoorAlias.GetRef(), "OnActivate")
EndFunction