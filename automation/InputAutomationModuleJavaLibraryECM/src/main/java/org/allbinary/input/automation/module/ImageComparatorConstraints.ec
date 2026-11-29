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
import "ImageComparatorConstraintsInterface"
import "LogUtil"
import "BasicArrayList"
import "BasicArrayListD"
import "GPoint"
import "Color"
import "Rectangle"
import "RectangleCollisionUtil"
import "BufferedImage"

public class ImageComparatorConstraints : JObject
{
public:
   LogUtil logUtil;
   BasicArrayList avoidVector;
   int maxNonMatchingPixelDeltas;
   int doImageComparisonEveryNthFrame;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageComparatorConstraintsInterface") || JObject::jimplements(jname);
   }

   void jfields_ImageComparatorConstraints()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ImageComparatorConstraints jinit_ImageComparatorConstraints_1(int doImageComparisonEveryNthFrame)
   {
      jinit_JObject_0();
      jfields_ImageComparatorConstraints();
      {
        this.doImageComparisonEveryNthFrame = doImageComparisonEveryNthFrame;
        this.setAvoidVector((BasicArrayListD { }).jinit_BasicArrayListD_0());
      }
      return this;
   }
   virtual BasicArrayList getAvoidVector()
   {
        return this.avoidVector;
   }
   virtual bool isColorAllowed(int frame, GPoint point, Color color)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isCollisionWithAvoidRectangles_1_Rectangle(Rectangle rectangle)
   {
        bool isCollsionWithAvoidRectangles;
        BasicArrayList avoidVector;
        int size;
        isCollsionWithAvoidRectangles = false;
        avoidVector = this.getAvoidVector();
        size = avoidVector.size();
        { int index; for (index = 0; index < size; index++) {
            Rectangle avoidRectangle;
            avoidRectangle = ((Rectangle)(avoidVector.get_(index)));
            if (RectangleCollisionUtil_isCollision_2_RectangleRectangle(avoidRectangle, rectangle)) {
                isCollsionWithAvoidRectangles = true;
            }
        } }
        return isCollsionWithAvoidRectangles;
   }
   virtual bool isCollisionWithAvoidRectangles_1_GPoint(GPoint point)
   {
        bool isCollsionWithAvoidRectangles;
        BasicArrayList avoidVector;
        int size;
        isCollsionWithAvoidRectangles = false;
        avoidVector = this.getAvoidVector();
        size = avoidVector.size();
        { int index; for (index = 0; index < size; index++) {
            Rectangle avoidRectangle;
            avoidRectangle = ((Rectangle)(avoidVector.get_(index)));
            if (RectangleCollisionUtil_isCollision_2_RectangleGPoint(avoidRectangle, point)) {
                isCollsionWithAvoidRectangles = true;
                break;
            }
        } }
        return isCollsionWithAvoidRectangles;
   }
   virtual void setAvoidVector(BasicArrayList avoidVector)
   {
        this.avoidVector = avoidVector;
   }
   virtual int getMaxNonMatchingPixelDeltas()
   {
        return this.maxNonMatchingPixelDeltas;
   }
   virtual void setMaxNonMatchingPixelDeltas(int maxNonMatchingPixelDeltas)
   {
        this.maxNonMatchingPixelDeltas = maxNonMatchingPixelDeltas;
   }
   virtual bool isFrameAllowed(int frame)
   {
        int remainder;
        remainder = ((frame + 1) % this.doImageComparisonEveryNthFrame);
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit(" Frame: ")), JR_ofInt(frame))), JR_ofString(JR_lit(" remainder: ")))), JR_ofInt(remainder))), JR_ofString(JR_lit(" this.doImageComparisonEveryNthFrame: ")))), JR_ofInt(this.doImageComparisonEveryNthFrame)), this, JR_lit("isCollisionWithAvoidRectangles"));
        if (remainder == 0) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isImageValid(BufferedImage bufferedImage)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void log()
   {
        BasicArrayList avoidVector;
        int size;
        avoidVector = this.getAvoidVector();
        size = avoidVector.size();
        { int index; for (index = 0; index < size; index++) {
            Rectangle avoidRectangle;
            avoidRectangle = ((Rectangle)(avoidVector.get_(index)));
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Avoid Rectangle: ")), JR_ofObject(avoidRectangle)), this, JR_lit("log"));
        } }
   }
};


void ImageComparatorConstraints_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


