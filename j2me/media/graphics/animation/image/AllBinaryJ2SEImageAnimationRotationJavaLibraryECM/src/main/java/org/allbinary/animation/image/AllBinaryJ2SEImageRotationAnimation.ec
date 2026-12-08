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
import "ImageRotationUtil"
import "ImageModifierUtil"
import "Image"
import "ModifierBaseProcessor"
import "ScaleProcessor"
import "ScaleBaseProcessor"
import "ImageCopyUtil"
import "AngleInfo"
import "AnimationBehavior"
import "SetColorProcessor"
import "BasicColor"
import "ChangeColorProcessor"
import "AlphaProcessor"
import "NullImage"
import "Graphics"
import "DisposalUtil"

public class AllBinaryJ2SEImageRotationAnimation : ImageBaseRotationAnimation
{
public:
   ImageRotationUtil imageRotationUtil;
   ImageModifierUtil imageModifierUtil;
   Image realOriginalImage;
   Image * originalImageArray;
   Image * twoImages;
   Image imageToShow;
   int bufferedImageIndex;
   float lastScaleX;
   float lastScaleY;
   float scaleX;
   float scaleY;
   float maxScaleX;
   float maxScaleY;
   ModifierBaseProcessor alphaProcessor;
   ModifierBaseProcessor setColorProcessor;
   ModifierBaseProcessor changeColorProcessor;
   ScaleBaseProcessor scaleProcessor;

   void jfields_AllBinaryJ2SEImageRotationAnimation()
   {
    this.imageRotationUtil = ImageRotationUtil_getInstance();
    this.imageModifierUtil = ImageModifierUtil_getInstanceOrCreate();
    this.originalImageArray = ((Image *) JR_newArray(sizeof(Image), 1));
    this.twoImages = ((Image *) JR_newArray(sizeof(Image), 2));
    this.lastScaleX = 1.0f;
    this.lastScaleY = 1.0f;
    this.scaleX = 1.0f;
    this.scaleY = 1.0f;
    this.alphaProcessor = ModifierBaseProcessor_getInstance();
    this.setColorProcessor = ModifierBaseProcessor_getInstance();
    this.changeColorProcessor = ModifierBaseProcessor_getInstance();
    this.scaleProcessor = ScaleProcessor_getInstance();
   }
   AllBinaryJ2SEImageRotationAnimation jinit_AllBinaryJ2SEImageRotationAnimation_5(Image originalImage, Image image, AngleInfo angleInfo, short totalAngle, AnimationBehavior animationBehavior)
   {
      ImageCopyUtil jtemp1;
      {
        jinit_ImageBaseRotationAnimation_4(image, angleInfo, totalAngle, animationBehavior);
        jfields_AllBinaryJ2SEImageRotationAnimation();
        this.realOriginalImage = originalImage;
        this.originalImageArray[0] = originalImage;
        this.imageToShow = image;
        this.twoImages[0] = image;
        jtemp1 = ImageCopyUtil_getInstance();
        this.twoImages[1] = jtemp1.createImageForRotation(image);
      }
      return this;
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
      BasicColor jtemp2;
        bool changed;
        changed = false;
        jtemp2 = this.getBasicColorP();
        if (this.getBasicColorP() == null || jtemp2.intValue() != basicColor.intValue()) {
            changed = true;
        }
        ImageBaseRotationAnimation::setBasicColorP(basicColor);
        if (changed) {
            this.setColorProcessor = SetColorProcessor_getInstance();
            this.updateImage();
        }
   }
   virtual void changeBasicColor(BasicColor basicColor)
   {
      BasicColor jtemp3;
        bool changed;
        changed = false;
        jtemp3 = this.getChangeBasicColor();
        if (this.getChangeBasicColor() == null || jtemp3.intValue() != basicColor.intValue()) {
            changed = true;
        }
        ImageBaseRotationAnimation::changeBasicColor(basicColor);
        if (changed) {
            this.changeColorProcessor = ChangeColorProcessor_getInstance();
            this.updateImage();
        }
   }
   virtual void setAlpha(int alpha)
   {
        bool changed;
        changed = false;
        if (this.alphaP != alpha) {
            changed = true;
        }
        ImageBaseRotationAnimation::setAlpha(alpha);
        if (changed) {
            this.alphaProcessor = AlphaProcessor_getInstance();
            this.updateImage();
        }
   }
   virtual void setScale(float scaleX, float scaleY)
   {
        this.scaleX = scaleX;
        this.scaleY = scaleY;
        if (this.scaleX != this.lastScaleX || this.scaleY != this.lastScaleY) {
            this.scaleProcessor.update(this.realOriginalImage, (void *)(this.originalImageArray), (void *)(this.twoImages), this.bufferedImageIndex, this.scaleX, this.scaleY, this.maxScaleX, this.maxScaleY);
            this.updateImage();
        }
        this.lastScaleX = this.scaleX;
        this.lastScaleY = this.scaleY;
   }
   virtual void setMaxScale(float maxScaleX, float maxScaleY)
   {
        this.maxScaleX = maxScaleX;
        this.maxScaleY = maxScaleY;
        this.scaleProcessor.update(this.realOriginalImage, (void *)(this.originalImageArray), (void *)(this.twoImages), this.bufferedImageIndex, this.scaleX, this.scaleY, this.maxScaleX, this.maxScaleY);
        this.updateImage();
   }
   virtual void nextRotation()
   {
        ImageBaseRotationAnimation::nextRotation();
        this.updateImage();
   }
   virtual void previousRotation()
   {
        ImageBaseRotationAnimation::previousRotation();
        this.updateImage();
   }
   void updateImage()
   {
        this.imageRotationUtil.rotateImage(this.originalImageArray[0], this.twoImages[this.bufferedImageIndex], ((int) this.angleInfo.getAngle()) + 90);
        this.alphaProcessor.updateAlpha(this.imageModifierUtil, (NullImage_jclinit(), NullImage_NULL_IMAGE), this.twoImages[this.bufferedImageIndex], 0, this.alphaP);
        this.setColorProcessor.updateColor(this.imageModifierUtil, (NullImage_jclinit(), NullImage_NULL_IMAGE), this.twoImages[this.bufferedImageIndex], 0, this.basicColor);
        this.changeColorProcessor.updateColor(this.imageModifierUtil, (NullImage_jclinit(), NullImage_NULL_IMAGE), this.twoImages[this.bufferedImageIndex], 0, this.changeBasicColorP);
        this.swap();
   }
   virtual void setFrame(int index)
   {
        ImageBaseRotationAnimation::setFrame(index);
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
   virtual void close()
   {
        DisposalUtil disposalUtil;
        int size2;
        int size;
        ImageBaseRotationAnimation::close();
        disposalUtil = DisposalUtil_getInstance();
        size2 = JR_len(this.twoImages);
        { int index; for (index = 0; index < size2; index++) {
            disposalUtil.disposeImage(this.twoImages[index]);
        } }
        size = JR_len(this.originalImageArray);
        { int index; for (index = 0; index < size; index++) {
            disposalUtil.disposeImage(this.originalImageArray[index]);
        } }
        disposalUtil.disposeImage(this.realOriginalImage);
        disposalUtil.disposeImage(this.imageToShow);
   }
   virtual void finalize()
   {
        DisposalUtil disposalUtil;
        int size2;
        int size;
        ImageBaseRotationAnimation::finalize();
        disposalUtil = DisposalUtil_getInstance();
        size2 = JR_len(this.twoImages);
        { int index; for (index = 0; index < size2; index++) {
            disposalUtil.disposeImage(this.twoImages[index]);
        } }
        size = JR_len(this.originalImageArray);
        { int index; for (index = 0; index < size; index++) {
            disposalUtil.disposeImage(this.originalImageArray[index]);
        } }
        disposalUtil.disposeImage(this.realOriginalImage);
        disposalUtil.disposeImage(this.imageToShow);
   }
};


void AllBinaryJ2SEImageRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


