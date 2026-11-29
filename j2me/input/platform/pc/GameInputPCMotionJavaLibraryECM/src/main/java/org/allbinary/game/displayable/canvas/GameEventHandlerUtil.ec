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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UpGameKeyEventHandler"
import "DownGameKeyEventHandler"

public class GameEventHandlerUtil : JObject
{
public:

   GameEventHandlerUtil jinit_GameEventHandlerUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void GameEventHandlerUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void GameEventHandlerUtil_removeAllListeners()
{
      UpGameKeyEventHandler jtemp1;
      DownGameKeyEventHandler jtemp2;
        jtemp1 = UpGameKeyEventHandler_getInstance();
        jtemp1.removeAllListeners();
        jtemp2 = DownGameKeyEventHandler_getInstance();
        jtemp2.removeAllListeners();
}


