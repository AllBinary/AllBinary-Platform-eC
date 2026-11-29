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
// package org.allbinary.media.image.comparison.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayList"
import "ImageComparisonResult"
import "BasicArrayListD"

public class MotionRectangles : JObject
{
public:
   JString name;
   BasicArrayList rectangleVector;
   ImageComparisonResult imageComparisonResult;
   int MAX_PIXEL_DISTANCE_THRESHOLD;

   void jfields_MotionRectangles()
   {
    this.MAX_PIXEL_DISTANCE_THRESHOLD = 2;
   }
   MotionRectangles jinit_MotionRectangles_2(JString name, ImageComparisonResult imageComparisonResult)
   {
      jinit_JObject_0();
      jfields_MotionRectangles();
      {
        this.name = name;
        this.setImageComparisonResult(imageComparisonResult);
        this.setVector((BasicArrayListD { }).jinit_BasicArrayListD_0());
      }
      return this;
   }
   virtual BasicArrayList getVector()
   {
        return this.rectangleVector;
   }
   virtual void setVector(BasicArrayList rectangleVector)
   {
        this.rectangleVector = rectangleVector;
   }
   virtual JString getName()
   {
        return this.name;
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


void MotionRectangles_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


