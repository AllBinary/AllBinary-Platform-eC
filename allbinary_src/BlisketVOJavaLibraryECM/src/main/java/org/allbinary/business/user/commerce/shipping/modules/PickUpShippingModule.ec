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
import "Money"
import "OrderInterface"

public class PickUpShippingModule : JObject
{
public:
   CommonStrings commonStrings;
   JString name;
   JString description;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ShippingInterface") || JObject::jimplements(jname);
   }

   void jfields_PickUpShippingModule()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.name = JR_lit("No Shipping (For Pickup Orders Only)");
    this.description = JR_lit("This shipping method is for pickup orders only.");
   }
   PickUpShippingModule jinit_PickUpShippingModule_0()
   {
      jinit_JObject_0();
      jfields_PickUpShippingModule();
      {
      }
      return this;
   }
   virtual Money getCost(JObject order)
   {
        return (Money { }).jinit_Money_0();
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


void PickUpShippingModule_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


