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
import "StoreFrontsHelperFactory"
import "StoreFrontsRequestHelperFactory"
import "Method"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StoreFrontData"
import "TagSupport"
import "AbResponseHandler"
import "JspTagException"

public class StoreFrontsTag : TableTag
{
public:
   LogUtil logUtil;

   void jfields_StoreFrontsTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StoreFrontsTag jinit_StoreFrontsTag_0()
   {
      jinit_TableTag_0();
      jfields_StoreFrontsTag();
      {
        this.setTagHelperFactory((StoreFrontsHelperFactory { }).jinit_StoreFrontsHelperFactory_0());
        this.setTagRequestHelperFactory((StoreFrontsRequestHelperFactory { }).jinit_StoreFrontsRequestHelperFactory_0());
      }
      return this;
   }
   JString generateSelect()
   {
      JObject jtemp1;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject anyType;
            Method method;
            JString result;
            jtemp1 = this.getTagHelperFactoryInterface();
            anyType = ((JObject)((void * (*)(void *, void *, void *))JR_method(jtemp1, "getInstance2"))(jtemp1, this.getPropertiesHashMap(), this.pageContext));
            
            method = JR_getClass(anyType).getMethod(JR_lit("generateSelect"), null);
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
            error = JR_lit("Failed to generate storefronts select");
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("generateSelect()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   JString install()
   {
      JObject jtemp4;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject anyType;
            Method method;
            JString result;
            jtemp4 = this.getTagRequestHelperFactoryInterface();
            anyType = ((JObject)((void * (*)(void *, void *, void *))JR_method(jtemp4, "getInstance2"))(jtemp4, this.getPropertiesHashMap(), this.pageContext));
            
            method = JR_getClass(anyType).getMethod(JR_lit("install"), null);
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
            error = JR_lit("Failed to generate storefronts select");
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("generateSelect()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   JString sendStoreCreatedEmails()
   {
      JObject jtemp7;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject anyType;
            Method method;
            JString result;
            jtemp7 = this.getTagRequestHelperFactoryInterface();
            anyType = ((JObject)((void * (*)(void *, void *, void *))JR_method(jtemp7, "getInstance2"))(jtemp7, this.getPropertiesHashMap(), this.pageContext));
            
            method = JR_getClass(anyType).getMethod(JR_lit("sendStoreCreatedEmails"), null);
            result = ((JString)(method.invoke(anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught3;
            JR_throw(e);
            }
            else if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to send email");
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("sendStoreCreatedEmails()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual int doStartTag()
   {
      JString jtemp10;
      JString jtemp11;
      JString jtemp12;
      HashMap jtemp13;
      HashMap jtemp14;
      Integer jtemp15;
      Integer jtemp16;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            if (this.isEnabled()) {
                if (this.getCommand() != null) {
                    StoreFrontData storeFrontData;
                    storeFrontData = StoreFrontData_getInstance();
                    jtemp10 = this.getCommand();
                    if (jtemp10.compareTo(storeFrontData.SELECT) == 0) {
                        
                        this.pageContext.getOut().print(this.generateSelect());
                    } else if (jtemp11.compareTo(storeFrontData.INSTALL) == 0) {
                        jtemp13 = this.getPropertiesHashMap();
                        jtemp13.put(JR_lit("current"), this.getCurrent());
                        jtemp14 = this.getPropertiesHashMap();
                        jtemp14.put(JR_lit("total"), this.getTotal());
                        jtemp15 = this.getCurrent();
                        jtemp16 = this.getTotal();
                        if (jtemp15.intValue() == jtemp16.intValue()) {
                            { int jreturnValue = TagSupport_EVAL_BODY_INCLUDE; JR_pop(&jtry4); return jreturnValue; }
                        }
                        this.install();
                    } else if (jtemp12.compareTo(storeFrontData.INSTALL_COMPLETE) == 0) {
                        this.sendStoreCreatedEmails();
                    } else {
                        { int jreturnValue = TableTag::doStartTag(); JR_pop(&jtry4); return jreturnValue; }
                    }
                }
            }
            { int jreturnValue = (TableTag_jclinit(), TableTag_SKIP_BODY); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught4;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (TableTag_jclinit(), TableTag_SKIP_BODY);
            }
            else if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (TableTag_jclinit(), TableTag_SKIP_BODY);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
};


void StoreFrontsTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


