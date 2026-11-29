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
public class LogFactory : JObject
{
public:

   LogFactory jinit_LogFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void LogFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Log LogFactory_getInstance4(JString specialMessage, JObject anyType, JString functionName, JObject exception)
{
        return (Log { }).jinit_Log_4(specialMessage, anyType, functionName, exception);
}

Log LogFactory_getInstanceF(JString specialMessage, JObject anyType, JString functionName)
{
        return null;
}

Log LogFactory_getInstanceSE(JString specialMessage, JString className, JString functionName, JObject exception)
{
        return LogFactory_getInstance4(specialMessage, className, functionName, exception);
}


