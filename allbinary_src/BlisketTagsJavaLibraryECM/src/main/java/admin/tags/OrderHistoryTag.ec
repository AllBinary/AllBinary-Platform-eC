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
import "OrderHistoryHelperFactory"
import "OrderHistoryRequestHelperFactory"
import "HttpServletRequest"
import "Method"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "OrderHistoryData"
import "AbResponseHandler"
import "JspTagException"

public class OrderHistoryTag : TableTag
{
public:
   LogUtil logUtil;
   JString status;

   void jfields_OrderHistoryTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   OrderHistoryTag jinit_OrderHistoryTag_0()
   {
      jinit_TableTag_0();
      jfields_OrderHistoryTag();
      {
        this.setTagHelperFactory((OrderHistoryHelperFactory { }).jinit_OrderHistoryHelperFactory_0());
        this.setTagRequestHelperFactory((OrderHistoryRequestHelperFactory { }).jinit_OrderHistoryRequestHelperFactory_0());
      }
      return this;
   }
   virtual void setStatus(JString value)
   {
        this.status = value;
   }
   JString setOrderStatus()
   {
      OrderHistoryRequestHelperFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HttpServletRequest request;
            JObject anyType;
            request = ((HttpServletRequest)(this.pageContext.getRequest()));
            jtemp1 = (OrderHistoryRequestHelperFactory { }).jinit_OrderHistoryRequestHelperFactory_0();
            anyType = jtemp1.getInstance2(this.getPropertiesHashMap(), this.pageContext);
            if (this.status == null) {
                JClass helperClass;
                Method method;
                JString result;
                helperClass = JR_getClass(anyType);
                method = helperClass.getMethod(JR_lit("setOrderStatus"), null);
                result = ((JString)(method.invoke(anyType, null)));
                { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            } else {
                JClass helperClass;
                JClass * methodParams;
                Method method;
                JObject * methodArgs;
                JString result;
                helperClass = JR_getClass(anyType);
                methodParams = ((JClass *) JR_arrayOfRef(1, JR_getClass(this.status)));
                method = helperClass.getMethod(JR_lit("setOrderStatus"), (void *)(methodParams));
                methodArgs = ((JObject *) JR_arrayOfRef(1, this.status));
                result = ((JString)(method.invoke(anyType, (void *)(methodArgs))));
                { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            }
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
            error = JR_lit("Failed to set Order Status");
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setOrderStatus()"), e);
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
      HashMap jtemp3;
      JString jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            if (this.isEnabled()) {
                if (this.getCommand() != null) {
                    jtemp3 = this.getPropertiesHashMap();
                    jtemp3.put((OrderHistoryData_jclinit(), OrderHistoryData_STATUS), this.status);
                    jtemp4 = this.getCommand();
                    if (jtemp4.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_SETSTATUS)) == 0) {
                        this.setOrderStatus();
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


void OrderHistoryTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


