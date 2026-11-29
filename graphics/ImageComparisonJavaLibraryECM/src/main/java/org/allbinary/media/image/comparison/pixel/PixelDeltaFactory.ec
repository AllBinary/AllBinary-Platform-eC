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
// package org.allbinary.media.image.comparison.pixel
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "AutomaticCacheInterface"
import "CommonStrings"
import "CacheInterfaceFactory"
import "CacheTypeFactory"
import "CachePolicyFactory"
import "PointFactory"
import "GPoint"
import "ColorDeltaFactory"
import "ColorDelta"
import "PixelDelta"

public class PixelDeltaFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_PixelDeltaFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PixelDeltaFactory jinit_PixelDeltaFactory_0()
   {
      jinit_JObject_0();
      jfields_PixelDeltaFactory();
      {
      }
      return this;
   }
};

JObject PixelDeltaFactory_cacheInterface = null;

void PixelDeltaFactory_jclinit()
{
   static bool jdone = false;
      CacheTypeFactory jtemp1;
      CachePolicyFactory jtemp2;
   if (jdone) return;
   jdone = true;
   {
        LogUtil logUtil;
        CommonStrings commonStrings;
        JString STATIC_BLOCK;
        JString instance;
        logUtil = LogUtil_getInstance();
        commonStrings = CommonStrings_getInstance();
        STATIC_BLOCK = JR_lit("Static Block");
        instance = JR_lit("PixelDeltaFactory");
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK);
            jtemp1 = CacheTypeFactory_getInstance();
            jtemp2 = CachePolicyFactory_getInstance();
            PixelDeltaFactory_cacheInterface = ((JObject)(CacheInterfaceFactory_getInstance2(jtemp1.CACHE, jtemp2.THIRTY_MINUTES_TEN_THOUSAND_MAX)));
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
}

PixelDelta PixelDeltaFactory_getInstance4(int x, int y, int rgb1, int rgb2)
{
      PointFactory jtemp3;
        GPoint point;
        ColorDelta colorDelta;
        PixelDelta pixelDelta;
        jtemp3 = PointFactory_getInstance();
        point = jtemp3.createXY(x, y);
        colorDelta = ColorDeltaFactory_getInstance2(rgb1, rgb2);
        pixelDelta = ((PixelDelta)(((JObject)((void * (*)(void *, void *))JR_method(PixelDeltaFactory_cacheInterface, "get_"))(PixelDeltaFactory_cacheInterface, PixelDelta_getKey_2(point, colorDelta)))));
        if (pixelDelta == null) {
            pixelDelta = (PixelDelta { }).jinit_PixelDelta_2(point, colorDelta);
        }
        return pixelDelta;
}


