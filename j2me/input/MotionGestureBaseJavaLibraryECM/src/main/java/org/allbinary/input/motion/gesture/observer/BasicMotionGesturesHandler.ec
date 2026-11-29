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
import "BasicEventHandler"
import "BaseMotionGestureEventListener"
import "MotionGestureEvent"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class BasicMotionGesturesHandler : BasicEventHandler
{
public:
   BasicMotionGesturesHandler jinit_BasicMotionGesturesHandler_0()
   {
      jinit_BasicEventHandler_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject baseMotionGestureEventListener;
        baseMotionGestureEventListener = ((JObject)(eventListenerInterface));
        ((void (*)(void *, void *))JR_method(baseMotionGestureEventListener, "onMotionGestureEvent"))(baseMotionGestureEventListener, ((MotionGestureEvent)(eventObject)));
   }
};

BasicMotionGesturesHandler BasicMotionGesturesHandler_SINGLETON;

void BasicMotionGesturesHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicMotionGesturesHandler_SINGLETON = (BasicMotionGesturesHandler { }).jinit_BasicMotionGesturesHandler_0();
}

BasicMotionGesturesHandler BasicMotionGesturesHandler_getInstance()
{
        return (BasicMotionGesturesHandler_jclinit(), BasicMotionGesturesHandler_SINGLETON);
}


