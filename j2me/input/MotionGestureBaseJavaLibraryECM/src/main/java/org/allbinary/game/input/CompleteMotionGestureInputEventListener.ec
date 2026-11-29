// Generated Code Do Not Modify
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CompleteMotionGestureInputEventListenerInterface"
import "AllBinaryEventObject"
import "CompleteMotionGestureInputEvent"

public class CompleteMotionGestureInputEventListener : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CompleteMotionGestureInputEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   CompleteMotionGestureInputEventListener jinit_CompleteMotionGestureInputEventListener_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
   }
   virtual void onCompleteMotionGestureInputEvent(CompleteMotionGestureInputEvent completeMotionGestureInputEvent)
   {
   }
};


void CompleteMotionGestureInputEventListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


