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
// package org.allbinary.media.image.search
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "ImageComparisonSearch"

public class ImageComparisonSearchResultsEvent : AllBinaryEventObject
{
public:
   ImageComparisonSearch imageComparisonSearch;
   ImageComparisonSearchResultsEvent jinit_ImageComparisonSearchResultsEvent_2(JObject anyType, ImageComparisonSearch imageComparisonSearch)
   {
      {
        jinit_AllBinaryEventObject_1(anyType);
        this.setImageComparisonSearch(imageComparisonSearch);
      }
      return this;
   }
   virtual ImageComparisonSearch getImageComparisonSearch()
   {
        return this.imageComparisonSearch;
   }
   void setImageComparisonSearch(ImageComparisonSearch imageComparisonSearch)
   {
        this.imageComparisonSearch = imageComparisonSearch;
   }
};


void ImageComparisonSearchResultsEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


