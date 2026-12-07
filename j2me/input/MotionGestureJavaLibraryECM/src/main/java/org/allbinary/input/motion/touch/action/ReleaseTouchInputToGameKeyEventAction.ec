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
import "GameKeyFactory"
import "GameKey"
import "TouchMotionGestureFactory"
import "PlatformInputMappingFactory"
import "GameKeyEventFactory"
import "CommonStrings"

public class ReleaseTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent
{
public:
   GameKey NONE;

   void jfields_ReleaseTouchInputToGameKeyEventAction()
   {
      GameKeyFactory jtemp3;
    jtemp3 = GameKeyFactory_getInstance();
    this.NONE = jtemp3.NONE;
   }
   ReleaseTouchInputToGameKeyEventAction jinit_ReleaseTouchInputToGameKeyEventAction_0()
   {
      TouchMotionGestureFactory jtemp4;
      PersistentInputMapping jtemp5;
      PlatformInputMappingFactory jtemp6;
      GameKeyEventFactory jtemp7;
      {
        jtemp6 = PlatformInputMappingFactory_getInstance();
        jtemp4 = TouchMotionGestureFactory_getInstance();
        jtemp5 = jtemp6.getPersistentInputMappingInstance();
        jinit_GameKeyCompleteMotionGestureInputEvent_3(JR_lit("Release Action"), jtemp4.RELEASED, jtemp5.getInputMapping());
        jfields_ReleaseTouchInputToGameKeyEventAction();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.setGameKey(this.NONE);
            jtemp7 = GameKeyEventFactory_getInstance();
            this.setGameKeyEvent(jtemp7.getInstanceForInput(this, this.NONE));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual void update()
   {
   }
};

JObject ReleaseTouchInputToGameKeyEventAction_instance;

void ReleaseTouchInputToGameKeyEventAction_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   ReleaseTouchInputToGameKeyEventAction_instance = jtemp1.NULL_OBJECT;
}

GameKeyCompleteMotionGestureInputEvent ReleaseTouchInputToGameKeyEventAction_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((ReleaseTouchInputToGameKeyEventAction_jclinit(), ReleaseTouchInputToGameKeyEventAction_instance) == jtemp2.NULL_OBJECT) {
            ReleaseTouchInputToGameKeyEventAction_instance = (ReleaseTouchInputToGameKeyEventAction { }).jinit_ReleaseTouchInputToGameKeyEventAction_0();
        }
        return ((GameKeyCompleteMotionGestureInputEvent)((ReleaseTouchInputToGameKeyEventAction_jclinit(), ReleaseTouchInputToGameKeyEventAction_instance)));
}


