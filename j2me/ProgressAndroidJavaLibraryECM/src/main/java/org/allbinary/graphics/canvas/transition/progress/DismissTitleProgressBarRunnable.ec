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
// package org.allbinary.graphics.canvas.transition.progress
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ProgressRunnable"
import "LogUtil"
import "Activity"
import "ProgressCanvas"
import "TransistionTypes"
import "CommonStrings"

public class DismissTitleProgressBarRunnable : ProgressRunnable
{
public:
   LogUtil logUtil;
   int * ZOOM_OUT_AND_IN;

   void jfields_DismissTitleProgressBarRunnable()
   {
      TransistionTypes jtemp1;
      TransistionTypes jtemp2;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = TransistionTypes_getInstance();
    jtemp2 = TransistionTypes_getInstance();
    this.ZOOM_OUT_AND_IN = ((int *) JR_arrayOfInt(sizeof(int), 2, jtemp1.ZOOM_OUT, jtemp2.ZOOM_IN));
   }
   DismissTitleProgressBarRunnable jinit_DismissTitleProgressBarRunnable_2(Activity midletActivity, ProgressCanvas progressCanvas)
   {
      {
        jinit_ProgressRunnable_2(midletActivity, progressCanvas);
        jfields_DismissTitleProgressBarRunnable();
      }
      return this;
   }
   virtual void run()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ((void (*)(void *, void *))JR_method(this.midletActivity, "onDismissProgress"))(this.midletActivity, this.ZOOM_OUT_AND_IN);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void DismissTitleProgressBarRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


