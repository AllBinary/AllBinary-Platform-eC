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
import "AllBinarySpriteRotationAnimation"
import "Sprite"
import "Image"
import "AnimationBehavior"
import "Graphics"

public class AllBinaryAdjustedSpriteRotationAnimation : AllBinarySpriteRotationAnimation
{
public:
   int dx;
   int dy;
   AllBinaryAdjustedSpriteRotationAnimation jinit_AllBinaryAdjustedSpriteRotationAnimation_5(Sprite sprite, Image image, int dx, int dy, AnimationBehavior animationBehavior)
   {
      {
        jinit_AllBinarySpriteRotationAnimation_3(sprite, image, animationBehavior);
        this.dx = dx;
        this.dy = dy;
      }
      return this;
   }
   virtual void paintXY(Graphics g, int x, int y)
   {
        this.sprite.setPosition_2_intint(x + this.dx, y + this.dy);
        this.paint(g);
   }
};


void AllBinaryAdjustedSpriteRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


