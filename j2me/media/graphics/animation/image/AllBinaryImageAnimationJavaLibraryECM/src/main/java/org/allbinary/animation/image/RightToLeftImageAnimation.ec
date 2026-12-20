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
import "ImageSegmentAnimation"
import "PrimitiveIntUtil"
import "Image"
import "AnimationBehavior"
import "Anchor"
import "Sprite"
import "Graphics"

public class RightToLeftImageAnimation : ImageSegmentAnimation
{
public:
   int startWidth;
   int currentWidth;
   int anchor;

   void jfields_RightToLeftImageAnimation()
   {
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   RightToLeftImageAnimation jinit_RightToLeftImageAnimation_2(Image image, AnimationBehavior animationBehavior)
   {
      {
        jinit_ImageSegmentAnimation_3(image, (void *)(PrimitiveIntUtil_getArrayInstance()), animationBehavior);
        jfields_RightToLeftImageAnimation();
        this.setFrame(this.getSize() - 1);
      }
      return this;
   }
   virtual void nextFrame()
   {
        ImageSegmentAnimation::previousFrame();
        this.update();
   }
   virtual void previousFrame()
   {
        ImageSegmentAnimation::nextFrame();
        this.update();
   }
   virtual void setFrame(int index)
   {
        ImageSegmentAnimation::setFrame(index);
        this.update();
   }
   void update()
   {
        this.startWidth = this.getDrawWidth() * this.getFrame() / this.getSize();
        this.currentWidth = this.getDrawWidth() - this.startWidth;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        graphics.drawRegion_9_Imageintintintintintintintint(this.getImage(), this.startWidth, this.getStartY(), this.currentWidth, this.getDrawHeight(), (Sprite_jclinit(), Sprite_TRANS_NONE), x + this.startWidth, y, this.anchor);
   }
};


void RightToLeftImageAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


