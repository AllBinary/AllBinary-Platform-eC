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
import "BasicArrayListD"
import "BasicArrayList"
import "CompleteMotionGestureListenerInterface"
import "ForcedLogUtil"
import "AllBinaryEventObject"
import "MotionGestureEvent"
import "StringMaker"
import "StringUtil"
import "MotionGestureInput"
import "TouchMotionGestureFactory"

public class GameMotionGestureListener : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BasicArrayList motionGestureCollection;
   BasicArrayList touchGestureCollection;
   JObject signed_;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MotionGestureEventListener") || !strcmp(jname, "BaseMotionGestureEventListener") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   void jfields_GameMotionGestureListener()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.motionGestureCollection = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.touchGestureCollection = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   GameMotionGestureListener jinit_GameMotionGestureListener_1(JObject signed_)
   {
      jinit_JObject_0();
      jfields_GameMotionGestureListener();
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
        this.touchGestureCollection.add(ev.getMotionGesture());
   }
   virtual void released(MotionGestureEvent ev)
   {
      StringUtil jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.touchGestureCollection.add(ev.getMotionGesture());
            ((void (*)(void *, void *))JR_method(this.signed_, "onMotionGestureCompleted"))(this.signed_, this.touchGestureCollection);
            this.touchGestureCollection.clear();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(this.commonStrings.EXCEPTION_LABEL);
            jtemp1 = StringUtil_getInstance();
            stringBuffer.append(jtemp1.toString1(ev.getMotionGesture()));
            this.logUtil.put(stringBuffer.toString(), this, JR_lit("release"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
   {
   }
   virtual void onMotionGestureEvent(MotionGestureEvent ev)
   {
      TouchMotionGestureFactory jtemp2;
      TouchMotionGestureFactory jtemp3;
      StringUtil jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            MotionGestureInput motionGestureInput;
            motionGestureInput = ev.getMotionGesture();
            jtemp2 = TouchMotionGestureFactory_getInstance();
            if (motionGestureInput == jtemp2.PRESSED) {
                this.onPressedMotionGestureEvent(ev);
            } else if (motionGestureInput == jtemp3.RELEASED) {
                this.released(ev);
            } else {
                this.motionGestureCollection.add(motionGestureInput);
                ((void (*)(void *, void *))JR_method(this.signed_, "onMotionGestureCompleted"))(this.signed_, this.motionGestureCollection);
                this.motionGestureCollection.clear();
                this.touchGestureCollection.clear();
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(this.commonStrings.EXCEPTION_LABEL);
            jtemp4 = StringUtil_getInstance();
            stringBuffer.append(jtemp4.toString1(ev.getMotionGesture()));
            this.logUtil.put(stringBuffer.toString(), this, JR_lit("onMotionGestureEvent"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void GameMotionGestureListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


