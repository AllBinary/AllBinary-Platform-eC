// Generated Code Do Not Modify
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "IndexedAnimation"
import "AnimationBehavior"
import "BasicColor"
import "Graphics"

public class FillAnimation : IndexedAnimation
{
public:
   int * pixelBuffer;
   int width;
   int height;
   FillAnimation jinit_FillAnimation_4(int * pixelBuffer, int width, int height, AnimationBehavior animationBehavior)
   {
      {
        jinit_IndexedAnimation_1(animationBehavior);
        this.width = 100;
        this.height = 100;
        this.pixelBuffer = pixelBuffer;
      }
      return this;
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
      BasicColor jtemp1;
        bool changed;
        changed = false;
        jtemp1 = this.getBasicColorP();
        if (this.getBasicColorP() == null || jtemp1.intValue() != basicColor.intValue()) {
            changed = 1;
        }
        IndexedAnimation::setBasicColorP(basicColor);
        if (changed) {
            this.updateModifiers();
        }
   }
   virtual void changeBasicColor(BasicColor basicColor)
   {
      BasicColor jtemp2;
        bool changed;
        changed = false;
        jtemp2 = this.getChangeBasicColor();
        if (this.getChangeBasicColor() == null || jtemp2.intValue() != basicColor.intValue()) {
            changed = 1;
        }
        IndexedAnimation::changeBasicColor(basicColor);
        if (changed) {
            this.updateModifiers();
        }
   }
   virtual void setAlpha(int alpha)
   {
        bool changed;
        changed = false;
        if (this.alphaP != alpha) {
            changed = 1;
        }
        IndexedAnimation::setAlpha(alpha);
        if (changed) {
            this.updateModifiers();
        }
   }
   virtual void setScale(float scaleX, float scaleY)
   {
   }
   virtual void setMaxScale(float maxScaleX, float maxScaleY)
   {
   }
   void updateModifiers()
   {
   }
   virtual void paint(Graphics g)
   {
        g.drawRGB_8_intAintintintintintintboolean((void *)(this.pixelBuffer), 0, this.width, 0, 0, this.width, this.height, true);
   }
};


void FillAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


