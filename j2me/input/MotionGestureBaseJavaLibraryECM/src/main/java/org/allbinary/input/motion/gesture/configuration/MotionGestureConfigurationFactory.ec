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
// package org.allbinary.input.motion.gesture.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MotionGestureConfiguration"

public class MotionGestureConfigurationFactory : JObject
{
public:
   MotionGestureConfigurationFactory jinit_MotionGestureConfigurationFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

MotionGestureConfiguration MotionGestureConfigurationFactory_config;

void MotionGestureConfigurationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MotionGestureConfigurationFactory_config = (MotionGestureConfiguration { }).jinit_MotionGestureConfiguration_0();
}

MotionGestureConfiguration MotionGestureConfigurationFactory_getInstance()
{
        return (MotionGestureConfigurationFactory_jclinit(), MotionGestureConfigurationFactory_config);
}


