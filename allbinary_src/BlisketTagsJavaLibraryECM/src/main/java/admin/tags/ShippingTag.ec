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
import "CustomTagSupport"
import "LogUtil"
import "HashMap"
import "ShippingHelperFactory"
import "Method"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StdUtil"
import "StoreFrontData"
import "GLOBALS2"
import "AbResponseHandler"
import "JspTagException"

public class ShippingTag : CustomTagSupport
{
public:
   LogUtil logUtil;
   JString command;
   JString storeName;
   HashMap propertiesHashMap;

   void jfields_ShippingTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ShippingTag jinit_ShippingTag_0()
   {
      jinit_CustomTagSupport_0();
      jfields_ShippingTag();
      {
      }
      return this;
   }
   virtual void setCommand(JString command)
   {
        this.command = command;
   }
   virtual void setStoreName(JString value)
   {
        this.storeName = value;
   }
   JString setShippingType()
   {
      ShippingHelperFactory jtemp1;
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
            jtemp1 = (ShippingHelperFactory { }).jinit_ShippingHelperFactory_0();
            anyType = jtemp1.getInstance2(this.propertiesHashMap, this.pageContext);
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("setShippingType"), null);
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
            error = JR_lit("Failed to view Shipping Type");
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setShippingType()"), e);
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
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            if (this.command != null) {
                jtemp3 = StdUtil_getInstance();
                this.propertiesHashMap = jtemp3.createHashMap();
                jtemp4 = StoreFrontData_getInstance();
                this.propertiesHashMap.put(jtemp4.NAME, this.storeName);
                if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_SETSHIPPINGTYPE)) == 0) {
                    this.setShippingType();
                }
            }
            { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught2;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY);
            }
            else if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void ShippingTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


