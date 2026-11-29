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
import "CompleteMotionGestureInputEventListenerInterface"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "CompleteMotionGestureInputEvent"

public class NoCompleteMotionGestureInputEventListener : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CompleteMotionGestureInputEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }
   NoCompleteMotionGestureInputEventListener jinit_NoCompleteMotionGestureInputEventListener_0()
   {
      jinit_JObject_0();
      {
      }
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
   }
};

NoCompleteMotionGestureInputEventListener NoCompleteMotionGestureInputEventListener_instance;

void NoCompleteMotionGestureInputEventListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoCompleteMotionGestureInputEventListener_instance = (NoCompleteMotionGestureInputEventListener { }).jinit_NoCompleteMotionGestureInputEventListener_0();
}

NoCompleteMotionGestureInputEventListener NoCompleteMotionGestureInputEventListener_getInstance()
{
        return (NoCompleteMotionGestureInputEventListener_jclinit(), NoCompleteMotionGestureInputEventListener_instance);
}


