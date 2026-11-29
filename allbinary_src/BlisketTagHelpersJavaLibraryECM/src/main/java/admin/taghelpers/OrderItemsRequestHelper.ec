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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TagHelper"
import "LogUtil"
import "HttpServletRequest"
import "HashMap"
import "PageContext"
import "OrderData"
import "ShippingMethodData"
import "OrderHistoryData"
import "OrderItemsEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class OrderItemsRequestHelper : TagHelper
{
public:
   LogUtil logUtil;
   HttpServletRequest request;
   JString id;
   JString groupId;
   JString status;

   void jfields_OrderItemsRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   OrderItemsRequestHelper jinit_OrderItemsRequestHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_TagHelper_0();
      jfields_OrderItemsRequestHelper();
      {
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        this.getFormData();
      }
      return this;
   }
   void getFormData()
   {
        this.id = this.request.getParameter((OrderData_jclinit(), OrderData_ID));
        this.groupId = this.request.getParameter((ShippingMethodData_jclinit(), ShippingMethodData_GROUP));
        this.status = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_STATUS));
   }
   virtual JString setOrderStatus_1(JString newStatus)
   {
      OrderItemsEntity jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            if (newStatus == null) {
                newStatus = this.status;
            }
            success = JR_concat(JR_ofString(JR_lit("Status successfully set to: ")), JR_ofString(newStatus));
            jtemp1 = OrderItemsEntityFactory_getInstance();
            jtemp1.setStatus(this.id, this.groupId, newStatus);
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("setOrderStatus(newStatus)"));
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to view order table");
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setOrderStatus(newStatus)"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString setOrderStatus_0()
   {
      OrderItemsEntity jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString success;
            success = JR_concat(JR_ofString(JR_lit("Status successfully set to: ")), JR_ofString(this.status));
            jtemp4 = OrderItemsEntityFactory_getInstance();
            jtemp4.setStatus(this.id, this.groupId, this.status);
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("setOrderStatus(newStatus)"));
            }
            { JString jreturnValue = success; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to view order table");
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setOrderStatus(newStatus)"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void OrderItemsRequestHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


