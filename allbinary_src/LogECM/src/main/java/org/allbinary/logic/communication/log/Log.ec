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
import "CommonStrings"

public class Log : JObject
{
public:
   LogFormatUtil logFormatUtil;
   JString specialMessage;
   JObject anyType;
   JString functionName;
   JObject exception;

   void jfields_Log()
   {
    this.logFormatUtil = LogFormatUtil_getInstance();
   }
   Log jinit_Log_4(JString specialMessage, JObject anyType, JString functionName, JObject exception)
   {
      jinit_JObject_0();
      jfields_Log();
      {
        this.specialMessage = specialMessage;
        this.anyType = anyType;
        this.functionName = functionName;
        this.exception = exception;
      }
      return this;
   }
   virtual JString getSpecialMessage()
   {
        return this.specialMessage;
   }
   virtual JObject getObject()
   {
        return this.anyType;
   }
   virtual JString getFunctionName()
   {
        return this.functionName;
   }
   virtual JObject getThrowable()
   {
        return this.exception;
   }
   virtual JString toString()
   {
      CommonStrings jtemp1;
        JString className;
        JClass clazz;
        jtemp1 = CommonStrings_getInstance();
        className = jtemp1.EMPTY;
        clazz = JR_getClass(this.anyType);
        if (clazz.getName() != null) {
            className = clazz.getName();
        }
        return this.logFormatUtil.get_(className, this.functionName, this.specialMessage, this.exception);
   }
};


void Log_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


