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
import "MotionRectangles"
import "ImageComparisonResult"
import "BasicArrayList"
import "PixelDelta"
import "MotionRectangle"
import "Rectangle"

public class AllMotionRectangles : MotionRectangles
{
public:
   AllMotionRectangles jinit_AllMotionRectangles_1(ImageComparisonResult imageComparisonResult)
   {
      {
        jinit_MotionRectangles_2((AllMotionRectangles_jclinit(), AllMotionRectangles_NAME), imageComparisonResult);
        this.createMotionRectangles(imageComparisonResult);
      }
      return this;
   }
   void createMotionRectangles(ImageComparisonResult imageComparisonInfo)
   {
        BasicArrayList vector;
        int size;
        vector = imageComparisonInfo.getNonMatchingPixelVector();
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            PixelDelta pixelDelta;
            pixelDelta = ((PixelDelta)(vector.get_(index)));
            this.addPixelDeltaToAMotionRectangle(pixelDelta);
        } }
   }
   bool addPixelDeltaToExistingMotionRectangle(PixelDelta pixelDelta)
   {
      GPoint jtemp1;
      Rectangle jtemp2;
      GPoint jtemp3;
      Rectangle jtemp4;
      Rectangle jtemp5;
      Rectangle jtemp6;
      Rectangle jtemp7;
      Rectangle jtemp8;
      Rectangle jtemp9;
        BasicArrayList vector;
        int size;
        vector = this.getVector();
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            MotionRectangle motionRectangle;
            motionRectangle = ((MotionRectangle)(vector.get_(index)));
            if (this.shouldPixelDeltaPartOfMotionRectangle(motionRectangle, pixelDelta)) {
                int newWidth;
                int newHeight;
                jtemp1 = pixelDelta.getPoint();
                jtemp2 = motionRectangle.getRectangle();
                newWidth = jtemp1.getX() - jtemp2.x;
                jtemp3 = pixelDelta.getPoint();
                jtemp4 = motionRectangle.getRectangle();
                newHeight = jtemp3.getY() - jtemp4.y;
                jtemp5 = motionRectangle.getRectangle();
                if (newWidth < jtemp5.width) {
                    jtemp6 = motionRectangle.getRectangle();
                    newWidth = jtemp6.width;
                }
                jtemp7 = motionRectangle.getRectangle();
                if (newHeight < jtemp7.height) {
                    jtemp8 = motionRectangle.getRectangle();
                    newHeight = jtemp8.height;
                }
                jtemp9 = motionRectangle.getRectangle();
                jtemp9.setSize(newWidth, newHeight);
                return true;
            }
        } }
        return false;
   }
   void addPixelDeltaToAMotionRectangle(PixelDelta pixelDelta)
   {
      GPoint jtemp10;
      GPoint jtemp11;
      BasicArrayList jtemp12;
      BasicArrayList jtemp13;
        if (!this.addPixelDeltaToExistingMotionRectangle(pixelDelta)) {
            Rectangle newRectangle;
            MotionRectangle motionRectangle;
            jtemp10 = pixelDelta.getPoint();
            jtemp11 = pixelDelta.getPoint();
            newRectangle = (Rectangle { }).jinit_Rectangle_4(jtemp10.getX(), jtemp11.getY(), 1, 1);
            motionRectangle = (MotionRectangle { }).jinit_MotionRectangle_1(newRectangle);
            jtemp12 = motionRectangle.getPixelDeltaVector();
            jtemp12.add(pixelDelta);
            jtemp13 = this.getVector();
            jtemp13.add(motionRectangle);
        }
   }
   bool shouldPixelDeltaPartOfMotionRectangle(MotionRectangle motionRectangle, PixelDelta pixelDelta)
   {
      Rectangle jtemp14;
      GPoint jtemp15;
      Rectangle jtemp16;
      GPoint jtemp17;
        bool isPixelLeftOfTheRectangle;
        isPixelLeftOfTheRectangle = false;
        jtemp14 = motionRectangle.getRectangle();
        jtemp15 = pixelDelta.getPoint();
        if (jtemp14.y > jtemp15.getY()) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("PixelAboveTheRectangle")));
        }
        jtemp16 = motionRectangle.getRectangle();
        jtemp17 = pixelDelta.getPoint();
        if (jtemp16.x > jtemp17.getX()) {
            isPixelLeftOfTheRectangle = true;
        }
        if (!isPixelLeftOfTheRectangle) {
            return this.isPixelDeltaLikelyPartOfMotionRectangle(motionRectangle, pixelDelta);
        }
        return false;
   }
   bool isPixelDeltaLikelyPartOfMotionRectangle(MotionRectangle motionRectangle, PixelDelta pixelDelta)
   {
      Rectangle jtemp18;
      Rectangle jtemp19;
      Rectangle jtemp20;
      Rectangle jtemp21;
      GPoint jtemp22;
      GPoint jtemp23;
        int maxX;
        int maxY;
        int horizontalDistance;
        int verticalDistance;
        jtemp18 = motionRectangle.getRectangle();
        jtemp19 = motionRectangle.getRectangle();
        maxX = jtemp18.x + jtemp19.width;
        jtemp20 = motionRectangle.getRectangle();
        jtemp21 = motionRectangle.getRectangle();
        maxY = jtemp20.y + jtemp21.height;
        jtemp22 = pixelDelta.getPoint();
        horizontalDistance = jtemp22.getX() - maxX;
        jtemp23 = pixelDelta.getPoint();
        verticalDistance = jtemp23.getY() - maxY;
        if (horizontalDistance < this.MAX_PIXEL_DISTANCE_THRESHOLD && verticalDistance < this.MAX_PIXEL_DISTANCE_THRESHOLD) {
            return true;
        }
        return false;
   }
};

JString AllMotionRectangles_NAME;

void AllMotionRectangles_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AllMotionRectangles_NAME = JR_lit("allMotionRectangles_");
}


