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

public class LeftOrientationInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent
{
public:
   LeftOrientationInputToGameKeyEventAction jinit_LeftOrientationInputToGameKeyEventAction_0()
   {
      OrientationMotionGestureFactory jtemp3;
      PersistentInputMapping jtemp4;
      PlatformInputMappingFactory jtemp5;
      {
        jtemp5 = PlatformInputMappingFactory_getInstance();
        jtemp3 = OrientationMotionGestureFactory_getInstance();
        jtemp4 = jtemp5.getPersistentInputMappingInstance();
        jinit_GameKeyCompleteMotionGestureInputEvent_3(JR_lit("Left Action"), jtemp3.LEFT, jtemp4.getInputMapping());
      }
      return this;
   }
};

JObject LeftOrientationInputToGameKeyEventAction_instance;

void LeftOrientationInputToGameKeyEventAction_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   LeftOrientationInputToGameKeyEventAction_instance = jtemp1.NULL_OBJECT;
}

GameKeyCompleteMotionGestureInputEvent LeftOrientationInputToGameKeyEventAction_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((LeftOrientationInputToGameKeyEventAction_jclinit(), LeftOrientationInputToGameKeyEventAction_instance) == jtemp2.NULL_OBJECT) {
            LeftOrientationInputToGameKeyEventAction_instance = (LeftOrientationInputToGameKeyEventAction { }).jinit_LeftOrientationInputToGameKeyEventAction_0();
        }
        return ((GameKeyCompleteMotionGestureInputEvent)((LeftOrientationInputToGameKeyEventAction_jclinit(), LeftOrientationInputToGameKeyEventAction_instance)));
}


