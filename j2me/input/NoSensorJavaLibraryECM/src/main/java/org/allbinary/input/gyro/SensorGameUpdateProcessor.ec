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
import "NoAllBinarySensor"
import "AllBinarySensor"

public class SensorGameUpdateProcessor : JObject
{
public:
   AllBinarySensor inputSensor;

   void jfields_SensorGameUpdateProcessor()
   {
    this.inputSensor = NoAllBinarySensor_getInstance();
   }

   SensorGameUpdateProcessor jinit_SensorGameUpdateProcessor_0()
   {
      jinit_JObject_0();
      jfields_SensorGameUpdateProcessor();
      return this;
   }
   virtual void setInputSensor(AllBinarySensor inputSensor)
   {
        this.inputSensor = inputSensor;
   }
   virtual AllBinarySensor getInputSensor()
   {
        return this.inputSensor;
   }
   virtual void process(JObject anyType)
   {
   }
   virtual void sendNotifications(JObject anyType)
   {
   }
   virtual bool isAnySensor()
   {
        if (this.inputSensor == NoAllBinarySensor_getInstance()) {
            return false;
        } else {
            return true;
        }
   }
   virtual void setNoSensors()
   {
        this.setInputSensor(NoAllBinarySensor_getInstance());
   }
};


void SensorGameUpdateProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


