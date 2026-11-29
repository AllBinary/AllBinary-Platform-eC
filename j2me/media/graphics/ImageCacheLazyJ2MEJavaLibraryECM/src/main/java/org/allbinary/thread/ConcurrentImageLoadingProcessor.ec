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
// package org.allbinary.thread
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseImageLoadingProcessor"
import "LogUtil"
import "ABRunnable"
import "ImageCache"
import "ProgressCanvasFactory"
import "ProgressCanvas"
import "CommonStrings"
import "ImageThreadPool"

public class ConcurrentImageLoadingProcessor : BaseImageLoadingProcessor
{
public:
   LogUtil logUtil;
   ABRunnable runnable;

   void jfields_ConcurrentImageLoadingProcessor()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ConcurrentImageLoadingProcessor jinit_ConcurrentImageLoadingProcessor_1(ImageCache imageCache)
   {
      jinit_BaseImageLoadingProcessor_0();
      jfields_ConcurrentImageLoadingProcessor();
      {
        this.runnable = (ConcurrentImageLoadingProcessor_ImageCacheRunnable { }).jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable_1(imageCache);
      }
      return this;
   }
   virtual void runTask()
   {
      ThreadPool jtemp1;
        if (!this.runnable.isRunning()) {
            jtemp1 = ImageThreadPool_getInstance();
            jtemp1.runTask(this.runnable);
        }
   }
};


void ConcurrentImageLoadingProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class ConcurrentImageLoadingProcessor_ImageCacheRunnable : ABRunnable
{
public:
   ImageCache imageCache;
   ConcurrentImageLoadingProcessor_ImageCacheRunnable jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable_1(ImageCache imageCache)
   {
      jinit_ABRunnable_0();
      {
            this.imageCache = imageCache;
      }
      return this;
   }
   virtual void run()
   {
            LogUtil logUtil;
            logUtil = LogUtil_getInstance();
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                ProgressCanvas progressCanvas;
                this.setRunning(true);
                this.imageCache.waitForLoadNow();
                this.imageCache.loadImages();
                this.imageCache.loadRemainingAnimations();
                this.setRunning(false);
                progressCanvas = ProgressCanvasFactory_getInstance();
                if (!progressCanvas.inProgress) {
                    progressCanvas.endFromInitialLazyLoadingComplete();
                }
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                CommonStrings commonStrings;
                this.setRunning(false);
                commonStrings = CommonStrings_getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
   }
};


void ConcurrentImageLoadingProcessor_ImageCacheRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


