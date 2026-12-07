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
import "BasicArrayListD"
import "BasicArrayList"
import "BasicPaymentType"

public class BasicPaymentTypeUtil : JObject
{
public:
   BasicArrayList paymentTypeVector;

   void jfields_BasicPaymentTypeUtil()
   {
    this.paymentTypeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   BasicPaymentTypeUtil jinit_BasicPaymentTypeUtil_0()
   {
      jinit_JObject_0();
      jfields_BasicPaymentTypeUtil();
      {
      }
      return this;
   }
   virtual void add(BasicPaymentType paymentType)
   {
        this.paymentTypeVector.add(paymentType);
   }
   virtual BasicPaymentType get_(JString paymentTypeString)
   {
      JString jtemp1;
        int size;
        size = this.paymentTypeVector.size();
        { int i; for (i = 0; i < size; i++) {
            BasicPaymentType paymentType;
            paymentType = ((BasicPaymentType)(this.paymentTypeVector.get_(i)));
            jtemp1 = paymentType.getName();
            if (jtemp1.compareTo(paymentTypeString) == 0) {
                return paymentType;
            }
        } }
        JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Unknown PaymentType: ")), JR_ofString(paymentTypeString))));
   }
   virtual bool isContain(BasicPaymentType paymentType)
   {
        return this.paymentTypeVector.contains(paymentType);
   }
   virtual BasicArrayList difference(BasicArrayList a_PaymentTypeVector)
   {
        BasicArrayList diff;
        int size;
        diff = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = this.paymentTypeVector.size();
        { int i; for (i = 0; i < size; i++) {
            BasicPaymentType paymentType;
            paymentType = ((BasicPaymentType)(this.paymentTypeVector.get_(i)));
            if (!a_PaymentTypeVector.contains(paymentType)) {
                diff.add(paymentType);
            }
        } }
        return diff;
   }
};

BasicPaymentTypeUtil BasicPaymentTypeUtil_instance;

void BasicPaymentTypeUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicPaymentTypeUtil_instance = (BasicPaymentTypeUtil { }).jinit_BasicPaymentTypeUtil_0();
   {
   }
}

BasicPaymentTypeUtil BasicPaymentTypeUtil_getInstance()
{
        return (BasicPaymentTypeUtil_jclinit(), BasicPaymentTypeUtil_instance);
}


