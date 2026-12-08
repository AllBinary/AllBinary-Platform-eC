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
import "HighScoreCommandsBaseFactory"
import "Command"
import "HighScoreCommands"

public class HighScoreCommandsFactory : HighScoreCommandsBaseFactory
{
public:
   HighScoreCommandsFactory jinit_HighScoreCommandsFactory_0()
   {
      HighScoreCommands jtemp1;
      HighScoreCommands jtemp2;
      {
        jtemp1 = HighScoreCommands_getInstance();
        jtemp2 = HighScoreCommands_getInstance();
        jinit_HighScoreCommandsBaseFactory_1((void *)(((Command *) JR_arrayOfRef(2, jtemp1.PERSONAL, jtemp2.WORLD))));
      }
      return this;
   }
};

HighScoreCommandsFactory HighScoreCommandsFactory_instance;

void HighScoreCommandsFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HighScoreCommandsFactory_instance = (HighScoreCommandsFactory { }).jinit_HighScoreCommandsFactory_0();
}

HighScoreCommandsFactory HighScoreCommandsFactory_getInstance()
{
        return (HighScoreCommandsFactory_jclinit(), HighScoreCommandsFactory_instance);
}


