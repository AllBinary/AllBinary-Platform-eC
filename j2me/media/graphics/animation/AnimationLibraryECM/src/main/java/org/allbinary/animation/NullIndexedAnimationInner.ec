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
import "NullIndexedAnimation"
import "IndexedAnimationBehavior"
import "Graphics"

public class NullIndexedAnimationInner : NullIndexedAnimation
{
public:
   NullIndexedAnimationInner jinit_NullIndexedAnimationInner_0()
   {
      {
        jinit_NullIndexedAnimation_1((IndexedAnimationBehavior { }).jinit_IndexedAnimationBehavior_2(1, 250));
      }
      return this;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
   }
};


void NullIndexedAnimationInner_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


