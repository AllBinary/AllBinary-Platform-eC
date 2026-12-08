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
// package org.allbinary.android.input.motion.api5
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
import "DisplayInfoSingleton"
import "MotionRecognizer"
import "GameInputMotionInfoAPI5"
import "AllMotionRecognizer"
import "ForcedLogUtil"
import "MotionEvent"
import "ScalableListener"

public class GameInputMotionEventProcessorAPI5 : BaseGameInputMotionEventProcessor
{
public:
   LogUtil logUtil;
   DisplayInfoSingleton displayInfo;
   MotionRecognizer * motionRecognizerArray;
   int TOTAL_MINUS_ONE;

   void jfields_GameInputMotionEventProcessorAPI5()
   {
    this.logUtil = LogUtil_getInstance();
    this.displayInfo = DisplayInfoSingleton_getInstance();
   }
   GameInputMotionEventProcessorAPI5 jinit_GameInputMotionEventProcessorAPI5_0()
   {
      GameInputMotionInfoAPI5 jtemp3;
      jinit_BaseGameInputMotionEventProcessor_0();
      jfields_GameInputMotionEventProcessorAPI5();
      {
        int size;
        jtemp3 = GameInputMotionInfoAPI5_getInstance();
        size = jtemp3.MAX_POINTERS;
        this.motionRecognizerArray = ((AllMotionRecognizer *) JR_newArray(sizeof(AllMotionRecognizer), size));
        this.TOTAL_MINUS_ONE = size;
        { int index; for (index = 0; index < size; index++) {
            this.motionRecognizerArray[index] = (AllMotionRecognizer { }).jinit_AllMotionRecognizer_0();
        } }
      }
      return this;
   }
   bool isValid(int pointerId)
   {
        if (pointerId > this.TOTAL_MINUS_ONE) {
            JString message;
            message = JR_lit("Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: ");
            ForcedLogUtil_log(JR_concat(JR_ofString(message), JR_ofInt(pointerId)), this);
            return false;
        } else {
            return true;
        }
   }
   virtual void process(MotionEvent motionEvent)
   {
      MotionRecognizer jtemp4;
      MotionRecognizer jtemp5;
      MotionRecognizer jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            int action;
            int total;
            int totalMinusOne;
            action = motionEvent.getAction();
            total = JR_len(this.motionRecognizerArray);
            if (total > motionEvent.getPointerCount()) {
                total = motionEvent.getPointerCount();
            } else {
                JString message;
                message = JR_lit("Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): ");
                ForcedLogUtil_log(JR_concat(JR_ofString(message), JR_ofObject(motionEvent.getPointerCount())), this);
            }
            totalMinusOne = total - 1;
            if (action == MotionEvent_ACTION_DOWN) {
                { int pointerIndex; for (pointerIndex = totalMinusOne; pointerIndex >= 0; pointerIndex--) {
                    int pointerId;
                    pointerId = motionEvent.getPointerId(pointerIndex);
                    if (this.isValid(pointerId)) {
                        JObject scalableListener;
                        int x;
                        int y;
                        scalableListener = this.displayInfo.getScalableListener();
                        x = ((int) ((motionEvent.getX(pointerIndex) - this.displayInfo.getLeft()) / ((float (*)(void *, float))JR_method(scalableListener, "getRatio"))(scalableListener, this.displayInfo.getRatio())));
                        y = ((int) ((motionEvent.getY(pointerIndex) - this.displayInfo.getTop()) / ((float (*)(void *, float))JR_method(scalableListener, "getRatio"))(scalableListener, this.displayInfo.getRatio())));
                        jtemp6 = this.motionRecognizerArray[pointerId];
                        jtemp6.processStartMotionEvent(x, y, motionEvent.getDeviceId(), 0);
                    }
                } }
            } else if (action == MotionEvent_ACTION_UP || action == MotionEvent_ACTION_CANCEL) {
                { int pointerIndex; for (pointerIndex = totalMinusOne; pointerIndex >= 0; pointerIndex--) {
                    int pointerId;
                    pointerId = motionEvent.getPointerId(pointerIndex);
                    if (this.isValid(pointerId)) {
                        JObject scalableListener;
                        int x;
                        int y;
                        scalableListener = this.displayInfo.getScalableListener();
                        x = ((int) ((motionEvent.getX(pointerIndex) - this.displayInfo.getLeft()) / ((float (*)(void *, float))JR_method(scalableListener, "getRatio"))(scalableListener, this.displayInfo.getRatio())));
                        y = ((int) ((motionEvent.getY(pointerIndex) - this.displayInfo.getTop()) / ((float (*)(void *, float))JR_method(scalableListener, "getRatio"))(scalableListener, this.displayInfo.getRatio())));
                        jtemp5 = this.motionRecognizerArray[pointerId];
                        jtemp5.processEndMotionEvent(x, y, motionEvent.getDeviceId(), 0);
                    }
                } }
            } else if (action == MotionEvent_ACTION_MOVE) {
                { int pointerIndex; for (pointerIndex = totalMinusOne; pointerIndex >= 0; pointerIndex--) {
                    int pointerId;
                    pointerId = motionEvent.getPointerId(pointerIndex);
                    if (this.isValid(pointerId)) {
                        JObject scalableListener;
                        int x;
                        int y;
                        scalableListener = this.displayInfo.getScalableListener();
                        x = ((int) ((motionEvent.getX(pointerIndex) - this.displayInfo.getLeft()) / ((float (*)(void *, float))JR_method(scalableListener, "getRatio"))(scalableListener, this.displayInfo.getRatio())));
                        y = ((int) ((motionEvent.getY(pointerIndex) - this.displayInfo.getTop()) / ((float (*)(void *, float))JR_method(scalableListener, "getRatio"))(scalableListener, this.displayInfo.getRatio())));
                        jtemp4 = this.motionRecognizerArray[pointerId];
                        jtemp4.processDraggedMotionEvent(x, y, motionEvent.getDeviceId(), 0);
                    }
                } }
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

JObject GameInputMotionEventProcessorAPI5_instance;

void GameInputMotionEventProcessorAPI5_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   GameInputMotionEventProcessorAPI5_instance = jtemp1.NULL_OBJECT;
}

GameInputMotionEventProcessorAPI5 GameInputMotionEventProcessorAPI5_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((GameInputMotionEventProcessorAPI5_jclinit(), GameInputMotionEventProcessorAPI5_instance) == jtemp2.NULL_OBJECT) {
            GameInputMotionEventProcessorAPI5_instance = (GameInputMotionEventProcessorAPI5 { }).jinit_GameInputMotionEventProcessorAPI5_0();
        }
        return ((GameInputMotionEventProcessorAPI5)((GameInputMotionEventProcessorAPI5_jclinit(), GameInputMotionEventProcessorAPI5_instance)));
}


