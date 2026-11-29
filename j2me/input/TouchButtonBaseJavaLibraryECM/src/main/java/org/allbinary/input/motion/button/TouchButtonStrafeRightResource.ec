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

public class TouchButtonStrafeRightResource : TouchButtonResource
{
public:
   TouchButtonStrafeRightResource jinit_TouchButtonStrafeRightResource_0()
   {
      {
        jinit_TouchButtonResource_2(JR_lit("/touch_button_strafe_right_arrow_64_by_64.png"), JR_lit("/touch_button_strafe_right_arrow_hint_64_by_64.png"));
      }
      return this;
   }
};

TouchButtonResource TouchButtonStrafeRightResource_instance;

void TouchButtonStrafeRightResource_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TouchButtonStrafeRightResource_instance = (TouchButtonStrafeRightResource { }).jinit_TouchButtonStrafeRightResource_0();
}

TouchButtonResource TouchButtonStrafeRightResource_getInstance()
{
        return (TouchButtonStrafeRightResource_jclinit(), TouchButtonStrafeRightResource_instance);
}


