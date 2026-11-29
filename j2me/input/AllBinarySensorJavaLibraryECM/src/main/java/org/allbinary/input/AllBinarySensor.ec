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
import "AllBinarySensorListener"
import "LogUtil"
import "CommonStrings"
import "ForcedLogUtil"

public class AllBinarySensor : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinarySensorListener") || JObject::jimplements(jname);
   }

   void jfields_AllBinarySensor()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   AllBinarySensor jinit_AllBinarySensor_0()
   {
      jinit_JObject_0();
      jfields_AllBinarySensor();
      {
      }
      return this;
   }
   virtual void init()
   {
   }
   virtual void update()
   {
   }
   virtual int getId()
   {
        return AllBinarySensor_getMax();
   }
   virtual void shutdown()
   {
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("shutdown"));
   }
   virtual void onSensorChange()
   {
        ForcedLogUtil_log(this.commonStrings.NOT_IMPLEMENTED, this);
   }
};

AllBinarySensor AllBinarySensor_NULL_ALLBINARY_SENSOR;
int AllBinarySensor_max = 100;

void AllBinarySensor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AllBinarySensor_NULL_ALLBINARY_SENSOR = (AllBinarySensor { }).jinit_AllBinarySensor_0();
}

void AllBinarySensor_setMax(int max)
{
        AllBinarySensor_max = max;
}

int AllBinarySensor_getMax()
{
        return AllBinarySensor_max;
}


