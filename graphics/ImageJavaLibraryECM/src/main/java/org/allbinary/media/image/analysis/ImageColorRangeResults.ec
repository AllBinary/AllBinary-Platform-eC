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
import "ColorRange"

public class ImageColorRangeResults : JObject
{
public:
   JObject colorRangeInterface;
   int64 matchingPixelsChecked;
   int64 totalPixelsChecked;
   ImageColorRangeResults jinit_ImageColorRangeResults_0()
   {
      jinit_JObject_0();
      {
        this.setColorRangeInterface(((JObject)((ColorRange { }).jinit_ColorRange_0())));
      }
      return this;
   }
   virtual JObject getColorRangeInterface()
   {
        return this.colorRangeInterface;
   }
   virtual void setColorRangeInterface(JObject colorRangeInterface)
   {
        this.colorRangeInterface = colorRangeInterface;
   }
   virtual int64 getMatchingPixelsChecked()
   {
        return this.matchingPixelsChecked;
   }
   virtual void setMatchingPixelsChecked(int64 matchingPixelsChecked)
   {
        this.matchingPixelsChecked = matchingPixelsChecked;
   }
   virtual void addMatchingPixelsChecked()
   {
        this.matchingPixelsChecked++;
   }
   virtual int64 getTotalPixelsChecked()
   {
        return this.totalPixelsChecked;
   }
   virtual void addTotalPixelsChecked()
   {
        this.totalPixelsChecked++;
   }
   virtual void setTotalPixelsChecked(int64 totalPixelsChecked)
   {
        this.totalPixelsChecked = totalPixelsChecked;
   }
   virtual float getPercent()
   {
        return (((float) this.getMatchingPixelsChecked()) / ((float) this.getTotalPixelsChecked()));
   }
};


void ImageColorRangeResults_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


