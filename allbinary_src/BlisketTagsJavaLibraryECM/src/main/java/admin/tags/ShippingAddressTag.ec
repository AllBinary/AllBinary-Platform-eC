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
import "ShippingAddressHelperFactory"
import "Method"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "ShippingAddressData"
import "AbResponseHandler"
import "JspTagException"

public class ShippingAddressTag : TableTag
{
public:
   LogUtil logUtil;
   JString value;

   void jfields_ShippingAddressTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ShippingAddressTag jinit_ShippingAddressTag_0()
   {
      jinit_TableTag_0();
      jfields_ShippingAddressTag();
      {
        this.setTagHelperFactory((ShippingAddressHelperFactory { }).jinit_ShippingAddressHelperFactory_0());
        this.setTagRequestHelperFactory((ShippingAddressHelperFactory { }).jinit_ShippingAddressHelperFactory_0());
      }
      return this;
   }
   virtual void setValue(JString value)
   {
        this.value = value;
   }
   JString set_()
   {
      ShippingAddressHelperFactory jtemp1;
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
            jtemp1 = (ShippingAddressHelperFactory { }).jinit_ShippingAddressHelperFactory_0();
            anyType = jtemp1.getInstance2(this.getPropertiesHashMap(), this.pageContext);
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("set"), null);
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
            error = JR_lit("Failed to set Shipping Address");
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("set()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   JString setToBillingAddress()
   {
      ShippingAddressHelperFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            Method method;
            JString result;
            jtemp3 = (ShippingAddressHelperFactory { }).jinit_ShippingAddressHelperFactory_0();
            anyType = jtemp3.getInstance2(this.getPropertiesHashMap(), this.pageContext);
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("setToBillingAddress"), null);
            result = ((JString)(method.invoke(anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught2;
            JR_throw(e);
            }
            else if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed Setting Shipping address to Billing Address");
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setShippingAddressToBillingAddress()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual int doStartTag()
   {
      JString jtemp5;
      JString jtemp6;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            if (this.isEnabled()) {
                if (this.getCommand() != null) {
                    jtemp5 = this.getCommand();
                    if (jtemp5.compareTo((ShippingAddressData_jclinit(), ShippingAddressData_SELECT)) == 0) {
                        this.set_();
                        { int jreturnValue = this.EVAL_BODY_INCLUDE; JR_pop(&jtry3); return jreturnValue; }
                    } else if (jtemp6.compareTo((ShippingAddressData_jclinit(), ShippingAddressData_SETTOBILLINGADDRESS)) == 0) {
                        this.setToBillingAddress();
                    } else {
                        { int jreturnValue = TableTag::doStartTag(); JR_pop(&jtry3); return jreturnValue; }
                    }
                }
            }
            { int jreturnValue = (TableTag_jclinit(), TableTag_SKIP_BODY); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught3;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (TableTag_jclinit(), TableTag_SKIP_BODY);
            }
            else if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (TableTag_jclinit(), TableTag_SKIP_BODY);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void ShippingAddressTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


