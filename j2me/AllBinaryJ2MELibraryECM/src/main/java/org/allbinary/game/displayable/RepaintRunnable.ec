/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.displayable
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ARunnable"
import "Canvas"
import "DisplayInfoSingleton"
import "CommonStrings"
import "LogUtil"

public class RepaintRunnable : ARunnable
{
public:
   Canvas canvas;
   RepaintRunnable jinit_RepaintRunnable_1(Canvas canvas)
   {
      jinit_ARunnable_0();
      {
        this.canvas = canvas;
      }
      return this;
   }
   virtual void run()
   {
      DisplayInfoSingleton jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.canvas.repaint_0();
            jtemp1 = DisplayInfoSingleton_getInstance();
            jtemp1.process();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            LogUtil logUtil;
            commonStrings = CommonStrings_getInstance();
            logUtil = LogUtil_getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void RepaintRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


