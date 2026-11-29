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
// package org.allbinary.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AndroidGameStatistics"
import "View"
import "StringMaker"

public class ProfilingRefreshHelper : AndroidGameStatistics
{
public:
   bool firstTime;
   int bestFrameProcessingTime;
   int worstFrameProcessingTime;
   int64 frameProcessingTimeElapsed;

   void jfields_ProfilingRefreshHelper()
   {
    this.firstTime = true;
   }
   ProfilingRefreshHelper jinit_ProfilingRefreshHelper_0()
   {
      jinit_AndroidGameStatistics_0();
      jfields_ProfilingRefreshHelper();
      {
      }
      return this;
   }
   virtual void initView(View view)
   {
        AndroidGameStatistics::initView(view);
        
        this.frameProcessingTimeElapsed = this.getTimeDelayHelper().getStartTime();
        this.bestFrameProcessingTime = (Integer_jclinit(), Integer_MAX_VALUE);
        this.worstFrameProcessingTime = 0;
   }
   virtual void nextFrame()
   {
        this.frameProcessingTimeElapsed = JR_currentTimeMillis() - this.frameProcessingTimeElapsed;
        if (this.firstTime != true) {
            if (this.frameProcessingTimeElapsed > ((int64) this.worstFrameProcessingTime)) {
                this.worstFrameProcessingTime = ((int) this.frameProcessingTimeElapsed);
            }
            if (this.frameProcessingTimeElapsed < ((int64) this.bestFrameProcessingTime)) {
                this.bestFrameProcessingTime = ((int) this.frameProcessingTimeElapsed);
            }
        } else {
            this.firstTime = false;
        }
        AndroidGameStatistics::nextFrame();
   }
   virtual JString toString()
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
        jtemp7 = (StringMaker { }).jinit_StringMaker_0();
        jtemp6 = jtemp7.append(AndroidGameStatistics::toString());
        jtemp5 = jtemp6.append(JR_lit(" Worst: "));
        jtemp4 = jtemp5.appendint(this.worstFrameProcessingTime);
        jtemp3 = jtemp4.append(JR_lit(" Best: "));
        jtemp2 = jtemp3.appendint(this.bestFrameProcessingTime);
        return jtemp2.toString();
   }
};

ProfilingRefreshHelper ProfilingRefreshHelper_instance;

void ProfilingRefreshHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ProfilingRefreshHelper_instance = (ProfilingRefreshHelper { }).jinit_ProfilingRefreshHelper_0();
}

AndroidGameStatistics ProfilingRefreshHelper_getInstance()
{
        return (ProfilingRefreshHelper_jclinit(), ProfilingRefreshHelper_instance);
}


