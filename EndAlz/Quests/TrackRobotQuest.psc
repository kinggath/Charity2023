Scriptname EndAlz:Quests:TrackRobotQuest extends Quest

; ------------------------------------------
; Consts
; ------------------------------------------

int iTimerID_QuestStartupComplete = 100 Const
int iTimerID_SignalTrackingLoop = 101 Const

; Stages
int iStage_Started = 1 Const
int iStage_StartupComplete = 2 Const

int iStage_ShowFirstMarkerObjective = 20 Const
int iStage_ReachedFirstMarker = 30 Const
int iStage_PlayerTunedInToTrackingSignal = 40 Const
int iStage_ReachedFirstSignal = 50 Const
int iStage_KilledCreatures = 60 Const
int iStage_ReachedSecondSignal = 70 Const
int iStage_SearchSite = 80 Const
int iStage_FoundHolotape = 90 Const
int iStage_PlayedHolotape = 100 Const
int iStage_TrunkLeaves = 110 Const
int iStage_CompleteQuest = 120 Const

; Objectives
int iObjective_SearchForTrunk = 30 Const
int iObjective_TuneInToTrackingSignal = 50 Const
int iObjective_FollowTheSignal = 70 Const
int iObjective_SearchTheSite = 90 Const
int iObjective_PlayHolotape = 110 Const


Float fSignal01Frequency = 103.4 Const
Float fSignal01Radius = 26000.0 Const
Float fSignal02Frequency = 103.47 Const
Float fSignal02Radius = 18000.0 Const

Int iUpdateTickMax = 6 Const

; ------------------------------------------
; Editor Properties
; ------------------------------------------

Group Globals
	GlobalVariable Property PluginVersion Auto Const Mandatory
	GlobalVariable Property EndAlz_TrunkDiamondCityAIEnabled Auto Const Mandatory
EndGroup

Group Aliases
	ReferenceAlias Property EdgeOfGlowingSeaMarker Auto Const Mandatory
	ReferenceAlias Property TrackingSignal01 Auto Const Mandatory
	ReferenceAlias Property TrackingSignal02 Auto Const Mandatory	
EndGroup

Group References
	Actor Property PlayerRef Auto Const Mandatory
	ReferenceAlias Property Trunk Auto Const Mandatory
	ReferenceAlias Property EnclaveSoldier Auto Const Mandatory
	ReferenceAlias Property EnclaveSoldierCorpseEnabler Auto Const Mandatory
EndGroup

Group Assets
	Potion Property StealthBoy Auto Const Mandatory
	Sound Property StealthBoySFX Auto Const Mandatory
	Sound Property RadioSignalFoundSFX Auto Const Mandatory
	Sound Property RadioSignalLostSFX Auto Const Mandatory
	Message Property TrackingSignalMessage Auto Const Mandatory
	Message Property SignalFoundMessage Auto Const Mandatory
	Message Property SignalLostMessage Auto Const Mandatory
	Sound[] Property TrackingSignalSounds Auto Const Mandatory
	ReferenceAlias Property TrunkSiteMarker Auto Const Mandatory
	ReferenceAlias Property SoldierHolotape Auto Const Mandatory
	Scene Property TrunkReacts Auto Const Mandatory
EndGroup

Group Quests
	Quest Property MeetSettlerQuest Auto Const Mandatory
EndGroup

; ------------------------------------------
; Dynamic Properties
; ------------------------------------------


; ------------------------------------------
; Vars
; ------------------------------------------

Int iLastInstalledVersion = 0


Bool bFirstSignal = true
Int iUpdateSignalCounter = 0
Bool bInRangeOfFirstSignal = false
Bool bInRangeOfSecondSignal = false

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
	elseif(aiTimerID == iTimerID_SignalTrackingLoop)
		UpdateSignal()
	endif
EndEvent

Event ObjectReference.OnLoad(ObjectReference akSender)
	EnclaveSoldier.GetActorRef().MoveTo(TrunkSiteMarker.GetRef())
	EnclaveSoldier.TryToEnable()
	EnclaveSoldier.GetActorRef().KillEssential()
	Trunk.GetActorRef().MoveTo(TrunkSiteMarker.GetRef())
	Trunk.TryToEnable()
	EnclaveSoldierCorpseEnabler.TryToEnable()
	UnregisterForRemoteEvent(TrunkSiteMarker.GetRef(), "OnLoad")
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
		SetStage(20)
		EndAlz_TrunkDiamondCityAIEnabled.SetValueInt(0)
	elseif(auiStageID == iStage_ShowFirstMarkerObjective)
		SetObjectiveDisplayed(iObjective_SearchForTrunk)
		SetActive()
		RegisterForDistanceLessThanEvent(EdgeOfGlowingSeaMarker.GetRef(), PlayerRef, 1024.0)
	elseif(auiStageID == iStage_ReachedFirstMarker)
		TrackingSignal01.TryToEnable()
		NotifyPlayerOfSignal(abFound = true)
	
		RegisterForDistanceLessThanEvent(PlayerRef, TrackingSignal01.GetRef(), fSignal01Radius)
		RegisterForDistanceGreaterThanEvent(PlayerRef, TrackingSignal01.GetRef(), fSignal01Radius)
		
		SetObjectiveCompleted(iObjective_SearchForTrunk)
		; KG - Removing radio signal SetObjectiveDisplayed(iObjective_TuneInToTrackingSignal)
		StartTimer(1.0, iTimerID_SignalTrackingLoop)
	elseif(auiStageID == iStage_PlayerTunedInToTrackingSignal)
		; KG - Removing radio signal SetObjectiveCompleted(iObjective_TuneInToTrackingSignal)
		SetObjectiveDisplayed(iObjective_FollowTheSignal)
	elseif(auiStageID == iStage_ReachedFirstSignal)
		bFirstSignal = false
		
		TrackingSignal01.TryToDisable()
		NotifyPlayerOfSignal(abFound = false)
		TrackingSignal02.TryToEnable()
		
		RegisterForDistanceLessThanEvent(PlayerRef, TrackingSignal02.GetRef(), fSignal01Radius)
		RegisterForDistanceGreaterThanEvent(PlayerRef, TrackingSignal02.GetRef(), fSignal01Radius)
		
		Utility.Wait(3.0)
		NotifyPlayerOfSignal(abFound = true)
		; KG - Removing radio signal  Game.SetPlayerRadioFrequency(fSignal02Frequency)
		RegisterForRemoteEvent(TrunkSiteMarker.GetRef(), "OnLoad")
	elseif(auiStageID == iStage_ReachedSecondSignal)
		SetObjectiveCompleted(iObjective_FollowTheSignal)
		
		UnregisterForDistanceEvents(PlayerRef, TrackingSignal01.GetRef())
		UnregisterForDistanceEvents(PlayerRef, TrackingSignal02.GetRef())
	elseif(auiStageID == iStage_SearchSite) ;80
		SoldierHolotape.TryToEnable()
		SetObjectiveDisplayed(iObjective_SearchTheSite)
	elseif(auiStageID == iStage_FoundHolotape) ;90
		SetObjectiveCompleted(iObjective_SearchTheSite)
		SetObjectiveDisplayed(iObjective_PlayHolotape)
	elseif(auiStageID == iStage_PlayedHolotape) ;100
		if( ! GetStageDone(iStage_FoundHolotape))
			SetObjectiveCompleted(iObjective_SearchTheSite)
		endif
		SetObjectiveCompleted(iObjective_PlayHolotape)
		TrunkReacts.Start()
	elseif(auiStageID == iStage_TrunkLeaves) ;110
		Trunk.GetActorRef().AddItem(StealthBoy)
		StealthBoySFX.Play(Trunk.GetRef())
		Trunk.GetActorRef().EquipItem(StealthBoy)
		
		Utility.Wait(10.0)
		Trunk.TryToDisable()
		MeetSettlerQuest.Start()
	elseif(auiStageID == iStage_CompleteQuest) ;120
		CompleteAllObjectives()
		CompleteQuest()
		UnregisterForAllEvents()
		Stop()
	endif
EndFunction


Function UpdateSignal()
	Float fActiveSignalFrequency = fSignal01Frequency
	Float fActiveSignalRadius = fSignal01Radius
	ObjectReference ActiveSignalRef = TrackingSignal01.GetRef()
	
	iUpdateSignalCounter += 1
	if(iUpdateSignalCounter > iUpdateTickMax)
		iUpdateSignalCounter = 0
	endif
	if(! bFirstSignal)
		fActiveSignalFrequency = fSignal02Frequency
		fActiveSignalRadius = fSignal01Radius
		
		ActiveSignalRef = TrackingSignal02.GetRef()
	endif
	
	Float fPlayerDistance = ActiveSignalRef.GetDistance(PlayerRef)
	; KG - Removing radio signal Float fPlayerDistance = ActiveSignalRef.GetTransmitterDistance()
	
	
	if(fPlayerDistance < 1024.0)
		if(bFirstSignal)
			SetStage(iStage_ReachedFirstSignal)
			iUpdateSignalCounter = 0
		else
			SetStage(iStage_ReachedSecondSignal)
		endif
	endif
	
	
	if(IsActive())
		if( ! GetStageDone(iStage_PlayerTunedInToTrackingSignal))
			SetStage(iStage_PlayerTunedInToTrackingSignal)
		endif
				
		if(fPlayerDistance <= fActiveSignalRadius)
			float strength = ((fActiveSignalRadius-fPlayerDistance)/fActiveSignalRadius)*100
			
			if(iUpdateSignalCounter == 0)
				TrackingSignalMessage.Show(strength)
			endif
			
			Int iIndex = Math.Ceiling(strength/5.0)
			
			Debug.Trace("    Tracking sound index " + iIndex + " (strength " + strength + ")")
			TrackingSignalSounds[iIndex].Play(PlayerRef)
		EndIf
	endif
	
	if( ! GetStageDone(iStage_ReachedSecondSignal))
		StartTimer(1.0, iTimerID_SignalTrackingLoop)
	endif
EndFunction

Event OnDistanceLessThan(ObjectReference akObj1, ObjectReference akObj2, float afDistance)
	if(akObj1 == EdgeOfGlowingSeaMarker.GetRef())
		SetStage(iStage_ReachedFirstMarker)
		UnregisterForDistanceEvents(akObj1, akObj2)
	elseif(akObj2 == TrackingSignal01.GetRef())
		bInRangeOfFirstSignal = true
		if( ! bInRangeOfSecondSignal)
			NotifyPlayerOfSignal(abFound = true)
		endif
		RegisterForDistanceGreaterThanEvent(PlayerRef, akObj2, fSignal01Radius)
	elseif(akObj2 == TrackingSignal02.GetRef())
		bInRangeOfSecondSignal = true
		if( ! bInRangeOfSecondSignal)
			NotifyPlayerOfSignal(abFound = true)
		endif
		RegisterForDistanceGreaterThanEvent(PlayerRef, akObj2, fSignal01Radius)
	endif
EndEvent

Event OnDistanceGreaterThan(ObjectReference akObj1, ObjectReference akObj2, float afDistance)
	if(akObj2 == TrackingSignal01.GetRef())
		bInRangeOfFirstSignal = false
		if( ! bInRangeOfSecondSignal)
			NotifyPlayerOfSignal(abFound = false)
		endif
		RegisterForDistanceLessThanEvent(PlayerRef, akObj2, fSignal01Radius)
	elseif(akObj2 == TrackingSignal02.GetRef())
		bInRangeOfSecondSignal = false
		if( ! bInRangeOfFirstSignal)
			NotifyPlayerOfSignal(abFound = false)
		endif
		RegisterForDistanceLessThanEvent(PlayerRef, akObj2, fSignal01Radius)
	endif
EndEvent


Function NotifyPlayerOfSignal(Bool abFound = true)
	if(abFound)
		SignalFoundMessage.Show()
		RadioSignalFoundSFX.Play(PlayerRef)
	else
		SignalLostMessage.Show()
		RadioSignalLostSFX.Play(PlayerRef)
	endif
EndFunction