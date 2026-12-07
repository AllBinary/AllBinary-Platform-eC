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
// package workflows.template.data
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
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "ValidationComponentInterface"
import "HashMap"
import "PageContext"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformFactory"
import "WorkFlowData"
import "TagSupport"

public class BasicWorkFlow : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject abeClientInformation;
   JObject validationDomNodeInterface;
   HashMap propertiesHashMap;
   PageContext pageContext;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "WorkFlowInterface") || JObject::jimplements(jname);
   }

   void jfields_BasicWorkFlow()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
   }
   BasicWorkFlow jinit_BasicWorkFlow_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp1;
      TransformFactory jtemp2;
      jinit_JObject_0();
      jfields_BasicWorkFlow();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.WORKFLOW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Properties: ")), JR_ofString(propertiesHashMap.toString())), this, JR_lit("BasicWorkFlow()"));
        }
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        jtemp2 = TransformFactory_getInstance();
        this.validationDomNodeInterface = ((JObject)(jtemp2.getInstance3(this.abeClientInformation, propertiesHashMap, pageContext)));
      }
      return this;
   }
   virtual JString getName()
   {
      HashMap jtemp3;
      WorkFlowData jtemp4;
        jtemp4 = WorkFlowData_getInstance();
        jtemp3 = this.getPropertiesHashMap();
        return ((JString)(jtemp3.get_(jtemp4.NAME)));
   }
   virtual HashMap getPropertiesHashMap()
   {
        return this.propertiesHashMap;
   }
   virtual PageContext getPageContext()
   {
        return this.pageContext;
   }
   virtual Integer process()
   {
      LogConfigTypeFactory jtemp5;
      Boolean jtemp6;
        jtemp5 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.WORKFLOW)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
        }
        jtemp6 = ((Boolean)((void * (*)(void *))JR_method(this.validationDomNodeInterface, "isValid"))(this.validationDomNodeInterface));
        if (jtemp6.booleanValue()) {
            
            this.pageContext.getOut().print(((JString)((void * (*)(void *))JR_method(this.validationDomNodeInterface, "view"))(this.validationDomNodeInterface)));
            return Integer_valueOf(TagSupport_EVAL_BODY_INCLUDE);
        } else {
            
            this.pageContext.getOut().print(((JString)((void * (*)(void *))JR_method(this.validationDomNodeInterface, "validationInfo"))(this.validationDomNodeInterface)));
            return Integer_valueOf(TagSupport_SKIP_BODY);
        }
   }
};


void BasicWorkFlow_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


