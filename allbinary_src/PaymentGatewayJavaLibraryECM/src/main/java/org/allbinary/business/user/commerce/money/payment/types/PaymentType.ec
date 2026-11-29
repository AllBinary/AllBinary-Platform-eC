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
// package org.allbinary.business.user.commerce.money.payment.types
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicPaymentType"
import "PaymentTransactionInterfaceFactoryInterface"
import "PaymentProcessorInterfaceFactoryInterface"
import "PaymentTypeUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "StdUtil"
import "HashMap"
import "PaymentGatewayData"

public class PaymentType : JObject
{
public:
   BasicPaymentType basicPaymentType;
   JObject paymentTransactionInterfaceFactoryInterface;
   JObject paymentProcessorInterfaceFactoryInterface;
   PaymentType jinit_PaymentType_1(BasicPaymentType basicPaymentType)
   {
      PaymentTypeUtil jtemp1;
      jinit_JObject_0();
      {
        this.basicPaymentType = basicPaymentType;
        this.paymentTransactionInterfaceFactoryInterface = null;
        this.paymentProcessorInterfaceFactoryInterface = null;
        jtemp1 = PaymentTypeUtil_getInstance();
        jtemp1.add(this);
      }
      return this;
   }
   PaymentType jinit_PaymentType_3(BasicPaymentType basicPaymentType, JObject paymentTransactionInterfaceFactoryInterface, JObject paymentProcessorInterfaceFactoryInterface)
   {
      PaymentTypeUtil jtemp2;
      jinit_JObject_0();
      {
        this.basicPaymentType = basicPaymentType;
        this.paymentTransactionInterfaceFactoryInterface = paymentTransactionInterfaceFactoryInterface;
        this.paymentProcessorInterfaceFactoryInterface = paymentProcessorInterfaceFactoryInterface;
        jtemp2 = PaymentTypeUtil_getInstance();
        jtemp2.add(this);
      }
      return this;
   }
   virtual JObject getPaymentTransactionInterfaceFactoryInterface()
   {
        if (this.paymentTransactionInterfaceFactoryInterface == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("PaymentTransactionInterfaceFactoryInterface is Null")));
        }
        return this.paymentTransactionInterfaceFactoryInterface;
   }
   virtual JObject getPaymentProcessorInterfaceFactoryInterface()
   {
        if (this.paymentProcessorInterfaceFactoryInterface == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("PaymentProcessorInterfaceFactoryInterface is Null")));
        }
        return this.paymentProcessorInterfaceFactoryInterface;
   }
   virtual BasicArrayList toVector()
   {
      BasicPaymentType jtemp3;
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp3 = this.getBasicPaymentType();
        vector.addAllList(jtemp3.toVector());
        if (this.paymentTransactionInterfaceFactoryInterface != null) {
            
            vector.add(JR_getClass(this.paymentTransactionInterfaceFactoryInterface).getName());
        }
        if (this.paymentProcessorInterfaceFactoryInterface != null) {
            
            vector.add(JR_getClass(this.paymentProcessorInterfaceFactoryInterface).getName());
        }
        return vector;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp6;
      BasicPaymentType jtemp7;
        HashMap hashMap;
        jtemp6 = StdUtil_getInstance();
        hashMap = jtemp6.createHashMap();
        jtemp7 = this.getBasicPaymentType();
        hashMap.putAll(jtemp7.toHashMap());
        if (this.paymentTransactionInterfaceFactoryInterface != null) {
            
            hashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE).toString(), JR_getClass(this.paymentTransactionInterfaceFactoryInterface).getName());
        }
        if (this.paymentProcessorInterfaceFactoryInterface != null) {
            
            hashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE).toString(), JR_getClass(this.paymentProcessorInterfaceFactoryInterface).getName());
        }
        return hashMap;
   }
   virtual BasicPaymentType getBasicPaymentType()
   {
        return this.basicPaymentType;
   }
};


void PaymentType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


