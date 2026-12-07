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
import "MotionRectangleConstraintsInterface"
import "BufferedImage"
import "BasicArrayListD"
import "BasicArrayList"
import "MotionRectangle"
import "Rectangle"

public class ConstrainedMotionRectangles : MotionRectangles
{
public:
   LogUtil logUtil;
   JObject motionRectangleConstraintsInterface;

   void jfields_ConstrainedMotionRectangles()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ConstrainedMotionRectangles jinit_ConstrainedMotionRectangles_2(JObject motionRectangleConstraintsInterface, MotionRectangles motionRectangles)
   {
      {
        jinit_MotionRectangles_2((ConstrainedMotionRectangles_jclinit(), ConstrainedMotionRectangles_NAME), motionRectangles.getImageComparisonResult());
        jfields_ConstrainedMotionRectangles();
        this.setMotionRectangleConstraintsInterface(motionRectangleConstraintsInterface);
      }
      return this;
   }
   virtual void applyMotionRectangleConstraints(MotionRectangles motionRectangles)
   {
      BasicArrayList jtemp1;
      ImageComparisonResult jtemp2;
      JObject jtemp3;
      JObject jtemp4;
      JObject jtemp5;
      JObject jtemp6;
      ImageComparisonResult jtemp7;
        BufferedImage * bufferedImageArray;
        BufferedImage bufferedImage;
        BasicArrayList vector;
        BasicArrayList vector2;
        int size;
        jtemp1 = motionRectangles.getVector();
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Start - Size Before: ")), JR_ofInt(jtemp1.size())), this, JR_lit("applyMotionRectangleConstraints"));
        jtemp2 = motionRectangles.getImageComparisonResult();
        bufferedImageArray = jtemp2.getBufferedImages();
        bufferedImage = bufferedImageArray[1];
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        vector2 = motionRectangles.getVector();
        size = vector2.size();
        { int index; for (index = 0; index < size; index++) {
            MotionRectangle motionRectangle;
            Rectangle rectangle;
            bool isTooSmall;
            bool isAreaTooSmall;
            bool isTooBig;
            bool isValid;
            motionRectangle = ((MotionRectangle)(vector2.get_(index)));
            rectangle = motionRectangle.getRectangle();
            jtemp3 = this.getMotionRectangleConstraintsInterface();
            isTooSmall = ((bool (*)(void *, void *))JR_method(jtemp3, "isTooSmall"))(jtemp3, rectangle);
            if (isTooSmall) {
                continue;
            }
            jtemp4 = this.getMotionRectangleConstraintsInterface();
            isAreaTooSmall = ((bool (*)(void *, void *))JR_method(jtemp4, "isAreaTooSmall"))(jtemp4, rectangle);
            if (isAreaTooSmall) {
                continue;
            }
            jtemp5 = this.getMotionRectangleConstraintsInterface();
            isTooBig = ((bool (*)(void *, void *))JR_method(jtemp5, "isTooBig"))(jtemp5, rectangle);
            if (isTooBig) {
                continue;
            }
            jtemp7 = this.getImageComparisonResult();
            jtemp6 = this.getMotionRectangleConstraintsInterface();
            isValid = ((bool (*)(void *, void *, void *, void *))JR_method(jtemp6, "isValid"))(jtemp6, jtemp7.getFrameTwo(), bufferedImage, motionRectangle.getRectangle());
            if (!isValid) {
                continue;
            }
            if (!isTooSmall && !isAreaTooSmall && !isTooBig && isValid) {
                vector.add(motionRectangle);
            }
        } }
        this.setVector(vector);
   }
   virtual JObject getMotionRectangleConstraintsInterface()
   {
        return this.motionRectangleConstraintsInterface;
   }
   virtual void setMotionRectangleConstraintsInterface(JObject motionRectangleConstraintsInterface)
   {
        this.motionRectangleConstraintsInterface = motionRectangleConstraintsInterface;
   }
};

JString ConstrainedMotionRectangles_NAME;

void ConstrainedMotionRectangles_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ConstrainedMotionRectangles_NAME = JR_lit("constrainedMotionRectangles_");
}


