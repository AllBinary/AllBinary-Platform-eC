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
import "CommonStrings"
import "StringMaker"
import "CommonSeps"
import "TsUtil"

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
        specialMessage = log.getSpecialMessage();
        anyType = log.getObject();
        functionName = log.getFunctionName();
        exception = log.getThrowable();
        this.put(specialMessage, anyType, functionName, exception);
   }
   virtual void putF(JString specialMessage, JObject anyType, JString functionName)
   {
      CommonStrings jtemp1;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      CommonSeps jtemp8;
      TsUtil jtemp9;
        JString className;
        JString message;
        jtemp1 = CommonStrings_getInstance();
        className = jtemp1.EMPTY;
        
        if (JR_getClass(anyType).getName() != null) {
            
            jtemp9 = TsUtil_getInstance();
            jtemp8 = CommonSeps_getInstance();
            jtemp6 = (StringMaker { }).jinit_StringMaker_0();
            jtemp5 = jtemp6.append(JR_getClass(anyType).getName());
            jtemp4 = jtemp5.append(jtemp8.COLON);
            jtemp3 = jtemp4.append(Integer_toHexString(jtemp9.hashCode1(anyType)));
            className = JString_copy(jtemp3.toString());
        }
        message = this.logFormatUtil.getS(className, functionName, specialMessage);
        JR_print(JR_ofString(this.LOG_SUCCESS));
        JR_println(JR_ofString(message));
   }
   virtual void putFS(JString specialMessage, JString className, JString functionName)
   {
        JString message;
        message = this.logFormatUtil.getS(className, functionName, specialMessage);
        JR_print(JR_ofString(this.LOG_SUCCESS));
        JR_println(JR_ofString(message));
   }
   virtual void put(JString specialMessage, JObject anyType, JString functionName, JObject exception)
   {
      CommonStrings jtemp10;
      TsUtil jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      CommonSeps jtemp18;
        JString className;
        JString message;
        jtemp10 = CommonStrings_getInstance();
        className = jtemp10.EMPTY;
        
        if (JR_getClass(anyType).getName() != null) {
            int hashCodeValue;
            JString hexString;
            jtemp12 = TsUtil_getInstance();
            hashCodeValue = jtemp12.hashCode1(anyType);
            hexString = Integer_toHexString(hashCodeValue);
            
            jtemp18 = CommonSeps_getInstance();
            jtemp16 = (StringMaker { }).jinit_StringMaker_0();
            jtemp15 = jtemp16.append(JR_getClass(anyType).getName());
            jtemp14 = jtemp15.append(jtemp18.COLON);
            jtemp13 = jtemp14.append(hexString);
            className = JString_copy(jtemp13.toString());
        }
        message = this.logFormatUtil.get_(className, functionName, specialMessage, exception);
        JR_print(JR_ofString(this.LOG_SUCCESS));
        JR_println(JR_ofString(message));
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


