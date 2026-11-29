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
// package org.allbinary.input.automation.module.generic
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
import "SavedCaptureGenericProfileDataWorkerType"
import "ProcessingFrameIndexFactory"
import "TimeDelayHelper"
import "StringMaker"
import "LongUtil"
import "MediaDataFactory"
import "File"
import "ImageIO"
import "BufferedImage"
import "CapturedBufferedImagesCacheSingleton"
import "BufferedImageFrameCacheable"
import "CapturedImageWorkerResultsEvent"
import "CommonLabels"

public class SavedCaptureImagesWorker : BasicEventHandler
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   bool running;
   ScreenScavangerRobot screenScavangerRobot;
   SavedCaptureGenericProfileDataWorkerType savedCaptureGenericProfileDataWorkerType;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CaptureWorkerInterface") || !strcmp(jname, "RunnableInterface") || !strcmp(jname, "BasicEventHandlerInterface") || !strcmp(jname, "Runnable") || BasicEventHandler::jimplements(jname);
   }

   void jfields_SavedCaptureImagesWorker()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   SavedCaptureImagesWorker jinit_SavedCaptureImagesWorker_1(SavedCaptureGenericProfileDataWorkerType savedCaptureGenericProfileDataWorkerType)
   {
      jinit_BasicEventHandler_0();
      jfields_SavedCaptureImagesWorker();
      {
        this.savedCaptureGenericProfileDataWorkerType = savedCaptureGenericProfileDataWorkerType;
        this.screenScavangerRobot = (ScreenScavangerRobot { }).jinit_ScreenScavangerRobot_0();
        SavedCaptureImagesWorker_index = ProcessingFrameIndexFactory_next();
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
   virtual void run()
   {
      MediaDataFactory jtemp1;
      JObject jtemp2;
      CommonLabels jtemp3;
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
                Long frame;
                StringMaker filePathStringBuffer;
                JString filePath;
                File file;
                timeHelper.setStartTimeTNT();
                frame = (Long { }).jinit_Long_1(SavedCaptureImagesWorker_index);
                filePathStringBuffer = (StringMaker { }).jinit_StringMaker_0();
                filePathStringBuffer.append(this.savedCaptureGenericProfileDataWorkerType.getPath());
                filePathStringBuffer.append(LongUtil_fillIn(frame.toString()));
                jtemp1 = MediaDataFactory_getInstance();
                filePathStringBuffer.append(jtemp1.JPG.getExtension());
                filePath = filePathStringBuffer.toString();
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Loading Image File Path: ")), JR_ofString(filePath)), this, this.commonStrings.RUN);
                file = (File { }).jinit_File_1(filePath);
                if (file.isFile()) {
                    BufferedImage bufferedImage;
                    CapturedImageWorkerResultsEvent capturedImageEvent;
                    bufferedImage = ImageIO_read(file);
                    SavedCaptureImagesWorker_index++;
                    jtemp2 = CapturedBufferedImagesCacheSingleton_getInstance();
                    ((void (*)(void *, void *))JR_method(jtemp2, "add"))(jtemp2, (BufferedImageFrameCacheable { }).jinit_BufferedImageFrameCacheable_2(bufferedImage, frame));
                    capturedImageEvent = (CapturedImageWorkerResultsEvent { }).jinit_CapturedImageWorkerResultsEvent_3(this, frame, bufferedImage);
                    this.fireEvent(capturedImageEvent);
                } else {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Could Not Load File: ")), JR_ofString(filePath)), this, this.commonStrings.RUN);
                }
                jtemp3 = CommonLabels_getInstance();
                this.logUtil.putF(JR_concat(JR_ofString(jtemp3.ELAPSED), JR_ofLong(timeHelper.getElapsedTNT())), this, this.commonStrings.RUN);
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

int64 SavedCaptureImagesWorker_index;

void SavedCaptureImagesWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


