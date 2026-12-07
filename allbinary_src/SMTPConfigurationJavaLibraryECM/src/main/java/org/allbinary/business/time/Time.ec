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

public class Time : JObject
{
public:
   Long timeLong;
   Time jinit_Time_1_String(JString time)
   {
      jinit_JObject_0();
      {
        this.timeLong = (Long { }).jinit_Long_1_String(time);
      }
      return this;
   }
   Time jinit_Time_1_long(int64 time)
   {
      jinit_JObject_0();
      {
        this.timeLong = (Long { }).jinit_Long_1(time);
      }
      return this;
   }
   virtual Long getLong()
   {
        return this.timeLong;
   }
   virtual int64 getlong()
   {
        return this.timeLong.longValue();
   }
   virtual JString toString()
   {
      Long jtemp1;
        jtemp1 = this.getLong();
        return jtemp1.toString();
   }
};


void Time_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


