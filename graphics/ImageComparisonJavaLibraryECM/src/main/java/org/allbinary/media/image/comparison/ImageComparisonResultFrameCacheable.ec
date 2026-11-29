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
// package org.allbinary.media.image.comparison
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CacheableInterface"
import "ImageComparisonResult"
import "StringMaker"

public class ImageComparisonResultFrameCacheable : JObject
{
public:
   Long frame;
   ImageComparisonResult imageComparisonResult;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterface") || JObject::jimplements(jname);
   }
   ImageComparisonResultFrameCacheable jinit_ImageComparisonResultFrameCacheable_2(ImageComparisonResult imageComparisonResult, Long frame)
   {
      jinit_JObject_0();
      {
        this.setImageComparisonResult(imageComparisonResult);
        this.frame = frame;
      }
      return this;
   }
   virtual JObject getKey()
   {
        return this.frame;
   }
   virtual Long getFrame()
   {
        return this.frame;
   }
   virtual void setFrame(Long frame)
   {
        this.frame = frame;
   }
   virtual ImageComparisonResult getImageComparisonResult()
   {
        return this.imageComparisonResult;
   }
   virtual void setImageComparisonResult(ImageComparisonResult imageComparisonResult)
   {
        this.imageComparisonResult = imageComparisonResult;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        
        stringBuffer.append(JR_getClass(this).getName());
        stringBuffer.append(JR_lit(" Frame: "));
        stringBuffer.appendlong(this.getFrame());
        return stringBuffer.toString();
   }
};


void ImageComparisonResultFrameCacheable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


