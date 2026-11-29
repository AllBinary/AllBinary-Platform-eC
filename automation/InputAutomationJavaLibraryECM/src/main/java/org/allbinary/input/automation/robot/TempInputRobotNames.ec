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
// package org.allbinary.input.automation.robot
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class TempInputRobotNames : JObject
{
public:
   TempInputRobotNames jinit_TempInputRobotNames_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString TempInputRobotNames_LOW_NAME;
JString TempInputRobotNames_SYS_NAME;
JString TempInputRobotNames_DX_NAME;

void TempInputRobotNames_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TempInputRobotNames_LOW_NAME = JR_lit("Low Level");
   
   TempInputRobotNames_SYS_NAME = JR_lit("System Drivers");
   
   TempInputRobotNames_DX_NAME = JR_lit("DirectX");
}


