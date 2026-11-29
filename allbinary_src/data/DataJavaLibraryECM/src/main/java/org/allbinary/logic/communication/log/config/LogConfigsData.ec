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

public class LogConfigsData : JObject
{
public:
   JString NAME;

   void jfields_LogConfigsData()
   {
    this.NAME = JR_lit("LOG_CONFIGS_NAME");
   }

   LogConfigsData jinit_LogConfigsData_0()
   {
      jinit_JObject_0();
      jfields_LogConfigsData();
      return this;
   }
};

LogConfigsData LogConfigsData_instance;

void LogConfigsData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogConfigsData_instance = (LogConfigsData { }).jinit_LogConfigsData_0();
}

LogConfigsData LogConfigsData_getInstance()
{
        return (LogConfigsData_jclinit(), LogConfigsData_instance);
}


