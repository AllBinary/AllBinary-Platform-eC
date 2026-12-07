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
// package org.allbinary.graphics.canvas.transition.progress
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ARunnable"
import "SimpleProgressActivityInterface"
import "ProgressCanvas"
import "MidletActivityBase"
import "Activity"

public class ProgressRunnable : ARunnable
{
public:
   SimpleProgressActivityInterface midletActivity;
   ProgressCanvas progressCanvas;
   ProgressRunnable jinit_ProgressRunnable_2(Activity midletActivity, ProgressCanvas progressCanvas)
   {
      jinit_ARunnable_0();
      {
        MidletActivityBase midletActivity2;
        midletActivity2 = ((MidletActivityBase)(midletActivity));
        this.midletActivity = ((SimpleProgressActivityInterface)(midletActivity2));
        this.progressCanvas = progressCanvas;
      }
      return this;
   }
   virtual void run()
   {
   }
};


void ProgressRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


