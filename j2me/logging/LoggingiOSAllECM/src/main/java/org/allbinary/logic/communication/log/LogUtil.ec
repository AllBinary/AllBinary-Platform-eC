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

   void jfields_LogUtil()
   {
    this.logFormatUtil = LogFormatUtil_getInstance();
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
        JR_print(JR_ofString((LogUtil_jclinit(), LogUtil_LOG_SUCCESS)));
        JR_println(JR_ofString(message));
   }
   virtual void putFS(JString specialMessage, JString className, JString functionName)
   {
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      CommonSeps jtemp14;
      TsUtil jtemp15;
        JString message;
        jtemp15 = TsUtil_getInstance();
        jtemp14 = CommonSeps_getInstance();
        jtemp13 = (StringMaker { }).jinit_StringMaker_0();
        jtemp12 = jtemp13.append(className);
        jtemp11 = jtemp12.append(jtemp14.COLON);
        jtemp10 = jtemp11.append(Integer_toHexString(jtemp15.hashCode1(this.anyType)));
        className = JString_copy(jtemp10.toString());
        message = this.logFormatUtil.getS(className, functionName, specialMessage);
        JR_print(JR_ofString((LogUtil_jclinit(), LogUtil_LOG_SUCCESS)));
        JR_println(JR_ofString(message));
   }
   virtual void put(JString specialMessage, JObject anyType, JString functionName, JObject exception)
   {
      CommonStrings jtemp16;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
      CommonSeps jtemp23;
      TsUtil jtemp24;
        JString className;
        JString message;
        jtemp16 = CommonStrings_getInstance();
        className = jtemp16.EMPTY;
        
        if (JR_getClass(anyType).getName() != null) {
            
            jtemp24 = TsUtil_getInstance();
            jtemp23 = CommonSeps_getInstance();
            jtemp21 = (StringMaker { }).jinit_StringMaker_0();
            jtemp20 = jtemp21.append(JR_getClass(anyType).getName());
            jtemp19 = jtemp20.append(jtemp23.COLON);
            jtemp18 = jtemp19.append(Integer_toHexString(jtemp24.hashCode1(anyType)));
            className = JString_copy(jtemp18.toString());
        }
        message = this.logFormatUtil.get_(className, functionName, specialMessage, exception);
        JR_print(JR_ofString((LogUtil_jclinit(), LogUtil_LOG_SUCCESS)));
        JR_println(JR_ofString(message));
   }
};

LogUtil LogUtil_instance;
JString LogUtil_LOG_SUCCESS;

void LogUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogUtil_instance = (LogUtil { }).jinit_LogUtil_0();
   
   LogUtil_LOG_SUCCESS = JR_lit("org.allbinary: ");
}

LogUtil LogUtil_getInstance()
{
        return (LogUtil_jclinit(), LogUtil_instance);
}


