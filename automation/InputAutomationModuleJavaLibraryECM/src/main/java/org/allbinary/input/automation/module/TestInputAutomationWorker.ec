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
import "ScreenCaptureImagesWorker"
import "ImageComparisonWorker"
import "MotionRectanglesWorker"
import "SaveImageComparisonWorker"
import "SaveMotionRectanglesResultsWorker"
import "TestInputForMotionRectanglesResultsWorker"

public class TestInputAutomationWorker : JObject
{
public:
   ScreenCaptureImagesWorker captureWorker;
   ImageComparisonWorker imageComparisonWorker;
   MotionRectanglesWorker motionRectanglesWorker;
   SaveImageComparisonWorker changedPixelsImageComparisonResultsWorker;
   SaveMotionRectanglesResultsWorker saveMotionRectanglesAsImagesWorker;
   TestInputForMotionRectanglesResultsWorker moveMouseToFirstMotionRectanglesResultsWorker;
   TestInputAutomationWorker jinit_TestInputAutomationWorker_0()
   {
      jinit_JObject_0();
      {
        this.captureWorker = (ScreenCaptureImagesWorker { }).jinit_ScreenCaptureImagesWorker_0();
        this.changedPixelsImageComparisonResultsWorker = (SaveImageComparisonWorker { }).jinit_SaveImageComparisonWorker_0();
        this.saveMotionRectanglesAsImagesWorker = (SaveMotionRectanglesResultsWorker { }).jinit_SaveMotionRectanglesResultsWorker_0();
        this.moveMouseToFirstMotionRectanglesResultsWorker = (TestInputForMotionRectanglesResultsWorker { }).jinit_TestInputForMotionRectanglesResultsWorker_0();
        this.motionRectanglesWorker.addListenerInterface(this.saveMotionRectanglesAsImagesWorker);
        this.motionRectanglesWorker.addListenerInterface(this.moveMouseToFirstMotionRectanglesResultsWorker);
        this.imageComparisonWorker.addListenerInterface(this.changedPixelsImageComparisonResultsWorker);
        this.imageComparisonWorker.addListenerInterface(this.motionRectanglesWorker);
        this.captureWorker.addListenerInterface(this.imageComparisonWorker);
      }
      return this;
   }
};


void TestInputAutomationWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


