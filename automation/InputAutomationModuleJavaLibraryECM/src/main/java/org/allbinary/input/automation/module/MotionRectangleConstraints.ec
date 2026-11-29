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
// package org.allbinary.input.automation.module
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MotionRectangleConstraintsInterface"
import "Dimension"
import "Rectangle"
import "BufferedImage"

public class MotionRectangleConstraints : JObject
{
public:
   Dimension minDimension;
   Dimension maxDimension;
   int maxMotionRectangles;
   int minArea;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MotionRectangleConstraintsInterface") || JObject::jimplements(jname);
   }
   MotionRectangleConstraints jinit_MotionRectangleConstraints_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual Dimension getMinDimension()
   {
        return this.minDimension;
   }
   virtual Dimension getMaxDimension()
   {
        return this.maxDimension;
   }
   virtual bool isTooSmall(Rectangle rectangle)
   {
      Dimension jtemp1;
      Dimension jtemp2;
        jtemp1 = this.getMinDimension();
        jtemp2 = this.getMinDimension();
        if (rectangle.width < jtemp1.width || rectangle.height < jtemp2.height) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isAreaTooSmall(Rectangle rectangle)
   {
        if (rectangle.width * rectangle.height < this.getMinArea()) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isTooBig(Rectangle rectangle)
   {
      Dimension jtemp3;
      Dimension jtemp4;
        jtemp3 = this.getMaxDimension();
        jtemp4 = this.getMaxDimension();
        if (rectangle.width > jtemp3.width || rectangle.height > jtemp4.height) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isValid(Long frame, BufferedImage bufferedImage, Rectangle rectangle)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setMinDimension(Dimension minDimension)
   {
        this.minDimension = minDimension;
   }
   virtual void setMaxDimension(Dimension maxDimension)
   {
        this.maxDimension = maxDimension;
   }
   virtual int getMaxMotionRectangles()
   {
        return this.maxMotionRectangles;
   }
   virtual void setMaxMotionRectangles(int maxMotionRectangles)
   {
        this.maxMotionRectangles = maxMotionRectangles;
   }
   virtual int getMinArea()
   {
        return this.minArea;
   }
   virtual void setMinArea(int minArea)
   {
        this.minArea = minArea;
   }
};


void MotionRectangleConstraints_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


