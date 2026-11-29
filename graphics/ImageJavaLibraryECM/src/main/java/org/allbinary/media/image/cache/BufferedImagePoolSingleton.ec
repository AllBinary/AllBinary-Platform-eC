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
// package org.allbinary.media.image.cache
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PoolInterface"
import "LogUtil"
import "CommonStrings"
import "PoolInterfaceFactory"
import "BufferedImageCacheableFactory"
import "PoolTypeFactory"
import "CachePolicyFactory"

public class BufferedImagePoolSingleton : JObject
{
public:
   BufferedImagePoolSingleton jinit_BufferedImagePoolSingleton_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JObject BufferedImagePoolSingleton_poolInterface = null;

void BufferedImagePoolSingleton_jclinit()
{
   static bool jdone = false;
      PoolTypeFactory jtemp1;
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
        instance = JR_lit("BufferedImagePoolSingleton");
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK);
            jtemp1 = PoolTypeFactory_getInstance();
            jtemp2 = CachePolicyFactory_getInstance();
            BufferedImagePoolSingleton_poolInterface = PoolInterfaceFactory_getInstance3((BufferedImageCacheableFactory { }).jinit_BufferedImageCacheableFactory_0(), jtemp1.VECTOR_POOL, jtemp2.MAX_TIME_THOUSAND_MAX);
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

JObject BufferedImagePoolSingleton_getInstance()
{
        return BufferedImagePoolSingleton_poolInterface;
}


