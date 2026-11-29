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
import "TouchButtonResource"

public class TouchButtonReverseResource : TouchButtonResource
{
public:
   TouchButtonReverseResource jinit_TouchButtonReverseResource_0()
   {
      {
        jinit_TouchButtonResource_2(JR_lit("/touch_button_reverse_64_by_64.png"), JR_lit("/touch_button_reverse_hint_64_by_64.png"));
      }
      return this;
   }
};

TouchButtonResource TouchButtonReverseResource_instance;

void TouchButtonReverseResource_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TouchButtonReverseResource_instance = (TouchButtonReverseResource { }).jinit_TouchButtonReverseResource_0();
}

TouchButtonResource TouchButtonReverseResource_getInstance()
{
        return (TouchButtonReverseResource_jclinit(), TouchButtonReverseResource_instance);
}


