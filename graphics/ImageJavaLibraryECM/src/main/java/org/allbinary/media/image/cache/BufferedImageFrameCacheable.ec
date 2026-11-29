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
import "BufferedImage"
import "StringMaker"

public class BufferedImageFrameCacheable : JObject
{
public:
   Long frame;
   BufferedImage bufferedImage;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterface") || JObject::jimplements(jname);
   }
   BufferedImageFrameCacheable jinit_BufferedImageFrameCacheable_2(BufferedImage bufferedImage, Long frame)
   {
      jinit_JObject_0();
      {
        this.frame = frame;
        this.setBufferedImage(bufferedImage);
      }
      return this;
   }
   virtual JObject getKey()
   {
        return this.frame;
   }
   virtual BufferedImage getBufferedImage()
   {
        return this.bufferedImage;
   }
   void setBufferedImage(BufferedImage bufferedImage)
   {
        this.bufferedImage = bufferedImage;
   }
   virtual Long getFrame()
   {
        return this.frame;
   }
   virtual void setFrame(Long frame)
   {
        this.frame = frame;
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


void BufferedImageFrameCacheable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


