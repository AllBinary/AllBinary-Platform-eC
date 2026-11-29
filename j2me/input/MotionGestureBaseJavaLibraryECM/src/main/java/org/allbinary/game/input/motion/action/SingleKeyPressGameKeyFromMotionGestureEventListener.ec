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
// package org.allbinary.game.input.motion.action
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CompleteMotionGestureInputEventListener"
import "LogUtil"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "GameKeyCompleteMotionGestureInputEvent"
import "GameKeyEvent"
import "PressGameKeyEventHandler"
import "CommonStrings"
import "CompleteMotionGestureInputEvent"

public class SingleKeyPressGameKeyFromMotionGestureEventListener : CompleteMotionGestureInputEventListener
{
public:
   LogUtil logUtil;

   void jfields_SingleKeyPressGameKeyFromMotionGestureEventListener()
   {
    this.logUtil = LogUtil_getInstance();
   }

   SingleKeyPressGameKeyFromMotionGestureEventListener jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0()
   {
      jinit_CompleteMotionGestureInputEventListener_0();
      jfields_SingleKeyPressGameKeyFromMotionGestureEventListener();
      return this;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp1;
        jtemp1 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp1.PERFORMANCE_MESSAGE, this);
   }
   virtual void onCompleteMotionGestureInputEvent(CompleteMotionGestureInputEvent completeMotionGestureInputEvent)
   {
      PressGameKeyEventHandler jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent;
            GameKeyEvent gameKeyEvent;
            gameKeyCompleteMotionGestureInputEvent = ((GameKeyCompleteMotionGestureInputEvent)(completeMotionGestureInputEvent));
            gameKeyEvent = gameKeyCompleteMotionGestureInputEvent.getGameKeyEvent();
            jtemp2 = PressGameKeyEventHandler_getInstance();
            jtemp2.fireEvent(gameKeyEvent);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("onCompleteMotionGestureInputEvent"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void SingleKeyPressGameKeyFromMotionGestureEventListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


