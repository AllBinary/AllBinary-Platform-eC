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

public class NullIndexedAnimation : IndexedAnimation
{
public:
   NullIndexedAnimation jinit_NullIndexedAnimation_1(AnimationBehavior animationBehavior)
   {
      {
        jinit_IndexedAnimation_1(animationBehavior);
      }
      return this;
   }
   virtual int getAnimationSize()
   {
        return 0;
   }
};


void NullIndexedAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


