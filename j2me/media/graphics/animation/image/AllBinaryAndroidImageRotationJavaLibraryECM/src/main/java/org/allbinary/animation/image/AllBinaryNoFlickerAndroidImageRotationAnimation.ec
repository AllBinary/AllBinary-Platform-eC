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
// package org.allbinary.animation.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageBaseRotationAnimation"
import "ImageModifierUtil"
import "AndroidImageUtil"
import "Matrix"
import "Image"
import "ImageCopyUtil"
import "AngleInfo"
import "AnimationBehavior"
import "BasicColor"
import "Graphics"

public class AllBinaryNoFlickerAndroidImageRotationAnimation : ImageBaseRotationAnimation
{
public:
   ImageModifierUtil imageModifierUtil;
   AndroidImageUtil androidImageUtil;
   Matrix matrix;
   int halfWidth;
   int halfHeight;
   short increment;
   Image originalImage;
   Image * twoImages;
   Image imageToShow;
   int bufferedImageIndex;

   void jfields_AllBinaryNoFlickerAndroidImageRotationAnimation()
   {
    this.imageModifierUtil = ImageModifierUtil_getInstanceOrCreate();
    this.androidImageUtil = AndroidImageUtil_getInstance();
    this.matrix = (Matrix { }).jinit_Matrix_0();
    this.twoImages = ((Image *) JR_newArray(sizeof(Image), 2));
   }
   AllBinaryNoFlickerAndroidImageRotationAnimation jinit_AllBinaryNoFlickerAndroidImageRotationAnimation_5(Image originalImage, Image image, AngleInfo angleInfo, short totalAngle, AnimationBehavior animationBehavior)
   {
      AngleIncrementInfo jtemp1;
      ImageCopyUtil jtemp2;
      {
        jinit_ImageBaseRotationAnimation_4(image, angleInfo, totalAngle, animationBehavior);
        jfields_AllBinaryNoFlickerAndroidImageRotationAnimation();
        this.originalImage = originalImage;
        this.halfWidth = (image.getWidth() >> 1);
        this.halfHeight = (image.getHeight() >> 1);
        jtemp1 = this.angleInfo.getAngleIncrementInfo();
        this.increment = (jtemp1.getAngleIncrement());
        this.imageToShow = image;
        this.twoImages[0] = image;
        jtemp2 = ImageCopyUtil_getInstance();
        this.twoImages[1] = jtemp2.createImage(image);
      }
      return this;
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
      BasicColor jtemp3;
        bool changed;
        changed = false;
        jtemp3 = this.getBasicColorP();
        if (this.getBasicColorP() == null || jtemp3.intValue() != basicColor.intValue()) {
            this.imageModifierUtil.setColor(this.originalImage, this.imageToShow, 0, basicColor);
            changed = true;
        }
        ImageBaseRotationAnimation::setBasicColorP(basicColor);
        if (changed) {
            this.matrix.setRotate(0.0f, ((float) this.halfWidth), ((float) this.halfHeight));
            this.updateImage();
        }
   }
   virtual void changeBasicColor(BasicColor basicColor)
   {
        this.setBasicColorP(basicColor);
   }
   virtual void setAlpha(int alpha)
   {
        bool changed;
        changed = false;
        if (this.alphaP != alpha) {
            changed = true;
        }
        ImageBaseRotationAnimation::setAlpha(alpha);
        this.imageModifierUtil.setAlpha(this.originalImage, this.imageToShow, 0, this.alphaP);
        if (changed) {
            this.matrix.setRotate(0.0f, ((float) this.halfWidth), ((float) this.halfHeight));
            this.updateImage();
        }
   }
   virtual void nextRotation()
   {
        ImageBaseRotationAnimation::nextRotation();
        this.matrix.setRotate(((float) this.increment), ((float) this.halfWidth), ((float) this.halfHeight));
        this.updateImage();
   }
   virtual void previousRotation()
   {
        ImageBaseRotationAnimation::previousRotation();
        this.matrix.setRotate(((float) (-this.increment)), ((float) this.halfWidth), ((float) this.halfHeight));
        this.updateImage();
   }
   void updateImage()
   {
        this.androidImageUtil.rotate(this.twoImages[this.bufferedImageIndex], this.originalImage, this.matrix, this.imageModifierUtil.paint);
        this.swap();
   }
   virtual void setFrame(int index)
   {
        int currentFrame;
        int newFrame;
        currentFrame = this.circularIndexUtil.getIndex();
        this.circularIndexUtil.setIndex(index);
        newFrame = this.circularIndexUtil.getIndex();
        this.angleInfo.adjustAngle(newFrame);
        this.matrix.setRotate(((float) (newFrame - currentFrame)) * ((float) this.increment), ((float) this.halfWidth), ((float) this.halfHeight));
        this.updateImage();
   }
   virtual void swap()
   {
        this.imageToShow = this.twoImages[this.bufferedImageIndex];
        if (this.bufferedImageIndex == 0) {
            this.bufferedImageIndex = 1;
        } else {
            this.bufferedImageIndex = 0;
        }
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        graphics.drawImage(this.imageToShow, x, y, this.anchor);
   }
};


void AllBinaryNoFlickerAndroidImageRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


