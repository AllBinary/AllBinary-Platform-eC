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
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GPoint"
import "StringMaker"
import "CommonSeps"
import "CommonLabels"

public class Rectangle : JObject
{
public:
   GPoint point;
   int width;
   int height;
   Rectangle jinit_Rectangle_3(GPoint point, int width, int height)
   {
      jinit_JObject_0();
      {
        this.point = point;
        this.width = width;
        this.height = height;
      }
      return this;
   }
   virtual GPoint getPoint()
   {
        return this.point;
   }
   virtual void setPoint(GPoint point)
   {
        this.point = point;
   }
   virtual int getMaxX()
   {
        return this.point.getX() + this.width;
   }
   virtual int getMaxY()
   {
        return this.point.getY() + this.height;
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
   virtual JString toString()
   {
      GPoint jtemp1;
      CommonSeps jtemp2;
      CommonLabels jtemp3;
      CommonSeps jtemp4;
      CommonLabels jtemp5;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp1 = this.getPoint();
        stringBuffer.append(jtemp1.toString());
        jtemp2 = CommonSeps_getInstance();
        stringBuffer.append(jtemp2.SPACE);
        jtemp3 = CommonLabels_getInstance();
        stringBuffer.append(jtemp3.WIDTH_LABEL);
        stringBuffer.appendint(this.getWidth());
        jtemp4 = CommonSeps_getInstance();
        stringBuffer.append(jtemp4.SPACE);
        jtemp5 = CommonLabels_getInstance();
        stringBuffer.append(jtemp5.HEIGHT_LABEL);
        stringBuffer.appendint(this.getHeight());
        stringBuffer.append(JR_lit(" MaxX: "));
        stringBuffer.appendint(this.getMaxX());
        stringBuffer.append(JR_lit(" MaxY: "));
        stringBuffer.appendint(this.getMaxY());
        return stringBuffer.toString();
   }
};


void Rectangle_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


