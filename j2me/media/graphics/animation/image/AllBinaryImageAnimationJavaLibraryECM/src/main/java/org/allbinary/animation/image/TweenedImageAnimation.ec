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
import "Image"
import "CircularIndexUtil"
import "AnimationBehavior"
import "PrimitiveIntUtil"
import "Anchor"
import "Graphics"
import "DisposalUtil"

public class TweenedImageAnimation : IndexedAnimation
{
public:
   Image image;
   int dx;
   int dy;
   int totalFrames;
   CircularIndexUtil circularIndexUtil;
   int anchor;

   void jfields_TweenedImageAnimation()
   {
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   TweenedImageAnimation jinit_TweenedImageAnimation_5(Image image, int dx, int dy, int totalFrames, AnimationBehavior animationBehavior)
   {
      {
        jinit_IndexedAnimation_1(animationBehavior);
        jfields_TweenedImageAnimation();
        this.image = image;
        this.dx = dx;
        this.dy = dy;
        this.totalFrames = totalFrames;
        this.circularIndexUtil = CircularIndexUtil_createInstance(this.totalFrames);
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
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        int frame;
        int currentX;
        int currentY;
        frame = this.getFrame();
        currentX = this.dx * frame;
        currentY = this.dy * frame;
        graphics.drawImage_4_Imageintintint(this.image, x + currentX, y + currentY, this.anchor);
   }
   virtual void close()
   {
      DisposalUtil jtemp1;
        jtemp1 = DisposalUtil_getInstance();
        jtemp1.disposeImage(this.image);
   }
   virtual void finalize()
   {
      DisposalUtil jtemp2;
        jtemp2 = DisposalUtil_getInstance();
        jtemp2.disposeImage(this.image);
   }
};


void TweenedImageAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


