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
import "WorkFlowInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "CommonStrings"
import "LicensingException"
import "AbeClientInformationInterface"
import "HashMap"
import "PageContext"

public class TagWorkFlowFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_TagWorkFlowFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TagWorkFlowFactory jinit_TagWorkFlowFactory_0()
   {
      jinit_JObject_0();
      jfields_TagWorkFlowFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance3(JObject abeClientInformation, HashMap propertiesHashMap, PageContext pageContext)
   {
      AbeFactory jtemp1;
      AbeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString workFlowClassName;
            JObject * params;
            JClass * classes;
            workFlowClassName = ((JString)(propertiesHashMap.get_((DynamicObjectData_jclinit(), DynamicObjectData_NAME))));
            params = ((JObject *) JR_newArray(sizeof(JObject), 2));
            classes = ((JClass *) JR_newArray(sizeof(JClass), 2));
            classes[0] = JR_getClass(propertiesHashMap);
            jtemp1 = AbeFactory_getInstance();
            classes[1] = jtemp1.getClass(abeClientInformation, JR_lit("javax.servlet.jsp.PageContext"));
            params[0] = ((JObject)(propertiesHashMap));
            params[1] = ((JObject)(pageContext));
            jtemp2 = AbeFactory_getInstance();
            { JObject jreturnValue = ((JObject)(jtemp2.getInstance4(abeClientInformation, workFlowClassName, (void *)(classes), (void *)(params)))); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.TAGHELPERFACTORYERROR)) {
                JString workFlowClassName;
                StringMaker stringBuffer;
                CommonStrings commonStrings;
                workFlowClassName = ((JString)(propertiesHashMap.get_((DynamicObjectData_jclinit(), DynamicObjectData_NAME))));
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Failed To Get Instance: "));
                stringBuffer.append(workFlowClassName);
                stringBuffer.append(JR_lit("->"));
                
                stringBuffer.append(JR_getClass((TagWorkFlowFactory_jclinit(), TagWorkFlowFactory_instance)).getName());
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(stringBuffer.toString(), this, commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.TAGHELPERFACTORYERROR)) {
                JString workFlowClassName;
                StringMaker stringBuffer;
                CommonStrings commonStrings;
                workFlowClassName = ((JString)(propertiesHashMap.get_((DynamicObjectData_jclinit(), DynamicObjectData_NAME))));
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Failed To Get Instance: "));
                stringBuffer.append(workFlowClassName);
                stringBuffer.append(JR_lit("->"));
                
                stringBuffer.append(JR_getClass((TagWorkFlowFactory_jclinit(), TagWorkFlowFactory_instance)).getName());
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(stringBuffer.toString(), this, commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

TagWorkFlowFactory TagWorkFlowFactory_instance;

void TagWorkFlowFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TagWorkFlowFactory_instance = (TagWorkFlowFactory { }).jinit_TagWorkFlowFactory_0();
}

TagWorkFlowFactory TagWorkFlowFactory_getInstance()
{
        return (TagWorkFlowFactory_jclinit(), TagWorkFlowFactory_instance);
}


