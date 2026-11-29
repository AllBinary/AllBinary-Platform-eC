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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class GenericProfileActionData : JObject
{
public:
   GenericProfileActionData jinit_GenericProfileActionData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString GenericProfileActionData_NAME;
JString GenericProfileActionData_SCRIPT;

void GenericProfileActionData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GenericProfileActionData_NAME = JR_lit("GENERIC_CONFIGURATION_PROFILE_ACTION_NAME");
   
   GenericProfileActionData_SCRIPT = JR_lit("GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT");
}


