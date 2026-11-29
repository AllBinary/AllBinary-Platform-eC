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
import "StringUtil"
import "NullUtil"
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

Log LogFactory_getInstanceD()
{
        StringUtil stringUtil;
        NullUtil nullUtil;
        stringUtil = StringUtil_getInstance();
        nullUtil = NullUtil_getInstance();
        return (Log { }).jinit_Log_4(stringUtil.EMPTY_STRING, nullUtil.NULL_OBJECT, stringUtil.EMPTY_STRING, nullUtil.NULL_OBJECT);
}

Log LogFactory_getInstanceNoF(JString specialMessage, JObject anyType, JObject exception)
{
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return (Log { }).jinit_Log_4(specialMessage, anyType, jtemp1.EMPTY_STRING, exception);
}

Log LogFactory_getInstance4(JString specialMessage, JObject anyType, JString functionName, JObject exception)
{
        return (Log { }).jinit_Log_4(specialMessage, anyType, functionName, exception);
}

Log LogFactory_getInstanceF(JString specialMessage, JObject anyType, JString functionName)
{
        NullUtil nullUtil;
        nullUtil = NullUtil_getInstance();
        return (Log { }).jinit_Log_4(specialMessage, anyType, functionName, nullUtil.NULL_OBJECT);
}


