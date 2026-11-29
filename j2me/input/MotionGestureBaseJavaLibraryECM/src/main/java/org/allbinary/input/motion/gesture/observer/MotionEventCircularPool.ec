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
import "TouchMotionGestureFactory"
import "AllBinaryEventCircularPool"
import "InputFactory"
import "MotionEventFactory"
import "MotionGestureEvent"
import "MotionGestureInput"

public class MotionEventCircularPool : JObject
{
public:
   int MIN;
   AllBinaryEventCircularPool eventPool;

   void jfields_MotionEventCircularPool()
   {
      TouchMotionGestureFactory jtemp1;
      InputFactory jtemp2;
    jtemp1 = TouchMotionGestureFactory_getInstance();
    this.MIN = jtemp1.LAST_MOTION.getId();
    jtemp2 = InputFactory_getInstance();
    this.eventPool = (AllBinaryEventCircularPool { }).jinit_AllBinaryEventCircularPool_1((jtemp2.MAX - 1) - this.MIN);
   }
   MotionEventCircularPool jinit_MotionEventCircularPool_1(int id)
   {
      jinit_JObject_0();
      jfields_MotionEventCircularPool();
      {
        this.eventPool.initAllBinaryEventCircularPool((MotionEventFactory { }).jinit_MotionEventFactory_2(this.eventPool, id));
      }
      return this;
   }
   virtual MotionGestureEvent getInstance1(MotionGestureInput motionGestureInput)
   {
        return ((MotionGestureEvent)(this.eventPool.getInstance1(motionGestureInput.getId() - this.MIN)));
   }
};


void MotionEventCircularPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

MotionEventCircularPool MotionEventCircularPool_createPool(int id)
{
        return (MotionEventCircularPool { }).jinit_MotionEventCircularPool_1(id);
}


