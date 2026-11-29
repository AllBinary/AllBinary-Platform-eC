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
// package org.allbinary.media.image.comparison.color
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CacheableInterface"
import "StringMaker"
import "CommonSeps"
import "StringUtil"

public class ColorDelta : JObject
{
public:
   int rgb1;
   int rgb2;
   JObject key;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterface") || JObject::jimplements(jname);
   }
   ColorDelta jinit_ColorDelta_2(int rgb1, int rgb2)
   {
      jinit_JObject_0();
      {
        this.setRgb1(rgb1);
        this.setRgb2(rgb2);
        this.key = ColorDelta_getKey_2(rgb1, rgb2);
      }
      return this;
   }
   virtual JObject getKey()
   {
        return this.key;
   }
   virtual int getRgb1()
   {
        return this.rgb1;
   }
   virtual void setRgb1(int rgb1)
   {
        this.rgb1 = rgb1;
   }
   virtual int getRgb2()
   {
        return this.rgb2;
   }
   virtual void setRgb2(int rgb2)
   {
        this.rgb2 = rgb2;
   }
   virtual JString toString()
   {
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringUtil jtemp13;
        jtemp13 = StringUtil_getInstance();
        jtemp12 = (StringMaker { }).jinit_StringMaker_0();
        jtemp11 = jtemp12.append(JR_lit("ColorDelta: "));
        jtemp10 = jtemp11.append(jtemp13.toString1(ColorDelta_getKey()));
        jtemp9 = jtemp10.append(JR_lit(" RGB1: "));
        jtemp8 = jtemp9.appendint(this.getRgb1());
        jtemp7 = jtemp8.append(JR_lit(" RGB2: "));
        jtemp6 = jtemp7.appendint(this.getRgb2());
        return jtemp6.toString();
   }
};


void ColorDelta_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject ColorDelta_getKey_2(int rgb1, int rgb2)
{
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      CommonSeps jtemp5;
        jtemp5 = CommonSeps_getInstance();
        jtemp4 = (StringMaker { }).jinit_StringMaker_0();
        jtemp3 = jtemp4.append(JR_ofInt(rgb1));
        jtemp2 = jtemp3.append(jtemp5.UNDERSCORE);
        jtemp1 = jtemp2.append(JR_ofInt(rgb2));
        return jtemp1.toString();
}


