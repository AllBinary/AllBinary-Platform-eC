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

public class LeftTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent
{
public:
   LeftTouchInputToGameKeyEventAction jinit_LeftTouchInputToGameKeyEventAction_0()
   {
      TouchMotionGestureFactory jtemp3;
      PersistentInputMapping jtemp4;
      PlatformInputMappingFactory jtemp5;
      {
        jtemp5 = PlatformInputMappingFactory_getInstance();
        jtemp3 = TouchMotionGestureFactory_getInstance();
        jtemp4 = jtemp5.getPersistentInputMappingInstance();
        jinit_GameKeyCompleteMotionGestureInputEvent_3(JR_lit("Left Action"), jtemp3.LEFT, jtemp4.getInputMapping());
      }
      return this;
   }
};

JObject LeftTouchInputToGameKeyEventAction_instance;

void LeftTouchInputToGameKeyEventAction_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   LeftTouchInputToGameKeyEventAction_instance = jtemp1.NULL_OBJECT;
}

GameKeyCompleteMotionGestureInputEvent LeftTouchInputToGameKeyEventAction_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((LeftTouchInputToGameKeyEventAction_jclinit(), LeftTouchInputToGameKeyEventAction_instance) == jtemp2.NULL_OBJECT) {
            LeftTouchInputToGameKeyEventAction_instance = (LeftTouchInputToGameKeyEventAction { }).jinit_LeftTouchInputToGameKeyEventAction_0();
        }
        return ((GameKeyCompleteMotionGestureInputEvent)((LeftTouchInputToGameKeyEventAction_jclinit(), LeftTouchInputToGameKeyEventAction_instance)));
}


