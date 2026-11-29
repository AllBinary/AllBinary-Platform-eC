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

public class UserEmailEventsConfigurationData : JObject
{
public:
   UserEmailEventsConfigurationData jinit_UserEmailEventsConfigurationData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString UserEmailEventsConfigurationData_NAME;

void UserEmailEventsConfigurationData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UserEmailEventsConfigurationData_NAME = JR_lit("EMAIL_EVENTS_CONFIGURATION_NAME");
}


