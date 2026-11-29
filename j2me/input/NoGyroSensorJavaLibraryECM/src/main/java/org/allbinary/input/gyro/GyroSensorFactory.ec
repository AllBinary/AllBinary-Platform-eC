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
import "NoGyroSensor"

public class GyroSensorFactory : JObject
{
public:

   GyroSensorFactory jinit_GyroSensorFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

AllBinaryOrientationSensor GyroSensorFactory_allBinaryGyroSensor;

void GyroSensorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GyroSensorFactory_allBinaryGyroSensor = (AllBinaryOrientationSensor_jclinit(), AllBinaryOrientationSensor_NULL_ALLBINARY_ORIENTATION_SENSOR);
}

void GyroSensorFactory_init()
{
        GyroSensorFactory_allBinaryGyroSensor = (NoGyroSensor { }).jinit_NoGyroSensor_0();
}

AllBinaryOrientationSensor GyroSensorFactory_getInstance()
{
        return (GyroSensorFactory_jclinit(), GyroSensorFactory_allBinaryGyroSensor);
}


