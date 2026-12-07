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

public class DiagonalDownLeftTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent
{
public:
   DiagonalDownLeftTouchInputToGameKeyEventAction jinit_DiagonalDownLeftTouchInputToGameKeyEventAction_0()
   {
      TouchMotionGestureFactory jtemp3;
      PersistentInputMapping jtemp4;
      PlatformInputMappingFactory jtemp5;
      {
        jtemp5 = PlatformInputMappingFactory_getInstance();
        jtemp3 = TouchMotionGestureFactory_getInstance();
        jtemp4 = jtemp5.getPersistentInputMappingInstance();
        jinit_GameKeyCompleteMotionGestureInputEvent_3(JR_lit("Diagonal Down Left Action"), jtemp3.DIAGONAL_DOWN_LEFT, jtemp4.getInputMapping());
      }
      return this;
   }
};

JObject DiagonalDownLeftTouchInputToGameKeyEventAction_instance;

void DiagonalDownLeftTouchInputToGameKeyEventAction_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   DiagonalDownLeftTouchInputToGameKeyEventAction_instance = jtemp1.NULL_OBJECT;
}

GameKeyCompleteMotionGestureInputEvent DiagonalDownLeftTouchInputToGameKeyEventAction_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((DiagonalDownLeftTouchInputToGameKeyEventAction_jclinit(), DiagonalDownLeftTouchInputToGameKeyEventAction_instance) == jtemp2.NULL_OBJECT) {
            DiagonalDownLeftTouchInputToGameKeyEventAction_instance = (DiagonalDownLeftTouchInputToGameKeyEventAction { }).jinit_DiagonalDownLeftTouchInputToGameKeyEventAction_0();
        }
        return ((GameKeyCompleteMotionGestureInputEvent)((DiagonalDownLeftTouchInputToGameKeyEventAction_jclinit(), DiagonalDownLeftTouchInputToGameKeyEventAction_instance)));
}


