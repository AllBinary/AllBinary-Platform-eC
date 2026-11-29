/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MotionEventProcessor"
import "LogUtil"
import "SingleKeyPressGameKeyFromMotionGestureEventListener"
import "CommonStrings"
import "RightTrackballInputToGameKeyEventAction"
import "LeftTrackballInputToGameKeyEventAction"
import "DownTrackballInputToGameKeyEventAction"
import "UpTrackballInputToGameKeyEventAction"
import "MotionEvent"

public class TrackballGameInputMotionEventProcessor : MotionEventProcessor
{
public:
   LogUtil logUtil;
   SingleKeyPressGameKeyFromMotionGestureEventListener listener;
   CommonStrings commonStrings;

   void jfields_TrackballGameInputMotionEventProcessor()
   {
    this.logUtil = LogUtil_getInstance();
    this.listener = (SingleKeyPressGameKeyFromMotionGestureEventListener { }).jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0();
    this.commonStrings = CommonStrings_getInstance();
   }
   TrackballGameInputMotionEventProcessor jinit_TrackballGameInputMotionEventProcessor_0()
   {
      jinit_MotionEventProcessor_0();
      jfields_TrackballGameInputMotionEventProcessor();
      {
      }
      return this;
   }
   virtual void process(MotionEvent motionEvent)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            float x;
            float y;
            x = motionEvent.getX();
            y = motionEvent.getY();
            if (x < 0.0f) {
                this.listener.onCompleteMotionGestureInputEvent(LeftTrackballInputToGameKeyEventAction_getInstance());
            } else if (x > 0.0f) {
                this.listener.onCompleteMotionGestureInputEvent(RightTrackballInputToGameKeyEventAction_getInstance());
            }
            if (y < 0.0f) {
                this.listener.onCompleteMotionGestureInputEvent(UpTrackballInputToGameKeyEventAction_getInstance());
            } else if (y > 0.0f) {
                this.listener.onCompleteMotionGestureInputEvent(DownTrackballInputToGameKeyEventAction_getInstance());
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

TrackballGameInputMotionEventProcessor TrackballGameInputMotionEventProcessor_PROCESSOR;

void TrackballGameInputMotionEventProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TrackballGameInputMotionEventProcessor_PROCESSOR = (TrackballGameInputMotionEventProcessor { }).jinit_TrackballGameInputMotionEventProcessor_0();
}

TrackballGameInputMotionEventProcessor TrackballGameInputMotionEventProcessor_getInstance()
{
        return (TrackballGameInputMotionEventProcessor_jclinit(), TrackballGameInputMotionEventProcessor_PROCESSOR);
}


