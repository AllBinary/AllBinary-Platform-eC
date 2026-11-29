/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "ImageAnimation"
import "Image"
import "AnimationBehavior"
import "Graphics"

public class AdjustedImageAnimation : ImageAnimation
{
public:
   int dx;
   int dy;
   AdjustedImageAnimation jinit_AdjustedImageAnimation_4(Image image, int dx, int dy, AnimationBehavior animationBehavior)
   {
      {
        jinit_ImageAnimation_2(image, animationBehavior);
        this.init(dx, dy);
      }
      return this;
   }
   virtual void init(int dx, int dy)
   {
        this.setDx(dx);
        this.setDy(dy);
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        ImageAnimation::paintXY(graphics, x + this.dx, y + this.dy);
   }
   virtual void setDx(int dx)
   {
        this.dx = dx;
   }
   virtual int getDx()
   {
        return this.dx;
   }
   virtual void setDy(int dy)
   {
        this.dy = dy;
   }
   virtual int getDy()
   {
        return this.dy;
   }
};


void AdjustedImageAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


