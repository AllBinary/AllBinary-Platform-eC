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
import "CommonSeps"
import "LogFormatUtil"
import "Log"
import "NullUtil"
import "StringMaker"
import "TsUtil"

//ActualPlatform
public class LogUtil : JObject
{
public:
   CommonSeps commonSeps;
   LogFormatUtil logFormatUtil;
   JString LABEL;

   void jfields_LogUtil()
   {
    this.commonSeps = CommonSeps_getInstance();
    this.logFormatUtil = LogFormatUtil_getInstance();
    this.LABEL = JR_lit("org.allbinary");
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
      NullUtil jtemp1;
        jtemp1 = NullUtil_getInstance();
        this.put(specialMessage, anyType, functionName, jtemp1.NULL_OBJECT);
   }
   virtual void putFS(JString specialMessage, JString string, JString functionName)
   {
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        this.putS(specialMessage, string, functionName, jtemp2.NULL_OBJECT);
   }
   virtual void put(JString specialMessage, JObject anyType, JString functionName, JObject exception)
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      TsUtil jtemp8;
        JString className;
        JString message;
        className = this.LABEL;
        
        jtemp8 = TsUtil_getInstance();
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(JR_getClass(anyType).getName());
        jtemp4 = jtemp5.append(this.commonSeps.COLON);
        jtemp3 = jtemp4.append(Integer_toHexString(jtemp8.hashCode1(anyType)));
        className = JString_copy(jtemp3.toString());
        message = this.logFormatUtil.get_(className, functionName, specialMessage, exception);
        android_util.Log.i(this.LABEL, message);
   }
   virtual void putS(JString specialMessage, JString string, JString functionName, JObject exception)
   {
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      TsUtil jtemp13;
        JString className;
        JString message;
        className = this.LABEL;
        jtemp13 = TsUtil_getInstance();
        jtemp12 = (StringMaker { }).jinit_StringMaker_0();
        jtemp11 = jtemp12.append(string);
        jtemp10 = jtemp11.append(this.commonSeps.COLON);
        jtemp9 = jtemp10.append(Integer_toHexString(jtemp13.hashCode1(string)));
        className = JString_copy(jtemp9.toString());
        message = this.logFormatUtil.get_(className, functionName, specialMessage, exception);
        android_util.Log.i(this.LABEL, message);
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


