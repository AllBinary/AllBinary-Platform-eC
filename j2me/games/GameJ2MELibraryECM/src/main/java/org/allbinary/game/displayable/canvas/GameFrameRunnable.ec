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
import "GameTickDisplayInfoSingleton"
import "AllBinaryGameCanvas"
import "GameTickTimeDelayHelperFactory"
import "GameTickTimeDelayHelper"
import "CommonStrings"

public class GameFrameRunnable : GameRunnable
{
public:
   LogUtil logUtil;
   GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton;
   AllBinaryGameCanvas allBinaryGameCanvas;
   GameTickTimeDelayHelper gameTickTimeDelayHelper;

   void jfields_GameFrameRunnable()
   {
    this.logUtil = LogUtil_getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_getInstance();
   }
   GameFrameRunnable jinit_GameFrameRunnable_1(AllBinaryGameCanvas allBinaryGameCanvas)
   {
      jinit_GameRunnable_0();
      jfields_GameFrameRunnable();
      {
        this.allBinaryGameCanvas = allBinaryGameCanvas;
      }
      return this;
   }
   virtual void run()
   {
      TimeDelayHelper jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AllBinaryGameCanvas allBinaryGameCanvas;
            allBinaryGameCanvas = this.allBinaryGameCanvas;
            jtemp1 = allBinaryGameCanvas.getLoopTimeHelperP();
            jtemp1.setStartTime(this.gameTickTimeDelayHelper.setStartTime());
            this.gameTickDisplayInfoSingleton.update();
            allBinaryGameCanvas.processGame();
            if (!allBinaryGameCanvas.isRunning() || allBinaryGameCanvas.isPaused()) {
                allBinaryGameCanvas.notifyDonePainting();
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


void GameFrameRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


