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
// package tags
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HelperTag"
import "LogUtil"
import "StoreTagWorkFlowHelperFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoData"
import "Method"
import "AbResponseHandler"
import "LicensingException"
import "JspTagException"

//and hidden field removal
public class StoreWorkFlowTag : HelperTag
{
public:
   LogUtil logUtil;
   JString viewName;
   JString viewFile;

   void jfields_StoreWorkFlowTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StoreWorkFlowTag jinit_StoreWorkFlowTag_0()
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_HelperTag_1((StoreTagWorkFlowHelperFactory { }).jinit_StoreTagWorkFlowHelperFactory_0());
        jfields_StoreWorkFlowTag();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.JSPTAG)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual void setName(JString value)
   {
      HashMap jtemp2;
      TransformInfoData jtemp3;
        this.viewName = value;
        jtemp3 = TransformInfoData_getInstance();
        jtemp2 = this.getPropertiesHashMap();
        jtemp2.put(jtemp3.NAME, this.viewName);
   }
   int process()
   {
      LogConfigTypeFactory jtemp4;
      JObject jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JClass helperClass;
            Method method;
            Integer result;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.JSPTAG)) {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
            }
            jtemp5 = this.getHelper();
            helperClass = JR_getClass(jtemp5);
            method = helperClass.getMethod(this.commonStrings.PROCESS, null);
            result = ((Integer)(method.invoke(this.getHelper(), null)));
            { int jreturnValue = result.intValue(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual int doStartTag()
   {
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.JSPTAG)) {
                this.logUtil.putF(this.commonStrings.START, this, this.tagStrings.DO_START_TAG);
            }
            this.setHelper();
            { int jreturnValue = this.process(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught2;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (HelperTag_jclinit(), HelperTag_SKIP_BODY);
            }
            else if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (HelperTag_jclinit(), HelperTag_SKIP_BODY);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void StoreWorkFlowTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


