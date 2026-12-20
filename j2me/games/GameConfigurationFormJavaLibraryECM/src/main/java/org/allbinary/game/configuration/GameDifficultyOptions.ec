/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommandForm"
import "MIDPUtil"
import "BasicArrayList"
import "GameDifficultyFactory"
import "CommandListener"
import "BasicColor"
import "GameCommandsFactory"
import "Choice"
import "ChoiceGroup"
import "StringUtil"
import "NullImage"
import "StringMaker"

public class GameDifficultyOptions : CommandForm
{
public:
   MIDPUtil meUtil;
   BasicArrayList list;

   void jfields_GameDifficultyOptions()
   {
    this.meUtil = MIDPUtil_getInstance();
   }
   GameDifficultyOptions jinit_GameDifficultyOptions_5(JObject commandListener, JString title, BasicArrayList list, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
   {
      {
        GameDifficultyFactory gameDifficultyFactory;
        jinit_CommandForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        jfields_GameDifficultyOptions();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.list = list;
        this.update();
        this.initCommands(commandListener);
        gameDifficultyFactory = GameDifficultyFactory_getInstance();
        this.setSelectedId(gameDifficultyFactory.getLevel());
      }
      return this;
   }
   virtual void open()
   {
        CommandForm::open();
   }
   virtual void close()
   {
        CommandForm::close();
        this.save();
   }
   virtual void save()
   {
        GameDifficultyFactory gameDifficultyFactory;
        gameDifficultyFactory = GameDifficultyFactory_getInstance();
        gameDifficultyFactory.setLevel(this.getSelectedId());
   }
   virtual void initCommands(JObject cmdListener)
   {
        GameCommandsFactory gameCommandsFactory;
        gameCommandsFactory = GameCommandsFactory_getInstance();
        this.removeAllCommands();
        this.addCommand_1_Command(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener_1_CommandListener(cmdListener);
   }
   virtual void update()
   {
        this.deleteAll_0();
        this.add(this.list, JR_lit("Difficulty"), (Choice_jclinit(), Choice_EXCLUSIVE));
        CommandForm::update();
   }
   void add(BasicArrayList list, JString name, int option)
   {
        ChoiceGroup choiceGroup;
        choiceGroup = this.getChoiceGroup(list, name, option);
        if (list.size() > 0) {
            choiceGroup.setSelectedIndex_2_intboolean(0, true);
        }
        this.meUtil.appendItem(this, choiceGroup);
   }
   ChoiceGroup getChoiceGroup(BasicArrayList list, JString name, int option)
   {
      StringUtil jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        JString METHOD_NAME;
        JString NAME;
        ChoiceGroup choiceGroup;
        int size;
        JObject anyType;
        METHOD_NAME = JR_lit("addChoiceGroup");
        NAME = JR_lit("Adding Choice: ");
        jtemp1 = StringUtil_getInstance();
        choiceGroup = (ChoiceGroup { }).jinit_ChoiceGroup_4(name, option, (void *)(jtemp1.getArrayInstance()), (void *)((NullImage_jclinit(), NullImage_NULL_IMAGE_ARRAY)));
        size = list.size();
        anyType = null;
        { int index; for (index = 0; index < size; index++) {
            anyType = list.objectArray[JR_index((void *)(list.objectArray), index)];
            jtemp4 = (StringMaker { }).jinit_StringMaker_0();
            jtemp3 = jtemp4.append(NAME);
            jtemp2 = jtemp3.append(anyType.toString());
            this.logUtil.putF(jtemp2.toString(), this, METHOD_NAME);
            choiceGroup.append_2_StringImage(anyType.toString(), (NullImage_jclinit(), NullImage_NULL_IMAGE));
        } }
        return choiceGroup;
   }
   virtual void setSelectedId(int id)
   {
        ChoiceGroup choiceGroup;
        choiceGroup = ((ChoiceGroup)(this.get__1_int(0)));
        choiceGroup.setSelectedIndex_2_intboolean(id, true);
   }
   virtual int getSelectedId()
   {
        ChoiceGroup choiceGroup;
        choiceGroup = ((ChoiceGroup)(this.get__1_int(0)));
        return choiceGroup.getSelectedIndex_0();
   }
   virtual int getSelectedText()
   {
      Integer jtemp5;
        ChoiceGroup choiceGroup;
        int value;
        choiceGroup = ((ChoiceGroup)(this.get__1_int(0)));
        jtemp5 = Integer_valueOfString(choiceGroup.getString_1_int(choiceGroup.getSelectedIndex_0()));
        value = jtemp5.intValue();
        return value;
   }
};


void GameDifficultyOptions_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


