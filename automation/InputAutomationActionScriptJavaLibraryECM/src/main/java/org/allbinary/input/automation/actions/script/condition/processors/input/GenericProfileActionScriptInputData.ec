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

public class GenericProfileActionScriptInputData : JObject
{
public:
   GenericProfileActionScriptInputData jinit_GenericProfileActionScriptInputData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString GenericProfileActionScriptInputData_NAME;
JString GenericProfileActionScriptInputData_TYPE;
JString GenericProfileActionScriptInputData_DELAY;

void GenericProfileActionScriptInputData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GenericProfileActionScriptInputData_NAME = JR_lit("GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME");
   
   GenericProfileActionScriptInputData_TYPE = JR_lit("GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE");
   
   GenericProfileActionScriptInputData_DELAY = JR_lit("GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY");
}


