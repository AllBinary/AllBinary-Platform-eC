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
// package org.allbinary.animation.vector
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CircleAnimation"
import "BasicColor"
import "AndroidUtil"
import "Graphics"

public class AdjustedCircleAnimation : CircleAnimation
{
public:
   int xAdjustment;
   int yAdjustment;
   AdjustedCircleAnimation jinit_AdjustedCircleAnimation_3(int width, int height, BasicColor basicColor)
   {
      {
        jinit_CircleAnimation_3(width, height, basicColor);
      }
      return this;
   }
   void initXY(int xAdjustment, int yAdjustment)
   {
        this.xAdjustment = xAdjustment;
        this.yAdjustment = yAdjustment;
   }
   void init(int innerWidth)
   {
        if (AndroidUtil_isAndroid()) {
            int widthPortion;
            widthPortion = (((innerWidth / 3) * 10) / 7);
            this.xAdjustment = -((this.width >> 1) - widthPortion);
            this.yAdjustment = this.xAdjustment;
        } else {
            this.xAdjustment = -((this.width >> 1) - innerWidth);
            this.yAdjustment = this.xAdjustment;
        }
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
        graphics.drawArc_6_intintintintintint(x + this.xAdjustment, y + this.yAdjustment, this.width, this.height, 0, this.TOTAL_ANGLE);
   }
};


void AdjustedCircleAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AdjustedCircleAnimation AdjustedCircleAnimation_createAnimation(int width, int height, int xAdjustment, int yAdjustment, BasicColor basicColor)
{
        AdjustedCircleAnimation adjustedCircleAnimation;
        adjustedCircleAnimation = (AdjustedCircleAnimation { }).jinit_AdjustedCircleAnimation_3(width, height, basicColor);
        adjustedCircleAnimation.initXY(xAdjustment, yAdjustment);
        return adjustedCircleAnimation;
}

AdjustedCircleAnimation AdjustedCircleAnimation_createW(int width, int height, int innerWidth, BasicColor basicColor)
{
        AdjustedCircleAnimation adjustedCircleAnimation;
        adjustedCircleAnimation = (AdjustedCircleAnimation { }).jinit_AdjustedCircleAnimation_3(width, height, basicColor);
        adjustedCircleAnimation.init(innerWidth);
        return adjustedCircleAnimation;
}


