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
// package org.allbinary.graphics.color
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AutomaticCacheInterface"
import "LogUtil"
import "CommonStrings"
import "AutomaticCacheInterfaceFactory"
import "ColorCacheableFactory"
import "CacheTypeFactory"
import "CachePolicyFactory"

public class ColorCacheFactory : JObject
{
public:
   ColorCacheFactory jinit_ColorCacheFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JObject ColorCacheFactory_cacheInterface = null;

void ColorCacheFactory_jclinit()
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
        logUtil = LogUtil_getInstance();
        commonStrings = CommonStrings_getInstance();
        STATIC_BLOCK = JR_lit("Static Block");
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            logUtil.putF(commonStrings.START, JR_classOf(class(ColorCacheFactory)), STATIC_BLOCK);
            jtemp1 = CacheTypeFactory_getInstance();
            jtemp2 = CachePolicyFactory_getInstance();
            ColorCacheFactory_cacheInterface = AutomaticCacheInterfaceFactory_getInstance3((ColorCacheableFactory { }).jinit_ColorCacheableFactory_0(), jtemp1.CACHE, jtemp2.THIRTY_MINUTES_TEN_THOUSAND_MAX);
            logUtil.putF(commonStrings.END, JR_classOf(class(ColorCacheFactory)), STATIC_BLOCK);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            logUtil.put(commonStrings.EXCEPTION, JR_classOf(class(ColorCacheFactory)), STATIC_BLOCK, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
}

JObject ColorCacheFactory_getInstance()
{
        return ColorCacheFactory_cacheInterface;
}


