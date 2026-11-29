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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TouchButtonsPaintable"
import "Paintable"
import "BasicColor"

public class TouchButtonsPaintableFactory : JObject
{
public:

   TouchButtonsPaintableFactory jinit_TouchButtonsPaintableFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void TouchButtonsPaintableFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Paintable TouchButtonsPaintableFactory_getInstance1(BasicColor basicColor)
{
        return (TouchButtonsPaintable { }).jinit_TouchButtonsPaintable_1(basicColor);
}


