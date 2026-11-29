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
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class UserEmailEventConfigurationData : JObject
{
public:
   UserEmailEventConfigurationData jinit_UserEmailEventConfigurationData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString UserEmailEventConfigurationData_NAME;
JString UserEmailEventConfigurationData_LISTENER_CLASSPATH;

void UserEmailEventConfigurationData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UserEmailEventConfigurationData_NAME = JR_lit("EMAIL_EVENT_CONFIGURATION_NAME");
   
   UserEmailEventConfigurationData_LISTENER_CLASSPATH = JR_lit("EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH");
}


