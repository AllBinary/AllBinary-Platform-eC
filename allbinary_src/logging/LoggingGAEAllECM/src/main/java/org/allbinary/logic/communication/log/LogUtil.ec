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
import "Logger"
import "LogFormatUtil"
import "Log"
import "NullUtil"
import "CommonStrings"
import "Level"

//ActualPlatform
public class LogUtil : JObject
{
public:
   Logger logger;
   LogFormatUtil logFormatUtil;

   void jfields_LogUtil()
   {
    this.logger = Logger_getLogger(JR_classOf(class(LogUtil)).getName());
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
      NullUtil jtemp1;
        jtemp1 = NullUtil_getInstance();
        this.put(specialMessage, anyType, functionName, jtemp1.NULL_OBJECT);
   }
   virtual void putFS(JString specialMessage, JString className, JString functionName)
   {
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        this.putS(specialMessage, className, functionName, jtemp2.NULL_OBJECT);
   }
   virtual void put(JString specialMessage, JObject anyType, JString functionName, JObject exception)
   {
      CommonStrings jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString className;
            JClass clazz;
            JString message;
            jtemp3 = CommonStrings_getInstance();
            className = jtemp3.EMPTY;
            clazz = JR_getClass(anyType);
            if (clazz.getName() != null) {
                className = clazz.getName();
            }
            message = this.logFormatUtil.getS(className, functionName, specialMessage);
            if (exception != null) {
                this.logger.log(Level_SEVERE, message, exception);
            } else {
                this.logger.log(Level_INFO, message);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void putS(JString specialMessage, JString className, JString functionName, JObject exception)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString message;
            message = this.logFormatUtil.getS(className, functionName, specialMessage);
            if (exception != null) {
                this.logger.log(Level_SEVERE, message, exception);
            } else {
                this.logger.log(Level_INFO, message);
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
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


