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
import "ImageColorRangeResults"
import "ImageColorResults"

public class ImageAnalysisResults : JObject
{
public:
   ImageColorRangeResults imageColorRangeResults;
   ImageColorResults imageColorResults;
   float averageAmbientLevel;
   ImageAnalysisResults jinit_ImageAnalysisResults_0()
   {
      jinit_JObject_0();
      {
        this.imageColorRangeResults = (ImageColorRangeResults { }).jinit_ImageColorRangeResults_0();
        this.imageColorResults = (ImageColorResults { }).jinit_ImageColorResults_0();
      }
      return this;
   }
   virtual ImageColorRangeResults getImageColorRangeResults()
   {
        return this.imageColorRangeResults;
   }
   virtual void setImageColorRangeResults(ImageColorRangeResults imageColorRangeResults)
   {
        this.imageColorRangeResults = imageColorRangeResults;
   }
   virtual float getAverageAmbientLevel()
   {
        return this.averageAmbientLevel;
   }
   virtual void setAverageAmbientLevel(float averageAmbientLevel)
   {
        this.averageAmbientLevel = averageAmbientLevel;
   }
   virtual ImageColorResults getImageColorResults()
   {
        return this.imageColorResults;
   }
   virtual void setImageColorResults(ImageColorResults imageColorResults)
   {
        this.imageColorResults = imageColorResults;
   }
};


void ImageAnalysisResults_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


