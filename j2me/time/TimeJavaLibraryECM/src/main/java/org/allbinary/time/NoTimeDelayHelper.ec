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
import "TimeDelayHelper"

public class NoTimeDelayHelper : TimeDelayHelper
{
public:
   NoTimeDelayHelper jinit_NoTimeDelayHelper_0()
   {
      {
        jinit_TimeDelayHelper_1(0);
      }
      return this;
   }
   virtual bool isTimeTNT()
   {
        return true;
   }
   virtual bool isTimeSinceTNT(int delay)
   {
        return true;
   }
   virtual bool isTime(int64 currentTime)
   {
        return true;
   }
   virtual bool isTimeSince(int delay, int64 currentTime)
   {
        return true;
   }
};

NoTimeDelayHelper NoTimeDelayHelper_SINGLETON;

void NoTimeDelayHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoTimeDelayHelper_SINGLETON = (NoTimeDelayHelper { }).jinit_NoTimeDelayHelper_0();
}


