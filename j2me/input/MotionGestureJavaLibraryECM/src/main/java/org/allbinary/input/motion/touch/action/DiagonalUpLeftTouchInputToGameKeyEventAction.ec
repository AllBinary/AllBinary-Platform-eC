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

public class DiagonalUpLeftTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent
{
public:
   DiagonalUpLeftTouchInputToGameKeyEventAction jinit_DiagonalUpLeftTouchInputToGameKeyEventAction_0()
   {
      TouchMotionGestureFactory jtemp3;
      PersistentInputMapping jtemp4;
      PlatformInputMappingFactory jtemp5;
      {
        jtemp5 = PlatformInputMappingFactory_getInstance();
        jtemp3 = TouchMotionGestureFactory_getInstance();
        jtemp4 = jtemp5.getPersistentInputMappingInstance();
        jinit_GameKeyCompleteMotionGestureInputEvent_3(JR_lit("Diagonal Up Left Action"), jtemp3.DIAGONAL_UP_LEFT, jtemp4.getInputMapping());
      }
      return this;
   }
};

JObject DiagonalUpLeftTouchInputToGameKeyEventAction_instance;

void DiagonalUpLeftTouchInputToGameKeyEventAction_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   DiagonalUpLeftTouchInputToGameKeyEventAction_instance = jtemp1.NULL_OBJECT;
}

GameKeyCompleteMotionGestureInputEvent DiagonalUpLeftTouchInputToGameKeyEventAction_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((DiagonalUpLeftTouchInputToGameKeyEventAction_jclinit(), DiagonalUpLeftTouchInputToGameKeyEventAction_instance) == jtemp2.NULL_OBJECT) {
            DiagonalUpLeftTouchInputToGameKeyEventAction_instance = (DiagonalUpLeftTouchInputToGameKeyEventAction { }).jinit_DiagonalUpLeftTouchInputToGameKeyEventAction_0();
        }
        return ((GameKeyCompleteMotionGestureInputEvent)((DiagonalUpLeftTouchInputToGameKeyEventAction_jclinit(), DiagonalUpLeftTouchInputToGameKeyEventAction_instance)));
}


