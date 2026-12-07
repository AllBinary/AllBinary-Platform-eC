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
import "HashMap"
import "PaymentHelperFactory"
import "Method"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StdUtil"
import "StoreFrontData"
import "PaymentData"
import "AbResponseHandler"
import "JspTagException"

public class PaymentTag : TableTag
{
public:
   LogUtil logUtil;
   JString storeName;
   HashMap propertiesHashMap;

   void jfields_PaymentTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PaymentTag jinit_PaymentTag_0()
   {
      jinit_TableTag_0();
      jfields_PaymentTag();
      {
        this.setTagHelperFactory((PaymentHelperFactory { }).jinit_PaymentHelperFactory_0());
        this.setTagRequestHelperFactory((PaymentHelperFactory { }).jinit_PaymentHelperFactory_0());
      }
      return this;
   }
   virtual void setStoreName(JString value)
   {
        this.storeName = value;
   }
   JString select()
   {
      PaymentHelperFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            Method method;
            JString result;
            jtemp1 = (PaymentHelperFactory { }).jinit_PaymentHelperFactory_0();
            anyType = jtemp1.getInstance2(this.getPropertiesHashMap(), this.pageContext);
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("select"), null);
            result = ((JString)(method.invoke(anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to select Payment");
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("selectPayment()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual int doStartTag()
   {
      StdUtil jtemp3;
      StoreFrontData jtemp4;
      JString jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            if (this.isEnabled()) {
                jtemp3 = StdUtil_getInstance();
                this.propertiesHashMap = jtemp3.createHashMap();
                jtemp4 = StoreFrontData_getInstance();
                this.propertiesHashMap.put(jtemp4.NAME, this.storeName);
                if (this.getCommand() != null) {
                    jtemp5 = this.getCommand();
                    if (jtemp5.compareTo((PaymentData_jclinit(), PaymentData_SELECT)) == 0) {
                        JString output;
                        output = this.select();
                        jtemp6 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.JSPTAGEXTRAOUTPUT)) {
                            
                            this.pageContext.getOut().print(JR_concat(JR_ofString(output), JR_ofString(JR_lit("<br />"))));
                        }
                        { int jreturnValue = this.EVAL_BODY_INCLUDE; JR_pop(&jtry2); return jreturnValue; }
                    } else {
                        { int jreturnValue = TableTag::doStartTag(); JR_pop(&jtry2); return jreturnValue; }
                    }
                }
            }
            { int jreturnValue = (TableTag_jclinit(), TableTag_SKIP_BODY); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught2;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (TableTag_jclinit(), TableTag_SKIP_BODY);
            }
            else if (JR_isA(jcaught2, class(Exception))) {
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


void PaymentTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


