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
import "IndexedAnimation"
import "NullImage"
import "Image"
import "CircularIndexUtil"
import "AnimationBehavior"
import "PrimitiveIntUtil"
import "Anchor"
import "Graphics"

public class ImageArrayAnimation : IndexedAnimation
{
public:
   Image * imageArray;
   int totalFrames;
   CircularIndexUtil circularIndexUtil;
   int anchor;

   void jfields_ImageArrayAnimation()
   {
    this.imageArray = (NullImage_jclinit(), NullImage_NULL_IMAGE_ARRAY);
    this.circularIndexUtil = (CircularIndexUtil_jclinit(), CircularIndexUtil_NULL_CIRCULAR_INDEX_UTIL);
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   ImageArrayAnimation jinit_ImageArrayAnimation_2(Image * imageArray, AnimationBehavior animationBehavior)
   {
      {
        jinit_IndexedAnimation_1(animationBehavior);
        jfields_ImageArrayAnimation();
        this.setImageArray((void *)(imageArray));
      }
      return this;
   }
   virtual int getAnimationSize()
   {
        return this.getSize();
   }
   virtual void nextFrame()
   {
        this.circularIndexUtil.next();
   }
   virtual void previousFrame()
   {
        this.circularIndexUtil.previous();
   }
   virtual void setFrame(int index)
   {
        this.circularIndexUtil.setIndex(index);
   }
   virtual int getFrame()
   {
        return this.circularIndexUtil.getIndex();
   }
   virtual int getSize()
   {
        return this.totalFrames;
   }
   virtual void setSequence(int * sequence)
   {
   }
   virtual int * getSequence()
   {
        return PrimitiveIntUtil_getArrayInstance();
   }
   virtual Image getImage(int index)
   {
        return this.imageArray[JR_index((void *)(this.imageArray), index)];
   }
   virtual Image * getImageArray()
   {
        return this.imageArray;
   }
   virtual void setImageArray(Image * imageArray)
   {
        this.imageArray = imageArray;
        this.totalFrames = JR_len(imageArray);
        this.circularIndexUtil = CircularIndexUtil_createInstance(this.totalFrames);
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        graphics.drawImage_4_Imageintintint(this.imageArray[JR_index((void *)(this.imageArray), this.circularIndexUtil.getIndex())], x, y, this.anchor);
   }
};


void ImageArrayAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


