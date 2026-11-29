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
import "Processor"
import "SensorFeatureFactory"
import "Features"
import "AccelerometerSensorFactory"
import "NoCompleteMotionGestureInputEventListener"
import "SingleKeyPressGameKeyFromMotionGestureEventListener"

public class AccelerometerSensorUpdateProcessor : Processor
{
public:

   AccelerometerSensorUpdateProcessor jinit_AccelerometerSensorUpdateProcessor_0()
   {
      jinit_Processor_0();
      return this;
   }
   virtual void process()
   {
      Features jtemp1;
      Features jtemp2;
      Features jtemp3;
      AllBinaryOrientationSensor jtemp4;
      AllBinaryOrientationSensor jtemp5;
      AllBinaryOrientationSensor jtemp6;
        SensorFeatureFactory sensorFeatureFactory;
        sensorFeatureFactory = SensorFeatureFactory_getInstance();
        jtemp1 = Features_getInstance();
        if (jtemp1.isFeature(sensorFeatureFactory.ORIENTATION_SENSORS)) {
            jtemp6 = AccelerometerSensorFactory_getInstance();
            jtemp6.setCompleteMotionGestureInputEventListener((SingleKeyPressGameKeyFromMotionGestureEventListener { }).jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0());
        } else if (jtemp2.isFeature(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)) {
            jtemp5 = AccelerometerSensorFactory_getInstance();
            jtemp5.setCompleteMotionGestureInputEventListener((SingleKeyPressGameKeyFromMotionGestureEventListener { }).jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0());
        } else if (jtemp3.isFeature(sensorFeatureFactory.NO_ORIENTATION)) {
            jtemp4 = AccelerometerSensorFactory_getInstance();
            jtemp4.setCompleteMotionGestureInputEventListener(NoCompleteMotionGestureInputEventListener_getInstance());
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Sensor Feature Not Set")));
        }
   }
};


void AccelerometerSensorUpdateProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


