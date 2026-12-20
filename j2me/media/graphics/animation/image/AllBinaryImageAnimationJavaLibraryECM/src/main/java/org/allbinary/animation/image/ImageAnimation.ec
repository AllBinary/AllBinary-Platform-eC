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
import "AnimationBehavior"
import "PrimitiveIntUtil"
import "Anchor"
import "Graphics"
import "DisposalUtil"

public class ImageAnimation : IndexedAnimation
{
public:
   Image image;
   int anchor;

   void jfields_ImageAnimation()
   {
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   ImageAnimation jinit_ImageAnimation_2(Image image, AnimationBehavior animationBehavior)
   {
      {
        jinit_IndexedAnimation_1(animationBehavior);
        jfields_ImageAnimation();
        this.image = image;
      }
      return this;
   }
   virtual int getAnimationSize()
   {
        return this.getSize();
   }
   virtual void nextFrame()
   {
   }
   virtual void previousFrame()
   {
   }
   virtual void setFrame(int index)
   {
   }
   virtual int getFrame()
   {
        return 0;
   }
   virtual int getSize()
   {
        return 1;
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
        graphics.drawImage_4_Imageintintint(this.image, x, y, this.anchor);
   }
   virtual Image getImage()
   {
        return this.image;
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


void ImageAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


