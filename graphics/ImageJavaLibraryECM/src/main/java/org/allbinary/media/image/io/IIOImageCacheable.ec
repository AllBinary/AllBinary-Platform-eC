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
// package org.allbinary.media.image.io
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CacheableInterface"
import "IIOImage"
import "BufferedImage"
import "StringMaker"

public class IIOImageCacheable : JObject
{
public:
   JString key;
   IIOImage iioImage;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterface") || JObject::jimplements(jname);
   }
   IIOImageCacheable jinit_IIOImageCacheable_1(JString key)
   {
      jinit_JObject_0();
      {
        this.key = key;
      }
      return this;
   }
   virtual JObject getKey()
   {
        return this.key;
   }
   virtual void setBufferedImage(BufferedImage bufferedImage)
   {
        this.setIioImage((IIOImage { }).jinit_IIOImage_3(bufferedImage, null, null));
   }
   virtual IIOImage getIioImage()
   {
        return this.iioImage;
   }
   void setIioImage(IIOImage iioImage)
   {
        this.iioImage = iioImage;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        
        stringBuffer.append(JR_getClass(this).getName());
        stringBuffer.append(JR_lit(" Reusable IIOImage"));
        return stringBuffer.toString();
   }
};


void IIOImageCacheable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


