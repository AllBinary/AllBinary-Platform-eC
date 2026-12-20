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
import "Image"
import "AnimationBehavior"
import "Anchor"
import "Sprite"
import "Graphics"

public class LeftToRightImageAnimation : ImageSegmentAnimation
{
public:
   int currentWidth;
   int anchor;

   void jfields_LeftToRightImageAnimation()
   {
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   LeftToRightImageAnimation jinit_LeftToRightImageAnimation_3(Image image, int * sequenceArray, AnimationBehavior animationBehavior)
   {
      {
        jinit_ImageSegmentAnimation_3(image, (void *)(sequenceArray), animationBehavior);
        jfields_LeftToRightImageAnimation();
        this.currentWidth = 0;
        if (this.getSequence()[0] == -1) {
            this.setFrame(this.getSize() - 1);
        }
      }
      return this;
   }
   virtual void nextFrame()
   {
        if (this.getSequence()[0] == -1) {
            ImageSegmentAnimation::previousFrame();
        } else {
            ImageSegmentAnimation::nextFrame();
        }
        this.update();
   }
   virtual void previousFrame()
   {
        if (this.getSequence()[0] == -1) {
            ImageSegmentAnimation::nextFrame();
        } else {
            ImageSegmentAnimation::previousFrame();
        }
        this.update();
   }
   virtual void setFrame(int index)
   {
        ImageSegmentAnimation::setFrame(index);
        this.update();
   }
   void update()
   {
        this.currentWidth = this.getDrawWidth() * this.getFrame() / this.getSize();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        graphics.drawRegion_9_Imageintintintintintintintint(this.getImage(), this.getStartX(), this.getStartY(), this.currentWidth, this.getDrawHeight(), (Sprite_jclinit(), Sprite_TRANS_NONE), x, y, this.anchor);
   }
};


void LeftToRightImageAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


