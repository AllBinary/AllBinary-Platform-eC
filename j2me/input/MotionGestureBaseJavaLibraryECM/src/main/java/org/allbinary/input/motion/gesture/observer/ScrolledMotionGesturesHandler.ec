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

public class ScrolledMotionGesturesHandler : BasicEventHandler
{
public:
   ScrolledMotionGesturesHandler jinit_ScrolledMotionGesturesHandler_0()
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
        ((void (*)(void *, void *))JR_method(baseMotionGestureEventListener, "onScrolledMotionGestureEvent"))(baseMotionGestureEventListener, ((MotionGestureEvent)(eventObject)));
   }
};

ScrolledMotionGesturesHandler ScrolledMotionGesturesHandler_SINGLETON;

void ScrolledMotionGesturesHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ScrolledMotionGesturesHandler_SINGLETON = (ScrolledMotionGesturesHandler { }).jinit_ScrolledMotionGesturesHandler_0();
}

ScrolledMotionGesturesHandler ScrolledMotionGesturesHandler_getInstance()
{
        return (ScrolledMotionGesturesHandler_jclinit(), ScrolledMotionGesturesHandler_SINGLETON);
}


