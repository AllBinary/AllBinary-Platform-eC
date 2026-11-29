/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "TouchScreenType"

public class TouchScreenTypesFactory : JObject
{
public:
   TouchScreenType FINGER;
   TouchScreenType NOTOUCH;
   TouchScreenType STYLUS;
   TouchScreenType UNDEFINED;

   void jfields_TouchScreenTypesFactory()
   {
    this.FINGER = (TouchScreenType { }).jinit_TouchScreenType_1(JR_lit("Finger"));
    this.NOTOUCH = (TouchScreenType { }).jinit_TouchScreenType_1(JR_lit("No Touch"));
    this.STYLUS = (TouchScreenType { }).jinit_TouchScreenType_1(JR_lit("Stylus"));
    this.UNDEFINED = (TouchScreenType { }).jinit_TouchScreenType_1(JR_lit("Undefined"));
   }

   TouchScreenTypesFactory jinit_TouchScreenTypesFactory_0()
   {
      jinit_JObject_0();
      jfields_TouchScreenTypesFactory();
      return this;
   }
};

TouchScreenTypesFactory TouchScreenTypesFactory_instance;

void TouchScreenTypesFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TouchScreenTypesFactory_instance = (TouchScreenTypesFactory { }).jinit_TouchScreenTypesFactory_0();
}

TouchScreenTypesFactory TouchScreenTypesFactory_getInstance()
{
        return (TouchScreenTypesFactory_jclinit(), TouchScreenTypesFactory_instance);
}


