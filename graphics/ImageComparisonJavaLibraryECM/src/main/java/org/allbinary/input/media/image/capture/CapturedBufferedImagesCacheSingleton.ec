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
// package org.allbinary.input.media.image.capture
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "AutomaticCacheInterface"
import "CacheInterface"
import "CommonStrings"
import "CacheInterfaceFactory"
import "CacheTypeFactory"
import "CachePolicyFactory"

public class CapturedBufferedImagesCacheSingleton : JObject
{
public:
   LogUtil logUtil;

   void jfields_CapturedBufferedImagesCacheSingleton()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CapturedBufferedImagesCacheSingleton jinit_CapturedBufferedImagesCacheSingleton_0()
   {
      jinit_JObject_0();
      jfields_CapturedBufferedImagesCacheSingleton();
      {
      }
      return this;
   }
};

JObject CapturedBufferedImagesCacheSingleton_cacheInterface = null;

void CapturedBufferedImagesCacheSingleton_jclinit()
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
        instance = JR_lit("CapturedBufferedImagesCacheSingleton");
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK);
            jtemp1 = CacheTypeFactory_getInstance();
            jtemp2 = CachePolicyFactory_getInstance();
            CapturedBufferedImagesCacheSingleton_cacheInterface = ((JObject)(CacheInterfaceFactory_getInstance2((jtemp1.SET), (jtemp2.ONE_MINUTE_FIVE_MAX))));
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

JObject CapturedBufferedImagesCacheSingleton_getInstance()
{
        return CapturedBufferedImagesCacheSingleton_cacheInterface;
}


