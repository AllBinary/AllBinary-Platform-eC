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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "CompleteMotionGestureInputInterface"
import "LogUtil"
import "StringUtil"
import "TouchMotionGestureFactory"
import "MotionGestureInput"
import "CommonStrings"

public class CompleteMotionGestureInputEvent : AllBinaryEventObject
{
public:
   LogUtil logUtil;
   JString name;
   MotionGestureInput motionGestureInput;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CompleteMotionGestureInputInterface") || !strcmp(jname, "NamedInterface") || AllBinaryEventObject::jimplements(jname);
   }

   void jfields_CompleteMotionGestureInputEvent()
   {
      StringUtil jtemp1;
      TouchMotionGestureFactory jtemp2;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = StringUtil_getInstance();
    this.name = jtemp1.EMPTY_STRING;
    jtemp2 = TouchMotionGestureFactory_getInstance();
    this.motionGestureInput = jtemp2.NO_MOTION;
   }
   CompleteMotionGestureInputEvent jinit_CompleteMotionGestureInputEvent_2(JString name, MotionGestureInput motionGestureInput)
   {
      {
        jinit_AllBinaryEventObject_1(motionGestureInput);
        jfields_CompleteMotionGestureInputEvent();
        this.setName(name);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.setMotionGestureInput(motionGestureInput);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("InputToGameKeyEventAction"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setMotionGestureInput(MotionGestureInput motionGestureInput)
   {
        this.motionGestureInput = motionGestureInput;
   }
   virtual MotionGestureInput getMotionGestureInput()
   {
        return this.motionGestureInput;
   }
};


void CompleteMotionGestureInputEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


