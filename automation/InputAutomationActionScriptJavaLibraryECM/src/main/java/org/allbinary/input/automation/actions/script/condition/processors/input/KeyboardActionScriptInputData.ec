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
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class KeyboardActionScriptInputData : JObject
{
public:
   KeyboardActionScriptInputData jinit_KeyboardActionScriptInputData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString KeyboardActionScriptInputData_NAME;
JString KeyboardActionScriptInputData_KEY;
JString KeyboardActionScriptInputData_DELAY_BETWEEN_KEYS;
JString KeyboardActionScriptInputData_PRESS;
JString KeyboardActionScriptInputData_RELEASE;

void KeyboardActionScriptInputData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   KeyboardActionScriptInputData_NAME = JR_lit("KEY_ACTION_INPUT_NAME");
   
   KeyboardActionScriptInputData_KEY = JR_lit("KEY_ACTION_INPUT_KEY");
   
   KeyboardActionScriptInputData_DELAY_BETWEEN_KEYS = JR_lit("KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS");
   
   KeyboardActionScriptInputData_PRESS = JR_lit("KEY_ACTION_INPUT_PRESS");
   
   KeyboardActionScriptInputData_RELEASE = JR_lit("KEY_ACTION_INPUT_RELEASE");
}


