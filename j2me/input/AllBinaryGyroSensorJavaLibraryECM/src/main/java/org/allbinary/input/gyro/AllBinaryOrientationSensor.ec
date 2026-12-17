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
// package org.allbinary.input.gyro
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinarySensor"
import "PrimitiveFloatUtil"
import "NoCompleteMotionGestureInputEventListener"
import "CompleteMotionGestureInputEventListenerInterface"
import "Orientation"

public class AllBinaryOrientationSensor : AllBinarySensor
{
public:
   float * sensorDataFloatArray;
   JObject listener;

   void jfields_AllBinaryOrientationSensor()
   {
    this.sensorDataFloatArray = (void *)(PrimitiveFloatUtil_getArrayInstance());
    this.listener = NoCompleteMotionGestureInputEventListener_getInstance();
   }
   virtual void setCompleteMotionGestureInputEventListener(JObject completeMotionGestureInputEventListenerInterface)
   {
        this.listener = completeMotionGestureInputEventListenerInterface;
   }
   AllBinaryOrientationSensor jinit_AllBinaryOrientationSensor_0()
   {
      jinit_AllBinarySensor_0();
      jfields_AllBinaryOrientationSensor();
      {
      }
      return this;
   }
   virtual Orientation getOrientation()
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
};

AllBinaryOrientationSensor AllBinaryOrientationSensor_NULL_ALLBINARY_ORIENTATION_SENSOR;

void AllBinaryOrientationSensor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AllBinaryOrientationSensor_NULL_ALLBINARY_ORIENTATION_SENSOR = (AllBinaryOrientationSensor { }).jinit_AllBinaryOrientationSensor_0();
}


