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
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "HttpServletRequest"
import "HashMap"
import "PageContext"
import "OrderData"
import "ShippingMethodData"
import "OrderHistoryData"
import "CommonPhoneStrings"
import "OrderItemsEntityFactory"
import "OrderHistoryEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "OrderHistory"
import "OrderStatusEmail"

public class OrderHistoryRequestHelper : TagHelper
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;
   HttpServletRequest request;
   JString id;
   JString groupId;
   JString status;

   void jfields_OrderHistoryRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
   }
   OrderHistoryRequestHelper jinit_OrderHistoryRequestHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_TagHelper_0();
      jfields_OrderHistoryRequestHelper();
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
   virtual JString setOrderStatus_0()
   {
      CommonPhoneStrings jtemp1;
      OrderItemsEntity jtemp2;
      OrderHistoryEntity jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            jtemp1 = CommonPhoneStrings_getInstance();
            if (this.groupId.compareTo(jtemp1.ZERO) != 0) {
                jtemp2 = OrderItemsEntityFactory_getInstance();
                if (jtemp2.isEverythingShipped(this.id)) {
                    this.status = (OrderHistoryData_jclinit(), OrderHistoryData_SHIPPED);
                } else {
                    this.status = (OrderHistoryData_jclinit(), OrderHistoryData_PARTIALLYSHIPPED);
                }
            }
            success = JR_concat(JR_ofString(JR_lit("Status successfully set to: ")), JR_ofString(this.status));
            jtemp3 = OrderHistoryEntityFactory_getInstance();
            jtemp3.setStatus(this.id, this.status);
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGS)) {
                this.logUtil.putF(JR_lit("Success"), this, JR_lit("setOrderStatus()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to set order status");
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setOrderStatus()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString setOrderStatus_1(JString newStatus)
   {
      OrderHistoryEntity jtemp6;
      OrderHistoryEntity jtemp7;
      OrderStatusEmail jtemp8;
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString success;
            OrderHistory orderHistory;
            if (newStatus == null) {
                newStatus = this.status;
            }
            success = JR_concat(JR_ofString(JR_lit("Status successfully set to: ")), JR_ofString(newStatus));
            jtemp6 = OrderHistoryEntityFactory_getInstance();
            jtemp6.setStatus(this.id, newStatus);
            jtemp7 = OrderHistoryEntityFactory_getInstance();
            orderHistory = jtemp7.getOrder(this.id);
            jtemp8 = (OrderStatusEmail { }).jinit_OrderStatusEmail_2(this.abeClientInformation, orderHistory);
            jtemp8.process();
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGS)) {
                this.logUtil.putF(JR_lit("Success"), this, JR_lit("setOrderStatus()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to view order table");
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLTAGSERROR)) {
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


void OrderHistoryRequestHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


