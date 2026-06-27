;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname EndAlz:Fragments:Quests:QF_EndAlz_05_VertibirdQuest_0200081B Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0002_Item_00
Function Fragment_Stage_0002_Item_00()
;BEGIN AUTOCAST TYPE EndAlz:EndAlz_05_VertibirdQuestScript
Quest __temp = self as Quest
EndAlz:EndAlz_05_VertibirdQuestScript kmyQuest = __temp as EndAlz:EndAlz_05_VertibirdQuestScript
;END AUTOCAST
;BEGIN CODE
; Start the airdrop scene.
pEndAlz_05_VertibirdQuestDropoffScene01.start()

; DEBUG - Show Vertibird position
; setObjectiveDisplayed(0)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0030_Item_00
Function Fragment_Stage_0030_Item_00()
;BEGIN CODE
stop()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

Scene Property pEndAlz_05_VertibirdQuestDropoffScene01 Auto Const Mandatory
