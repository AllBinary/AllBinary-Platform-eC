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
// package org.allbinary.logic.util.cache
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class CachePolicy : JObject
{
public:
   JString name;
   int64 maxTime;
   int64 maxSize;
   CachePolicy jinit_CachePolicy_3(JString name, int64 maxTime, int64 maxSize)
   {
      jinit_JObject_0();
      {
        this.name = name;
        this.setMaxTime(maxTime);
        this.setMaxSize(maxSize);
      }
      return this;
   }
   virtual int64 getMaxTime()
   {
        return this.maxTime;
   }
   virtual void setMaxTime(int64 maxTime)
   {
        this.maxTime = maxTime;
   }
   virtual int64 getMaxSize()
   {
        return this.maxSize;
   }
   virtual void setMaxSize(int64 maxSize)
   {
        this.maxSize = maxSize;
   }
   virtual JString getName()
   {
        return this.name;
   }
};


void CachePolicy_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


