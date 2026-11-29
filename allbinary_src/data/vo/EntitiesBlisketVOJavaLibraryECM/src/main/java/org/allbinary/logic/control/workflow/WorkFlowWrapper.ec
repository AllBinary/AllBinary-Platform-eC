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
// package org.allbinary.logic.control.workflow
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "WorkFlowInterface"
import "LogUtil"
import "CommonStrings"
import "Method"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class WorkFlowWrapper : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject anyType;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "WorkFlowInterface") || JObject::jimplements(jname);
   }

   void jfields_WorkFlowWrapper()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   WorkFlowWrapper jinit_WorkFlowWrapper_1(JObject anyType)
   {
      jinit_JObject_0();
      jfields_WorkFlowWrapper();
      {
        this.anyType = anyType;
      }
      return this;
   }
   virtual JObject getWorkFlowObject()
   {
        return this.anyType;
   }
   virtual JString getName()
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JClass helperClass;
            Method method;
            JString result;
            helperClass = JR_getClass(this.anyType);
            method = helperClass.getMethod(JR_lit("getName"), null);
            result = ((JString)(method.invoke(this.anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Reflection Exception");
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getName()"), e);
            }
            JR_throw((Exception { }).jinit_Exception_1(error));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString getStoreName()
   {
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JClass helperClass;
            Method method;
            JString result;
            helperClass = JR_getClass(this.anyType);
            method = helperClass.getMethod(JR_lit("getStoreName"), null);
            result = ((JString)(method.invoke(this.anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Reflection Exception");
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getStoreName()"), e);
            }
            JR_throw((Exception { }).jinit_Exception_1(error));
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Integer process()
   {
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JClass helperClass;
            Method method;
            Integer result;
            helperClass = JR_getClass(this.anyType);
            method = helperClass.getMethod(this.commonStrings.PROCESS, null);
            result = ((Integer)(method.invoke(this.anyType, null)));
            { Integer jreturnValue = result; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Reflection Exception");
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            JR_throw((Exception { }).jinit_Exception_1(error));
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void WorkFlowWrapper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


