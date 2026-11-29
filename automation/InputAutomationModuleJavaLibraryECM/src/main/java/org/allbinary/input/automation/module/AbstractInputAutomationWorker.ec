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
// package org.allbinary.input.automation.module
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RunnableInterface"
import "LogUtil"
import "CommonStrings"
import "InputAutomationActionInterface"
import "CaptureWorkerInterface"
import "ImageComparisonWorker"
import "MotionRectanglesWorker"
import "TimeDelayHelper"
import "CommonLabels"

public class AbstractInputAutomationWorker : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   int64 index;
   bool running;
   JObject inputAutomationActionInterface;
   JObject captureWorkerInterface;
   ImageComparisonWorker imageComparisonWorker;
   MotionRectanglesWorker motionRectanglesWorker;
   Thread captureThread;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RunnableInterface") || !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }

   void jfields_AbstractInputAutomationWorker()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   AbstractInputAutomationWorker jinit_AbstractInputAutomationWorker_1(JObject inputAutomationActionInterface)
   {
      jinit_JObject_0();
      jfields_AbstractInputAutomationWorker();
      {
      }
      return this;
   }
   virtual void setThread(Thread thread)
   {
   }
   virtual bool isRunning()
   {
        return this.running;
   }
   virtual void setRunning(bool running)
   {
        this.running = running;
   }
   virtual bool isAnyDataWorkerRunning()
   {
      JObject jtemp1;
      MotionRectanglesWorker jtemp2;
      ImageComparisonWorker jtemp3;
        jtemp1 = this.getCaptureWorker();
        jtemp2 = this.getMotionRectanglesWorker();
        jtemp3 = this.getImageComparisonWorker();
        if (this.captureThread != null && (this.captureThread.isAlive() || ((bool (*)(void *))JR_method(jtemp1, "isRunning"))(jtemp1) || jtemp2.isRunning() || jtemp3.isRunning())) {
            return true;
        }
        return false;
   }
   virtual void startDataWorkers()
   {
        if (!this.isAnyDataWorkerRunning()) {
            this.captureThread = (Thread { }).jinit_Thread_1_Runnable(this.getCaptureWorker());
            
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Starting CaptureWorkers - Need more images - Thread State: ")), JR_ofString(this.captureThread.getState().toString())), this, JR_lit("startCaptureWorkers"));
            this.captureThread.start();
        }
   }
   virtual void waitForDataWorkers()
   {
        while (this.isAnyDataWorkerRunning()) {
            this.logUtil.putF(JR_lit("Waiting"), this, this.commonStrings.RUN);
            Thread_sleep_1(250);
        }
   }
   virtual void stopDataWorkers()
   {
      JObject jtemp5;
        jtemp5 = this.getCaptureWorker();
        ((void (*)(void *, bool))JR_method(jtemp5, "setRunning"))(jtemp5, false);
   }
   virtual void process()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void run()
   {
      CommonLabels jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TimeDelayHelper timeHelper;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning(true);
            timeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(1000);
            while (this.isRunning()) {
                timeHelper.setStartTimeTNT();
                this.process();
                this.index++;
                jtemp6 = CommonLabels_getInstance();
                this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(jtemp6.ELAPSED), JR_ofLong(timeHelper.getElapsedTNT()))), JR_ofString(JR_lit(" Index: ")))), JR_ofLong(this.index)), this, this.commonStrings.RUN);
            }
            this.stopDataWorkers();
            this.waitForDataWorkers();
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
   virtual JObject getInputAutomationActionInterface()
   {
        return this.inputAutomationActionInterface;
   }
   virtual void setInputAutomationActionInterface(JObject inputAutomationActionInterface)
   {
        this.inputAutomationActionInterface = inputAutomationActionInterface;
   }
   virtual JObject getCaptureWorker()
   {
        return this.captureWorkerInterface;
   }
   virtual void setCaptureWorker(JObject captureWorkerInterface)
   {
        this.captureWorkerInterface = captureWorkerInterface;
   }
   virtual ImageComparisonWorker getImageComparisonWorker()
   {
        return this.imageComparisonWorker;
   }
   virtual void setImageComparisonWorker(ImageComparisonWorker imageComparisonWorker)
   {
        this.imageComparisonWorker = imageComparisonWorker;
   }
   virtual MotionRectanglesWorker getMotionRectanglesWorker()
   {
        return this.motionRectanglesWorker;
   }
   virtual void setMotionRectanglesWorker(MotionRectanglesWorker motionRectanglesWorker)
   {
        this.motionRectanglesWorker = motionRectanglesWorker;
   }
};


void AbstractInputAutomationWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


