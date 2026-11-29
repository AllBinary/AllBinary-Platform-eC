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
import "PreLogUtil"
import "CommonStrings"
import "Level"
import "Log"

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
   virtual void init()
   {
        PreLogUtil_put(JR_lit("Loggin Initialized"), this, JR_lit("init()"));
   }
   virtual void putL(Log log)
   {
      CommonStrings jtemp1;
        JObject exception;
        exception = log.getThrowable();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (exception != null) {
                JString specialMessage;
                JObject anyType;
                JString functionName;
                JString className;
                JClass clazz;
                JString message;
                specialMessage = log.getSpecialMessage();
                anyType = log.getObject();
                functionName = log.getFunctionName();
                jtemp1 = CommonStrings_getInstance();
                className = jtemp1.EMPTY;
                clazz = JR_getClass(anyType);
                if (clazz.getName() != null) {
                    className = clazz.getName();
                }
                message = this.logFormatUtil.get_(className, functionName, specialMessage, exception);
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
   virtual void put(JString specialMessage, JObject anyType, JString functionName, JObject exception)
   {
      CommonStrings jtemp2;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString className;
            JClass clazz;
            JString message;
            jtemp2 = CommonStrings_getInstance();
            className = jtemp2.EMPTY;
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


