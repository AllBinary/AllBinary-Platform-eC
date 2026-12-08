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
import "LeftToRightImageAnimation"
import "Image"
import "AnimationBehavior"
import "Graphics"

public class AdjustedLeftToRightImageAnimation : LeftToRightImageAnimation
{
public:
   int dx;
   int dy;
   AdjustedLeftToRightImageAnimation jinit_AdjustedLeftToRightImageAnimation_5(Image image, int * sequenceArray, int dx, int dy, AnimationBehavior animationBehavior)
   {
      {
        jinit_LeftToRightImageAnimation_3(image, (void *)(sequenceArray), animationBehavior);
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
        LeftToRightImageAnimation::paintXY(graphics, x + this.dx, y + this.dy);
   }
};


void AdjustedLeftToRightImageAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


