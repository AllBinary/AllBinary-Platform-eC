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

public class DbWorkFlowFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_DbWorkFlowFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   DbWorkFlowFactory jinit_DbWorkFlowFactory_0()
   {
      jinit_JObject_0();
      jfields_DbWorkFlowFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance2(JObject abeClientInformation, HashMap hashMap)
   {
      AbeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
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
            params = ((JObject *) JR_newArray(sizeof(JObject), 1));
            classes = ((JClass *) JR_newArray(sizeof(JClass), 1));
            classes[0] = JR_getClass(hashMap);
            params[0] = ((JObject)(hashMap));
            jtemp1 = AbeFactory_getInstance();
            anyType = jtemp1.getInstance4(abeClientInformation, className, (void *)(classes), (void *)(params));
            { JObject jreturnValue = ((JObject)((WorkFlowWrapper { }).jinit_WorkFlowWrapper_1(anyType))); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.TAGHELPERFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("getInstance(HashMap)"), e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.TAGHELPERFACTORYERROR)) {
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
};

DbWorkFlowFactory DbWorkFlowFactory_instance;

void DbWorkFlowFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DbWorkFlowFactory_instance = (DbWorkFlowFactory { }).jinit_DbWorkFlowFactory_0();
}

DbWorkFlowFactory DbWorkFlowFactory_getInstance()
{
        return (DbWorkFlowFactory_jclinit(), DbWorkFlowFactory_instance);
}


