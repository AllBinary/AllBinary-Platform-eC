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
// package org.allbinary.media.image.comparison.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MotionRectanglesResultsListener"
import "LogUtil"
import "CommonStrings"
import "BasicArrayList"
import "BasicArrayListD"
import "MotionRectanglesResultsEvent"
import "AllBinaryEventObject"
import "TimeDelayHelper"
import "MotionRectangles"
import "MotionRectanglesImageInputOutput"
import "CommonLabels"

public class SaveMotionRectanglesResultsWorker : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   bool running;
   BasicArrayList motionRectanglesVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MotionRectanglesResultsListener") || !strcmp(jname, "BasicEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   void jfields_SaveMotionRectanglesResultsWorker()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   SaveMotionRectanglesResultsWorker jinit_SaveMotionRectanglesResultsWorker_0()
   {
      jinit_JObject_0();
      jfields_SaveMotionRectanglesResultsWorker();
      {
        this.motionRectanglesVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual BasicArrayList getMotionRectanglesVector()
   {
        return this.motionRectanglesVector;
   }
   virtual void onMotionRectanglesImageComparisonResultsEvent(MotionRectanglesResultsEvent motionRectanglesResultsEvent)
   {
      BasicArrayList jtemp1;
        jtemp1 = this.getMotionRectanglesVector();
        jtemp1.add(motionRectanglesResultsEvent);
        this.run();
   }
   virtual void onEvent(AllBinaryEventObject allBinaryEventObject)
   {
        this.onMotionRectanglesImageComparisonResultsEvent(((MotionRectanglesResultsEvent)(allBinaryEventObject)));
   }
   virtual bool isRunning()
   {
        return this.running;
   }
   virtual void setRunning(bool running)
   {
        this.running = running;
   }
   virtual void run()
   {
      BasicArrayList jtemp2;
      MotionRectanglesImageInputOutput jtemp3;
      BasicArrayList jtemp4;
      CommonLabels jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TimeDelayHelper timeHelper;
            MotionRectanglesResultsEvent motionRectanglesResultsEvent;
            MotionRectangles motionRectangles;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning(true);
            timeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(1000);
            timeHelper.setStartTimeTNT();
            jtemp2 = this.getMotionRectanglesVector();
            motionRectanglesResultsEvent = ((MotionRectanglesResultsEvent)(jtemp2.get_(0)));
            motionRectangles = motionRectanglesResultsEvent.getMotionRectangles();
            jtemp3 = (MotionRectanglesImageInputOutput { }).jinit_MotionRectanglesImageInputOutput_0();
            jtemp3.save_2(motionRectangles, motionRectanglesResultsEvent.getFrame());
            jtemp4 = this.getMotionRectanglesVector();
            jtemp4.remove(motionRectangles);
            jtemp5 = CommonLabels_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(jtemp5.ELAPSED), JR_ofLong(timeHelper.getElapsedTNT())), this, this.commonStrings.RUN);
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.RUN);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void SaveMotionRectanglesResultsWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


