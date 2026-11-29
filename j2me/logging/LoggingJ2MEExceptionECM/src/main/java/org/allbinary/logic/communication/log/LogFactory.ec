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
import "StringUtil"
import "NullUtil"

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

Log LogFactory_LOG;

void LogFactory_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
      NullUtil jtemp2;
      StringUtil jtemp3;
      NullUtil jtemp4;
   if (jdone) return;
   jdone = true;
   jtemp1 = StringUtil_getInstance();
    jtemp2 = NullUtil_getInstance();
    jtemp3 = StringUtil_getInstance();
    jtemp4 = NullUtil_getInstance();
    
   LogFactory_LOG = (Log { }).jinit_Log_4(jtemp1.EMPTY_STRING, jtemp2.NULL_OBJECT, jtemp3.EMPTY_STRING, jtemp4.NULL_OBJECT);
}

Log LogFactory_getInstanceD()
{
        StringUtil stringUtil;
        NullUtil nullUtil;
        stringUtil = StringUtil_getInstance();
        nullUtil = NullUtil_getInstance();
        return (Log { }).jinit_Log_4(stringUtil.EMPTY_STRING, nullUtil.NULL_OBJECT, stringUtil.EMPTY_STRING, nullUtil.NULL_OBJECT);
}

Log LogFactory_getInstance4(JString specialMessage, JObject anyType, JString functionName, JObject exception)
{
        return (Log { }).jinit_Log_4(specialMessage, anyType, functionName, exception);
}

Log LogFactory_getInstanceF(JString specialMessage, JObject anyType, JString functionName)
{
        return (LogFactory_jclinit(), LogFactory_LOG);
}


