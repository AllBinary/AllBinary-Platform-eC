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
// package views
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringUtil"
import "ValidationComponentInterface"

//Replace when validation node is added
public class ValidationOnlyTempUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_ValidationOnlyTempUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ValidationOnlyTempUtil jinit_ValidationOnlyTempUtil_0()
   {
      jinit_JObject_0();
      jfields_ValidationOnlyTempUtil();
      {
      }
      return this;
   }
   virtual JString view(JObject validationComponentInterface)
   {
      LogConfigTypeFactory jtemp1;
      StringUtil jtemp3;
      LogConfigTypeFactory jtemp4;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
                
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(validationComponentInterface, "getTransformInfoInterface"))(validationComponentInterface)), "getName"))(((JObject)((void * (*)(void *))JR_method(validationComponentInterface, "getTransformInfoInterface"))(validationComponentInterface)))))), this, JR_lit("view()"));
            }
            jtemp3 = StringUtil_getInstance();
            { JString jreturnValue = jtemp3.EMPTY_STRING; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEWERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

ValidationOnlyTempUtil ValidationOnlyTempUtil_instance;

void ValidationOnlyTempUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ValidationOnlyTempUtil_instance = (ValidationOnlyTempUtil { }).jinit_ValidationOnlyTempUtil_0();
}

ValidationOnlyTempUtil ValidationOnlyTempUtil_getInstance()
{
        return (ValidationOnlyTempUtil_jclinit(), ValidationOnlyTempUtil_instance);
}


