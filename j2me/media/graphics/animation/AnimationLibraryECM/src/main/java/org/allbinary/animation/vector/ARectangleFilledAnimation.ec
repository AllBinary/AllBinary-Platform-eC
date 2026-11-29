// Generated Code Do Not Modify
// package org.allbinary.animation.vector
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RectangleFilledAnimation"
import "BasicColorFactory"
import "Graphics"

public class ARectangleFilledAnimation : RectangleFilledAnimation
{
public:
   int x;
   int y;
   ARectangleFilledAnimation jinit_ARectangleFilledAnimation_0()
   {
      BasicColorFactory jtemp1;
      {
        jtemp1 = BasicColorFactory_getInstance();
        jinit_RectangleFilledAnimation_3(0, 0, jtemp1.BLACK);
      }
      return this;
   }
   virtual void nextFrame()
   {
   }
   virtual void paintXY(Graphics graphics, int unusedX, int unusedY)
   {
        RectangleFilledAnimation::paintXY(graphics, this.x, this.y);
   }
};


void ARectangleFilledAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


