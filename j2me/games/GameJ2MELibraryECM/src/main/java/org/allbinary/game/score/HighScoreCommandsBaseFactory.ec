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
import "LogUtil"
import "Command"

public class HighScoreCommandsBaseFactory : JObject
{
public:
   LogUtil logUtil;
   Command * HIGH_SCORE_COMMANDS;

   void jfields_HighScoreCommandsBaseFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   HighScoreCommandsBaseFactory jinit_HighScoreCommandsBaseFactory_1(Command * HIGH_SCORE_COMMANDS)
   {
      jinit_JObject_0();
      jfields_HighScoreCommandsBaseFactory();
      {
        this.HIGH_SCORE_COMMANDS = HIGH_SCORE_COMMANDS;
      }
      return this;
   }
   virtual bool isHighScoreCommand(Command command)
   {
        { int index; for (index = JR_len(this.HIGH_SCORE_COMMANDS) - 1; index >= 0; index--) {
            if (command == this.HIGH_SCORE_COMMANDS[JR_index((void *)(this.HIGH_SCORE_COMMANDS), index)]) {
                return true;
            }
        } }
        return false;
   }
   virtual int getIndex(Command command)
   {
        { int index; for (index = JR_len(this.HIGH_SCORE_COMMANDS) - 1; index >= 0; index--) {
            if (command == this.HIGH_SCORE_COMMANDS[JR_index((void *)(this.HIGH_SCORE_COMMANDS), index)]) {
                return index;
            }
        } }
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Such Command")));
   }
};


void HighScoreCommandsBaseFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


