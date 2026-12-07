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
import "BasicMotionGesturesHandler"
import "GameKeyEventHandler"
import "GameInputMotionEventProcessorFactory"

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
      BasicMotionGesturesHandler jtemp1;
      GameKeyEventHandler jtemp2;
      GameInputMotionEventProcessorFactory jtemp3;
        jtemp1 = BasicMotionGesturesHandler_getInstance();
        jtemp1.removeAllListeners();
        jtemp2 = GameKeyEventHandler_getInstance();
        jtemp2.removeAllListeners();
        jtemp3 = GameInputMotionEventProcessorFactory_getInstance();
        jtemp3.addListener();
}


