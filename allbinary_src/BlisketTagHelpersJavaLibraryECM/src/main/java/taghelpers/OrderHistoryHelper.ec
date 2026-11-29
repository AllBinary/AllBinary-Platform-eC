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
// package taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TagHelper"
import "LogUtil"
import "WeblisketSession"
import "StoreFrontInterface"
import "HashMap"
import "PageContext"
import "HttpServletRequest"
import "StreetAddress"
import "StoreFrontData"
import "OrderHistoryData"
import "StoreFrontFactory"
import "OrderData"
import "ShippingMethodData"
import "OrderHistoryFactory"
import "OrderHistoryInterface"
import "OrderHistoryEntityFactory"
import "OrderHistoryEntityInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class OrderHistoryHelper : TagHelper
{
public:
   LogUtil logUtil;
   WeblisketSession weblisketSession;
   JObject storeFrontInterface;
   HashMap propertiesHashMap;
   PageContext pageContext;
   HttpServletRequest request;
   StreetAddress streetAddress;
   JString id;
   JString groupId;
   JString status;
   JString newStatus;

   void jfields_OrderHistoryHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   OrderHistoryHelper jinit_OrderHistoryHelper_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      StoreFrontData jtemp1;
      jinit_TagHelper_0();
      jfields_OrderHistoryHelper();
      {
        JString storeName;
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        jtemp1 = StoreFrontData_getInstance();
        storeName = ((JString)(propertiesHashMap.get_(jtemp1.NAME)));
        this.newStatus = ((JString)(propertiesHashMap.get_((OrderHistoryData_jclinit(), OrderHistoryData_STATUS))));
        if (storeName != null) {
            this.storeFrontInterface = StoreFrontFactory_getInstance1(storeName);
        }
        this.getFormData();
      }
      return this;
   }
   void getFormData()
   {
        this.id = this.request.getParameter((OrderData_jclinit(), OrderData_ID));
        this.groupId = this.request.getParameter((ShippingMethodData_jclinit(), ShippingMethodData_GROUP));
        if (this.newStatus == null) {
            this.newStatus = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_STATUS));
        }
   }
   virtual JString setOrderStatus()
   {
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            JObject orderReviewInterface;
            JString status;
            success = JR_concat(JR_ofString(JR_lit("Status successfully set to: ")), JR_ofString(this.status));
            orderReviewInterface = OrderHistoryFactory_getInstance1(this.id);
            status = ((JString)((void * (*)(void *))JR_method(orderReviewInterface, "getStatus"))(orderReviewInterface));
            if (status.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_CANCELLED)) == 0) {
                { JString jreturnValue = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Order ")), JR_ofString(this.id))), JR_ofString(JR_lit(" Already Cancelled<br/>"))); JR_pop(&jtry1); return jreturnValue; }
            } else if (status.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPED)) == 0) {
                { JString jreturnValue = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Order ")), JR_ofString(this.id))), JR_ofString(JR_lit(" Already Shipped. You can't cancel a shipped order.<br/>"))); JR_pop(&jtry1); return jreturnValue; }
            } else if (status.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_PREPROCESSING)) == 0) {
                { JString jreturnValue = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Order ")), JR_ofString(this.id))), JR_ofString(JR_lit(" has been cancelled.<br/>"))); JR_pop(&jtry1); return jreturnValue; }
            } else if (status.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_PARTIALLYSHIPPED)) == 0) {
                { JString jreturnValue = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Order ")), JR_ofString(this.id))), JR_ofString(JR_lit(" Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>"))); JR_pop(&jtry1); return jreturnValue; }
            } else if (status.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_PROCESSING)) == 0) {
                JObject orderHistoryEntityInterface;
                orderHistoryEntityInterface = OrderHistoryEntityFactory_getInstance();
                ((void (*)(void *, void *, void *))JR_method(orderHistoryEntityInterface, "setStatus"))(orderHistoryEntityInterface, this.id, this.newStatus);
                { JString jreturnValue = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Order ")), JR_ofString(this.id))), JR_ofString(JR_lit(" has been cancelled.<br/>"))); JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("setOrderStatus()"));
            }
            { JString jreturnValue = JR_lit("Error Setting Order Status"); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to set order status");
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setOrderStatus()"), e);
            }
            return JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(error), JR_ofString(JR_lit("<br/>")))), JR_ofString(JR_lit("Exception: ")))), JR_ofObject(e))), JR_ofString(JR_lit("<br/>")));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void OrderHistoryHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


