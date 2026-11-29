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
import "AllBinaryEventObjectFactoryInterface"
import "TouchMotionGestureFactory"
import "InputFactory"
import "Input"
import "MotionGestureEvent"
import "MotionGestureInput"
import "AllBinaryEventObject"

public class MotionEventFactory : JObject
{
public:
   JObject source;
   int id;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinaryEventObjectFactoryInterface") || JObject::jimplements(jname);
   }
   MotionEventFactory jinit_MotionEventFactory_2(JObject source, int id)
   {
      TouchMotionGestureFactory jtemp1;
      jinit_JObject_0();
      {
        this.source = source;
        this.id = id;
        jtemp1 = TouchMotionGestureFactory_getInstance();
        MotionEventFactory_index = jtemp1.LAST_MOTION.getId();
      }
      return this;
   }
   virtual AllBinaryEventObject getInstance()
   {
      int jtemp2;
      TouchMotionGestureFactory jtemp3;
        InputFactory inputFactory;
        Input input;
        inputFactory = InputFactory_getInstance();
        jtemp2 = MotionEventFactory_index; MotionEventFactory_index++;
        input = inputFactory.getInstanceById(jtemp2);
        if (input == inputFactory.NO_INPUT) {
            jtemp3 = TouchMotionGestureFactory_getInstance();
            return (MotionGestureEvent { }).jinit_MotionGestureEvent_3(this.source, this.id, ((MotionGestureInput)(jtemp3.NO_MOTION)));
        } else {
            return (MotionGestureEvent { }).jinit_MotionGestureEvent_3(this.source, this.id, ((MotionGestureInput)(input)));
        }
   }
};

int MotionEventFactory_index = 0;

void MotionEventFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


