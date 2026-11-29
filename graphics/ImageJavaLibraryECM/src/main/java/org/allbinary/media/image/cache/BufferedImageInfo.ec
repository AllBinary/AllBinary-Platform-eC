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
import "CommonLabels"
import "StringMaker"

public class BufferedImageInfo : JObject
{
public:
   int width;
   int height;
   int type;
   BufferedImageInfo jinit_BufferedImageInfo_3(int width, int height, int type)
   {
      jinit_JObject_0();
      {
        this.width = width;
        this.height = height;
        this.type = type;
      }
      return this;
   }
   virtual int getWidth()
   {
        return this.width;
   }
   virtual void setWidth(int width)
   {
        this.width = width;
   }
   virtual int getHeight()
   {
        return this.height;
   }
   virtual void setHeight(int height)
   {
        this.height = height;
   }
   virtual int getType()
   {
        return this.type;
   }
   virtual void setType(int type)
   {
        this.type = type;
   }
   virtual JString toString()
   {
        CommonLabels commonLabels;
        StringMaker stringBuffer;
        commonLabels = CommonLabels_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("BufferedImageInfo -"));
        stringBuffer.append(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.getWidth());
        stringBuffer.append(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.getHeight());
        stringBuffer.append(JR_lit(" Type: "));
        stringBuffer.appendint(this.getType());
        return stringBuffer.toString();
   }
};


void BufferedImageInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


