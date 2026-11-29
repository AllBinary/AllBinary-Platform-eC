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
import "NoButtonsTouchInputFactory"
import "BaseTouchInput"

public class TouchButtonsBuilderFactory : JObject
{
public:

   TouchButtonsBuilderFactory jinit_TouchButtonsBuilderFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual BaseTouchInput getInstance()
   {
        return NoButtonsTouchInputFactory_getInstance();
   }
};

TouchButtonsBuilderFactory TouchButtonsBuilderFactory_NO_TOUCH_BUTTON_BUILDER_FACTORY;

void TouchButtonsBuilderFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TouchButtonsBuilderFactory_NO_TOUCH_BUTTON_BUILDER_FACTORY = (TouchButtonsBuilderFactory { }).jinit_TouchButtonsBuilderFactory_0();
}


