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
// package org.allbinary.logic.communication.smtp.configuration.server
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class EmailServerConfigurationData : JObject
{
public:
   EmailServerConfigurationData jinit_EmailServerConfigurationData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString EmailServerConfigurationData_NAME;
JString EmailServerConfigurationData_SERVER;
JString EmailServerConfigurationData_ACCOUNT;
JString EmailServerConfigurationData_PASSWORD;

void EmailServerConfigurationData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   EmailServerConfigurationData_NAME = JR_lit("EMAIL_SERVER_CONFIGURATION_NAME");
   
   EmailServerConfigurationData_SERVER = JR_lit("EMAIL_SERVER_CONFIGURATION_SERVER");
   
   EmailServerConfigurationData_ACCOUNT = JR_lit("EMAIL_SERVER_CONFIGURATION_ACCOUNT");
   
   EmailServerConfigurationData_PASSWORD = JR_lit("EMAIL_SERVER_CONFIGURATION_PASSWORD");
}


