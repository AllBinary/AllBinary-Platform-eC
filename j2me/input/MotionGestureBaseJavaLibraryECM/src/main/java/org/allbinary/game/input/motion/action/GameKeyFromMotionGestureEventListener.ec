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
import "GameKeyEvent"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "GameKeyCompleteMotionGestureInputEvent"
import "UpGameKeyEventHandler"
import "DownGameKeyEventHandler"
import "CommonStrings"
import "CompleteMotionGestureInputEvent"

public class GameKeyFromMotionGestureEventListener : CompleteMotionGestureInputEventListener
{
public:
   LogUtil logUtil;
   GameKeyEvent previousGameKeyEvent;

   void jfields_GameKeyFromMotionGestureEventListener()
   {
    this.logUtil = LogUtil_getInstance();
    this.previousGameKeyEvent = (GameKeyEvent_jclinit(), GameKeyEvent_NONE);
   }

   GameKeyFromMotionGestureEventListener jinit_GameKeyFromMotionGestureEventListener_0()
   {
      jinit_CompleteMotionGestureInputEventListener_0();
      jfields_GameKeyFromMotionGestureEventListener();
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
      UpGameKeyEventHandler jtemp2;
      DownGameKeyEventHandler jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent;
            GameKeyEvent gameKeyEvent;
            gameKeyCompleteMotionGestureInputEvent = ((GameKeyCompleteMotionGestureInputEvent)(completeMotionGestureInputEvent));
            gameKeyEvent = gameKeyCompleteMotionGestureInputEvent.getGameKeyEvent();
            if (gameKeyEvent != this.previousGameKeyEvent) {
                if (this.previousGameKeyEvent != (GameKeyEvent_jclinit(), GameKeyEvent_NONE)) {
                    jtemp2 = UpGameKeyEventHandler_getInstance();
                    jtemp2.fireEvent(this.previousGameKeyEvent);
                }
                this.previousGameKeyEvent = gameKeyEvent;
                if (gameKeyEvent != null && gameKeyEvent != (GameKeyEvent_jclinit(), GameKeyEvent_NONE)) {
                    jtemp3 = DownGameKeyEventHandler_getInstance();
                    jtemp3.fireEvent(gameKeyEvent);
                }
            }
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


void GameKeyFromMotionGestureEventListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


