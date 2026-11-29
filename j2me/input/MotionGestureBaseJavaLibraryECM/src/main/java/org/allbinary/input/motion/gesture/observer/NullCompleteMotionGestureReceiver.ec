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
import "CompleteMotionGestureListenerInterface"
import "LogUtil"
import "CommonStrings"
import "BasicArrayList"

public class NullCompleteMotionGestureReceiver : JObject
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CompleteMotionGestureListenerInterface") || JObject::jimplements(jname);
   }

   void jfields_NullCompleteMotionGestureReceiver()
   {
    this.logUtil = LogUtil_getInstance();
   }
   NullCompleteMotionGestureReceiver jinit_NullCompleteMotionGestureReceiver_0()
   {
      jinit_JObject_0();
      jfields_NullCompleteMotionGestureReceiver();
      {
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        this.logUtil.putF(JR_lit("Null Gesture Reciever"), this, commonStrings.CONSTRUCTOR);
      }
      return this;
   }
   virtual void onMotionGestureCompleted(BasicArrayList list)
   {
   }
};


void NullCompleteMotionGestureReceiver_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


