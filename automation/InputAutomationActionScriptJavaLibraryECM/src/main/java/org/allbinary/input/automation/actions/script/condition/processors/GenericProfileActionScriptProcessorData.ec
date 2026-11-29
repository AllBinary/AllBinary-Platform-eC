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
// package org.allbinary.input.automation.actions.script.condition.processors
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class GenericProfileActionScriptProcessorData : JObject
{
public:
   GenericProfileActionScriptProcessorData jinit_GenericProfileActionScriptProcessorData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString GenericProfileActionScriptProcessorData_NAME;

void GenericProfileActionScriptProcessorData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GenericProfileActionScriptProcessorData_NAME = JR_lit("GENERIC_CONFIGURATION_PROFILE_ACTION_PROCESSOR_NAME");
}


