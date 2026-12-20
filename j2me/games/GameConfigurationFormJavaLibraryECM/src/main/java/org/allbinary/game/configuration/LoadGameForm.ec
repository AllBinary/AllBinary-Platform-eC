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
import "CommandListener"
import "BasicColor"
import "GameCommandsFactory"
import "GamePersistanceSingleton"
import "BasicArrayList"
import "StringItem"
import "StringUtil"
import "LcduiItem"
import "Choice"
import "ChoiceGroup"
import "NullImage"
import "StringMaker"

public class LoadGameForm : CommandForm
{
public:
   MIDPUtil meUtil;
   bool areChoices;

   void jfields_LoadGameForm()
   {
    this.meUtil = MIDPUtil_getInstance();
   }
   LoadGameForm jinit_LoadGameForm_4(JObject commandListener, JString title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_CommandForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        jfields_LoadGameForm();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.update();
        this.initCommands(commandListener);
      }
      return this;
   }
   virtual void initCommands(JObject cmdListener)
   {
        GameCommandsFactory gameCommandsFactory;
        gameCommandsFactory = GameCommandsFactory_getInstance();
        this.removeAllCommands();
        this.addCommand_1_Command(gameCommandsFactory.LOAD_FILE);
        this.addCommand_1_Command(gameCommandsFactory.DELETE_FILE);
        this.addCommand_1_Command(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener_1_CommandListener(cmdListener);
   }
   virtual void update()
   {
      GamePersistanceSingleton jtemp1;
      StringUtil jtemp2;
        BasicArrayList list;
        jtemp1 = GamePersistanceSingleton_getInstance();
        list = jtemp1.getIds();
        this.deleteAll_0();
        if (list.size() > 0) {
            this.add(list, JR_lit("Select A Saved Game"), (Choice_jclinit(), Choice_EXCLUSIVE));
            this.areChoices = 1;
        } else {
            jtemp2 = StringUtil_getInstance();
            this.meUtil.appendItem(this, (StringItem { }).jinit_StringItem_3(JR_lit("No Saved Games"), jtemp2.EMPTY_STRING, (LcduiItem_jclinit(), LcduiItem_PLAIN)));
            this.areChoices = 0;
        }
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
      StringUtil jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        JString METHOD_NAME;
        JString ADDING_CHOICE;
        ChoiceGroup choiceGroup;
        int size;
        METHOD_NAME = JR_lit("getChoiceGroup");
        ADDING_CHOICE = JR_lit("Adding Choice: ");
        jtemp3 = StringUtil_getInstance();
        choiceGroup = (ChoiceGroup { }).jinit_ChoiceGroup_4(name, option, (void *)(jtemp3.getArrayInstance()), (void *)((NullImage_jclinit(), NullImage_NULL_IMAGE_ARRAY)));
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            JObject anyType;
            anyType = list.objectArray[JR_index((void *)(list.objectArray), index)];
            jtemp6 = (StringMaker { }).jinit_StringMaker_0();
            jtemp5 = jtemp6.append(ADDING_CHOICE);
            jtemp4 = jtemp5.append(anyType.toString());
            this.logUtil.putF(jtemp4.toString(), this, METHOD_NAME);
            choiceGroup.append_2_StringImage(anyType.toString(), (NullImage_jclinit(), NullImage_NULL_IMAGE));
        } }
        return choiceGroup;
   }
   virtual int getSelectedId()
   {
        if (this.areChoices) {
            ChoiceGroup choiceGroup;
            choiceGroup = ((ChoiceGroup)(this.get__1_int(0)));
            return choiceGroup.getSelectedIndex_0();
        } else {
            return -1;
        }
   }
   virtual int getSelectedText()
   {
      Integer jtemp7;
        if (this.areChoices) {
            ChoiceGroup choiceGroup;
            int value;
            choiceGroup = ((ChoiceGroup)(this.get__1_int(0)));
            jtemp7 = Integer_valueOfString(choiceGroup.getString_1_int(choiceGroup.getSelectedIndex_0()));
            value = jtemp7.intValue();
            return value;
        } else {
            return -1;
        }
   }
};


void LoadGameForm_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


