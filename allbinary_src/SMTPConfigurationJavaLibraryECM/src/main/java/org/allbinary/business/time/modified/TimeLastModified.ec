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
// package org.allbinary.business.time.modified
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Time"

public class TimeLastModified : Time
{
public:
   TimeLastModified jinit_TimeLastModified_1_String(JString time)
   {
      {
        jinit_Time_1_String(Long_parseLong(time));
      }
      return this;
   }
   TimeLastModified jinit_TimeLastModified_1_long(int64 time)
   {
      {
        jinit_Time_1_long(time);
      }
      return this;
   }
};


void TimeLastModified_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


