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

public class OrientationData : JObject
{
public:
   JString ORIENTATION_SENSOR_INPUT;
   JString ORIENTATION_TYPE;

   void jfields_OrientationData()
   {
    this.ORIENTATION_SENSOR_INPUT = JR_lit("Orientation Sensor Input");
    this.ORIENTATION_TYPE = JR_lit("Orientation Type");
   }
   OrientationData jinit_OrientationData_0()
   {
      jinit_JObject_0();
      jfields_OrientationData();
      {
      }
      return this;
   }
};

OrientationData OrientationData_SINGLETON;

void OrientationData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OrientationData_SINGLETON = (OrientationData { }).jinit_OrientationData_0();
}

OrientationData OrientationData_getInstance()
{
        return (OrientationData_jclinit(), OrientationData_SINGLETON);
}


