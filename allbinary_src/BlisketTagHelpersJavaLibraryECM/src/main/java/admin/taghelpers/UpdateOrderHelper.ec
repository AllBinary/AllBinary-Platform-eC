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
import "EntryData"
import "OrderData"
import "UserData"
import "StoreFrontData"
import "OrderHistoryData"
import "PaymentData"
import "BillingAddressData"
import "ShippingAddressData"
import "ShippingMethodData"
import "StdUtil"
import "OrderHistoryEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class UpdateOrderHelper : TagHelper
{
public:
   LogUtil logUtil;
   HttpServletRequest request;
   JString entryId;
   JString orderId;
   JString userName;
   JString storeName;
   JString shipDate;
   JString orderDate;
   JString transDate;
   JString cancelDate;
   JString status;
   JString paymentMethod;
   JString name;
   JString type;
   JString expiration;
   JString number;
   JString encryption;
   JString billingName;
   JString billingStreet;
   JString billingCity;
   JString billingState;
   JString billingCode;
   JString billingCountry;
   JString shippingName;
   JString shippingStreet;
   JString shippingCity;
   JString shippingState;
   JString shippingCode;
   JString shippingCountry;
   JString shippingMethodName;
   JString subTotal;
   JString shippingCost;
   JString tax;
   JString total;
   JString special;
   JString userComment;
   JString userCancelComment;
   JString storeComment;
   JString storeCancelComment;

   void jfields_UpdateOrderHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   UpdateOrderHelper jinit_UpdateOrderHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_TagHelper_0();
      jfields_UpdateOrderHelper();
      {
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        this.getFormData();
      }
      return this;
   }
   void getFormData()
   {
      EntryData jtemp1;
      StoreFrontData jtemp2;
      EntryData jtemp3;
      EntryData jtemp4;
        jtemp1 = EntryData_getInstance();
        this.entryId = this.request.getParameter(jtemp1.ID);
        this.orderId = this.request.getParameter((OrderData_jclinit(), OrderData_ID));
        this.userName = this.request.getParameter((UserData_jclinit(), UserData_USERNAME));
        jtemp2 = StoreFrontData_getInstance();
        this.storeName = this.request.getParameter(jtemp2.NAME);
        this.shipDate = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDDATE));
        this.orderDate = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_ORDERDATE));
        this.transDate = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_TRANSDATE));
        this.cancelDate = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_CANCELDATE));
        this.status = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_STATUS));
        this.paymentMethod = this.request.getParameter((PaymentData_jclinit(), PaymentData_METHOD));
        this.name = this.request.getParameter((PaymentData_jclinit(), PaymentData_NAME));
        this.type = this.request.getParameter((PaymentData_jclinit(), PaymentData_TYPE));
        this.expiration = this.request.getParameter((PaymentData_jclinit(), PaymentData_EXPIRATION));
        this.number = this.request.getParameter((PaymentData_jclinit(), PaymentData_NUMBER));
        jtemp3 = EntryData_getInstance();
        this.encryption = this.request.getParameter(jtemp3.ENCRYPTION);
        this.billingName = this.request.getParameter((BillingAddressData_jclinit(), BillingAddressData_NAME));
        this.billingStreet = this.request.getParameter((BillingAddressData_jclinit(), BillingAddressData_STREET));
        this.billingCity = this.request.getParameter((BillingAddressData_jclinit(), BillingAddressData_CITY));
        this.billingState = this.request.getParameter((BillingAddressData_jclinit(), BillingAddressData_STATE));
        this.billingCode = this.request.getParameter((BillingAddressData_jclinit(), BillingAddressData_CODE));
        this.billingCountry = this.request.getParameter((BillingAddressData_jclinit(), BillingAddressData_COUNTRY));
        this.shippingName = this.request.getParameter((ShippingAddressData_jclinit(), ShippingAddressData_NAME));
        this.shippingStreet = this.request.getParameter((ShippingAddressData_jclinit(), ShippingAddressData_STREET));
        this.shippingCity = this.request.getParameter((ShippingAddressData_jclinit(), ShippingAddressData_CITY));
        this.shippingState = this.request.getParameter((ShippingAddressData_jclinit(), ShippingAddressData_STATE));
        this.shippingCode = this.request.getParameter((ShippingAddressData_jclinit(), ShippingAddressData_CODE));
        this.shippingCountry = this.request.getParameter((ShippingAddressData_jclinit(), ShippingAddressData_COUNTRY));
        this.shippingMethodName = this.request.getParameter((ShippingMethodData_jclinit(), ShippingMethodData_NAME));
        this.subTotal = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_SUBTOTAL));
        this.shippingCost = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPINGCOST));
        this.tax = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_TAX));
        this.total = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_TOTAL));
        jtemp4 = EntryData_getInstance();
        this.special = this.request.getParameter(jtemp4.SPECIAL);
        this.userComment = this.request.getParameter((OrderData_jclinit(), OrderData_CUSTOMERCOMMENT));
        this.userCancelComment = this.request.getParameter((OrderData_jclinit(), OrderData_CUSTOMERCANCELCOMMENT));
        this.storeComment = this.request.getParameter((OrderData_jclinit(), OrderData_STORECOMMENT));
        this.storeCancelComment = this.request.getParameter((OrderData_jclinit(), OrderData_STORECANCELCOMMENT));
   }
   virtual JString update()
   {
      StdUtil jtemp5;
      StdUtil jtemp6;
      EntryData jtemp7;
      StoreFrontData jtemp8;
      EntryData jtemp9;
      OrderHistoryEntity jtemp10;
      LogConfigTypeFactory jtemp11;
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            HashMap orderHashMap;
            HashMap whereHashMap;
            success = JR_lit("Successful update");
            jtemp5 = StdUtil_getInstance();
            orderHashMap = jtemp5.createHashMap();
            jtemp6 = StdUtil_getInstance();
            whereHashMap = jtemp6.createHashMap();
            jtemp7 = EntryData_getInstance();
            orderHashMap.put(jtemp7.ID, this.entryId);
            orderHashMap.put((OrderData_jclinit(), OrderData_ID), this.orderId);
            orderHashMap.put((UserData_jclinit(), UserData_USERNAME), this.userName);
            jtemp8 = StoreFrontData_getInstance();
            orderHashMap.put(jtemp8.NAME, this.storeName);
            orderHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDDATE), this.shipDate);
            orderHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_ORDERDATE), this.orderDate);
            orderHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_TRANSDATE), this.transDate);
            orderHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_CANCELDATE), this.cancelDate);
            orderHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_STATUS), this.status);
            orderHashMap.put((PaymentData_jclinit(), PaymentData_METHOD), this.paymentMethod);
            orderHashMap.put((PaymentData_jclinit(), PaymentData_NAME), this.name);
            orderHashMap.put((PaymentData_jclinit(), PaymentData_TYPE), this.type);
            orderHashMap.put((PaymentData_jclinit(), PaymentData_EXPIRATION), this.expiration);
            orderHashMap.put((BillingAddressData_jclinit(), BillingAddressData_NAME), this.billingName);
            orderHashMap.put((BillingAddressData_jclinit(), BillingAddressData_STREET), this.billingStreet);
            orderHashMap.put((BillingAddressData_jclinit(), BillingAddressData_CITY), this.billingCity);
            orderHashMap.put((BillingAddressData_jclinit(), BillingAddressData_STATE), this.billingState);
            orderHashMap.put((BillingAddressData_jclinit(), BillingAddressData_CODE), this.billingCode);
            orderHashMap.put((BillingAddressData_jclinit(), BillingAddressData_COUNTRY), this.billingCountry);
            orderHashMap.put((ShippingAddressData_jclinit(), ShippingAddressData_NAME), this.shippingName);
            orderHashMap.put((ShippingAddressData_jclinit(), ShippingAddressData_STREET), this.shippingStreet);
            orderHashMap.put((ShippingAddressData_jclinit(), ShippingAddressData_CITY), this.shippingCity);
            orderHashMap.put((ShippingAddressData_jclinit(), ShippingAddressData_STATE), this.shippingState);
            orderHashMap.put((ShippingAddressData_jclinit(), ShippingAddressData_CODE), this.shippingCode);
            orderHashMap.put((ShippingAddressData_jclinit(), ShippingAddressData_COUNTRY), this.shippingCountry);
            orderHashMap.put((ShippingMethodData_jclinit(), ShippingMethodData_NAME), this.shippingMethodName);
            orderHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_SUBTOTAL), this.subTotal);
            orderHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPINGCOST), this.shippingCost);
            orderHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_TAX), this.tax);
            orderHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_TOTAL), this.total);
            jtemp9 = EntryData_getInstance();
            orderHashMap.put(jtemp9.SPECIAL, this.special);
            orderHashMap.put((OrderData_jclinit(), OrderData_CUSTOMERCOMMENT), this.userComment);
            orderHashMap.put((OrderData_jclinit(), OrderData_CUSTOMERCANCELCOMMENT), this.userCancelComment);
            orderHashMap.put((OrderData_jclinit(), OrderData_STORECOMMENT), this.storeComment);
            orderHashMap.put((OrderData_jclinit(), OrderData_STORECANCELCOMMENT), this.storeCancelComment);
            whereHashMap.put((OrderData_jclinit(), OrderData_ID), this.orderId);
            jtemp10 = OrderHistoryEntityFactory_getInstance();
            jtemp10.update(whereHashMap, orderHashMap);
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("update()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to update order table");
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("update()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void UpdateOrderHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


