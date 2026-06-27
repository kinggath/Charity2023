Scriptname ENDALZ:ENDALZInjector extends Quest


Struct LeveledListForm

	leveleditem ListToUpdate

	form FormToAdd

	int Level

	int count = 1

EndStruct

LeveledListForm[] Property LeveledListData auto const mandatory

Event OnInit()

  int i = 0

  while (i < LeveledListData.length)

  	LeveledListForm LLD = LeveledListData[i]

  	LLD.ListToUpdate.AddForm(LLD.FormToAdd, LLD.Level, LLD.Count)
  	i += 1

  endWhile

EndEvent
