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
import "PaymentGatewayInterfaceFactoryInterface"
import "PaymentGatewayDomNodeFactoryInterface"
import "StdUtil"
import "HashMap"
import "CommonSeps"
import "AbPathData"
import "Replace"
import "BasicPaymentTypeUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "PaymentGatewayData"

public class BasicPaymentType : JObject
{
public:
   JString name;
   JString value;
   JObject paymentGatewayInterfaceFactoryInterface;
   JObject paymentGatewayDomNodeFactoryInterface;
   BasicPaymentType jinit_BasicPaymentType_1(JString paymentMethod)
   {
      jinit_JObject_0();
      {
        this.init(paymentMethod);
      }
      return this;
   }
   BasicPaymentType jinit_BasicPaymentType_3(JString paymentMethod, JObject paymentGatewayInterfaceFactoryInterface, JObject paymentGatewayDomNodeFactoryInterface)
   {
      jinit_JObject_0();
      {
        this.init(paymentMethod);
        this.paymentGatewayInterfaceFactoryInterface = paymentGatewayInterfaceFactoryInterface;
        this.paymentGatewayDomNodeFactoryInterface = paymentGatewayDomNodeFactoryInterface;
      }
      return this;
   }
   void init(JString paymentMethod)
   {
      StdUtil jtemp1;
      CommonSeps jtemp2;
      AbPathData jtemp3;
      BasicPaymentTypeUtil jtemp4;
        HashMap hashMap;
        JString UNDERSCORE;
        Replace replace;
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        UNDERSCORE = JR_lit("_");
        jtemp2 = CommonSeps_getInstance();
        hashMap.put(jtemp2.SPACE, UNDERSCORE);
        jtemp3 = AbPathData_getInstance();
        hashMap.put(jtemp3.EXTENSION_SEP, UNDERSCORE);
        hashMap.put(JR_lit("-"), UNDERSCORE);
        replace = (Replace { }).jinit_Replace_1(hashMap);
        this.name = replace.all(paymentMethod);
        this.value = paymentMethod;
        jtemp4 = BasicPaymentTypeUtil_getInstance();
        jtemp4.add(this);
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getValue()
   {
        return this.value;
   }
   virtual JObject getPaymentGatewayInterfaceFactoryInterface()
   {
        if (this.paymentGatewayInterfaceFactoryInterface == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("PaymentGatewayInterfaceFactoryInterface is Null")));
        }
        return this.paymentGatewayInterfaceFactoryInterface;
   }
   virtual JObject getPaymentGatewayDomNodeFactoryInterface()
   {
        if (this.paymentGatewayDomNodeFactoryInterface == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("PaymentGatewayDomNodeFactoryInterface is Null")));
        }
        return this.paymentGatewayDomNodeFactoryInterface;
   }
   virtual JObject getKey()
   {
        return this.getName();
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        vector.add(this.name);
        vector.add(this.value);
        return vector;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp5;
        HashMap hashMap;
        jtemp5 = StdUtil_getInstance();
        hashMap = jtemp5.createHashMap();
        hashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString(), this.name);
        hashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_VALUE).toString(), this.value);
        return hashMap;
   }
   virtual JString toString()
   {
        return this.name;
   }
};


void BasicPaymentType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


