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
import "WorkFlowWrapper"
import "LogUtil"
import "Method"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"

public class StoreWorkFlowWrapper : WorkFlowWrapper
{
public:
   LogUtil logUtil;

   void jfields_StoreWorkFlowWrapper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StoreWorkFlowWrapper jinit_StoreWorkFlowWrapper_1(JObject anyType)
   {
      {
        jinit_WorkFlowWrapper_1(anyType);
        jfields_StoreWorkFlowWrapper();
      }
      return this;
   }
   virtual JString getStoreName()
   {
      JObject jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JClass helperClass;
            Method method;
            JString result;
            jtemp1 = this.getWorkFlowObject();
            helperClass = JR_getClass(jtemp1);
            method = helperClass.getMethod(JR_lit("getStoreName"), null);
            result = ((JString)(method.invoke(this.getWorkFlowObject(), null)));
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Reflection Exception");
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGSERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("getStoreName()"), e);
            }
            JR_throw((Exception { }).jinit_Exception_1(error));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void StoreWorkFlowWrapper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


