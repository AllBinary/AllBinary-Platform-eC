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
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "VectorAnimation"
import "BasicColor"
import "AnimationBehavior"
import "Graphics"

public class AdjustedVectorAnimation : VectorAnimation
{
public:
   int dx;
   int dy;
   AdjustedVectorAnimation jinit_AdjustedVectorAnimation_5(int * * * currentPoints, BasicColor basicColor, int dx, int dy, AnimationBehavior animationBehavior)
   {
      {
        jinit_VectorAnimation_3((void *)(currentPoints), basicColor, animationBehavior);
        this.dx = dx;
        this.dy = dy;
      }
      return this;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        VectorAnimation::paintXY(graphics, x + this.dx, y + this.dy);
   }
};


void AdjustedVectorAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


