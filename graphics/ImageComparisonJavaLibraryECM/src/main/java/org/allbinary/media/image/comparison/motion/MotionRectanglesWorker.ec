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
import "BasicEventHandler"
import "ImageComparisonResultsListener"
import "LogUtil"
import "CommonStrings"
import "BasicArrayListD"
import "BasicArrayList"
import "MotionRectangleConstraintsInterface"
import "ImageComparisonResultsEvent"
import "AllBinaryEventObject"
import "TimeDelayHelper"
import "ImageComparisonResult"
import "AllMotionRectangles"
import "AllMotionRectanglesResultsCacheSingleton"
import "MotionRectanglesResultsFrameCacheable"
import "ConsolidateMotionRectangles"
import "ConsolidatedMotionRectanglesResultsCacheSingleton"
import "ConstrainedMotionRectangles"
import "ConstrainedMotionRectanglesResultsCacheSingleton"
import "MotionRectanglesResultsEvent"
import "MotionRectangles"
import "CommonLabels"

public class MotionRectanglesWorker : BasicEventHandler
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BasicArrayList imageComparisonInfoVector;
   JObject motionRectangleConstraintsInterface;
   int64 index;
   bool running;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageComparisonResultsListener") || !strcmp(jname, "BasicEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || BasicEventHandler::jimplements(jname);
   }

   void jfields_MotionRectanglesWorker()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.imageComparisonInfoVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   MotionRectanglesWorker jinit_MotionRectanglesWorker_1(JObject motionRectangleConstraintsInterface)
   {
      jinit_BasicEventHandler_0();
      jfields_MotionRectanglesWorker();
      {
        this.motionRectangleConstraintsInterface = motionRectangleConstraintsInterface;
      }
      return this;
   }
   virtual void onImageComparisonResultsEvent(ImageComparisonResultsEvent imageComparisonResultsEvent)
   {
        this.imageComparisonInfoVector.add(imageComparisonResultsEvent);
        this.run();
   }
   virtual void onEvent(AllBinaryEventObject allBinaryEventObject)
   {
        this.onImageComparisonResultsEvent(((ImageComparisonResultsEvent)(allBinaryEventObject)));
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
      JObject jtemp1;
      JObject jtemp2;
      JObject jtemp3;
      CommonLabels jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TimeDelayHelper timeHelper;
            ImageComparisonResultsEvent imageComparisonResultsEvent;
            ImageComparisonResult imageComparisonInfo;
            AllMotionRectangles allMotionRectangles;
            ConsolidateMotionRectangles consolidatedMotionRectangles;
            ConstrainedMotionRectangles constrainedMotionRectangles;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning(true);
            timeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(1000);
            timeHelper.setStartTimeTNT();
            imageComparisonResultsEvent = ((ImageComparisonResultsEvent)(this.imageComparisonInfoVector.get_(0)));
            imageComparisonInfo = ((ImageComparisonResult)(imageComparisonResultsEvent.getImageComparisonResult()));
            this.logUtil.putF(imageComparisonInfo.toString(), this, this.commonStrings.RUN);
            allMotionRectangles = (AllMotionRectangles { }).jinit_AllMotionRectangles_1(imageComparisonInfo);
            jtemp1 = AllMotionRectanglesResultsCacheSingleton_getInstance();
            ((void (*)(void *, void *))JR_method(jtemp1, "add"))(jtemp1, (MotionRectanglesResultsFrameCacheable { }).jinit_MotionRectanglesResultsFrameCacheable_2(allMotionRectangles, imageComparisonInfo.getFrameTwo()));
            consolidatedMotionRectangles = (ConsolidateMotionRectangles { }).jinit_ConsolidateMotionRectangles_1(allMotionRectangles);
            jtemp2 = ConsolidatedMotionRectanglesResultsCacheSingleton_getInstance();
            ((void (*)(void *, void *))JR_method(jtemp2, "add"))(jtemp2, (MotionRectanglesResultsFrameCacheable { }).jinit_MotionRectanglesResultsFrameCacheable_2(consolidatedMotionRectangles, imageComparisonInfo.getFrameTwo()));
            constrainedMotionRectangles = (ConstrainedMotionRectangles { }).jinit_ConstrainedMotionRectangles_2(this.motionRectangleConstraintsInterface, consolidatedMotionRectangles);
            constrainedMotionRectangles.applyMotionRectangleConstraints(consolidatedMotionRectangles);
            jtemp3 = ConstrainedMotionRectanglesResultsCacheSingleton_getInstance();
            ((void (*)(void *, void *))JR_method(jtemp3, "add"))(jtemp3, (MotionRectanglesResultsFrameCacheable { }).jinit_MotionRectanglesResultsFrameCacheable_2(constrainedMotionRectangles, imageComparisonInfo.getFrameTwo()));
            this.fireEvent((MotionRectanglesResultsEvent { }).jinit_MotionRectanglesResultsEvent_3(this, imageComparisonInfo.getFrameTwo(), ((MotionRectangles)(constrainedMotionRectangles))));
            this.imageComparisonInfoVector.remove(imageComparisonResultsEvent);
            this.index++;
            jtemp4 = CommonLabels_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(jtemp4.ELAPSED), JR_ofLong(timeHelper.getElapsedTNT())), this, this.commonStrings.RUN);
            this.setRunning(false);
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


void MotionRectanglesWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


