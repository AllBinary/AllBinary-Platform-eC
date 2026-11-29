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
import "Features"
import "SensorFeatureFactory"
import "NoGyroSensor"
import "Orientation"

public class OrientationToGameKeyEvent : JObject
{
public:
   AllBinaryOrientationSensor allBinaryGyroSensor;
   int MIN;

   void jfields_OrientationToGameKeyEvent()
   {
    this.MIN = 15;
   }
   OrientationToGameKeyEvent jinit_OrientationToGameKeyEvent_0()
   {
      Features jtemp1;
      SensorFeatureFactory jtemp2;
      jinit_JObject_0();
      jfields_OrientationToGameKeyEvent();
      {
        jtemp2 = SensorFeatureFactory_getInstance();
        jtemp1 = Features_getInstance();
        if (jtemp1.isFeature(jtemp2.NO_ORIENTATION)) {
            this.allBinaryGyroSensor = (NoGyroSensor { }).jinit_NoGyroSensor_0();
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Such Feature")));
        }
      }
      return this;
   }
   virtual void setAllBinaryGyroSensor(AllBinaryOrientationSensor allBinaryGyroSensor)
   {
        this.allBinaryGyroSensor = allBinaryGyroSensor;
   }
   virtual AllBinaryOrientationSensor getAllBinaryGyroSensor()
   {
        return this.allBinaryGyroSensor;
   }
   virtual void process()
   {
   }
   void updateGameKeyEvents(Orientation orientation, int yaw, int pitch, int roll)
   {
   }
};


void OrientationToGameKeyEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


