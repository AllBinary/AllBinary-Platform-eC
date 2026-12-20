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
import "ImageAnimation"
import "CircularIndexUtil"
import "Image"
import "AnimationBehavior"
import "Graphics"

public class ImageSegmentAnimation : ImageAnimation
{
public:
   int startX;
   int startY;
   int drawWidth;
   int drawHeight;
   CircularIndexUtil circularIndexUtil;
   int * sequenceArray;
   ImageSegmentAnimation jinit_ImageSegmentAnimation_3(Image image, int * sequenceArray, AnimationBehavior animationBehavior)
   {
      Image jtemp1;
      Image jtemp2;
      {
        jinit_ImageAnimation_2(image, animationBehavior);
        this.startX = 0;
        this.startY = 0;
        jtemp1 = this.getImage();
        this.drawWidth = jtemp1.getWidth_0();
        jtemp2 = this.getImage();
        this.drawHeight = jtemp2.getHeight_0();
        this.circularIndexUtil = CircularIndexUtil_createInstance(this.drawHeight);
        this.sequenceArray = sequenceArray;
      }
      return this;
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
        return this.circularIndexUtil.getSize();
   }
   virtual void setSequence(int * sequenceArray)
   {
        this.sequenceArray = sequenceArray;
   }
   virtual int * getSequence()
   {
        return this.sequenceArray;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
   }
   virtual int getStartX()
   {
        return this.startX;
   }
   virtual void setStartX(int startX)
   {
        this.startX = startX;
   }
   virtual int getStartY()
   {
        return this.startY;
   }
   virtual void setStartY(int startY)
   {
        this.startY = startY;
   }
   virtual int getDrawWidth()
   {
        return this.drawWidth;
   }
   virtual void setDrawWidth(int drawWidth)
   {
        this.drawWidth = drawWidth;
   }
   virtual int getDrawHeight()
   {
        return this.drawHeight;
   }
   virtual void setDrawHeight(int drawHeight)
   {
        this.drawHeight = drawHeight;
   }
};


void ImageSegmentAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


