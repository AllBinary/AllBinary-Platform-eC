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
import "Animation"
import "ColorCompositeInterface"
import "AngleFactory"
import "BasicColor"
import "Graphics"

public class CircleAnimation : Animation
{
public:
   int TOTAL_ANGLE;
   int width;
   int height;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ColorCompositeInterface") || !strcmp(jname, "BasicColorCompositeSetterInterface") || Animation::jimplements(jname);
   }

   void jfields_CircleAnimation()
   {
      AngleFactory jtemp1;
    jtemp1 = AngleFactory_getInstance();
    this.TOTAL_ANGLE = ((int) jtemp1.TOTAL_ANGLE);
   }
   CircleAnimation jinit_CircleAnimation_3(int width, int height, BasicColor basicColor)
   {
      jinit_Animation_0();
      jfields_CircleAnimation();
      {
        this.width = width;
        this.height = height;
        this.setBasicColorP(basicColor);
      }
      return this;
   }
   virtual void nextFrame()
   {
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
        graphics.drawArc_6_intintintintintint(x, y, this.width, this.height, 0, this.TOTAL_ANGLE);
   }
   virtual BasicColor getBasicColorP()
   {
        return Animation::getBasicColorP();
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        Animation::setBasicColorP(basicColor);
   }
};


void CircleAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


