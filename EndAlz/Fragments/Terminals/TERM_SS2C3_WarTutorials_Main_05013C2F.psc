;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname EndAlz:Fragments:Terminals:TERM_SS2C3_WarTutorials_Main_05013C2F Extends Terminal Hidden Const

;BEGIN FRAGMENT Fragment_Terminal_01
Function Fragment_Terminal_01(ObjectReference akTerminalRef)
;BEGIN CODE
if(SS2C3_SA02.IsRunning())
SS2C3_SA02.SetStage(80)
endif

SimSettlementsV2:UtilityFunctions.ShowFanfareMessage("Explain_WarTutorialQuests")
SS2C3_WarTutorialsHolotapeRun.SetValueInt(1)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_02
Function Fragment_Terminal_02(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_Loadouts.IsRunning())
WarTutorialQuest_Loadouts.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_Loadouts.CompleteAllObjectives()
        WarTutorialQuest_Loadouts.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_03
Function Fragment_Terminal_03(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_Recruitment.IsRunning())
WarTutorialQuest_Recruitment.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_Recruitment.CompleteAllObjectives()
        WarTutorialQuest_Recruitment.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_04
Function Fragment_Terminal_04(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_Supplies.IsRunning())
WarTutorialQuest_Supplies.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_Supplies.CompleteAllObjectives()
        WarTutorialQuest_Supplies.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_05
Function Fragment_Terminal_05(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_Vassals.IsRunning())
WarTutorialQuest_Vassals.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_Vassals.CompleteAllObjectives()
        WarTutorialQuest_Vassals.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_06
Function Fragment_Terminal_06(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_SoldierRoles.IsRunning())
WarTutorialQuest_SoldierRoles.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_SoldierRoles.CompleteAllObjectives()
        WarTutorialQuest_SoldierRoles.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_07
Function Fragment_Terminal_07(ObjectReference akTerminalRef)
;BEGIN CODE
SS2C3_WarTutorialsHolotapeShowFinished.SetValueInt(1)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_08
Function Fragment_Terminal_08(ObjectReference akTerminalRef)
;BEGIN CODE
SS2C3_WarTutorialsHolotapeShowFinished.SetValueInt(0)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_09
Function Fragment_Terminal_09(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_Assaults.IsRunning())
WarTutorialQuest_Assaults.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_Assaults.CompleteAllObjectives()
        WarTutorialQuest_Assaults.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_10
Function Fragment_Terminal_10(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_AssaultsAdvanced.IsRunning())
WarTutorialQuest_AssaultsAdvanced.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_AssaultsAdvanced.CompleteAllObjectives()
        WarTutorialQuest_AssaultsAdvanced.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_11
Function Fragment_Terminal_11(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_DefendAgainstRaids.IsRunning())
WarTutorialQuest_DefendAgainstRaids.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_DefendAgainstRaids.CompleteAllObjectives()
        WarTutorialQuest_DefendAgainstRaids.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_12
Function Fragment_Terminal_12(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_Injuries.IsRunning())
WarTutorialQuest_Injuries.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_Injuries.CompleteAllObjectives()
        WarTutorialQuest_Injuries.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_13
Function Fragment_Terminal_13(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_Outposts.IsRunning())
WarTutorialQuest_Outposts.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_Outposts.CompleteAllObjectives()
        WarTutorialQuest_Outposts.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_14
Function Fragment_Terminal_14(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_RecruitmentAdvanced.IsRunning())
WarTutorialQuest_RecruitmentAdvanced.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_RecruitmentAdvanced.CompleteAllObjectives()
        WarTutorialQuest_RecruitmentAdvanced.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_15
Function Fragment_Terminal_15(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_Ranks.IsRunning())
WarTutorialQuest_Ranks.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_Ranks.CompleteAllObjectives()
        WarTutorialQuest_Ranks.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_16
Function Fragment_Terminal_16(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_SuppliesAdvanced.IsRunning())
WarTutorialQuest_SuppliesAdvanced.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_SuppliesAdvanced.CompleteAllObjectives()
        WarTutorialQuest_SuppliesAdvanced.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_17
Function Fragment_Terminal_17(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_Territories.IsRunning())
WarTutorialQuest_Territories.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_Territories.CompleteAllObjectives()
        WarTutorialQuest_Territories.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Terminal_18
Function Fragment_Terminal_18(ObjectReference akTerminalRef)
;BEGIN CODE
if( ! WarTutorialQuest_MilitaryDepartment.IsRunning())
WarTutorialQuest_MilitaryDepartment.Start()
else
    int iConfirm = CancelQuest.Show()
    if(iConfirm == 1)
        WarTutorialQuest_MilitaryDepartment.CompleteAllObjectives()
        WarTutorialQuest_MilitaryDepartment.Stop()
    endif
endif
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

Quest Property SS2C3_SA02 Auto Const Mandatory

GlobalVariable Property SS2C3_WarTutorialsHolotapeRun Auto Const Mandatory

GlobalVariable Property SS2C3_WarTutorialsHolotapeShowFinished Auto Const Mandatory

Quest Property WarTutorialQuest_Assaults Auto Const

Quest Property WarTutorialQuest_AssaultsAdvanced Auto Const

Quest Property WarTutorialQuest_DefendAgainstRaids Auto Const

Quest Property WarTutorialQuest_Injuries Auto Const

Quest Property WarTutorialQuest_Loadouts Auto Const

Quest Property WarTutorialQuest_Outposts Auto Const

Quest Property WarTutorialQuest_Ranks Auto Const

Quest Property WarTutorialQuest_Recruitment Auto Const

Quest Property WarTutorialQuest_RecruitmentAdvanced Auto Const

Quest Property WarTutorialQuest_SoldierRoles Auto Const

Quest Property WarTutorialQuest_Supplies Auto Const

Quest Property WarTutorialQuest_SuppliesAdvanced Auto Const

Quest Property WarTutorialQuest_Territories Auto Const

Quest Property WarTutorialQuest_Vassals Auto Const

Quest Property WarTutorialQuest_MilitaryDepartment Auto Const Mandatory

Message Property CancelQuest Auto Const Mandatory
