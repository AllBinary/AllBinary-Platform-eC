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
// package org.allbinary.business.user.modules.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonDataFileStrings"

public class UserConfigurationData : JObject
{
public:
   UserConfigurationData jinit_UserConfigurationData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString UserConfigurationData_NAME;
JString UserConfigurationData_UNCRYPTED_EXTENSION;
JString UserConfigurationData_ENCRYPTED_EXTENSION;

void UserConfigurationData_jclinit()
{
   static bool jdone = false;
      CommonDataFileStrings jtemp1;
      CommonDataFileStrings jtemp2;
   if (jdone) return;
   jdone = true;
   
   UserConfigurationData_NAME = JR_lit("USER_CONFIGURATION_NAME");
   jtemp1 = CommonDataFileStrings_getInstance();
    
   UserConfigurationData_UNCRYPTED_EXTENSION = jtemp1.UNCRYPTED_EXTENSION;
   jtemp2 = CommonDataFileStrings_getInstance();
    
   UserConfigurationData_ENCRYPTED_EXTENSION = jtemp2.ENCRYPTED_EXTENSION;
}


