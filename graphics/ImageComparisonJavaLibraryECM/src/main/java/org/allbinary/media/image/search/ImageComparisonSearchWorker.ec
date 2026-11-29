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
// package org.allbinary.media.image.search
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
import "BasicArrayList"
import "ImageComparisonSearchConstraintsInterface"
import "BasicArrayListD"
import "ImageComparisonResultsEvent"
import "AllBinaryEventObject"
import "TimeDelayHelper"
import "ImageComparisonResult"
import "BufferedImage"
import "CommonLabels"

public class ImageComparisonSearchWorker : BasicEventHandler
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BasicArrayList imageComparisonInfoVector;
   int64 index;
   bool running;
   JObject imageSearchConstraintsInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageComparisonResultsListener") || !strcmp(jname, "BasicEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || BasicEventHandler::jimplements(jname);
   }

   void jfields_ImageComparisonSearchWorker()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   ImageComparisonSearchWorker jinit_ImageComparisonSearchWorker_1(JObject imageSearchConstraintsInterface)
   {
      jinit_BasicEventHandler_0();
      jfields_ImageComparisonSearchWorker();
      {
        this.imageComparisonInfoVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.imageSearchConstraintsInterface = imageSearchConstraintsInterface;
      }
      return this;
   }
   virtual void onImageComparisonResultsEvent(ImageComparisonResultsEvent imageComparisonResultsEvent)
   {
        this.imageComparisonInfoVector.add(imageComparisonResultsEvent.getImageComparisonResult());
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
      CommonLabels jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TimeDelayHelper timeHelper;
            ImageComparisonResult imageComparisonInfo;
            BufferedImage latestBufferedImage;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning(true);
            timeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(1000);
            timeHelper.setStartTimeTNT();
            imageComparisonInfo = ((ImageComparisonResult)(this.imageComparisonInfoVector.get_(0)));
            this.logUtil.putF(imageComparisonInfo.toString(), this, this.commonStrings.RUN);
            latestBufferedImage = imageComparisonInfo.getBufferedImages()[1];
            this.imageComparisonInfoVector.remove(imageComparisonInfo);
            this.index++;
            jtemp1 = CommonLabels_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(jtemp1.ELAPSED), JR_ofLong(timeHelper.getElapsedTNT())), this, this.commonStrings.RUN);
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


void ImageComparisonSearchWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


