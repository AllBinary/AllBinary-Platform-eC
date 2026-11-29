/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
// package org.allbinary.logic.util.cache
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CacheType"

public class PoolType : JObject
{
public:
   CacheType cacheType;
   PoolType jinit_PoolType_1(CacheType cacheType)
   {
      jinit_JObject_0();
      {
        this.cacheType = cacheType;
      }
      return this;
   }
   virtual CacheType getCacheType()
   {
        return this.cacheType;
   }
   virtual JString toString()
   {
      CacheType jtemp1;
        JString POOL_TYPE;
        POOL_TYPE = JR_lit("PoolType: ");
        jtemp1 = this.getCacheType();
        return JR_concat(JR_ofString(POOL_TYPE), JR_ofString(jtemp1.toString()));
   }
};


void PoolType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


