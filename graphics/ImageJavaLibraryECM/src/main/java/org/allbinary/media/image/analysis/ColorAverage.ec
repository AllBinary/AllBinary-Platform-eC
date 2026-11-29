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
import "StringMaker"
import "CommonSeps"

public class ColorAverage : JObject
{
public:
   float avgRed;
   float avgGreen;
   float avgBlue;
   ColorAverage jinit_ColorAverage_0()
   {
      jinit_JObject_0();
      {
        this.setAvgRed(0);
        this.setAvgGreen(0);
        this.setAvgBlue(0);
      }
      return this;
   }
   virtual JString toString()
   {
      CommonSeps jtemp1;
      CommonSeps jtemp2;
      CommonSeps jtemp3;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("getAvgRed(): "));
        stringBuffer.appendfloat(this.getAvgRed());
        jtemp1 = CommonSeps_getInstance();
        stringBuffer.append(jtemp1.NEW_LINE);
        stringBuffer.append(JR_lit("getAvgRed(): "));
        stringBuffer.appendfloat(this.getAvgRed());
        jtemp2 = CommonSeps_getInstance();
        stringBuffer.append(jtemp2.NEW_LINE);
        stringBuffer.append(JR_lit("getAvgGreen(): "));
        stringBuffer.appendfloat(this.getAvgGreen());
        jtemp3 = CommonSeps_getInstance();
        stringBuffer.append(jtemp3.NEW_LINE);
        return stringBuffer.toString();
   }
   virtual float getAvgRed()
   {
        return this.avgRed;
   }
   virtual void setAvgRed(float avgRed)
   {
        this.avgRed = avgRed;
   }
   virtual float getAvgGreen()
   {
        return this.avgGreen;
   }
   virtual void setAvgGreen(float avgGreen)
   {
        this.avgGreen = avgGreen;
   }
   virtual float getAvgBlue()
   {
        return this.avgBlue;
   }
   virtual void setAvgBlue(float avgBlue)
   {
        this.avgBlue = avgBlue;
   }
};


void ColorAverage_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


