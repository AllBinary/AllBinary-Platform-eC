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
import "SensorGameUpdateProcessor"

public class SingleSensorGameUpdateProcessor : SensorGameUpdateProcessor
{
public:

   SingleSensorGameUpdateProcessor jinit_SingleSensorGameUpdateProcessor_0()
   {
      jinit_SensorGameUpdateProcessor_0();
      return this;
   }
   virtual void process(JObject anyType)
   {
   }
   virtual void sendNotifications(JObject anyType)
   {
   }
};


void SingleSensorGameUpdateProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


