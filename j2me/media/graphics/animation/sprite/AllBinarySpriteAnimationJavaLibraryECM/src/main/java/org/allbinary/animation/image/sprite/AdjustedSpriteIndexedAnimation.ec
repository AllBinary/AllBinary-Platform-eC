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
// package org.allbinary.animation.image.sprite
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SpriteIndexedAnimation"
import "Sprite"
import "Image"
import "BasicColor"
import "AnimationBehavior"
import "Graphics"

public class AdjustedSpriteIndexedAnimation : SpriteIndexedAnimation
{
public:
   int dx;
   int dy;
   AdjustedSpriteIndexedAnimation jinit_AdjustedSpriteIndexedAnimation_6(Sprite sprite, Image image, BasicColor * basicColorArray, int dx, int dy, AnimationBehavior animationBehavior)
   {
      {
        jinit_SpriteIndexedAnimation_4(sprite, image, (void *)(basicColorArray), animationBehavior);
        this.dx = dx;
        this.dy = dy;
      }
      return this;
   }
   virtual void paintFrame(Graphics graphics, int frame, int x, int y)
   {
        this.setFrame(frame);
        this.sprite.setPosition_2_intint(x + this.dx, y + this.dy);
        SpriteIndexedAnimation::paint(graphics);
   }
   virtual void paintXY(Graphics g, int x, int y)
   {
        this.sprite.setPosition_2_intint(x + this.dx, y + this.dy);
        SpriteIndexedAnimation::paint(g);
   }
   virtual void paint(Graphics g)
   {
        this.sprite.setPosition_2_intint(this.dx, this.dy);
        SpriteIndexedAnimation::paint(g);
   }
};


void AdjustedSpriteIndexedAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


