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
import "Canvas"
import "Displayable"

public class ScreenRepaintUtil : JObject
{
public:

   ScreenRepaintUtil jinit_ScreenRepaintUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void ScreenRepaintUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void ScreenRepaintUtil_repaint(Displayable displayable)
{
        Canvas canvas;
        canvas = ((Canvas)(displayable));
        canvas.repaint_0();
}


