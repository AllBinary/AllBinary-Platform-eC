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
// package org.allbinary.graphics.paint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InitUpdatePaintable"
import "Animation"
import "Graphics"

public class AnimationCompositePaintable : InitUpdatePaintable
{
public:
   Animation animationInterface;
   AnimationCompositePaintable jinit_AnimationCompositePaintable_1(Animation animationInterface)
   {
      jinit_InitUpdatePaintable_0();
      {
        this.animationInterface = animationInterface;
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
        this.animationInterface.paintXY(graphics, 0, 0);
   }
   virtual void paintThreed(Graphics graphics)
   {
        this.animationInterface.paintThreedXYZ(graphics, 0, 0, 0);
   }
};


void AnimationCompositePaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


