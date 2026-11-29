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
import "LogUtil"
import "BasicArrayList"
import "MotionRectangle"
import "BasicArrayListD"
import "Rectangle"

public class ConsolidateMotionRectangles : MotionRectangles
{
public:
   LogUtil logUtil;

   void jfields_ConsolidateMotionRectangles()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ConsolidateMotionRectangles jinit_ConsolidateMotionRectangles_1(MotionRectangles motionRectangles)
   {
      {
        BasicArrayList vector;
        int size;
        jinit_MotionRectangles_2((ConsolidateMotionRectangles_jclinit(), ConsolidateMotionRectangles_NAME), motionRectangles.getImageComparisonResult());
        jfields_ConsolidateMotionRectangles();
        vector = motionRectangles.getVector();
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            MotionRectangle motionRectangle;
            motionRectangle = ((MotionRectangle)(vector.get_(index)));
            vector.add(motionRectangle.clone());
        } }
        this.consolidateMotionRectangles();
      }
      return this;
   }
   void consolidateMotionRectangles()
   {
        BasicArrayList vector;
        BasicArrayList removeVector;
        int size;
        vector = this.getVector();
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Start - Size Before: ")), JR_ofInt(vector.size())), this, JR_lit("consolidateMotionRectangleConstraints"));
        removeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            MotionRectangle motionRectangle;
            motionRectangle = ((MotionRectangle)(vector.get_(index)));
            { int i; for (i = index + 1; i < vector.size(); i++) {
                MotionRectangle motionRectangle2;
                Rectangle rectangle;
                Rectangle rectangle2;
                int x2;
                int y2;
                int rightX;
                int bottomY;
                motionRectangle2 = ((MotionRectangle)(vector.get_(i)));
                rectangle = motionRectangle.getRectangle();
                rectangle2 = motionRectangle2.getRectangle();
                x2 = rectangle.x + rectangle.width;
                y2 = rectangle.y + rectangle.height;
                rightX = rectangle2.x + rectangle2.width;
                bottomY = rectangle2.y + rectangle2.height;
                if (rectangle.x <= rectangle2.x && rectangle.y <= rectangle2.y && x2 >= rightX && y2 >= bottomY) {
                    removeVector.add(motionRectangle2);
                }
            } }
        } }
        this.remove(removeVector);
   }
   void remove(BasicArrayList removeVector)
   {
        BasicArrayList vector;
        int size;
        vector = this.getVector();
        size = removeVector.size();
        { int index; for (index = 0; index < size; index++) {
            vector.remove(removeVector.get_(index));
        } }
   }
};

JString ConsolidateMotionRectangles_NAME;

void ConsolidateMotionRectangles_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ConsolidateMotionRectangles_NAME = JR_lit("consolidatedMotionRectangles_");
}


