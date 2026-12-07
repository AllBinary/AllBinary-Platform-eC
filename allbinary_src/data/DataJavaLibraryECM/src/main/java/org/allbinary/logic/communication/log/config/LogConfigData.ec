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
// package org.allbinary.logic.communication.log.config
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class LogConfigData : JObject
{
public:
   JString NAME;
   JString DESCRIPTION;
   JString FILE_;

   void jfields_LogConfigData()
   {
    this.NAME = JR_lit("LOG_CONFIG_NAME");
    this.DESCRIPTION = JR_lit("LOG_CONFIG_DESCRIPTION");
    this.FILE_ = JR_lit("LOG_CONFIG_FILE");
   }
   LogConfigData jinit_LogConfigData_0()
   {
      jinit_JObject_0();
      jfields_LogConfigData();
      {
      }
      return this;
   }
};

LogConfigData LogConfigData_instance;

void LogConfigData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogConfigData_instance = (LogConfigData { }).jinit_LogConfigData_0();
}

LogConfigData LogConfigData_getInstance()
{
        return (LogConfigData_jclinit(), LogConfigData_instance);
}


