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
// package org.allbinary.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "LogUtil"
import "CommonStrings"
import "GyroSensorFactory"
import "AccelerometerSensorFactory"
import "BasicArrayListD"
import "BasicArrayList"

public class AllBinarySensorManager : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString ORIENTATION_SENSOR_INPUT;
   JString ORIENTATION_TYPE;
   BasicArrayList list;

   void jfields_AllBinarySensorManager()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.ORIENTATION_SENSOR_INPUT = JR_lit("Orientation Sensor Input");
    this.ORIENTATION_TYPE = JR_lit("Orientation Type");
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   AllBinarySensorManager jinit_AllBinarySensorManager_0()
   {
      jinit_JObject_0();
      jfields_AllBinarySensorManager();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            GyroSensorFactory_init();
            AccelerometerSensorFactory_init();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual void init()
   {
   }
   virtual BasicArrayList getSensorNamesList()
   {
        return this.list;
   }
   virtual void shutdown()
   {
   }
};

JObject AllBinarySensorManager_instance;

void AllBinarySensorManager_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   AllBinarySensorManager_instance = jtemp1.NULL_OBJECT;
}

AllBinarySensorManager AllBinarySensorManager_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((AllBinarySensorManager_jclinit(), AllBinarySensorManager_instance) == jtemp2.NULL_OBJECT) {
            AllBinarySensorManager_instance = (AllBinarySensorManager { }).jinit_AllBinarySensorManager_0();
        }
        return ((AllBinarySensorManager)((AllBinarySensorManager_jclinit(), AllBinarySensorManager_instance)));
}


