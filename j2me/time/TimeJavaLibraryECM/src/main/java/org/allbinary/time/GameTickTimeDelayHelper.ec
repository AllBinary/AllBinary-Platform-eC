/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

public class GameTickTimeDelayHelper : JObject
{
public:
   int64 timeDelta;
   int64 startTime;
   int64 lastStartTime;
   GameTickTimeDelayHelper jinit_GameTickTimeDelayHelper_1(int64 startTime)
   {
      jinit_JObject_0();
      {
        this.startTime = startTime;
        this.lastStartTime = 0LL;
      }
      return this;
   }
   virtual int64 setStartTime()
   {
        this.startTime = JR_currentTimeMillis();
        return this.startTime;
   }
   virtual void loop()
   {
        if (this.lastStartTime == (Long_jclinit(), Long_MIN_VALUE)) {
            this.timeDelta = 0LL;
        } else {
            this.timeDelta = JR_currentTimeMillis() - this.lastStartTime;
        }
   }
   virtual int64 getTimeFromStart()
   {
        return this.startTime - this.lastStartTime;
   }
};


void GameTickTimeDelayHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


