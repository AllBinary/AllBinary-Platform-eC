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
import "AllBinaryOrientationSensor"
import "AllBinarySensorListener"
import "Orientation"

public class NoGyroSensor : AllBinaryOrientationSensor
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinarySensorListener") || AllBinaryOrientationSensor::jimplements(jname);
   }
   NoGyroSensor jinit_NoGyroSensor_0()
   {
      jinit_AllBinaryOrientationSensor_0();
      {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
      }
      return this;
   }
   virtual Orientation getOrientation()
   {
        return (Orientation_jclinit(), Orientation_NONE);
   }
   virtual void onSensorChange()
   {
   }
};


void NoGyroSensor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


