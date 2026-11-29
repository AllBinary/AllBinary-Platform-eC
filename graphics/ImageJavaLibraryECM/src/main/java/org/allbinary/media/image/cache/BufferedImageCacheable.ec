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
import "CacheableInterface"
import "BufferedImageInfo"
import "BufferedImage"
import "StringMaker"

public class BufferedImageCacheable : JObject
{
public:
   BufferedImageInfo key;
   BufferedImage bufferedImage;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterface") || JObject::jimplements(jname);
   }
   BufferedImageCacheable jinit_BufferedImageCacheable_1(BufferedImageInfo key)
   {
      jinit_JObject_0();
      {
        this.key = key;
        this.setBufferedImage((BufferedImage { }).jinit_BufferedImage_3(key.getWidth(), key.getHeight(), key.getType()));
      }
      return this;
   }
   virtual JObject getKey()
   {
        return this.key;
   }
   virtual BufferedImage getBufferedImage()
   {
        return this.bufferedImage;
   }
   void setBufferedImage(BufferedImage bufferedImage)
   {
        this.bufferedImage = bufferedImage;
   }
   virtual JString toString()
   {
      JObject jtemp2;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        
        stringBuffer.append(JR_getClass(this).getName());
        stringBuffer.append(JR_lit(" "));
        jtemp2 = this.getKey();
        stringBuffer.append(jtemp2.toString());
        return stringBuffer.toString();
   }
};


void BufferedImageCacheable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


