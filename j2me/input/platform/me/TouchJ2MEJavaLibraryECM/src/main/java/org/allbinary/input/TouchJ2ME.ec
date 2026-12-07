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
// package org.allbinary.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "AllMotionRecognizer"
import "BasicMotionGesturesHandler"
import "GameMotionGestureListener"
import "MotionGestureReceiveInterfaceFactory"
import "CommonStrings"

//TouchJ2ME
public class TouchJ2ME : JObject
{
public:
   LogUtil logUtil;
   int DEVICE_ID;
   AllMotionRecognizer motionRecognizer;

   void jfields_TouchJ2ME()
   {
    this.logUtil = LogUtil_getInstance();
    this.DEVICE_ID = 0;
    this.motionRecognizer = (AllMotionRecognizer { }).jinit_AllMotionRecognizer_0();
   }
   TouchJ2ME jinit_TouchJ2ME_0()
   {
      MotionGestureRecognizer jtemp1;
      jinit_JObject_0();
      jfields_TouchJ2ME();
      {
        BasicMotionGesturesHandler motionGesturesHandler;
        jtemp1 = this.motionRecognizer.getMotionGestureRecognizer();
        motionGesturesHandler = jtemp1.getMotionGesturesHandler();
        motionGesturesHandler.addListenerInterface((GameMotionGestureListener { }).jinit_GameMotionGestureListener_1(MotionGestureReceiveInterfaceFactory_getInstance()));
      }
      return this;
   }
   virtual void pointerDragged(int x, int y)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, 0);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("pointerDragged"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void pointerPressed(int x, int y)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            this.motionRecognizer.processStartMotionEvent(x, y, this.DEVICE_ID, 0);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("pointerPressed"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void pointerReleased(int x, int y)
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            this.motionRecognizer.processEndMotionEvent(x, y, this.DEVICE_ID, 0);
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("pointerReleased"), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void TouchJ2ME_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


