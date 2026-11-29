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
// package org.allbinary.input.accelerometer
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
import "NoAccelerometerSensor"

public class AccelerometerSensorFactory : JObject
{
public:

   AccelerometerSensorFactory jinit_AccelerometerSensorFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

AllBinaryOrientationSensor AccelerometerSensorFactory_allBinaryAccelerometerSensor;

void AccelerometerSensorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AccelerometerSensorFactory_allBinaryAccelerometerSensor = (AllBinaryOrientationSensor_jclinit(), AllBinaryOrientationSensor_NULL_ALLBINARY_ORIENTATION_SENSOR);
}

void AccelerometerSensorFactory_init()
{
        Features features;
        SensorFeatureFactory sensorFeatureFactory;
        features = Features_getInstance();
        sensorFeatureFactory = SensorFeatureFactory_getInstance();
        if (features.isFeature(sensorFeatureFactory.ORIENTATION_SENSORS)) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Orientation Sensors")));
        } else if (features.isFeature(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Simulation Sensors")));
        } else if (features.isFeature(sensorFeatureFactory.NO_ORIENTATION)) {
            AccelerometerSensorFactory_allBinaryAccelerometerSensor = (NoAccelerometerSensor { }).jinit_NoAccelerometerSensor_0();
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Such SensorFeature")));
        }
}

AllBinaryOrientationSensor AccelerometerSensorFactory_getInstance()
{
        return (AccelerometerSensorFactory_jclinit(), AccelerometerSensorFactory_allBinaryAccelerometerSensor);
}


