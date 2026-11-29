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
                
                
                newWidth = pixelDelta.getPoint().getX() - motionRectangle.getRectangle().x;
                
                
                newHeight = pixelDelta.getPoint().getY() - motionRectangle.getRectangle().y;
                
                if (newWidth < motionRectangle.getRectangle().width) {
                    
                    newWidth = motionRectangle.getRectangle().width;
                }
                
                if (newHeight < motionRectangle.getRectangle().height) {
                    
                    newHeight = motionRectangle.getRectangle().height;
                }
                
                motionRectangle.getRectangle().setSize(newWidth, newHeight);
                return true;
            }
        } }
        return false;
   }
   void addPixelDeltaToAMotionRectangle(PixelDelta pixelDelta)
   {
        if (!this.addPixelDeltaToExistingMotionRectangle(pixelDelta)) {
            Rectangle newRectangle;
            MotionRectangle motionRectangle;
            
            
            newRectangle = (Rectangle { }).jinit_Rectangle_4_intintintint(pixelDelta.getPoint().getX(), pixelDelta.getPoint().getY(), 1, 1);
            motionRectangle = (MotionRectangle { }).jinit_MotionRectangle_1(newRectangle);
            
            motionRectangle.getPixelDeltaVector().add(pixelDelta);
            
            this.getVector().add(motionRectangle);
        }
   }
   bool shouldPixelDeltaPartOfMotionRectangle(MotionRectangle motionRectangle, PixelDelta pixelDelta)
   {
        bool isPixelLeftOfTheRectangle;
        isPixelLeftOfTheRectangle = false;
        
        
        if (motionRectangle.getRectangle().y > pixelDelta.getPoint().getY()) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("PixelAboveTheRectangle")));
        }
        
        
        if (motionRectangle.getRectangle().x > pixelDelta.getPoint().getX()) {
            isPixelLeftOfTheRectangle = true;
        }
        if (!isPixelLeftOfTheRectangle) {
            return this.isPixelDeltaLikelyPartOfMotionRectangle(motionRectangle, pixelDelta);
        }
        return false;
   }
   bool isPixelDeltaLikelyPartOfMotionRectangle(MotionRectangle motionRectangle, PixelDelta pixelDelta)
   {
        int maxX;
        int maxY;
        int horizontalDistance;
        int verticalDistance;
        
        
        maxX = motionRectangle.getRectangle().x + motionRectangle.getRectangle().width;
        
        
        maxY = motionRectangle.getRectangle().y + motionRectangle.getRectangle().height;
        
        horizontalDistance = pixelDelta.getPoint().getX() - maxX;
        
        verticalDistance = pixelDelta.getPoint().getY() - maxY;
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


