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
// package org.allbinary.game.configuration.feature
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SensorFeature"

public class SensorFeatureFactory : JObject
{
public:
   SensorFeature NO_ORIENTATION;
   SensorFeature ORIENTATION_SENSORS;
   SensorFeature SIMULATED_ORIENTATION_SENSORS;
   SensorFeature YAW;
   SensorFeature YAW_MINUS_RIGHT_PLUS_LEFT;
   SensorFeature YAW_MINUS_LEFT_PLUS_RIGHT;
   SensorFeature PITCH;
   SensorFeature ROLL;

   void jfields_SensorFeatureFactory()
   {
    this.NO_ORIENTATION = (SensorFeature { }).jinit_SensorFeature_1(JR_lit("No Orientation"));
    this.ORIENTATION_SENSORS = (SensorFeature { }).jinit_SensorFeature_1(JR_lit("Orientation Sensors"));
    this.SIMULATED_ORIENTATION_SENSORS = (SensorFeature { }).jinit_SensorFeature_1(JR_lit("Simulated Orientation Sensors"));
    this.YAW = (SensorFeature { }).jinit_SensorFeature_1(JR_lit("Yaw"));
    this.YAW_MINUS_RIGHT_PLUS_LEFT = (SensorFeature { }).jinit_SensorFeature_1(JR_lit("Yaw -Right +Left"));
    this.YAW_MINUS_LEFT_PLUS_RIGHT = (SensorFeature { }).jinit_SensorFeature_1(JR_lit("Yaw -Left +Right "));
    this.PITCH = (SensorFeature { }).jinit_SensorFeature_1(JR_lit("Pitch"));
    this.ROLL = (SensorFeature { }).jinit_SensorFeature_1(JR_lit("Roll"));
   }
   SensorFeatureFactory jinit_SensorFeatureFactory_0()
   {
      jinit_JObject_0();
      jfields_SensorFeatureFactory();
      {
      }
      return this;
   }
};

SensorFeatureFactory SensorFeatureFactory_instance;

void SensorFeatureFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SensorFeatureFactory_instance = (SensorFeatureFactory { }).jinit_SensorFeatureFactory_0();
}

SensorFeatureFactory SensorFeatureFactory_getInstance()
{
        return (SensorFeatureFactory_jclinit(), SensorFeatureFactory_instance);
}


