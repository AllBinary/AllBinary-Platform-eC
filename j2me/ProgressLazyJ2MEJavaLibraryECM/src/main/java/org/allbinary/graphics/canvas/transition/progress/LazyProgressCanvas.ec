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
// package org.allbinary.graphics.canvas.transition.progress
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ProgressCanvas"
import "BasicColor"
import "ImageCacheFactory"
import "Processor"
import "NullPaintable"

public class LazyProgressCanvas : ProgressCanvas
{
public:
   LazyProgressCanvas jinit_LazyProgressCanvas_3(JString title, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_ProgressCanvas_3(title, backgroundBasicColor, foregroundBasicColor);
      }
      return this;
   }
   virtual void start()
   {
        ProgressCanvas::start();
        this.hasPainted = false;
   }
   virtual void end()
   {
      ImageCache jtemp1;
      ImageCache jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
            this.endActual();
            this.paintable = this.GAUGE_PAINTABLE;
            jtemp1 = ImageCacheFactory_getInstance();
            jtemp1.runTask();
            jtemp2 = ImageCacheFactory_getInstance();
            jtemp2.progressEnded();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void inGame()
   {
        this.inGameProcessor = Processor_getInstance();
   }
   virtual void endFromInitialLazyLoadingComplete()
   {
        ProgressCanvas::endFromInitialLazyLoadingComplete();
        this.paintable = NullPaintable_getInstance();
   }
   virtual void endIfPaintedSinceStart()
   {
        if (this.paintable == this.GAUGE_PAINTABLE && this.hasPainted) {
            this.endFromInitialLazyLoadingComplete();
        }
   }
};


void LazyProgressCanvas_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


