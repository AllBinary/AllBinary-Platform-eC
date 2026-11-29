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
import "GameRunnable"
import "LogUtil"
import "AllBinaryGameCanvas"
import "Features"
import "OpenGLFeatureFactory"
import "CommonStrings"

public class GameCanvasPauseRunnable : GameRunnable
{
public:
   LogUtil logUtil;
   AllBinaryGameCanvas allBinaryGameCanvas;

   void jfields_GameCanvasPauseRunnable()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GameCanvasPauseRunnable jinit_GameCanvasPauseRunnable_1(AllBinaryGameCanvas allBinaryGameCanvas)
   {
      jinit_GameRunnable_0();
      jfields_GameCanvasPauseRunnable();
      {
        this.allBinaryGameCanvas = allBinaryGameCanvas;
      }
      return this;
   }
   virtual void run()
   {
   }
   virtual void processLoopSleep()
   {
      OpenGLFeatureFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Features features;
            bool isOpenGL;
            features = Features_getInstance();
            jtemp1 = OpenGLFeatureFactory_getInstance();
            isOpenGL = features.isDefault(jtemp1.OPENGL);
            if (isOpenGL) {
                this.allBinaryGameCanvas.processSleep();
            }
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


void GameCanvasPauseRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


