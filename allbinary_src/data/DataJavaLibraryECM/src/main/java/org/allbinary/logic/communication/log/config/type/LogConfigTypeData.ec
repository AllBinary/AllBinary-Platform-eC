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
// package org.allbinary.logic.communication.log.config.type
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class LogConfigTypeData : JObject
{
public:
   JString NAME;
   JString DESCRIPTION;

   void jfields_LogConfigTypeData()
   {
    this.NAME = JR_lit("LOG_CONFIG_TYPE_NAME");
    this.DESCRIPTION = JR_lit("LOG_CONFIG_TYPE_DESCRIPTION");
   }
   LogConfigTypeData jinit_LogConfigTypeData_0()
   {
      jinit_JObject_0();
      jfields_LogConfigTypeData();
      {
      }
      return this;
   }
};

LogConfigTypeData LogConfigTypeData_instance;

void LogConfigTypeData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogConfigTypeData_instance = (LogConfigTypeData { }).jinit_LogConfigTypeData_0();
}

LogConfigTypeData LogConfigTypeData_getInstance()
{
        return (LogConfigTypeData_jclinit(), LogConfigTypeData_instance);
}


