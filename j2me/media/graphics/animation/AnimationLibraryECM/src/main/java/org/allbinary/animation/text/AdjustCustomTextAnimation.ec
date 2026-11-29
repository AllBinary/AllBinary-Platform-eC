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
// package org.allbinary.animation.text
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CustomTextAnimation"
import "AnimationBehavior"
import "Graphics"

public class AdjustCustomTextAnimation : CustomTextAnimation
{
public:
   int dx;
   int dy;
   AdjustCustomTextAnimation jinit_AdjustCustomTextAnimation_5(JString text, int fontSize, int dx, int dy, AnimationBehavior animationBehavior)
   {
      {
        jinit_CustomTextAnimation_3(text, fontSize, animationBehavior);
        this.dx = dx;
        this.dy = dy;
      }
      return this;
   }
   virtual int getDx()
   {
        return this.dx;
   }
   virtual void setDx(int dx)
   {
        this.dx = dx;
   }
   virtual int getDy()
   {
        return this.dy;
   }
   virtual void setDy(int dy)
   {
        this.dy = dy;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        CustomTextAnimation::paintXY(graphics, x + this.dx, y + this.dy);
   }
};


void AdjustCustomTextAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


