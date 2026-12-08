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
import "LogUtil"
import "DynamicObjectData"
import "AbeFactory"
import "WorkFlowWrapper"
import "WorkFlowInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "LicensingException"
import "AbeClientInformationInterface"
import "HashMap"
import "PageContext"
import "StringUtil"

public class NewWorkFlowFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_NewWorkFlowFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   NewWorkFlowFactory jinit_NewWorkFlowFactory_0()
   {
      jinit_JObject_0();
      jfields_NewWorkFlowFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance3(JObject abeClientInformation, HashMap hashMap, PageContext pageContext)
   {
      AbeFactory jtemp1;
      AbeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString className;
            JObject * params;
            JClass * classes;
            JObject anyType;
            className = ((JString)(hashMap.get_((DynamicObjectData_jclinit(), DynamicObjectData_NAME))));
            params = ((JObject *) JR_newArray(sizeof(JObject), 2));
            classes = ((JClass *) JR_newArray(sizeof(JClass), 2));
            classes[0] = JR_getClass(hashMap);
            jtemp1 = AbeFactory_getInstance();
            classes[1] = jtemp1.getClass(abeClientInformation, JR_lit("javax.servlet.jsp.PageContext"));
            params[0] = ((JObject)(hashMap));
            params[1] = ((JObject)(pageContext));
            jtemp2 = AbeFactory_getInstance();
            anyType = jtemp2.getInstance4(abeClientInformation, className, (void *)(classes), (void *)(params));
            { JObject jreturnValue = ((JObject)((WorkFlowWrapper { }).jinit_WorkFlowWrapper_1(anyType))); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.TAGHELPERFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("getInstance(HashMap)"), e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.TAGHELPERFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("getInstance(HashMap)"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JObject getInstance2(JObject abeClientInformation, JString className)
   {
      AbeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringUtil stringUtil;
            stringUtil = StringUtil_getInstance();
            if (className != null && className.compareTo(stringUtil.EMPTY_STRING) != 0) {
                JObject anyType;
                jtemp5 = AbeFactory_getInstance();
                anyType = jtemp5.getInstance4(abeClientInformation, className, null, null);
                { JObject jreturnValue = ((JObject)((WorkFlowWrapper { }).jinit_WorkFlowWrapper_1(anyType))); JR_pop(&jtry2); return jreturnValue; }
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("No WorkFlow ClassName")));
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught2;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.TAGHELPERFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.TAGHELPERFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};

NewWorkFlowFactory NewWorkFlowFactory_instance;

void NewWorkFlowFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NewWorkFlowFactory_instance = (NewWorkFlowFactory { }).jinit_NewWorkFlowFactory_0();
}

NewWorkFlowFactory NewWorkFlowFactory_getInstance()
{
        return (NewWorkFlowFactory_jclinit(), NewWorkFlowFactory_instance);
}


