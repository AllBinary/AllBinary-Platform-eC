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
import "ColorRange"
import "ColorAverage"

public class ImageColorResults : JObject
{
public:
   ColorRange colorRange;
   ColorAverage colorAverage;
   ImageColorResults jinit_ImageColorResults_0()
   {
      ColorRange jtemp1;
      ColorRange jtemp2;
      ColorRange jtemp3;
      ColorRange jtemp4;
      ColorRange jtemp5;
      ColorRange jtemp6;
      jinit_JObject_0();
      {
        this.setColorRange((ColorRange { }).jinit_ColorRange_0());
        jtemp1 = this.getColorRange();
        jtemp1.setMaxRed(-1);
        jtemp2 = this.getColorRange();
        jtemp2.setMaxGreen(-1);
        jtemp3 = this.getColorRange();
        jtemp3.setMaxBlue(-1);
        jtemp4 = this.getColorRange();
        jtemp4.setMinRed(256);
        jtemp5 = this.getColorRange();
        jtemp5.setMinGreen(256);
        jtemp6 = this.getColorRange();
        jtemp6.setMinBlue(256);
        this.setColorAverage((ColorAverage { }).jinit_ColorAverage_0());
      }
      return this;
   }
   virtual ColorRange getColorRange()
   {
        return this.colorRange;
   }
   virtual void setColorRange(ColorRange colorRange)
   {
        this.colorRange = colorRange;
   }
   virtual ColorAverage getColorAverage()
   {
        return this.colorAverage;
   }
   virtual void setColorAverage(ColorAverage colorAverage)
   {
        this.colorAverage = colorAverage;
   }
};


void ImageColorResults_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


