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
import "LogFormatUtil"
import "Log"

//ActualPlatform
public class LogUtil : JObject
{
public:
   LogFormatUtil logFormatUtil;
   JString LABEL;
   JString LOG_SUCCESS;

   void jfields_LogUtil()
   {
    this.logFormatUtil = LogFormatUtil_getInstance();
    this.LABEL = JR_lit("org.allbinary");
    this.LOG_SUCCESS = JR_lit("org.allbinary: ");
   }
   LogUtil jinit_LogUtil_0()
   {
      jinit_JObject_0();
      jfields_LogUtil();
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
        if (log != null) {
            this.put(specialMessage, anyType, functionName, exception);
        }
   }
   virtual void putF(JString specialMessage, JObject anyType, JString functionName)
   {
   }
   virtual void putFS(JString specialMessage, JString className, JString functionName)
   {
   }
   virtual void put(JString specialMessage, JObject anyType, JString functionName, JObject exception)
   {
        JString className;
        JString message;
        className = this.LABEL;
        
        className = JR_getClass(anyType).getName();
        message = this.logFormatUtil.get_(className, functionName, specialMessage, exception);
        android_util.Log.i(this.LABEL, JR_concat(JR_ofString(this.LOG_SUCCESS), JR_ofString(message)));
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


