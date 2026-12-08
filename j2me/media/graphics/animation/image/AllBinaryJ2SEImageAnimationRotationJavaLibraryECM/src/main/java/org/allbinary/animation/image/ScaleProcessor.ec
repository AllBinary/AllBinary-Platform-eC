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
// package org.allbinary.animation.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ScaleBaseProcessor"
import "LogUtil"
import "CommonStrings"
import "ImageScaleUtil"
import "Image"

public class ScaleProcessor : ScaleBaseProcessor
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ImageScaleUtil imageScaleUtil;

   void jfields_ScaleProcessor()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.imageScaleUtil = ImageScaleUtil_getInstance();
   }

   ScaleProcessor jinit_ScaleProcessor_0()
   {
      jinit_ScaleBaseProcessor_0();
      jfields_ScaleProcessor();
      return this;
   }
   virtual void update(Image originalImage, Image * originalImageArray, Image * ximageToShowArray, int unused, float scaleX, float scaleY, float maxScaleX, float maxScaleY)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.imageScaleUtil.scale2(originalImage, (void *)(originalImageArray), (void *)(ximageToShowArray), unused, scaleX, scaleY, maxScaleX, maxScaleY);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

ScaleProcessor ScaleProcessor_instanceC;

void ScaleProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ScaleProcessor_instanceC = (ScaleProcessor { }).jinit_ScaleProcessor_0();
}

ScaleBaseProcessor ScaleProcessor_getInstance()
{
        return (ScaleProcessor_jclinit(), ScaleProcessor_instanceC);
}


