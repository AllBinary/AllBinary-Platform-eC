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
// package org.allbinary.time
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Calendar"
import "Date"

//ActualPlatform
public class TimeStampUtil : JObject
{
public:
   TimeStampUtil jinit_TimeStampUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JString getAsString()
   {
        Calendar calendar;
        Date date;
        calendar = Calendar_getInstance();
        date = calendar.getTime();
        return date.toString();
   }
};

TimeStampUtil TimeStampUtil_instance;

void TimeStampUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TimeStampUtil_instance = (TimeStampUtil { }).jinit_TimeStampUtil_0();
}

TimeStampUtil TimeStampUtil_getInstance()
{
        return (TimeStampUtil_jclinit(), TimeStampUtil_instance);
}


