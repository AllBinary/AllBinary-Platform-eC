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
import "CaptureWorkerInterface"
import "LogUtil"
import "CommonStrings"
import "ScreenScavangerRobot"
import "ProcessingFrameIndexFactory"
import "TimeDelayHelper"
import "BufferedImage"
import "CapturedBufferedImagesCacheSingleton"
import "BufferedImageFrameCacheable"
import "CapturedImageWorkerResultsEvent"
import "CommonLabels"

public class ScreenCaptureImagesWorker : BasicEventHandler
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   bool running;
   ScreenScavangerRobot screenScavangerRobot;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CaptureWorkerInterface") || !strcmp(jname, "RunnableInterface") || !strcmp(jname, "BasicEventHandlerInterface") || !strcmp(jname, "Runnable") || BasicEventHandler::jimplements(jname);
   }

   void jfields_ScreenCaptureImagesWorker()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   ScreenCaptureImagesWorker jinit_ScreenCaptureImagesWorker_0()
   {
      jinit_BasicEventHandler_0();
      jfields_ScreenCaptureImagesWorker();
      {
        this.screenScavangerRobot = (ScreenScavangerRobot { }).jinit_ScreenScavangerRobot_0();
        ScreenCaptureImagesWorker_index = ProcessingFrameIndexFactory_next();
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
   virtual void setThread(Thread thread)
   {
   }
   virtual void run()
   {
      JObject jtemp1;
      CommonLabels jtemp2;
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
                BufferedImage bufferedImage;
                Long frame;
                CapturedImageWorkerResultsEvent capturedImageEvent;
                timeHelper.setStartTimeTNT();
                bufferedImage = this.screenScavangerRobot.getScreenAsBufferedImages()[0];
                frame = (Long { }).jinit_Long_1(ScreenCaptureImagesWorker_index);
                ScreenCaptureImagesWorker_index++;
                jtemp1 = CapturedBufferedImagesCacheSingleton_getInstance();
                ((void (*)(void *, void *))JR_method(jtemp1, "add"))(jtemp1, (BufferedImageFrameCacheable { }).jinit_BufferedImageFrameCacheable_2(bufferedImage, frame));
                capturedImageEvent = (CapturedImageWorkerResultsEvent { }).jinit_CapturedImageWorkerResultsEvent_3(this, frame, bufferedImage);
                this.fireEvent(capturedImageEvent);
                jtemp2 = CommonLabels_getInstance();
                this.logUtil.putF(JR_concat(JR_ofString(jtemp2.ELAPSED), JR_ofLong(timeHelper.getElapsedTNT())), this, this.commonStrings.RUN);
                this.setRunning(false);
            }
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

int64 ScreenCaptureImagesWorker_index;

void ScreenCaptureImagesWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


