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

public class TouchButtonUpgradeResource : TouchButtonResource
{
public:
   TouchButtonUpgradeResource jinit_TouchButtonUpgradeResource_0()
   {
      {
        jinit_TouchButtonResource_2(JR_lit("/touch_button_upgrade_64_by_64.png"), JR_lit("/touch_button_upgrade_hint_64_by_64.png"));
      }
      return this;
   }
};

TouchButtonResource TouchButtonUpgradeResource_instance;

void TouchButtonUpgradeResource_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TouchButtonUpgradeResource_instance = (TouchButtonUpgradeResource { }).jinit_TouchButtonUpgradeResource_0();
}

TouchButtonResource TouchButtonUpgradeResource_getInstance()
{
        return (TouchButtonUpgradeResource_jclinit(), TouchButtonUpgradeResource_instance);
}


