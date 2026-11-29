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
import "TouchButtonsPaintableComposite"
import "ProcessPaintable"
import "InputMappingInterface"
import "BasicColor"

public class TouchButtonsPaintableCompositeFactory : JObject
{
public:

   TouchButtonsPaintableCompositeFactory jinit_TouchButtonsPaintableCompositeFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void TouchButtonsPaintableCompositeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

ProcessPaintable TouchButtonsPaintableCompositeFactory_getInstance2(JObject inputMappingInterface, BasicColor basicColor)
{
        return (TouchButtonsPaintableComposite { }).jinit_TouchButtonsPaintableComposite_2(inputMappingInterface, basicColor);
}


