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
import "TouchScreenTypesFactory"
import "TouchScreenType"

public class TouchScreenFactory : JObject
{
public:
   bool multiTouch;
   bool touch;
   TouchScreenType touchScreenType;

   void jfields_TouchScreenFactory()
   {
      TouchScreenTypesFactory jtemp1;
    jtemp1 = TouchScreenTypesFactory_getInstance();
    this.touchScreenType = jtemp1.NOTOUCH;
   }
   TouchScreenFactory jinit_TouchScreenFactory_0()
   {
      jinit_JObject_0();
      jfields_TouchScreenFactory();
      {
      }
      return this;
   }
   virtual bool isMultiTouch()
   {
        return this.multiTouch;
   }
   virtual void setTouch(bool touch)
   {
   }
   virtual bool isTouch()
   {
        return this.touch;
   }
   virtual TouchScreenType getTouchScreenType()
   {
        return this.touchScreenType;
   }
};

TouchScreenFactory TouchScreenFactory_SINGLETON;

void TouchScreenFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TouchScreenFactory_SINGLETON = (TouchScreenFactory { }).jinit_TouchScreenFactory_0();
}

TouchScreenFactory TouchScreenFactory_getInstance()
{
        return (TouchScreenFactory_jclinit(), TouchScreenFactory_SINGLETON);
}


