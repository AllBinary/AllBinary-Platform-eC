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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ABRunnable"
import "LogUtil"
import "DemoCanvas"
import "CommonStrings"

public class DemoGameStartupRunnable : ABRunnable
{
public:
   LogUtil logUtil;
   DemoCanvas demoCanvas;

   void jfields_DemoGameStartupRunnable()
   {
    this.logUtil = LogUtil_getInstance();
   }
   DemoGameStartupRunnable jinit_DemoGameStartupRunnable_1(DemoCanvas demoCanvas)
   {
      jinit_ABRunnable_0();
      jfields_DemoGameStartupRunnable();
      {
        this.demoCanvas = demoCanvas;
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
            this.setRunning(true);
            this.demoCanvas.stopGameDemo();
            this.demoCanvas.create();
            this.demoCanvas.start();
            this.setRunning(false);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            this.setRunning(false);
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual int getType()
   {
        return DemoGameStartupRunnable_TYPE;
   }
};

int DemoGameStartupRunnable_TYPE = 4;

void DemoGameStartupRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


