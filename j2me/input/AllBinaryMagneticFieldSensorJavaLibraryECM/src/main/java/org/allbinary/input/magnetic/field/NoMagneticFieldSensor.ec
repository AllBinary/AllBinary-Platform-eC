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
// package org.allbinary.input.magnetic.field
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryMagneticFieldSensor"
import "AllBinarySensorListener"
import "Orientation"

public class NoMagneticFieldSensor : AllBinaryMagneticFieldSensor
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinarySensorListener") || AllBinaryMagneticFieldSensor::jimplements(jname);
   }

   NoMagneticFieldSensor jinit_NoMagneticFieldSensor_0()
   {
      jinit_AllBinaryMagneticFieldSensor_0();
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


void NoMagneticFieldSensor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


