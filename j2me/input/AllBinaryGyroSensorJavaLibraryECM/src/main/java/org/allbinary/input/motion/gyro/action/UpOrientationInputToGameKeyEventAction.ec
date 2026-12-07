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
// package org.allbinary.input.motion.gyro.action
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameKeyCompleteMotionGestureInputEvent"
import "NullUtil"
import "OrientationMotionGestureFactory"
import "PlatformInputMappingFactory"

public class UpOrientationInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent
{
public:
   UpOrientationInputToGameKeyEventAction jinit_UpOrientationInputToGameKeyEventAction_0()
   {
      OrientationMotionGestureFactory jtemp3;
      PersistentInputMapping jtemp4;
      PlatformInputMappingFactory jtemp5;
      {
        jtemp5 = PlatformInputMappingFactory_getInstance();
        jtemp3 = OrientationMotionGestureFactory_getInstance();
        jtemp4 = jtemp5.getPersistentInputMappingInstance();
        jinit_GameKeyCompleteMotionGestureInputEvent_3(JR_lit("Up Action"), jtemp3.UP, jtemp4.getInputMapping());
      }
      return this;
   }
};

JObject UpOrientationInputToGameKeyEventAction_instance;

void UpOrientationInputToGameKeyEventAction_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   UpOrientationInputToGameKeyEventAction_instance = jtemp1.NULL_OBJECT;
}

GameKeyCompleteMotionGestureInputEvent UpOrientationInputToGameKeyEventAction_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((UpOrientationInputToGameKeyEventAction_jclinit(), UpOrientationInputToGameKeyEventAction_instance) == jtemp2.NULL_OBJECT) {
            UpOrientationInputToGameKeyEventAction_instance = (UpOrientationInputToGameKeyEventAction { }).jinit_UpOrientationInputToGameKeyEventAction_0();
        }
        return ((GameKeyCompleteMotionGestureInputEvent)((UpOrientationInputToGameKeyEventAction_jclinit(), UpOrientationInputToGameKeyEventAction_instance)));
}


