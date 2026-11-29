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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ProcessPaintable"
import "CompleteMotionGestureInputEventListenerInterface"
import "LogUtil"
import "CommonStrings"
import "InputMappingInterface"
import "TouchButtonsMappingPaintable"
import "TimeDelayHelper"
import "CompleteMotionGestureInputEventHandler"
import "BasicColor"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "TouchMotionGestureFactory"
import "GameKeyCompleteMotionGestureInputEvent"
import "GameKey"
import "MotionGestureInput"
import "StringMaker"
import "StringUtil"
import "CompleteMotionGestureInputEvent"

public class TouchButtonsPaintableComposite : ProcessPaintable
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject inputMappingInterface;
   TouchButtonsMappingPaintable touchButtonsPaintable;
   TimeDelayHelper timeHelper;
   bool released;
   JString METHOD_NAME;
   JString RELEASE;
   JString FAST_REPEAT;
   JString IGNORE;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CompleteMotionGestureInputEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || ProcessPaintable::jimplements(jname);
   }

   void jfields_TouchButtonsPaintableComposite()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.timeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(250);
    this.released = true;
    this.METHOD_NAME = JR_lit("onCompleteMotionGestureInputEvent");
    this.RELEASE = JR_lit("Ignoring: MotionGestureInput Release");
    this.FAST_REPEAT = JR_lit("Ignoring: MotionGestureInput Repeated To Quickly");
    this.IGNORE = JR_lit("Ignoring: Until Released");
   }
   TouchButtonsPaintableComposite jinit_TouchButtonsPaintableComposite_2(JObject inputMappingInterface, BasicColor basicColor)
   {
      CompleteMotionGestureInputEventHandler jtemp1;
      jinit_ProcessPaintable_0();
      jfields_TouchButtonsPaintableComposite();
      {
        this.inputMappingInterface = inputMappingInterface;
        jtemp1 = CompleteMotionGestureInputEventHandler_getInstance();
        jtemp1.addListenerInterface(this);
        this.touchButtonsPaintable = (TouchButtonsMappingPaintable { }).jinit_TouchButtonsMappingPaintable_1(basicColor);
      }
      return this;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp2;
        jtemp2 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp2.PERFORMANCE_MESSAGE, this);
   }
   virtual void onCompleteMotionGestureInputEvent(CompleteMotionGestureInputEvent completeMotionGestureInputEvent)
   {
      TouchMotionGestureFactory jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringUtil jtemp9;
      StringUtil jtemp10;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TouchMotionGestureFactory touchMotionGestureFactory;
            GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent;
            GameKey gameKey;
            MotionGestureInput motionGestureInput;
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("onCompleteMotionGestureInputEvent"));
            touchMotionGestureFactory = TouchMotionGestureFactory_getInstance();
            gameKeyCompleteMotionGestureInputEvent = ((GameKeyCompleteMotionGestureInputEvent)(completeMotionGestureInputEvent));
            gameKey = gameKeyCompleteMotionGestureInputEvent.getGameKey();
            motionGestureInput = completeMotionGestureInputEvent.getMotionGestureInput();
            if (motionGestureInput == touchMotionGestureFactory.RELEASED) {
                this.logUtil.putF(this.RELEASE, this, this.METHOD_NAME);
                this.released = true;
                JR_pop(&jtry1); return;
            }
            jtemp3 = TouchMotionGestureFactory_getInstance();
            if (motionGestureInput == jtemp3.NO_MOTION && !this.timeHelper.isTimeTNT()) {
                this.logUtil.putF(this.FAST_REPEAT, this, this.METHOD_NAME);
                JR_pop(&jtry1); return;
            }
            if (!this.released) {
                this.logUtil.putF(this.IGNORE, this, this.METHOD_NAME);
                JR_pop(&jtry1); return;
            }
            this.released = false;
            jtemp9 = StringUtil_getInstance();
            jtemp8 = (StringMaker { }).jinit_StringMaker_0();
            jtemp7 = jtemp8.append(JR_lit("GameKey: "));
            jtemp10 = StringUtil_getInstance();
            jtemp6 = jtemp7.append(jtemp9.toString1(gameKey));
            jtemp5 = jtemp6.append(JR_lit(" MotionGestureInput: "));
            jtemp4 = jtemp5.append(jtemp10.toString1(motionGestureInput));
            this.logUtil.putF(jtemp4.toString(), this, this.METHOD_NAME);
            ((void (*)(void *, void *, void *))JR_method(this.inputMappingInterface, "processInputMapping"))(this.inputMappingInterface, gameKey, motionGestureInput);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.METHOD_NAME, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void process()
   {
      CompleteMotionGestureInputEventHandler jtemp11;
        jtemp11 = CompleteMotionGestureInputEventHandler_getInstance();
        jtemp11.removeListener(this);
   }
};


void TouchButtonsPaintableComposite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


