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
import "TableTag"
import "LogUtil"
import "PaymentGatewayHelperFactory"
import "Method"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "GLOBALS2"
import "AbResponseHandler"
import "JspTagException"

public class PaymentGatewayTag : TableTag
{
public:
   LogUtil logUtil;

   void jfields_PaymentGatewayTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PaymentGatewayTag jinit_PaymentGatewayTag_0()
   {
      jinit_TableTag_0();
      jfields_PaymentGatewayTag();
      {
        this.setTagHelperFactory((PaymentGatewayHelperFactory { }).jinit_PaymentGatewayHelperFactory_0());
        this.setTagRequestHelperFactory((PaymentGatewayHelperFactory { }).jinit_PaymentGatewayHelperFactory_0());
      }
      return this;
   }
   virtual JString process()
   {
      PaymentGatewayHelperFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject anyType;
            JClass helperClass;
            Method method;
            JString result;
            jtemp1 = (PaymentGatewayHelperFactory { }).jinit_PaymentGatewayHelperFactory_0();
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
            this.logUtil.put(JR_lit("LicensingException"), this, this.commonStrings.PROCESS, e);
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGSERROR)) {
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
      JString jtemp3;
      JString jtemp4;
      JString jtemp5;
      JString jtemp7;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            if (this.isEnabled()) {
                jtemp3 = this.getCommand();
                jtemp4 = this.getCommand();
                jtemp5 = this.getCommand();
                if (jtemp3.compareTo((GLOBALS2_jclinit(), GLOBALS2_AUTHORIZEORDEREVALBODYONERROR)) == 0 || jtemp4.compareTo((GLOBALS2_jclinit(), GLOBALS2_AUTHORIZEORDERANDEVALBODY)) == 0 || jtemp5.compareTo((GLOBALS2_jclinit(), GLOBALS2_AUTHORIZEFORMEVALBODYONERROR)) == 0) {
                    JString output;
                    output = this.process();
                    {
                        
                        this.pageContext.getOut().print(JR_concat(JR_ofString(output), JR_ofString(JR_lit("<br />"))));
                    }
                    jtemp7 = this.getCommand();
                    if (jtemp7.compareTo((GLOBALS2_jclinit(), GLOBALS2_AUTHORIZEORDEREVALBODYONERROR)) == 0) {
                        { int jreturnValue = this.SKIP_BODY; JR_pop(&jtry2); return jreturnValue; }
                    } else {
                        { int jreturnValue = this.EVAL_BODY_INCLUDE; JR_pop(&jtry2); return jreturnValue; }
                    }
                } else {
                    { int jreturnValue = TableTag::doStartTag(); JR_pop(&jtry2); return jreturnValue; }
                }
            }
            { int jreturnValue = (TableTag_jclinit(), TableTag_SKIP_BODY); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (TableTag_jclinit(), TableTag_SKIP_BODY);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void PaymentGatewayTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


