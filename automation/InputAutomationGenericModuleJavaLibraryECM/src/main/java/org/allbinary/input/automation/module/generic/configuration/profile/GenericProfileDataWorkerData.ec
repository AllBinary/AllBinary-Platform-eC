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
// package org.allbinary.input.automation.module.generic.configuration.profile
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class GenericProfileDataWorkerData : JObject
{
public:
   GenericProfileDataWorkerData jinit_GenericProfileDataWorkerData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString GenericProfileDataWorkerData_NAME;

void GenericProfileDataWorkerData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GenericProfileDataWorkerData_NAME = JR_lit("GENERIC_PROFILE_DATA_WORKER_NAME");
}


