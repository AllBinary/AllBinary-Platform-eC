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
// package tags.workflow.processing.basic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StoreWorkFlowTag"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "DynamicObjectData"
import "AbResponseHandler"
import "JspTagException"

//and remove the hidden fields
public class BasicWorkFlowTag : StoreWorkFlowTag
{
public:
   LogUtil logUtil;

   void jfields_BasicWorkFlowTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BasicWorkFlowTag jinit_BasicWorkFlowTag_0()
   {
      LogConfigTypeFactory jtemp1;
      jinit_StoreWorkFlowTag_0();
      jfields_BasicWorkFlowTag();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.JSPTAG)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual int doStartTag()
   {
      LogConfigTypeFactory jtemp2;
      HashMap jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.JSPTAG)) {
                this.logUtil.putF(this.commonStrings.START, this, this.tagStrings.DO_START_TAG);
            }
            jtemp3 = this.getPropertiesHashMap();
            jtemp3.put((DynamicObjectData_jclinit(), DynamicObjectData_NAME), JR_lit("workflows.template.data.BasicStoreWorkFlow"));
            { int jreturnValue = StoreWorkFlowTag::doStartTag(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (StoreWorkFlowTag_jclinit(), StoreWorkFlowTag_SKIP_BODY);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void BasicWorkFlowTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


