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
// package org.allbinary.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ImageUnifierCell : JObject
{
public:
   Integer width;
   Integer height;
   ImageUnifierCell jinit_ImageUnifierCell_2(Integer width, Integer height)
   {
      jinit_JObject_0();
      {
        this.setWidth(width);
        this.setHeight(height);
      }
      return this;
   }
   virtual Integer getWidth()
   {
        return this.width;
   }
   virtual void setWidth(Integer width)
   {
        this.width = width;
   }
   virtual Integer getHeight()
   {
        return this.height;
   }
   virtual void setHeight(Integer height)
   {
        this.height = height;
   }
};


void ImageUnifierCell_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


