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
import "StringUtil"
import "CommonLabels"
import "StringMaker"

public class TimeDelayHelper : JObject
{
public:
   int64 startTime;
   int64 elapsedTimeAtPause;
   int delay;

   void jfields_TimeDelayHelper()
   {
    this.startTime = ((int64) (-1));
    this.elapsedTimeAtPause = (Long_jclinit(), Long_MIN_VALUE);
   }
   TimeDelayHelper jinit_TimeDelayHelper_1(int delay)
   {
      jinit_JObject_0();
      jfields_TimeDelayHelper();
      {
        this.delay = delay;
        this.setStartTimeTNT();
      }
      return this;
   }
   virtual bool isTimeTNT()
   {
        int64 currentTime;
        currentTime = JR_currentTimeMillis();
        if (currentTime - this.startTime > ((int64) this.delay)) {
            this.startTime = currentTime;
            return true;
        }
        return false;
   }
   virtual bool isTimeSinceTNT(int delay)
   {
        int64 currentTime;
        currentTime = JR_currentTimeMillis();
        if (currentTime - this.startTime > ((int64) delay)) {
            this.startTime = currentTime;
            return true;
        }
        return false;
   }
   virtual bool isTime(int64 currentTime)
   {
        if (currentTime - this.startTime > ((int64) this.delay)) {
            this.startTime = currentTime;
            return true;
        }
        return false;
   }
   virtual bool isTimeWithoutReset(int64 currentTime)
   {
        if (currentTime - this.startTime > ((int64) this.delay)) {
            return true;
        }
        return false;
   }
   virtual bool isTimeSince(int delay, int64 currentTime)
   {
        if (currentTime - this.startTime > ((int64) this.delay)) {
            this.startTime = currentTime;
            return true;
        }
        return false;
   }
   virtual int64 getElapsedTNT()
   {
        return JR_currentTimeMillis() - this.startTime;
   }
   virtual int64 getElapsed(int64 currentTime)
   {
        return currentTime - this.startTime;
   }
   virtual bool isElapsed(int64 currentTime, int64 time)
   {
        if (this.getElapsed(currentTime) > time) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isElapsedTNT(int64 time)
   {
        if (this.getElapsedTNT() > time) {
            return true;
        } else {
            return false;
        }
   }
   virtual void setStartTime(int64 startTime)
   {
        this.startTime = startTime;
   }
   virtual int64 getStartTime()
   {
        return this.startTime;
   }
   virtual void setStartTimeTNT()
   {
        this.startTime = JR_currentTimeMillis();
   }
   virtual void pause()
   {
        this.elapsedTimeAtPause = this.getElapsedTNT();
        this.startTime = (Long_jclinit(), Long_MAX_VALUE);
   }
   virtual bool resume()
   {
        if (this.elapsedTimeAtPause != (Long_jclinit(), Long_MIN_VALUE)) {
            this.startTime = JR_currentTimeMillis() + this.elapsedTimeAtPause;
            this.elapsedTimeAtPause = (Long_jclinit(), Long_MIN_VALUE);
            this.setStartTimeTNT();
            return true;
        }
        return false;
   }
   virtual JString toStringAt(int64 currentTime)
   {
      StringUtil jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
        int64 elapsed;
        elapsed = this.getElapsed(currentTime);
        if (elapsed > 0LL) {
            CommonLabels commonLabels;
            JString elapsedAsString;
            commonLabels = CommonLabels_getInstance();
            elapsedAsString = JR_ofLong(elapsed);
            jtemp8 = (StringMaker { }).jinit_StringMaker_0();
            jtemp7 = jtemp8.append(commonLabels.START);
            jtemp6 = jtemp7.appendlong(this.startTime);
            jtemp5 = jtemp6.append(commonLabels.CURRENT);
            jtemp4 = jtemp5.appendlong(currentTime);
            jtemp3 = jtemp4.append(commonLabels.ELAPSED);
            jtemp2 = jtemp3.append(elapsedAsString);
            return jtemp2.toString();
        } else {
            jtemp1 = StringUtil_getInstance();
            return jtemp1.EMPTY_STRING;
        }
   }
   virtual JString toString()
   {
      StringUtil jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
        int64 currentTime;
        int64 elapsed;
        currentTime = JR_currentTimeMillis();
        elapsed = this.getElapsed(currentTime);
        if (elapsed > 0LL) {
            CommonLabels commonLabels;
            JString elapsedAsString;
            commonLabels = CommonLabels_getInstance();
            elapsedAsString = JR_ofLong(elapsed);
            jtemp16 = (StringMaker { }).jinit_StringMaker_0();
            jtemp15 = jtemp16.append(commonLabels.START);
            jtemp14 = jtemp15.appendlong(this.startTime);
            jtemp13 = jtemp14.append(commonLabels.CURRENT);
            jtemp12 = jtemp13.appendlong(currentTime);
            jtemp11 = jtemp12.append(commonLabels.ELAPSED);
            jtemp10 = jtemp11.append(elapsedAsString);
            return jtemp10.toString();
        } else {
            jtemp9 = StringUtil_getInstance();
            return jtemp9.EMPTY_STRING;
        }
   }
};


void TimeDelayHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


