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
import "BasicColorFactory"
import "AnimationBehavior"
import "Graphics"

public class ColorLessVectorAnimation : VectorAnimation
{
public:
   ColorLessVectorAnimation jinit_ColorLessVectorAnimation_2(int * * * currentPoints, AnimationBehavior animationBehavior)
   {
      BasicColorFactory jtemp1;
      {
        jtemp1 = BasicColorFactory_getInstance();
        jinit_VectorAnimation_3((void *)(currentPoints), jtemp1.WHITE, animationBehavior);
      }
      return this;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.paintVectors(graphics, x, y);
   }
};


void ColorLessVectorAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


