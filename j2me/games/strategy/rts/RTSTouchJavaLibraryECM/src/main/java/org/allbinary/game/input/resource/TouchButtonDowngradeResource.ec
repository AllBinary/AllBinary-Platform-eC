/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
// package org.allbinary.game.input.resource
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TouchButtonResource"

public class TouchButtonDowngradeResource : TouchButtonResource
{
public:
   TouchButtonDowngradeResource jinit_TouchButtonDowngradeResource_0()
   {
      {
        jinit_TouchButtonResource_2(JR_lit("/touch_button_downgrade_64_by_64.png"), JR_lit("/touch_button_downgrade_hint_64_by_64.png"));
      }
      return this;
   }
};

TouchButtonResource TouchButtonDowngradeResource_instance;

void TouchButtonDowngradeResource_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TouchButtonDowngradeResource_instance = (TouchButtonDowngradeResource { }).jinit_TouchButtonDowngradeResource_0();
}

TouchButtonResource TouchButtonDowngradeResource_getInstance()
{
        return (TouchButtonDowngradeResource_jclinit(), TouchButtonDowngradeResource_instance);
}


