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
import "TimeDelayHelper"
import "AbeClientInformationInterface"
import "StringMaker"
import "Log"
import "XmlRpcException"
import "IOException"
import "CommonStrings"
import "LogFormatUtil"
import "ABHashtable"
import "CommonSeps"
import "SpecialMessageUtil"
import "XmlRpcRemoteLogClient"

//ActualPlatform
public class LogUtil : JObject
{
public:
   JString MESSAGE;
   bool isFirstException;
   TimeDelayHelper timeDelayHelper;
   JObject abeClientInformation;
   StringMaker stringBuffer;

   void jfields_LogUtil()
   {
    this.MESSAGE = JR_lit("message");
    this.isFirstException = true;
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(200000);
    this.stringBuffer = (StringMaker { }).jinit_StringMaker_0();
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
   }
   virtual void putFS(JString specialMessage, JString className, JString functionName)
   {
   }
   virtual void put(JString specialMessage, JObject anyType, JString functionName, JObject exception)
   {
      CommonStrings jtemp5;
      LogFormatUtil jtemp8;
      CommonSeps jtemp9;
      SpecialMessageUtil jtemp10;
      XmlRpcRemoteLogClient jtemp11;
        if (exception != null) {
            
            
            if (JR_getClass(exception).getName().compareTo(JR_classOf(class(XmlRpcException)).getName()) == 0) {
                return;
            }
            
            
            if (JR_getClass(exception).getName().compareTo(JR_classOf(class(IOException)).getName()) == 0) {
                return;
            }
            if (this.isFirstException || this.timeDelayHelper.isTimeTNT()) {
                JString className;
                JString message;
                jtemp5 = CommonStrings_getInstance();
                className = jtemp5.EMPTY;
                this.isFirstException = false;
                
                if (anyType != null && JR_getClass(anyType).getName() != null) {
                    
                    className = JString_copy(JR_getClass(anyType).getName());
                }
                jtemp8 = LogFormatUtil_getInstance();
                message = jtemp8.get_(className, functionName, specialMessage, exception);
                {
                    JR_Frame jtry1;
                    Throwable jrethrow1 = null;
                    JR_push(&jtry1);
                    if (setjmp(jtry1.buf) == 0) {
                    ABHashtable hashtable;
                    JR_println(JR_ofString(JR_lit("Eeeek")));
                    if (this.abeClientInformation == null) {
                        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
                    }
                    hashtable = ((ABHashtable)((void * (*)(void *))JR_method(this.abeClientInformation, "toHashtable"))(this.abeClientInformation));
                    this.stringBuffer.delete_(0, this.stringBuffer.length());
                    this.stringBuffer.append(message);
                    jtemp9 = CommonSeps_getInstance();
                    this.stringBuffer.append(jtemp9.SPACE);
                    jtemp10 = SpecialMessageUtil_getInstance();
                    this.stringBuffer.append(jtemp10.get_());
                    hashtable.put_2_ObjectObject(this.MESSAGE, this.stringBuffer.toString());
                    jtemp11 = (XmlRpcRemoteLogClient { }).jinit_XmlRpcRemoteLogClient_1(this.abeClientInformation);
                    jtemp11.get_(hashtable);
                    JR_pop(&jtry1);
                    } else {
                    Throwable jcaught1 = jtry1.exception;
                    if (true) {
                    Throwable e = (Throwable)jcaught1;
                    JR_println(JR_ofString(JR_lit("Exception")));
                    e.printStackTrace();
                    }
                    else jrethrow1 = jcaught1;
                    }
                    if (jrethrow1 != null) JR_throw(jrethrow1);
                }
            }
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


