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
// package admin.tags
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StoreValidationTransformTag"
import "LogUtil"
import "PaymentProcessHelperFactory"
import "Method"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "LicensingException"
import "GLOBALS2"
import "AbResponseHandler"
import "JspTagException"

public class PaymentProcessTag : StoreValidationTransformTag
{
public:
   LogUtil logUtil;

   void jfields_PaymentProcessTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PaymentProcessTag jinit_PaymentProcessTag_0()
   {
      jinit_StoreValidationTransformTag_0();
      jfields_PaymentProcessTag();
      {
      }
      return this;
   }
   virtual JString process()
   {
      PaymentProcessHelperFactory jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject anyType;
            JClass helperClass;
            Method method;
            JString result;
            jtemp1 = (PaymentProcessHelperFactory { }).jinit_PaymentProcessHelperFactory_0();
            anyType = jtemp1.getInstance2(this.getPropertiesHashMap(), this.pageContext);
            helperClass = JR_getClass(anyType);
            method = helperClass.getMethod(this.commonStrings.PROCESS, null);
            result = ((JString)(method.invoke(anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.LICENSINGERROR)) {
                this.logUtil.put(JR_lit("LicensingException"), this, this.commonStrings.PROCESS, e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.JSPTAGERROR)) {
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
      JString jtemp4;
      JString jtemp5;
      JString jtemp6;
      JString jtemp8;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp4 = this.getCommand();
            jtemp5 = this.getCommand();
            jtemp6 = this.getCommand();
            if (jtemp4.compareTo((GLOBALS2_jclinit(), GLOBALS2_AUTHORIZEORDEREVALBODYONERROR)) == 0 || jtemp5.compareTo((GLOBALS2_jclinit(), GLOBALS2_AUTHORIZEORDERANDEVALBODY)) == 0 || jtemp6.compareTo((GLOBALS2_jclinit(), GLOBALS2_AUTHORIZEFORMEVALBODYONERROR)) == 0) {
                
                this.pageContext.getOut().print(JR_concat(JR_ofObject(this.process()), JR_ofString(JR_lit("<br />"))));
                jtemp8 = this.getCommand();
                if (jtemp8.compareTo((GLOBALS2_jclinit(), GLOBALS2_AUTHORIZEORDEREVALBODYONERROR)) == 0) {
                    { int jreturnValue = this.SKIP_BODY; JR_pop(&jtry2); return jreturnValue; }
                } else {
                    { int jreturnValue = this.EVAL_BODY_INCLUDE; JR_pop(&jtry2); return jreturnValue; }
                }
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Such Payment Processing Command")));
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (StoreValidationTransformTag_jclinit(), StoreValidationTransformTag_SKIP_BODY);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void PaymentProcessTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


