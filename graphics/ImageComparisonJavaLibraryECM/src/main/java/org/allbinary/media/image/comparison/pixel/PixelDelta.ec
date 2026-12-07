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
// package org.allbinary.media.image.comparison.pixel
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CacheableInterface"
import "GPoint"
import "ColorDelta"
import "StringMaker"
import "TsUtil"
import "CommonSeps"

public class PixelDelta : JObject
{
public:
   GPoint point;
   ColorDelta colorDelta;
   JObject key;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterface") || JObject::jimplements(jname);
   }
   PixelDelta jinit_PixelDelta_2(GPoint point, ColorDelta colorDelta)
   {
      jinit_JObject_0();
      {
        this.setPoint(point);
        this.setColorDelta(colorDelta);
        this.key = PixelDelta_getKey_2(this.getPoint(), this.getColorDelta());
      }
      return this;
   }
   virtual JObject getKey()
   {
        return this.key;
   }
   virtual GPoint getPoint()
   {
        return this.point;
   }
   virtual void setPoint(GPoint point)
   {
        this.point = point;
   }
   virtual ColorDelta getColorDelta()
   {
        return this.colorDelta;
   }
   virtual void setColorDelta(ColorDelta colorDelta)
   {
        this.colorDelta = colorDelta;
   }
   virtual JString toString()
   {
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      CommonSeps jtemp13;
        jtemp12 = (StringMaker { }).jinit_StringMaker_0();
        jtemp13 = CommonSeps_getInstance();
        jtemp11 = jtemp12.append(JR_lit("PixelDelta: Point: "));
        jtemp10 = jtemp11.append(this.point.toString());
        jtemp9 = jtemp10.append(jtemp13.SPACE);
        jtemp8 = jtemp9.append(this.colorDelta.toString());
        return jtemp8.toString();
   }
};


void PixelDelta_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject PixelDelta_getKey_2(GPoint point, ColorDelta colorDelta)
{
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      TsUtil jtemp5;
      CommonSeps jtemp6;
      JObject jtemp7;
        jtemp5 = TsUtil_getInstance();
        jtemp6 = CommonSeps_getInstance();
        jtemp4 = (StringMaker { }).jinit_StringMaker_0();
        jtemp7 = colorDelta.getKey();
        jtemp3 = jtemp4.appendint(jtemp5.hashCode1(point));
        jtemp2 = jtemp3.append(jtemp6.UNDERSCORE);
        jtemp1 = jtemp2.append(jtemp7.toString());
        return jtemp1.toString();
}


