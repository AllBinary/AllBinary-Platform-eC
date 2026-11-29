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
// package org.allbinary.business.time
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class TimeData : JObject
{
public:
   JString NAME;
   JString START;
   JString END;

   void jfields_TimeData()
   {
    this.NAME = JR_lit("TIME_NAME");
    this.START = JR_lit("TIME_START");
    this.END = JR_lit("TIME_END");
   }
   TimeData jinit_TimeData_0()
   {
      jinit_JObject_0();
      jfields_TimeData();
      {
      }
      return this;
   }
};

TimeData TimeData_instance;

void TimeData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TimeData_instance = (TimeData { }).jinit_TimeData_0();
}

TimeData TimeData_getInstance()
{
        return (TimeData_jclinit(), TimeData_instance);
}


