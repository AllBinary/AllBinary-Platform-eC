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
import "TableMappingInterface"
import "PaymentGatewayInterface"
import "HashMap"
import "BasicArrayList"

public class PaymentGatewayEncryptedMapping : JObject
{
public:
   JObject paymentGatewayInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }
   PaymentGatewayEncryptedMapping jinit_PaymentGatewayEncryptedMapping_1(JObject paymentGatewayInterface)
   {
      jinit_JObject_0();
      {
        this.paymentGatewayInterface = paymentGatewayInterface;
      }
      return this;
   }
   virtual HashMap toHashMap()
   {
        return ((HashMap)((void * (*)(void *, bool))JR_method(this.paymentGatewayInterface, "toHashMap_1"))(this.paymentGatewayInterface, true));
   }
   virtual BasicArrayList toVector()
   {
        return ((BasicArrayList)((void * (*)(void *, bool))JR_method(this.paymentGatewayInterface, "toVector_1"))(this.paymentGatewayInterface, true));
   }
   virtual JObject getKey()
   {
        return ((JObject)(((JObject)((void * (*)(void *))JR_method(this.paymentGatewayInterface, "getKey"))(this.paymentGatewayInterface))));
   }
};


void PaymentGatewayEncryptedMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


