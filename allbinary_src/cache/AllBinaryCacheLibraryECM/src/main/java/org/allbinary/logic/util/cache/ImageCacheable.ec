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
import "StringUtil"

public class ImageCacheable : JObject
{
public:
   JString name;

   void jfields_ImageCacheable()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.name = jtemp1.EMPTY_STRING;
   }
   ImageCacheable jinit_ImageCacheable_2(JString name, JObject anyType)
   {
      jinit_JObject_0();
      jfields_ImageCacheable();
      {
      }
      return this;
   }
   virtual JObject getKey()
   {
        return this.name;
   }
   virtual JString toString()
   {
        return this.name;
   }
};


void ImageCacheable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


