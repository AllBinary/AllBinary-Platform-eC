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
// package org.allbinary.business.context.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonDataFileStrings"

public class ContextConfigurationData : JObject
{
public:
   JString NAME;
   JString UNCRYPTED_EXTENSION;
   JString ENCRYPTED_EXTENSION;

   void jfields_ContextConfigurationData()
   {
      CommonDataFileStrings jtemp1;
      CommonDataFileStrings jtemp2;
    this.NAME = JR_lit("CONTEXT_CONFIGURATION_NAME");
    jtemp1 = CommonDataFileStrings_getInstance();
    this.UNCRYPTED_EXTENSION = jtemp1.UNCRYPTED_EXTENSION;
    jtemp2 = CommonDataFileStrings_getInstance();
    this.ENCRYPTED_EXTENSION = jtemp2.ENCRYPTED_EXTENSION;
   }
   ContextConfigurationData jinit_ContextConfigurationData_0()
   {
      jinit_JObject_0();
      jfields_ContextConfigurationData();
      {
      }
      return this;
   }
};

ContextConfigurationData ContextConfigurationData_instance;

void ContextConfigurationData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ContextConfigurationData_instance = (ContextConfigurationData { }).jinit_ContextConfigurationData_0();
}

ContextConfigurationData ContextConfigurationData_getInstance()
{
        return (ContextConfigurationData_jclinit(), ContextConfigurationData_instance);
}


