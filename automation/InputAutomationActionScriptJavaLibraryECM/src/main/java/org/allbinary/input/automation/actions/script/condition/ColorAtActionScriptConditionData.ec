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
// package org.allbinary.input.automation.actions.script.condition
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ColorAtActionScriptConditionData : JObject
{
public:
   ColorAtActionScriptConditionData jinit_ColorAtActionScriptConditionData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString ColorAtActionScriptConditionData_NAME;
JString ColorAtActionScriptConditionData_LOCATION_X;
JString ColorAtActionScriptConditionData_LOCATION_Y;
JString ColorAtActionScriptConditionData_MIN_RED;
JString ColorAtActionScriptConditionData_MAX_RED;
JString ColorAtActionScriptConditionData_MIN_GREEN;
JString ColorAtActionScriptConditionData_MAX_GREEN;
JString ColorAtActionScriptConditionData_MIN_BLUE;
JString ColorAtActionScriptConditionData_MAX_BLUE;

void ColorAtActionScriptConditionData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ColorAtActionScriptConditionData_NAME = JR_lit("COLOR_AT_ACTION_CONDITION_NAME");
   
   ColorAtActionScriptConditionData_LOCATION_X = JR_lit("COLOR_AT_ACTION_CONDITION_LOCATION_X");
   
   ColorAtActionScriptConditionData_LOCATION_Y = JR_lit("COLOR_AT_ACTION_CONDITION_LOCATION_Y");
   
   ColorAtActionScriptConditionData_MIN_RED = JR_lit("COLOR_AT_ACTION_CONDITION_MIN_RED");
   
   ColorAtActionScriptConditionData_MAX_RED = JR_lit("COLOR_AT_ACTION_CONDITION_MAX_RED");
   
   ColorAtActionScriptConditionData_MIN_GREEN = JR_lit("COLOR_AT_ACTION_CONDITION_MIN_GREEN");
   
   ColorAtActionScriptConditionData_MAX_GREEN = JR_lit("COLOR_AT_ACTION_CONDITION_MAX_GREEN");
   
   ColorAtActionScriptConditionData_MIN_BLUE = JR_lit("COLOR_AT_ACTION_CONDITION_MIN_BLUE");
   
   ColorAtActionScriptConditionData_MAX_BLUE = JR_lit("COLOR_AT_ACTION_CONDITION_MAX_BLUE");
}


