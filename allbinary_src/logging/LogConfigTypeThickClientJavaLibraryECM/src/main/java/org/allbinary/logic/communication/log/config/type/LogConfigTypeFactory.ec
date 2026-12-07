/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "LogConfigType"
import "LogConfigTypes"

public class LogConfigTypeFactory : JObject
{
public:
   JString NO_DESCRIPTION;
   LogConfigType OS;
   LogConfigType FACTORYERROR;
   LogConfigType FILE_;
   LogConfigType FILEERROR;
   LogConfigType IDLOGGING;
   LogConfigType REPLACE;
   LogConfigType REPLACE_INFO;
   LogConfigType REPLACEERROR;

   void jfields_LogConfigTypeFactory()
   {
    this.NO_DESCRIPTION = JR_lit("No Description");
    this.OS = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Operating System"), this.NO_DESCRIPTION);
    this.FACTORYERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Factory Error"), this.NO_DESCRIPTION);
    this.FILE_ = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("File"), this.NO_DESCRIPTION);
    this.FILEERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("File Error"), this.NO_DESCRIPTION);
    this.IDLOGGING = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("ID Logging"), this.NO_DESCRIPTION);
    this.REPLACE = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Replace"), this.NO_DESCRIPTION);
    this.REPLACE_INFO = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Replace Info"), this.NO_DESCRIPTION);
    this.REPLACEERROR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Replace Error"), this.NO_DESCRIPTION);
   }
   LogConfigTypeFactory jinit_LogConfigTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_LogConfigTypeFactory();
      {
        (LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).add(this.OS);
        (LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).add(this.FACTORYERROR);
      }
      return this;
   }
};

LogConfigTypeFactory LogConfigTypeFactory_instance;

void LogConfigTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogConfigTypeFactory_instance = (LogConfigTypeFactory { }).jinit_LogConfigTypeFactory_0();
}

LogConfigTypeFactory LogConfigTypeFactory_getInstance()
{
        return (LogConfigTypeFactory_jclinit(), LogConfigTypeFactory_instance);
}


