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
// package taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TagHelper"
import "LogUtil"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "StoreWorkFlowInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StoreTagWorkFlowFactory"
import "HashMap"
import "PageContext"

public class StoreTagWorkFlowHelper : TagHelper
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;
   JObject storeWorkFlowInterface;

   void jfields_StoreTagWorkFlowHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
   }
   StoreTagWorkFlowHelper jinit_StoreTagWorkFlowHelper_2(HashMap hashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp1;
      StoreTagWorkFlowFactory jtemp2;
      jinit_TagHelper_0();
      jfields_StoreTagWorkFlowHelper();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.TAGHELPER)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Properties: ")), JR_ofString(hashMap.toString())), this, JR_lit("StoreTagWorkFlowHelper()"));
        }
        jtemp2 = StoreTagWorkFlowFactory_getInstance();
        this.storeWorkFlowInterface = jtemp2.getInstance3(this.abeClientInformation, hashMap, pageContext);
      }
      return this;
   }
   virtual Integer process()
   {
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.TAGHELPER)) {
                this.logUtil.putF(JR_lit("Process"), this, this.commonStrings.PROCESS);
            }
            { Integer jreturnValue = ((Integer)((void * (*)(void *))JR_method(this.storeWorkFlowInterface, "process"))(this.storeWorkFlowInterface)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to process workflow: ");
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void StoreTagWorkFlowHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


