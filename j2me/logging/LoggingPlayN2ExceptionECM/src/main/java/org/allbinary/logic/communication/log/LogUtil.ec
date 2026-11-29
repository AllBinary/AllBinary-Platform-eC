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
import "PreLogUtil"
import "CommonStrings"
import "PlayN"

//ActualPlatform
public class LogUtil : JObject
{
public:
   LogFormatUtil logFormatUtil;
   JString LOG_SUCCESS;

   void jfields_LogUtil()
   {
    this.logFormatUtil = LogFormatUtil_getInstance();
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
        if (log == null) {
            return;
        }
        specialMessage = log.getSpecialMessage();
        anyType = log.getObject();
        functionName = log.getFunctionName();
        exception = log.getThrowable();
        this.put(specialMessage, anyType, functionName, exception);
   }
   virtual void putF(JString specialMessage, JObject anyType, JString functionName)
   {
      CommonStrings jtemp1;
        JString className;
        JString message;
        PlayN playN;
        className = PreLogUtil_getClassName(anyType);
        if (className == null) {
            jtemp1 = CommonStrings_getInstance();
            className = jtemp1.EMPTY;
        }
        message = this.logFormatUtil.getS(className, functionName, specialMessage);
        playN = PlayN_getInstance();
        
        playN.log().debug(JR_concat(JR_ofString(this.LOG_SUCCESS), JR_ofString(message)));
   }
   virtual void putFS(JString specialMessage, JString className, JString functionName)
   {
        JString message;
        PlayN playN;
        message = this.logFormatUtil.getS(className, functionName, specialMessage);
        playN = PlayN_getInstance();
        
        playN.log().debug(JR_concat(JR_ofString(this.LOG_SUCCESS), JR_ofString(message)));
   }
   virtual void put(JString specialMessage, JObject anyType, JString functionName, JObject exception)
   {
      CommonStrings jtemp4;
        JString className;
        JString message;
        PlayN playN;
        className = PreLogUtil_getClassName(anyType);
        if (className == null) {
            jtemp4 = CommonStrings_getInstance();
            className = jtemp4.EMPTY;
        }
        message = this.logFormatUtil.get_(className, functionName, specialMessage, exception);
        playN = PlayN_getInstance();
        if (exception != null) {
            
            playN.log().error(JR_concat(JR_ofString(this.LOG_SUCCESS), JR_ofString(message)), ((Throwable)(exception)));
        } else {
            
            playN.log().debug(JR_concat(JR_ofString(this.LOG_SUCCESS), JR_ofString(message)));
        }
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


