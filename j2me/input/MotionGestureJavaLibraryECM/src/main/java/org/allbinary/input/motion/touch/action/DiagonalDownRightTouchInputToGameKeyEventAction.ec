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

public class DiagonalDownRightTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent
{
public:
   DiagonalDownRightTouchInputToGameKeyEventAction jinit_DiagonalDownRightTouchInputToGameKeyEventAction_0()
   {
      TouchMotionGestureFactory jtemp3;
      PersistentInputMapping jtemp4;
      PlatformInputMappingFactory jtemp5;
      {
        jtemp5 = PlatformInputMappingFactory_getInstance();
        jtemp3 = TouchMotionGestureFactory_getInstance();
        jtemp4 = jtemp5.getPersistentInputMappingInstance();
        jinit_GameKeyCompleteMotionGestureInputEvent_3(JR_lit("Diagonal Down Right Action"), jtemp3.DIAGONAL_DOWN_RIGHT, jtemp4.getInputMapping());
      }
      return this;
   }
};

JObject DiagonalDownRightTouchInputToGameKeyEventAction_instance;

void DiagonalDownRightTouchInputToGameKeyEventAction_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   DiagonalDownRightTouchInputToGameKeyEventAction_instance = jtemp1.NULL_OBJECT;
}

GameKeyCompleteMotionGestureInputEvent DiagonalDownRightTouchInputToGameKeyEventAction_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((DiagonalDownRightTouchInputToGameKeyEventAction_jclinit(), DiagonalDownRightTouchInputToGameKeyEventAction_instance) == jtemp2.NULL_OBJECT) {
            DiagonalDownRightTouchInputToGameKeyEventAction_instance = (DiagonalDownRightTouchInputToGameKeyEventAction { }).jinit_DiagonalDownRightTouchInputToGameKeyEventAction_0();
        }
        return ((GameKeyCompleteMotionGestureInputEvent)((DiagonalDownRightTouchInputToGameKeyEventAction_jclinit(), DiagonalDownRightTouchInputToGameKeyEventAction_instance)));
}


