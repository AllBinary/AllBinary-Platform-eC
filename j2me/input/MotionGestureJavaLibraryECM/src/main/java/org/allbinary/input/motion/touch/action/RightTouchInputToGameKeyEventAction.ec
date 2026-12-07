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
// package org.allbinary.input.motion.touch.action
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameKeyCompleteMotionGestureInputEvent"
import "NullUtil"
import "TouchMotionGestureFactory"
import "PlatformInputMappingFactory"

public class RightTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent
{
public:
   RightTouchInputToGameKeyEventAction jinit_RightTouchInputToGameKeyEventAction_0()
   {
      TouchMotionGestureFactory jtemp3;
      PersistentInputMapping jtemp4;
      PlatformInputMappingFactory jtemp5;
      {
        jtemp5 = PlatformInputMappingFactory_getInstance();
        jtemp3 = TouchMotionGestureFactory_getInstance();
        jtemp4 = jtemp5.getPersistentInputMappingInstance();
        jinit_GameKeyCompleteMotionGestureInputEvent_3(JR_lit("Right Action"), jtemp3.RIGHT, jtemp4.getInputMapping());
      }
      return this;
   }
};

JObject RightTouchInputToGameKeyEventAction_instance;

void RightTouchInputToGameKeyEventAction_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   RightTouchInputToGameKeyEventAction_instance = jtemp1.NULL_OBJECT;
}

GameKeyCompleteMotionGestureInputEvent RightTouchInputToGameKeyEventAction_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((RightTouchInputToGameKeyEventAction_jclinit(), RightTouchInputToGameKeyEventAction_instance) == jtemp2.NULL_OBJECT) {
            RightTouchInputToGameKeyEventAction_instance = (RightTouchInputToGameKeyEventAction { }).jinit_RightTouchInputToGameKeyEventAction_0();
        }
        return ((GameKeyCompleteMotionGestureInputEvent)((RightTouchInputToGameKeyEventAction_jclinit(), RightTouchInputToGameKeyEventAction_instance)));
}


