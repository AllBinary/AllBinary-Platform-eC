// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Canvas"
import "Graphics"

//Temp should not be in any build
public class NullDisplayable : Canvas
{
public:
   NullDisplayable jinit_NullDisplayable_0()
   {
      jinit_Canvas_0();
      {
      }
      return this;
   }
   virtual void paint_1_Graphics(Graphics graphics)
   {
   }
};

NullDisplayable NullDisplayable_SINGLETON;

void NullDisplayable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullDisplayable_SINGLETON = (NullDisplayable { }).jinit_NullDisplayable_0();
}

NullDisplayable NullDisplayable_getInstance()
{
        return (NullDisplayable_jclinit(), NullDisplayable_SINGLETON);
}


