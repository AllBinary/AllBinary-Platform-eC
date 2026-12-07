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
// package org.allbinary.business.user.commerce.money.payment.gateway.processor
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "PaymentTransactionInterfaceRequestFactory"
import "PaymentTransactionInterface"
import "StringValidationUtil"
import "PaymentTypeUtil"
import "PaymentType"
import "PaymentProcessorInterfaceFactoryInterface"
import "PaymentProcessorInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "TransformInfoInterface"

public class PaymentProcessorInterfaceFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_PaymentProcessorInterfaceFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PaymentProcessorInterfaceFactory jinit_PaymentProcessorInterfaceFactory_0()
   {
      jinit_JObject_0();
      jfields_PaymentProcessorInterfaceFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance1(JObject transformInfoInterface)
   {
      PaymentTransactionInterfaceRequestFactory jtemp1;
      OrderHistory jtemp2;
      StringValidationUtil jtemp3;
      PaymentTypeUtil jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject paymentTransactionInterface;
            JString gatewayName;
            jtemp1 = PaymentTransactionInterfaceRequestFactory_getInstance();
            paymentTransactionInterface = jtemp1.getInstance1(transformInfoInterface);
            jtemp2 = ((OrderHistory)((void * (*)(void *))JR_method(paymentTransactionInterface, "getOrderHistory"))(paymentTransactionInterface));
            gatewayName = jtemp2.getPaymentMethod();
            jtemp3 = StringValidationUtil_getInstance();
            if (!jtemp3.isEmpty(gatewayName)) {
                PaymentType paymentType;
                JObject paymentProcessorInterfaceFactoryInterface;
                jtemp4 = PaymentTypeUtil_getInstance();
                paymentType = jtemp4.get_(gatewayName);
                paymentProcessorInterfaceFactoryInterface = paymentType.getPaymentProcessorInterfaceFactoryInterface();
                { JObject jreturnValue = ((JObject)(((JObject)((void * (*)(void *, void *, void *))JR_method(paymentProcessorInterfaceFactoryInterface, "getInstance2"))(paymentProcessorInterfaceFactoryInterface, transformInfoInterface, paymentTransactionInterface)))); JR_pop(&jtry1); return jreturnValue; }
            }
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Error Getting PaymentProcessorInterface")));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.PAYMENTERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

PaymentProcessorInterfaceFactory PaymentProcessorInterfaceFactory_instance;

void PaymentProcessorInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PaymentProcessorInterfaceFactory_instance = (PaymentProcessorInterfaceFactory { }).jinit_PaymentProcessorInterfaceFactory_0();
}

PaymentProcessorInterfaceFactory PaymentProcessorInterfaceFactory_getInstance()
{
        return (PaymentProcessorInterfaceFactory_jclinit(), PaymentProcessorInterfaceFactory_instance);
}


