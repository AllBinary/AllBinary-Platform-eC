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
import "RotationAnimation"
import "ImageModifierUtil"
import "Image"
import "NullImage"
import "CircularIndexUtil"
import "AngleInfo"
import "AnimationBehavior"
import "PrimitiveIntUtil"
import "Anchor"
import "Graphics"
import "DisposalUtil"

public class ImageArrayBaseRotationAnimation : RotationAnimation
{
public:
   ImageModifierUtil imageModifierUtil;
   Image * originalImageArray;
   Image * imageArray;
   Image currentImage;
   int totalFrames;
   int anchor;

   void jfields_ImageArrayBaseRotationAnimation()
   {
    this.imageModifierUtil = ImageModifierUtil_getInstanceOrCreate();
    this.imageArray = (NullImage_jclinit(), NullImage_NULL_IMAGE_ARRAY);
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   ImageArrayBaseRotationAnimation jinit_ImageArrayBaseRotationAnimation_3(Image * originalImageArray, AngleInfo angleInfo, AnimationBehavior animationBehavior)
   {
      AngleIncrementInfo jtemp1;
      {
        jtemp1 = angleInfo.getAngleIncrementInfo();
        jinit_RotationAnimation_3(angleInfo, CircularIndexUtil_createInstance(360 / ((int) jtemp1.getAngleIncrement())), animationBehavior);
        jfields_ImageArrayBaseRotationAnimation();
        this.originalImageArray = originalImageArray;
        this.setImageArray((void *)(this.imageModifierUtil.getImageArray((void *)(originalImageArray))));
        this.currentImage = this.imageArray[JR_index((void *)(this.imageArray), this.circularIndexUtil.getIndex())];
      }
      return this;
   }
   virtual int getAnimationSize()
   {
        return this.getSize();
   }
   virtual void setAlpha(int alpha)
   {
        if (this.alphaP != alpha) {
            int index;
            RotationAnimation::setAlpha(alpha);
            this.imageModifierUtil.reset();
            index = this.circularIndexUtil.getIndex();
            this.imageModifierUtil.setAlpha(this.originalImageArray[JR_index((void *)(this.originalImageArray), index)], this.imageArray[JR_index((void *)(this.imageArray), index)], index, this.alphaP);
        }
   }
   virtual void nextRotation()
   {
        int index;
        RotationAnimation::nextRotation();
        index = this.circularIndexUtil.getIndex();
        this.imageModifierUtil.setAlpha(this.originalImageArray[JR_index((void *)(this.originalImageArray), index)], this.imageArray[JR_index((void *)(this.imageArray), index)], index, this.alphaP);
        this.currentImage = this.imageArray[JR_index((void *)(this.imageArray), index)];
   }
   virtual void previousRotation()
   {
        int index;
        RotationAnimation::previousRotation();
        index = this.circularIndexUtil.getIndex();
        this.imageModifierUtil.setAlpha(this.originalImageArray[JR_index((void *)(this.originalImageArray), index)], this.imageArray[JR_index((void *)(this.imageArray), index)], index, this.alphaP);
        this.currentImage = this.imageArray[JR_index((void *)(this.imageArray), index)];
   }
   virtual void setFrame(int index2)
   {
        int index;
        RotationAnimation::setFrame(index2);
        index = this.circularIndexUtil.getIndex();
        this.imageModifierUtil.setAlpha(this.originalImageArray[JR_index((void *)(this.originalImageArray), index)], this.imageArray[JR_index((void *)(this.imageArray), index)], index, this.alphaP);
        this.currentImage = this.imageArray[JR_index((void *)(this.imageArray), index)];
   }
   virtual void setSequence(int * sequence)
   {
   }
   virtual int * getSequence()
   {
        return PrimitiveIntUtil_getArrayInstance();
   }
   virtual void setImageArray(Image * imageArray)
   {
        this.imageArray = imageArray;
        this.totalFrames = JR_len(imageArray);
        this.circularIndexUtil = CircularIndexUtil_createInstance(this.totalFrames);
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        graphics.drawImage_4_Imageintintint(this.currentImage, x, y, this.anchor);
   }
   virtual void close()
   {
        DisposalUtil disposalUtil;
        int size2;
        int size;
        disposalUtil = DisposalUtil_getInstance();
        size2 = JR_len(this.imageArray);
        { int index; for (index = 0; index < size2; index++) {
            disposalUtil.disposeImage(this.imageArray[JR_index((void *)(this.imageArray), index)]);
        } }
        size = JR_len(this.originalImageArray);
        { int index; for (index = 0; index < size; index++) {
            disposalUtil.disposeImage(this.originalImageArray[JR_index((void *)(this.originalImageArray), index)]);
        } }
        disposalUtil.disposeImage(this.currentImage);
   }
   virtual void finalize()
   {
        DisposalUtil disposalUtil;
        int size2;
        int size;
        disposalUtil = DisposalUtil_getInstance();
        size2 = JR_len(this.imageArray);
        { int index; for (index = 0; index < size2; index++) {
            disposalUtil.disposeImage(this.imageArray[JR_index((void *)(this.imageArray), index)]);
        } }
        size = JR_len(this.originalImageArray);
        { int index; for (index = 0; index < size; index++) {
            disposalUtil.disposeImage(this.originalImageArray[JR_index((void *)(this.originalImageArray), index)]);
        } }
        disposalUtil.disposeImage(this.currentImage);
   }
};


void ImageArrayBaseRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


