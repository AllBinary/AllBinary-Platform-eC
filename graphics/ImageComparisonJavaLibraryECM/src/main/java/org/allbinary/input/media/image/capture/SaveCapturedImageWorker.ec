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
// package org.allbinary.input.media.image.capture
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "CapturedImageWorkerResultsListener"
import "LogUtil"
import "CommonStrings"
import "BasicArrayListD"
import "BasicArrayList"
import "CapturedImageWorkerResultsEvent"
import "AllBinaryEventObject"
import "TimeDelayHelper"
import "BufferedImage"
import "CapturedImageInputOutput"
import "CommonLabels"

public class SaveCapturedImageWorker : BasicEventHandler
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   bool running;
   BasicArrayList capturedImageWorkerResultsEventVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CapturedImageWorkerResultsListener") || !strcmp(jname, "BasicEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || BasicEventHandler::jimplements(jname);
   }

   void jfields_SaveCapturedImageWorker()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.capturedImageWorkerResultsEventVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   SaveCapturedImageWorker jinit_SaveCapturedImageWorker_0()
   {
      jinit_BasicEventHandler_0();
      jfields_SaveCapturedImageWorker();
      {
      }
      return this;
   }
   virtual bool isRunning()
   {
        return this.running;
   }
   virtual void setRunning(bool running)
   {
        this.running = running;
   }
   virtual void onCaptureEvent(CapturedImageWorkerResultsEvent capturedImageEvent)
   {
        this.capturedImageWorkerResultsEventVector.add(capturedImageEvent);
        this.run();
   }
   virtual void onEvent(AllBinaryEventObject allBinaryEventObject)
   {
        this.onCaptureEvent(((CapturedImageWorkerResultsEvent)(allBinaryEventObject)));
   }
   virtual void run()
   {
      CapturedImageInputOutput jtemp1;
      CommonLabels jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TimeDelayHelper timeHelper;
            CapturedImageWorkerResultsEvent capturedImageWorkerResultsEvent;
            BufferedImage screenBufferedImage;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning(true);
            timeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(1000);
            timeHelper.setStartTimeTNT();
            capturedImageWorkerResultsEvent = (((CapturedImageWorkerResultsEvent)(this.capturedImageWorkerResultsEventVector.get_(0))));
            screenBufferedImage = capturedImageWorkerResultsEvent.getBufferedImage();
            jtemp1 = (CapturedImageInputOutput { }).jinit_CapturedImageInputOutput_0();
            jtemp1.save_2(screenBufferedImage, capturedImageWorkerResultsEvent.getFrame());
            this.capturedImageWorkerResultsEventVector.remove(capturedImageWorkerResultsEvent);
            jtemp2 = CommonLabels_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(jtemp2.ELAPSED), JR_ofLong(timeHelper.getElapsedTNT())), this, this.commonStrings.RUN);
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


void SaveCapturedImageWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


