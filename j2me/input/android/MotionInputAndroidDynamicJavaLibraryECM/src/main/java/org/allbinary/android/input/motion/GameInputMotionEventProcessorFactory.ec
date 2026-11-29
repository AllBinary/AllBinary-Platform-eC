/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AndroidInfoFactory"
import "GameInputMotionEventProcessorAPI5"
import "GameInputMotionEventProcessorAPI1"
import "BaseGameInputMotionEventProcessor"

public class GameInputMotionEventProcessorFactory : JObject
{
public:

   GameInputMotionEventProcessorFactory jinit_GameInputMotionEventProcessorFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void GameInputMotionEventProcessorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

BaseGameInputMotionEventProcessor GameInputMotionEventProcessorFactory_getInstance()
{
      AndroidInfoFactory jtemp1;
        int SDK_VERSION;
        jtemp1 = AndroidInfoFactory_getInstance();
        SDK_VERSION = jtemp1.getVersion();
        if (SDK_VERSION <= 4) {
            return GameInputMotionEventProcessorAPI1_getInstance();
        } else {
            return GameInputMotionEventProcessorAPI5_getInstance();
        }
}


