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
import "CommandListener"
import "BasicColor"
import "MIDPUtil"
import "ABSystemWrapper"
import "TextField"
import "GameCommandsFactory"

public class SaveGameForm : CommandForm
{
public:
   MIDPUtil meUtil;

   void jfields_SaveGameForm()
   {
    this.meUtil = MIDPUtil_getInstance();
   }
   SaveGameForm jinit_SaveGameForm_4(JObject commandListener, JString title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
   {
      ABSystemWrapper jtemp1;
      {
        JString timeString;
        jinit_CommandForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        jfields_SaveGameForm();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        jtemp1 = ABSystemWrapper_getInstance();
        timeString = JR_ofLong(jtemp1.currentTimeMillis());
        this.meUtil.appendItem(this, (TextField { }).jinit_TextField_4(JR_lit("Name: "), timeString, 30, (TextField_jclinit(), TextField_ANY)));
        this.initCommands(commandListener);
      }
      return this;
   }
   virtual void initCommands(JObject cmdListener)
   {
        GameCommandsFactory gameCommandsFactory;
        gameCommandsFactory = GameCommandsFactory_getInstance();
        this.removeAllCommands();
        this.addCommand_1_Command(gameCommandsFactory.SAVE);
        this.addCommand_1_Command(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener_1_CommandListener(cmdListener);
   }
};

CommandForm SaveGameForm_FORM;

void SaveGameForm_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SaveGameForm_FORM = CommandForm_getNullCommandForm();
}

CommandForm SaveGameForm_createForm(JObject commandListener, JString title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
{
        SaveGameForm_FORM = (SaveGameForm { }).jinit_SaveGameForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        return (SaveGameForm_jclinit(), SaveGameForm_FORM);
}

CommandForm SaveGameForm_getInstance()
{
        return (SaveGameForm_jclinit(), SaveGameForm_FORM);
}


