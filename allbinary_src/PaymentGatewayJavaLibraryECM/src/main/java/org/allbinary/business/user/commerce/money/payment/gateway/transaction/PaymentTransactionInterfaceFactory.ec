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
// package org.allbinary.business.user.commerce.money.payment.gateway.transaction
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "PaymentTypeUtil"
import "PaymentType"
import "PaymentTransactionInterfaceFactoryInterface"
import "PaymentTransactionInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "OrderHistory"

public class PaymentTransactionInterfaceFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_PaymentTransactionInterfaceFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PaymentTransactionInterfaceFactory jinit_PaymentTransactionInterfaceFactory_0()
   {
      jinit_JObject_0();
      jfields_PaymentTransactionInterfaceFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance1(OrderHistory orderReview)
   {
      PaymentTypeUtil jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString gatewayName;
            gatewayName = orderReview.getPaymentMethod();
            if (gatewayName != null) {
                PaymentType paymentType;
                JObject paymentTransactionInterfaceFactoryInterface;
                JObject paymentTransactionInterface;
                jtemp1 = PaymentTypeUtil_getInstance();
                paymentType = jtemp1.get_(gatewayName);
                paymentTransactionInterfaceFactoryInterface = paymentType.getPaymentTransactionInterfaceFactoryInterface();
                paymentTransactionInterface = ((JObject)((void * (*)(void *, void *))JR_method(paymentTransactionInterfaceFactoryInterface, "getInstance1"))(paymentTransactionInterfaceFactoryInterface, orderReview));
                { JObject jreturnValue = paymentTransactionInterface; JR_pop(&jtry1); return jreturnValue; }
            }
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed to create PaymentTransactionInterface: ")), JR_ofString(JR_lit("GatewayName is: ")))), JR_ofString(gatewayName))));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.PAYMENTERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(JR_lit("Failed to generate test data"), this, commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

PaymentTransactionInterfaceFactory PaymentTransactionInterfaceFactory_instance;

void PaymentTransactionInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PaymentTransactionInterfaceFactory_instance = (PaymentTransactionInterfaceFactory { }).jinit_PaymentTransactionInterfaceFactory_0();
}

PaymentTransactionInterfaceFactory PaymentTransactionInterfaceFactory_getInstance()
{
        return (PaymentTransactionInterfaceFactory_jclinit(), PaymentTransactionInterfaceFactory_instance);
}


