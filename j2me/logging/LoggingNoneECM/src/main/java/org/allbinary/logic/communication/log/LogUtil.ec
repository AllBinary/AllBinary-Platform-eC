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

//ActualPlatform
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
   virtual void putP(Log log)
   {
   }
   virtual void putF(JString specialMessage, JObject anyType, JString functionName)
   {
   }
   virtual void putFS(JString specialMessage, JString className, JString functionName)
   {
   }
   virtual void put(JString specialMessage, JObject anyType, JString functionName, JObject exception)
   {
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


