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
// package org.allbinary.business.user.commerce.shipping.modules
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ShippingInterface"
import "CommonStrings"
import "BasketInterface"
import "Money"
import "OrderInterface"

public class BasicWeightShippingModule : JObject
{
public:
   CommonStrings commonStrings;
   JString name;
   JString description;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ShippingInterface") || JObject::jimplements(jname);
   }

   void jfields_BasicWeightShippingModule()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.name = JR_lit("Basic Shipping (5 to 7 working days)");
    this.description = JR_lit("We will soon provide a variety of shipping methods.");
   }
   BasicWeightShippingModule jinit_BasicWeightShippingModule_0()
   {
      jinit_JObject_0();
      jfields_BasicWeightShippingModule();
      {
      }
      return this;
   }
   virtual Money getCost(JObject order)
   {
        JObject basket;
        Money money;
        basket = ((JObject)((void * (*)(void *))JR_method(order, "getBasket"))(order));
        money = (Money { }).jinit_Money_0();
        money.add_1_String(((JString)((void * (*)(void *))JR_method(basket, "getTotalWeight"))(basket)));
        money.multiply_1_int(1);
        money.add_1_String(JR_lit("3.50"));
        return money;
   }
   virtual JString getDescription()
   {
        return this.description;
   }
   virtual JString getName()
   {
        return this.name;
   }
};


void BasicWeightShippingModule_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


