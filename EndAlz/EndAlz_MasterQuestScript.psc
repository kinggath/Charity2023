; ---------------------------------------------
; EndAlz:EndAlz_MasterQuestScript.psc - by kinggath and Sagittaurus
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

Scriptname EndAlz:EndAlz_MasterQuestScript extends Quest

import SimSettlementsV2:UtilityFunctions
import SimSettlementsV2:DataStructures
import WorkshopFramework:Library:DataStructures
import WorkshopFramework:Library:UtilityFunctions
import WorkshopFramework:WorkshopFunctions

; ------------------------------------------
; Consts
; ------------------------------------------

int iTimerID_QuestStartupComplete = 100 Const
int iTimerID_StartQuestlineTimer = 101 Const

; Stages
int iStage_Started = 1 Const
int iStage_StartupComplete = 2 Const
int iStage_DadHolotapeListenedTo = 110 Const
; Objectives


; ------------------------------------------
; Editor Properties
; ------------------------------------------

Group Globals
	GlobalVariable Property PluginVersion Auto Const Mandatory
	GlobalVariable Property EndAlz_TrunkDiamondCityEnabled Auto Const Mandatory
EndGroup

Group Actors
	Actor Property PlayerRef Auto Const Mandatory
	ReferenceAlias Property RobotTrunkAlias Auto Const Mandatory
	ReferenceAlias Property Trunk_MoesMarker Auto Const Mandatory
	ReferenceAlias Property EnclaveColonelAlias Auto Const Mandatory
	ReferenceAlias Property EnclaveSoldierAlias Auto Const Mandatory
	ReferenceAlias Property RealDadAlias Auto Const Mandatory
EndGroup

Group Assets
	Formlist Property PowerArmorFramesList Auto Const Mandatory
	Armor Property EndAlz_ArmorPoweredFrame Auto Const Mandatory
EndGroup


Group Quests
	Quest Property TrunkCompanionQuest Auto Const Mandatory
	Quest Property BlackBookQuest Auto Const Mandatory
	Quest Property TrackRobotQuest Auto Const Mandatory
	Quest Property MeetSettlerQuest Auto Const Mandatory
	Quest Property VertibirdQuest Auto Const Mandatory
	Quest Property DadsLabQuest Auto Const Mandatory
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
	elseif(aiTimerID == iTimerID_StartQuestlineTimer)
		if(TrunkCompanionQuest.GetStageDone(100))
			EndAlz_TrunkDiamondCityEnabled.SetValueInt(0)
			BlackBookQuest.Start()
		else
			StartTimer(2.0, iTimerID_StartQuestlineTimer)
		endif
	endif
EndEvent

Event ObjectReference.OnLoad(ObjectReference akSender)
	RobotTrunkAlias.GetActorRef().MoveTo(Trunk_MoesMarker.GetRef())
	RobotTrunkAlias.TryToEnable()
	UnregisterForRemoteEvent(Trunk_MoesMarker.GetRef(), "OnLoad")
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
	
	int iVersion107 = 7
	if(iLastInstalledVersion < iVersion107)
		if(GetStageDone(iStage_DadHolotapeListenedTo) && ! DadsLabQuest.IsCompleted())
			DadsLabQuest.SetStage(30)
		endif
	endif
	
	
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
		StartTimer(2.0, iTimerID_StartQuestlineTimer)
		RegisterForRemoteEvent(Trunk_MoesMarker.GetRef(), "OnLoad")
		
		; Inject our power armor form
		PowerArmorFramesList.AddForm(EndAlz_ArmorPoweredFrame)
	elseif(auiStageID == 100)
		TrackRobotQuest.SetStage(100)
	elseif(auiStageID == 110)
		; 2nd holotape played
		DadsLabQuest.SetStage(30)
	endif
EndFunction