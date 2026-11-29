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
// package org.allbinary.media.image.analysis
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ColorRangeInterface"
import "Color"
import "StringMaker"
import "CommonSeps"

public class ColorRange : JObject
{
public:
   int minRed;
   int maxRed;
   int minGreen;
   int maxGreen;
   int minBlue;
   int maxBlue;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ColorRangeInterface") || JObject::jimplements(jname);
   }
   ColorRange jinit_ColorRange_0()
   {
      jinit_JObject_0();
      {
        this.minRed = 0;
        this.maxRed = 0;
        this.minGreen = 0;
        this.maxGreen = 0;
        this.minBlue = 0;
        this.maxBlue = 0;
      }
      return this;
   }
   virtual int getMinRed()
   {
        return this.minRed;
   }
   virtual void setMinRed(int minRed)
   {
        this.minRed = minRed;
   }
   virtual int getMaxRed()
   {
        return this.maxRed;
   }
   virtual void setMaxRed(int maxRed)
   {
        this.maxRed = maxRed;
   }
   virtual int getMinGreen()
   {
        return this.minGreen;
   }
   virtual void setMinGreen(int minGreen)
   {
        this.minGreen = minGreen;
   }
   virtual int getMaxGreen()
   {
        return this.maxGreen;
   }
   virtual void setMaxGreen(int maxGreen)
   {
        this.maxGreen = maxGreen;
   }
   virtual int getMinBlue()
   {
        return this.minBlue;
   }
   virtual void setMinBlue(int minBlue)
   {
        this.minBlue = minBlue;
   }
   virtual int getMaxBlue()
   {
        return this.maxBlue;
   }
   virtual void setMaxBlue(int maxBlue)
   {
        this.maxBlue = maxBlue;
   }
   virtual bool isInRange(Color color)
   {
        if (color.getRed() >= this.getMinRed() && color.getRed() <= this.getMaxRed() && color.getGreen() >= this.getMinGreen() && color.getGreen() <= this.getMaxGreen() && color.getBlue() >= this.getMinBlue() && color.getBlue() <= this.getMaxBlue()) {
            return true;
        } else {
            return false;
        }
   }
   virtual JString toString()
   {
      CommonSeps jtemp1;
      CommonSeps jtemp2;
      CommonSeps jtemp3;
      CommonSeps jtemp4;
      CommonSeps jtemp5;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("getMinRed(): "));
        stringBuffer.appendint(this.getMinRed());
        jtemp1 = CommonSeps_getInstance();
        stringBuffer.append(jtemp1.NEW_LINE);
        stringBuffer.append(JR_lit("getMaxRed(): "));
        stringBuffer.appendint(this.getMaxRed());
        jtemp2 = CommonSeps_getInstance();
        stringBuffer.append(jtemp2.NEW_LINE);
        stringBuffer.append(JR_lit("getMinGreen(): "));
        stringBuffer.appendint(this.getMinGreen());
        jtemp3 = CommonSeps_getInstance();
        stringBuffer.append(jtemp3.NEW_LINE);
        stringBuffer.append(JR_lit("getMaxGreen(): "));
        stringBuffer.appendint(this.getMaxGreen());
        jtemp4 = CommonSeps_getInstance();
        stringBuffer.append(jtemp4.NEW_LINE);
        stringBuffer.append(JR_lit("getMinBlue(): "));
        stringBuffer.appendint(this.getMinGreen());
        jtemp5 = CommonSeps_getInstance();
        stringBuffer.append(jtemp5.NEW_LINE);
        stringBuffer.append(JR_lit("getMaxBlue(): "));
        stringBuffer.appendint(this.getMaxBlue());
        return stringBuffer.toString();
   }
};


void ColorRange_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


