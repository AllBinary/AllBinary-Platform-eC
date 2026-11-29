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
// package org.allbinary.media.image.comparison
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "ImageComparisonResult"

public class ImageComparisonResultsEvent : AllBinaryEventObject
{
public:
   ImageComparisonResult imageComparisonResult;
   ImageComparisonResultsEvent jinit_ImageComparisonResultsEvent_2(JObject anyType, ImageComparisonResult imageComparisonInfo)
   {
      {
        jinit_AllBinaryEventObject_1(anyType);
        this.setImageComparisonResult(imageComparisonInfo);
      }
      return this;
   }
   virtual ImageComparisonResult getImageComparisonResult()
   {
        return this.imageComparisonResult;
   }
   virtual void setImageComparisonResult(ImageComparisonResult imageComparisonResult)
   {
        this.imageComparisonResult = imageComparisonResult;
   }
};


void ImageComparisonResultsEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


