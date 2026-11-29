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
// package org.allbinary.input.motion.gesture.observer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MotionGestureEventListener"
import "LogUtil"
import "CommonStrings"
import "TouchMotionGestureFactory"
import "MotionGestureInput"
import "BasicArrayListD"
import "BasicArrayList"
import "CompleteMotionGestureListenerInterface"
import "ForcedLogUtil"
import "AllBinaryEventObject"
import "MotionGestureEvent"
import "StringMaker"
import "StringUtil"

public class ReleaseControlledMotionGestureListener : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   MotionGestureInput currentMotionGesture;
   bool isMouseGestureOccurring;
   BasicArrayList motionGestureCollection;
   JObject signed_;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MotionGestureEventListener") || !strcmp(jname, "BaseMotionGestureEventListener") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   void jfields_ReleaseControlledMotionGestureListener()
   {
      TouchMotionGestureFactory jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    jtemp1 = TouchMotionGestureFactory_getInstance();
    this.currentMotionGesture = jtemp1.NO_MOTION;
    this.isMouseGestureOccurring = false;
    this.motionGestureCollection = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   ReleaseControlledMotionGestureListener jinit_ReleaseControlledMotionGestureListener_1(JObject signed_)
   {
      jinit_JObject_0();
      jfields_ReleaseControlledMotionGestureListener();
      {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.signed_ = signed_;
      }
      return this;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
        ForcedLogUtil_log(this.commonStrings.NOT_IMPLEMENTED, this);
   }
   virtual void onUpMotionGestureEvent(MotionGestureEvent ev)
   {
        this.onMotionGestureEvent(ev);
   }
   virtual void onDownMotionGestureEvent(MotionGestureEvent ev)
   {
        this.onMotionGestureEvent(ev);
   }
   virtual void onLeftMotionGestureEvent(MotionGestureEvent ev)
   {
        this.onMotionGestureEvent(ev);
   }
   virtual void onRightMotionGestureEvent(MotionGestureEvent ev)
   {
        this.onMotionGestureEvent(ev);
   }
   virtual void onDiagonalDownRightMotionGestureEvent(MotionGestureEvent ev)
   {
        this.onMotionGestureEvent(ev);
   }
   virtual void onDiagonalDownLeftMotionGestureEvent(MotionGestureEvent ev)
   {
        this.onMotionGestureEvent(ev);
   }
   virtual void onDiagonalUpRightMotionGestureEvent(MotionGestureEvent ev)
   {
        this.onMotionGestureEvent(ev);
   }
   virtual void onDiagonalUpLeftMotionGestureEvent(MotionGestureEvent ev)
   {
        this.onMotionGestureEvent(ev);
   }
   virtual void onPressedMotionGestureEvent(MotionGestureEvent ev)
   {
      TouchMotionGestureFactory jtemp2;
        this.isMouseGestureOccurring = true;
        jtemp2 = TouchMotionGestureFactory_getInstance();
        this.currentMotionGesture = jtemp2.NO_MOTION;
        this.onMotionGestureEvent(ev);
   }
   virtual void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
   {
   }
   virtual void released(MotionGestureEvent ev)
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringUtil jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.isMouseGestureOccurring == false) {
                JR_pop(&jtry1); return;
            }
            this.isMouseGestureOccurring = false;
            ((void (*)(void *, void *))JR_method(this.signed_, "onMotionGestureCompleted"))(this.signed_, this.motionGestureCollection);
            this.motionGestureCollection.clear();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = StringUtil_getInstance();
            jtemp5 = (StringMaker { }).jinit_StringMaker_0();
            jtemp4 = jtemp5.append(this.commonStrings.EXCEPTION_LABEL);
            jtemp3 = jtemp4.append(jtemp6.toString1(ev.getMotionGesture()));
            this.logUtil.put(jtemp3.toString(), this, JR_lit("release"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void onMotionGestureEvent(MotionGestureEvent ev)
   {
      TouchMotionGestureFactory jtemp7;
      TouchMotionGestureFactory jtemp8;
        MotionGestureInput motionGestureInput;
        if (this.isMouseGestureOccurring == false) {
            return;
        }
        motionGestureInput = ev.getMotionGesture();
        jtemp7 = TouchMotionGestureFactory_getInstance();
        if (motionGestureInput == jtemp7.PRESSED) {
            this.onPressedMotionGestureEvent(ev);
        } else if (motionGestureInput == jtemp8.RELEASED) {
            this.released(ev);
        } else {
            if (this.currentMotionGesture != motionGestureInput) {
                this.currentMotionGesture = motionGestureInput;
                this.motionGestureCollection.add(ev.getMotionGesture());
            }
        }
   }
};


void ReleaseControlledMotionGestureListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


