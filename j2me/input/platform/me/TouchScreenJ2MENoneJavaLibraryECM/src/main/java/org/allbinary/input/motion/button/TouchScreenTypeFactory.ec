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
import "TouchScreenFactory"

public class TouchScreenTypeFactory : JObject
{
public:
   TouchScreenTypeFactory jinit_TouchScreenTypeFactory_0()
   {
      jinit_JObject_0();
      {
        TouchScreenFactory touchScreenFactory;
        touchScreenFactory = TouchScreenFactory_getInstance();
        touchScreenFactory.setTouch(false);
      }
      return this;
   }
};

TouchScreenTypeFactory TouchScreenTypeFactory_instance;

void TouchScreenTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TouchScreenTypeFactory_instance = (TouchScreenTypeFactory { }).jinit_TouchScreenTypeFactory_0();
}

TouchScreenTypeFactory TouchScreenTypeFactory_getInstance()
{
        return (TouchScreenTypeFactory_jclinit(), TouchScreenTypeFactory_instance);
}


