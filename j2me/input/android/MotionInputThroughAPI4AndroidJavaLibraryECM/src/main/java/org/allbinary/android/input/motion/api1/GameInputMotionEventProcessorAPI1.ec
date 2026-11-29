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
// package org.allbinary.android.input.motion.api1
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseGameInputMotionEventProcessor"
import "NullUtil"
import "LogUtil"
import "AllMotionRecognizer"
import "MotionRecognizer"
import "MotionEvent"

public class GameInputMotionEventProcessorAPI1 : BaseGameInputMotionEventProcessor
{
public:
   LogUtil logUtil;
   MotionRecognizer motionRecognizer;

   void jfields_GameInputMotionEventProcessorAPI1()
   {
    this.logUtil = LogUtil_getInstance();
    this.motionRecognizer = (AllMotionRecognizer { }).jinit_AllMotionRecognizer_0();
   }
   GameInputMotionEventProcessorAPI1 jinit_GameInputMotionEventProcessorAPI1_0()
   {
      jinit_BaseGameInputMotionEventProcessor_0();
      jfields_GameInputMotionEventProcessorAPI1();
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
            int x;
            int y;
            int action;
            x = ((int) motionEvent.getX());
            y = ((int) motionEvent.getY());
            action = motionEvent.getAction();
            if (action == MotionEvent_ACTION_DOWN) {
                this.motionRecognizer.processStartMotionEvent(x, y, motionEvent.getDeviceId(), 0);
            } else if (action == MotionEvent_ACTION_UP || action == MotionEvent_ACTION_CANCEL) {
                this.motionRecognizer.processEndMotionEvent(x, y, motionEvent.getDeviceId(), 0);
            } else if (action == MotionEvent_ACTION_MOVE) {
                this.motionRecognizer.processDraggedMotionEvent(x, y, motionEvent.getDeviceId(), 0);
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

JObject GameInputMotionEventProcessorAPI1_instance;

void GameInputMotionEventProcessorAPI1_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   GameInputMotionEventProcessorAPI1_instance = jtemp1.NULL_OBJECT;
}

GameInputMotionEventProcessorAPI1 GameInputMotionEventProcessorAPI1_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((GameInputMotionEventProcessorAPI1_jclinit(), GameInputMotionEventProcessorAPI1_instance) == jtemp2.NULL_OBJECT) {
            GameInputMotionEventProcessorAPI1_instance = (GameInputMotionEventProcessorAPI1 { }).jinit_GameInputMotionEventProcessorAPI1_0();
        }
        return ((GameInputMotionEventProcessorAPI1)((GameInputMotionEventProcessorAPI1_jclinit(), GameInputMotionEventProcessorAPI1_instance)));
}


