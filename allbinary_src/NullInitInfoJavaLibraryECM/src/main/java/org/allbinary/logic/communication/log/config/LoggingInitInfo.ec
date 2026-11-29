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
// package org.allbinary.logic.communication.log.config
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayList"
import "BasicArrayListD"
import "LogConfig"

public class LoggingInitInfo : JObject
{
public:
   LoggingInitInfo jinit_LoggingInitInfo_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual bool isValid()
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            { bool jreturnValue = true; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual int getNumberOfLogConfigs()
   {
        return LoggingInitInfo_logConfigInfoList.size();
   }
   virtual JString toString()
   {
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            { JString jreturnValue = null; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            return JR_lit("Error");
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
};

BasicArrayList LoggingInitInfo_logConfigInfoList = null;
bool LoggingInitInfo_hasRead = false;

void LoggingInitInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

// synchronized
void LoggingInitInfo_write()
{
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            LoggingInitInfo_hasRead = false;
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}

// synchronized
void LoggingInitInfo_read()
{
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
}

// synchronized
void LoggingInitInfo_setHasRead(bool value)
{
        LoggingInitInfo_hasRead = value;
}

// synchronized
void LoggingInitInfo_updateIfNeeded()
{
        if (!LoggingInitInfo_hasRead) {
            LoggingInitInfo_read();
            LoggingInitInfo_hasRead = true;
            if (LoggingInitInfo_logConfigInfoList == null) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Read Failed")));
            }
        }
}

// synchronized
void LoggingInitInfo_set_(BasicArrayList logConfigInfoList)
{
        LoggingInitInfo_logConfigInfoList = logConfigInfoList;
}

BasicArrayList LoggingInitInfo_get_()
{
        LoggingInitInfo_updateIfNeeded();
        return LoggingInitInfo_logConfigInfoList;
}

BasicArrayList LoggingInitInfo_getTypeList()
{
        BasicArrayList allLogTypeVector;
        int size;
        LoggingInitInfo_updateIfNeeded();
        allLogTypeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = LoggingInitInfo_logConfigInfoList.size();
        { int index; for (index = 0; index < size; index++) {
            LogConfig logConfigInfo;
            BasicArrayList logTypeVector;
            logConfigInfo = ((LogConfig)(LoggingInitInfo_logConfigInfoList.objectArray[index]));
            logTypeVector = logConfigInfo.getTypeVector();
            if (logConfigInfo.isEnabled()) {
                allLogTypeVector.addAllList(logTypeVector);
            }
        } }
        return allLogTypeVector;
}


