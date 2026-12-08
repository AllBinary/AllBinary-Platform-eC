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
// package org.allbinary.media.image.comparison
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
import "ImageComparatorConstraintsInterface"
import "ImageComparator"
import "CapturedImageWorkerResultsEvent"
import "AllBinaryEventObject"
import "TimeDelayHelper"
import "ImageComparisonResult"
import "ImageComparisonResultFrameCacheable"
import "ImageComparisonResultCacheSingleton"
import "ImageComparisonResultsEvent"
import "StringMaker"
import "CommonLabels"

public class ImageComparisonWorker : BasicEventHandler
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BasicArrayList bufferedImageVector;
   JObject imageComparatorConstraintsInterface;
   ImageComparator imageComparator;
   bool running;
   int index2;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CapturedImageWorkerResultsListener") || !strcmp(jname, "BasicEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || BasicEventHandler::jimplements(jname);
   }

   void jfields_ImageComparisonWorker()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.bufferedImageVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   ImageComparisonWorker jinit_ImageComparisonWorker_1(JObject imageComparatorConstraintsInterface)
   {
      jinit_BasicEventHandler_0();
      jfields_ImageComparisonWorker();
      {
        this.imageComparatorConstraintsInterface = imageComparatorConstraintsInterface;
        this.imageComparator = (ImageComparator { }).jinit_ImageComparator_1(imageComparatorConstraintsInterface);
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
   virtual void onCaptureEvent(CapturedImageWorkerResultsEvent capturedImageWorkerResultsEvent)
   {
        this.bufferedImageVector.add(capturedImageWorkerResultsEvent);
        if (this.bufferedImageVector.size() > 1) {
            this.run();
        }
   }
   virtual void onEvent(AllBinaryEventObject allBinaryEventObject)
   {
        this.onCaptureEvent(((CapturedImageWorkerResultsEvent)(allBinaryEventObject)));
   }
   virtual void run()
   {
      CapturedImageWorkerResultsEvent jtemp1;
      CapturedImageWorkerResultsEvent jtemp2;
      CapturedImageWorkerResultsEvent jtemp3;
      CapturedImageWorkerResultsEvent jtemp4;
      CapturedImageWorkerResultsEvent jtemp5;
      CapturedImageWorkerResultsEvent jtemp6;
      CapturedImageWorkerResultsEvent jtemp7;
      JObject jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
      CommonLabels jtemp19;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TimeDelayHelper timeHelper;
            JString message;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning(true);
            timeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(1000);
            timeHelper.setStartTimeTNT();
            if (((bool (*)(void *, int))JR_method(this.imageComparatorConstraintsInterface, "isFrameAllowed"))(this.imageComparatorConstraintsInterface, this.index2)) {
                CapturedImageWorkerResultsEvent * capturedImageWorkerResultsEvent;
                capturedImageWorkerResultsEvent = ((CapturedImageWorkerResultsEvent *) JR_newArray(sizeof(CapturedImageWorkerResultsEvent), 2));
                capturedImageWorkerResultsEvent[0] = ((CapturedImageWorkerResultsEvent)(this.bufferedImageVector.get_(0)));
                capturedImageWorkerResultsEvent[1] = ((CapturedImageWorkerResultsEvent)(this.bufferedImageVector.get_(1)));
                jtemp1 = capturedImageWorkerResultsEvent[0];
                jtemp2 = capturedImageWorkerResultsEvent[1];
                if (((bool (*)(void *, void *))JR_method(this.imageComparatorConstraintsInterface, "isImageValid"))(this.imageComparatorConstraintsInterface, jtemp1.getBufferedImage()) && ((bool (*)(void *, void *))JR_method(this.imageComparatorConstraintsInterface, "isImageValid"))(this.imageComparatorConstraintsInterface, jtemp2.getBufferedImage())) {
                    ImageComparisonResult imageComparisonResult;
                    Long frame;
                    ImageComparisonResultFrameCacheable imageComparisonResultFrameCacheable;
                    jtemp3 = capturedImageWorkerResultsEvent[0];
                    jtemp4 = capturedImageWorkerResultsEvent[1];
                    jtemp5 = capturedImageWorkerResultsEvent[0];
                    jtemp6 = capturedImageWorkerResultsEvent[1];
                    imageComparisonResult = this.imageComparator.compare_5(jtemp3.getBufferedImage(), jtemp4.getBufferedImage(), jtemp5.getFrame(), jtemp6.getFrame(), 0);
                    jtemp7 = capturedImageWorkerResultsEvent[1];
                    frame = jtemp7.getFrame();
                    imageComparisonResultFrameCacheable = (ImageComparisonResultFrameCacheable { }).jinit_ImageComparisonResultFrameCacheable_2(imageComparisonResult, frame);
                    jtemp8 = ImageComparisonResultCacheSingleton_getInstance();
                    ((void (*)(void *, void *))JR_method(jtemp8, "add"))(jtemp8, imageComparisonResultFrameCacheable);
                    this.fireEvent((ImageComparisonResultsEvent { }).jinit_ImageComparisonResultsEvent_2(this, imageComparisonResult));
                    jtemp13 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp12 = jtemp13.append(JR_lit("Image Comparison Result: "));
                    jtemp11 = jtemp12.append(imageComparisonResult.toString());
                    jtemp10 = jtemp11.append(JR_lit(" for frame: "));
                    jtemp9 = jtemp10.appendlong(frame);
                    this.logUtil.putF(jtemp9.toString(), this, this.commonStrings.RUN);
                } else {
                    this.logUtil.putF(JR_lit("An Image Was Not Valid: Image Worker Event Processing terminated"), this, this.commonStrings.RUN);
                }
            }
            this.bufferedImageVector.remove(0);
            this.index2++;
            jtemp18 = (StringMaker { }).jinit_StringMaker_0();
            jtemp19 = CommonLabels_getInstance();
            jtemp17 = jtemp18.append(JR_lit("Frame: "));
            jtemp16 = jtemp17.appendint(this.index2);
            jtemp15 = jtemp16.append(jtemp19.ELAPSED);
            jtemp14 = jtemp15.appendlong(timeHelper.getElapsedTNT());
            message = jtemp14.toString();
            this.logUtil.putF(message, this, this.commonStrings.RUN);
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


void ImageComparisonWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


