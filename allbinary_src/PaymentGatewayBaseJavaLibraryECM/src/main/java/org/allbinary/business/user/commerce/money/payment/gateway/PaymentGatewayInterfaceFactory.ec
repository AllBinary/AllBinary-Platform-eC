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
// package org.allbinary.business.user.commerce.money.payment.gateway
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PaymentGatewayInterfaceFactoryInterface"
import "LogUtil"
import "CommonStrings"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "RequestParams"
import "PaymentGatewayInterface"
import "HttpServletRequest"
import "StdUtil"
import "HashMap"
import "PaymentGatewayData"
import "BasicPaymentType"
import "BasicPaymentTypeUtil"

public class PaymentGatewayInterfaceFactory : JObject
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PaymentGatewayInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_PaymentGatewayInterfaceFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PaymentGatewayInterfaceFactory jinit_PaymentGatewayInterfaceFactory_0()
   {
      jinit_JObject_0();
      jfields_PaymentGatewayInterfaceFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance_1_HttpServletRequest(HttpServletRequest httpServletRequest)
   {
      LogConfigTypeFactory jtemp1;
      RequestParams jtemp2;
      LogConfigTypeFactory jtemp3;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.PAYMENT)) {
                this.logUtil.putF(JR_lit("Getting"), this, commonStrings.GET_INSTANCE);
            }
            jtemp2 = (RequestParams { }).jinit_RequestParams_1_HttpServletRequest(httpServletRequest);
            { JObject jreturnValue = this.getInstance(jtemp2.toHashMap()); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.PAYMENTERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("getInstance(HttpServletRequest)"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JObject getInstance_1_BasicPaymentType(BasicPaymentType paymentType)
   {
      StdUtil jtemp4;
        HashMap hashMap;
        jtemp4 = StdUtil_getInstance();
        hashMap = jtemp4.createHashMap();
        hashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString(), paymentType.getName());
        return this.getInstance(hashMap);
   }
   virtual JObject getInstance(HashMap hashMap)
   {
      BasicPaymentTypeUtil jtemp5;
      LogConfigTypeFactory jtemp6;
      LogConfigTypeFactory jtemp7;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString gatewayName;
            BasicPaymentType paymentType;
            JObject paymentGatewayInterfaceFactoryInterface;
            gatewayName = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString())));
            jtemp5 = BasicPaymentTypeUtil_getInstance();
            paymentType = jtemp5.get_(gatewayName);
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.PAYMENT)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Getting PaymentGatewayInterface for PaymentType: ")), JR_ofString(paymentType.getName()))), JR_ofString(JR_lit(" with: ")))), JR_ofObject(hashMap)), this, commonStrings.GET_INSTANCE);
            }
            paymentGatewayInterfaceFactoryInterface = paymentType.getPaymentGatewayInterfaceFactoryInterface();
            { JObject jreturnValue = ((JObject)((void * (*)(void *, void *))JR_method(paymentGatewayInterfaceFactoryInterface, "getInstance1"))(paymentGatewayInterfaceFactoryInterface, hashMap)); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.PAYMENTERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void PaymentGatewayInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


