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
// package org.allbinary.game.score
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Command"
import "StringUtil"

public class HighScoreCommands : JObject
{
public:
   Command DISPLAY;
   Command PERSONAL;
   Command WORLD;

   void jfields_HighScoreCommands()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
      StringUtil jtemp3;
    jtemp1 = StringUtil_getInstance();
    this.DISPLAY = (Command { }).jinit_Command_4(JR_lit("Scores"), jtemp1.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp2 = StringUtil_getInstance();
    this.PERSONAL = (Command { }).jinit_Command_4(JR_lit("Personal"), jtemp2.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp3 = StringUtil_getInstance();
    this.WORLD = (Command { }).jinit_Command_4(JR_lit("World"), jtemp3.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
   }

   HighScoreCommands jinit_HighScoreCommands_0()
   {
      jinit_JObject_0();
      jfields_HighScoreCommands();
      return this;
   }
};

HighScoreCommands HighScoreCommands_instance;

void HighScoreCommands_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HighScoreCommands_instance = (HighScoreCommands { }).jinit_HighScoreCommands_0();
}

HighScoreCommands HighScoreCommands_getInstance()
{
        return (HighScoreCommands_jclinit(), HighScoreCommands_instance);
}


