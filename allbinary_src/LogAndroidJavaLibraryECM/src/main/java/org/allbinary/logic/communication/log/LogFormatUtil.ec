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
import "TimeStampUtil"
import "CommonSeps"
import "CommonLabels"
import "StringMaker"
import "StringUtil"
import "ExceptionUtil"
import "NullUtil"

//ActualPlatform
public class LogFormatUtil : JObject
{
public:
   TimeStampUtil timeStampUtil;
   CommonSeps commonSeps;
   JString NONE;
   JString LOG_ERROR;
   JString EMPTY;
   JString STACK_TRACE;
   JString TIME;
   JString CLASS_NAME;
   JString FUNCTION_CALL;
   JString SPECIAL_MESSAGE;
   StringUtil stringUtil;
   ExceptionUtil exceptionUtil;
   NullUtil nullUtil;

   void jfields_LogFormatUtil()
   {
      CommonLabels jtemp1;
    this.timeStampUtil = TimeStampUtil_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.NONE = JR_lit("None");
    this.LOG_ERROR = JR_lit("\nLog-Error: ");
    this.EMPTY = JR_lit("Empty");
    this.STACK_TRACE = JR_lit("\nStack Trace: ");
    this.TIME = JR_lit("Time: ");
    this.CLASS_NAME = this.commonSeps.SPACE;
    jtemp1 = CommonLabels_getInstance();
    this.FUNCTION_CALL = jtemp1.COLON_SEP;
    this.SPECIAL_MESSAGE = JR_lit("> ");
    this.stringUtil = StringUtil_getInstance();
    this.exceptionUtil = ExceptionUtil_getInstance();
    this.nullUtil = NullUtil_getInstance();
   }
   LogFormatUtil jinit_LogFormatUtil_0()
   {
      jinit_JObject_0();
      jfields_LogFormatUtil();
      {
      }
      return this;
   }
   virtual JString get_(JString className, JString functionName, JString specialMessage, JObject exception)
   {
        StringMaker stringBuffer;
        stringBuffer = this.getF(className, functionName);
        stringBuffer.append(this.getO(exception));
        stringBuffer.append(this.SPECIAL_MESSAGE);
        stringBuffer.append(specialMessage);
        stringBuffer.append(this.commonSeps.NEW_LINE);
        return stringBuffer.toString();
   }
   virtual JString getS(JString className, JString functionName, JString specialMessage)
   {
        StringMaker stringBuffer;
        stringBuffer = this.getF(className, functionName);
        stringBuffer.append(this.SPECIAL_MESSAGE);
        stringBuffer.append(specialMessage);
        stringBuffer.append(this.commonSeps.NEW_LINE);
        return stringBuffer.toString();
   }
   StringMaker getF(JString className, JString functionName)
   {
        StringMaker stringBuffer;
        if (functionName == null) {
            functionName = this.NONE;
        }
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.TIME);
        stringBuffer.append(this.timeStampUtil.getAsString());
        stringBuffer.append(this.CLASS_NAME);
        stringBuffer.append(className);
        stringBuffer.append(this.FUNCTION_CALL);
        stringBuffer.append(functionName);
        return stringBuffer;
   }
   virtual JString getO(JObject exception)
   {
      StringUtil jtemp2;
        if (exception != this.nullUtil.NULL_OBJECT) {
            StringMaker stringBuffer;
            JString exceptionAsString;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(this.LOG_ERROR);
            exceptionAsString = exception.toString();
            if (exceptionAsString != null) {
                stringBuffer.append(exceptionAsString);
            } else {
                stringBuffer.append(this.EMPTY);
            }
            stringBuffer.append(this.STACK_TRACE);
            if (exception != this.nullUtil.NULL_OBJECT) {
                stringBuffer.append(this.exceptionUtil.getStackTrace(((Throwable)(exception))));
            } else {
                stringBuffer.append(this.stringUtil.NULL_STRING);
            }
            return stringBuffer.toString();
        } else {
            jtemp2 = StringUtil_getInstance();
            return jtemp2.EMPTY_STRING;
        }
   }
};

LogFormatUtil LogFormatUtil_instance;

void LogFormatUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogFormatUtil_instance = (LogFormatUtil { }).jinit_LogFormatUtil_0();
}

LogFormatUtil LogFormatUtil_getInstance()
{
        return (LogFormatUtil_jclinit(), LogFormatUtil_instance);
}


