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
// package org.allbinary.graphics.displayable.screen
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Processor"
import "Displayable"
import "ScreenRepaintUtil"

public class ScreenRepaintProcessor : Processor
{
public:
   Displayable displayable;
   ScreenRepaintProcessor jinit_ScreenRepaintProcessor_1(Displayable displayable)
   {
      jinit_Processor_0();
      {
        this.displayable = displayable;
      }
      return this;
   }
   virtual void process()
   {
        ScreenRepaintUtil_repaint(this.displayable);
   }
};


void ScreenRepaintProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


