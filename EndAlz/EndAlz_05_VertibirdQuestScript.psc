; ---------------------------------------------
; EndAlz:EndAlz_05_VertibirdQuestScript.psc - by Otellino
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

Scriptname EndAlz:EndAlz_05_VertibirdQuestScript extends Quest
{Handles dropping off Enclave soldiers during EndAlz_05_VertibirdQuest.}

ReferenceAlias[] Property AirdropAliases Auto Const Mandatory
{All the actor aliases belonging to this Airdrop, including the Vertibird.}
ReferenceAlias[] Property AirdropPassengers Auto Const Mandatory
{The actor aliases being dropped off by this airdrop.}
ReferenceAlias Property Vertibird Auto Const Mandatory
{The airdrop Vertibird.}

Keyword Property EndAlz_05_VertibirdQuest_OrbitKeyword Auto Const Mandatory
Keyword Property EndAlz_05_VertibirdQuest_PassengerDropoffKeyword Auto Const Mandatory

int iFailsafeDisableVertibirdTime = 30 const ; How many seconds after a Vertibird's deferred death do we disable it?

actor[] airdropActors ; Array to hold all the airdrop actors started by the quest.
actor[] soldierActors ; Array to hold the soldier actors dropped off by the vertibird.
actor vertibirdRef ; Local reference to the vertibird.

Event OnQuestInit()
	; Store the airdrop soldier actors, as we need to know them to handle early Vertibird death.
	airdropActors = new actor[0]
	soldierActors = new actor[0]
	vertibirdRef = Vertibird.getActorReference()

	int j = 0
	While (j < AirdropPassengers.length)
		actor soldierActor = AirdropPassengers[j].getActorReference()
		soldierActors.add(soldierActor)

		j += 1
	EndWhile

	; Enable each of the Airdrop actors, add them to the local actor array and then add them to AR_DN002's BoS airdrop collection.
	int i = 0
	While (i < AirdropAliases.length)
		actor airdropActor = AirdropAliases[i].getActorReference()

		airdropActors.add(airdropActor)
		airdropActor.enable()

		; Snap all the passengers (minus the Vertibird) into the interaction, ready to go.
		if airdropActor != vertibirdRef
			airdropActor.snapIntoInteraction(vertibirdRef)
		endif
		
		i += 1
	EndWhile

	; Register for the Vertibird being destroyed.
	RegisterForRemoteEvent(vertibirdRef, "OnDeferredKill")

	; Setup complete. Advance quest.
	setStage(2)
EndEvent

; Handle the Vertibird dying - if it's destroyed, we want to ensure the soldiers get the dismount keyword added, and the gunner and pilot are killed.
Event Actor.OnDeferredKill( Actor akSender, Actor akKiller )
	if(akSender == vertibirdRef)
		int i = 0
		While (i < airdropActors.length)
			actor airdropActor = airdropActors[i]

			; Check whether the current airdropActor is a soldier - if so, we want to give them the dismount keyword so their AI package evalaute correctly.
			int iSoldierIndex = soldierActors.find(airdropActor)
			if iSoldierIndex >= 0 ; This is a soldier
				airdropActor.addKeyword(EndAlz_05_VertibirdQuest_PassengerDropoffKeyword)
				airdropActor.dismount()
				airdropActor.evaluatePackage()
			else ; Not a soldier - kill the current actor.
				airdropActor.kill()
			endif

			i += 1
		EndWhile

		UnregisterForRemoteEvent(vertibirdRef, "OnDeferredKill")

		utility.wait(iFailsafeDisableVertibirdTime)

		if !akSender.isDisabled()
			akSender.disable()
		endif
	endif
EndEvent

Function UnloadPassengers()
	int i = 0
	While (i < soldierActors.length)
		actor soldier = soldierActors[i]
		soldier.addKeyword(EndAlz_05_VertibirdQuest_PassengerDropoffKeyword)
		soldier.dismount()
		soldier.evaluatePackage()

		i += 1
	EndWhile
EndFunction

Function StartOrbitBehaviour()
	vertibirdRef.addKeyword(EndAlz_05_VertibirdQuest_OrbitKeyword)
	vertibirdRef.evaluatePackage()

	vertibirdRef.startCombat(game.getPlayer(), abPreferredTarget = true)
	; Orbit behaviour stage.
	setStage(20)
EndFunction

Function RemoveVertibird()
	; Delete the Vertibird, and kill any of the passengers still aboard it.
	int i = 0
	While (i < airdropActors.length)
		actor airdropActor = airdropActors[i]
		if airdropActor.IsOnMount()
			airdropActor.kill()
			airdropActor.disable()
		endif

		i += 1
	EndWhile
	vertibirdRef.disable()
EndFunction