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
import "Command"
import "StringUtil"
import "GameFeatureFormUtil"
import "InGameFeatureChoiceGroups"
import "Choice"
import "CommandListener"
import "BasicColor"
import "GameCommandsFactory"

public class InGameOptionsForm : CommandForm
{
public:
   InGameOptionsForm jinit_InGameOptionsForm_4(JObject commandListener, JString title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
   {
      InGameFeatureChoiceGroups jtemp4;
      InGameFeatureChoiceGroups jtemp5;
      {
        GameFeatureFormUtil gameFeatureFormUtil;
        jinit_CommandForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        gameFeatureFormUtil = GameFeatureFormUtil_getInstance();
        jtemp4 = InGameFeatureChoiceGroups_getExclusiveInstance();
        gameFeatureFormUtil.addChoiceGroup(this, jtemp4.get_(), (Choice_jclinit(), Choice_EXCLUSIVE));
        jtemp5 = InGameFeatureChoiceGroups_getMultipleInstance();
        gameFeatureFormUtil.addChoiceGroup(this, jtemp5.get_(), (Choice_jclinit(), Choice_MULTIPLE));
        this.initCommands(commandListener);
      }
      return this;
   }
   virtual void initCommands(JObject cmdListener)
   {
      GameCommandsFactory jtemp6;
        this.removeAllCommands();
        jtemp6 = GameCommandsFactory_getInstance();
        this.addCommand_1_Command(jtemp6.CLOSE_AND_SHOW_GAME_CANVAS);
        this.addCommand_1_Command((InGameOptionsForm_jclinit(), InGameOptionsForm_DEFAULT));
        this.setCommandListener_1_CommandListener(cmdListener);
   }
};

Command InGameOptionsForm_DISPLAY;
Command InGameOptionsForm_SAVE;
Command InGameOptionsForm_DEFAULT;

void InGameOptionsForm_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
      StringUtil jtemp2;
      StringUtil jtemp3;
   if (jdone) return;
   jdone = true;
   jtemp1 = StringUtil_getInstance();
    
   InGameOptionsForm_DISPLAY = (Command { }).jinit_Command_4(JR_lit("Options In Game"), jtemp1.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
   jtemp2 = StringUtil_getInstance();
    
   InGameOptionsForm_SAVE = (Command { }).jinit_Command_4(JR_lit("Save"), jtemp2.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
   jtemp3 = StringUtil_getInstance();
    
   InGameOptionsForm_DEFAULT = (Command { }).jinit_Command_4(JR_lit("Default"), jtemp3.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
}


