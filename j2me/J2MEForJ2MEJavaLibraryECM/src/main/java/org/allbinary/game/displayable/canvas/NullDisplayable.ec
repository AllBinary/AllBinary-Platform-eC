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
import "GameStatisticsFactory"
import "BaseGameStatistics"
import "Graphics"

//J2MEForJ2ME
public class NullDisplayable : Canvas
{
public:
   BaseGameStatistics baseGameStatistics;

   void jfields_NullDisplayable()
   {
    this.baseGameStatistics = GameStatisticsFactory_getInstance();
   }
   NullDisplayable jinit_NullDisplayable_0()
   {
      jinit_Canvas_0();
      jfields_NullDisplayable();
      {
      }
      return this;
   }
   virtual void paint_1_Graphics(Graphics graphics)
   {
        this.baseGameStatistics.nextRefresh();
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


