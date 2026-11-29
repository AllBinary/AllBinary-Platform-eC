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
import "RightToLeftImageAnimation"
import "Image"
import "AnimationBehavior"
import "Graphics"

public class AdjustedRightToLeftImageAnimation : RightToLeftImageAnimation
{
public:
   int dx;
   int dy;
   AdjustedRightToLeftImageAnimation jinit_AdjustedRightToLeftImageAnimation_4(Image image, int dx, int dy, AnimationBehavior animationBehavior)
   {
      {
        jinit_RightToLeftImageAnimation_2(image, animationBehavior);
        this.init(dx, dy);
      }
      return this;
   }
   virtual void init(int dx, int dy)
   {
        this.dx = dx;
        this.dy = dy;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        RightToLeftImageAnimation::paintXY(graphics, x + this.dx, y + this.dy);
   }
};


void AdjustedRightToLeftImageAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


