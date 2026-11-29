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
// package org.allbinary.logic.communication.log
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Log"

public class LogUtil : JObject
{
public:
   LogUtil jinit_LogUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void putL(Log log)
   {
        JString specialMessage;
        JObject anyType;
        JString functionName;
        JObject exception;
        specialMessage = log.getSpecialMessage();
        anyType = log.getObject();
        functionName = log.getFunctionName();
        exception = log.getThrowable();
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void putF(JString specialMessage, JObject anyType, JString functionName)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void putFS(JString specialMessage, JString className, JString functionName)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void put(JString specialMessage, JObject anyType, JString functionName, JObject exception)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

LogUtil LogUtil_instance;

void LogUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogUtil_instance = (LogUtil { }).jinit_LogUtil_0();
}

LogUtil LogUtil_getInstance()
{
        return (LogUtil_jclinit(), LogUtil_instance);
}


