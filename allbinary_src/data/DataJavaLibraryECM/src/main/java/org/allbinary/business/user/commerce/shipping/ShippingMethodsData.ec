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
// package org.allbinary.business.user.commerce.shipping
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ShippingMethodsData : JObject
{
public:

   ShippingMethodsData jinit_ShippingMethodsData_0()
   {
      jinit_JObject_0();
      return this;
   }
};

JString ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIES;
JString ShippingMethodsData_SHIPPINGMETHODORDERSUMMARY;
JString ShippingMethodsData_SHIPPINGMETHODS;
JString ShippingMethodsData_NAME;
JString ShippingMethodsData_SHIPPINGCOST;
JString ShippingMethodsData_TAXRATE;
JString ShippingMethodsData_SUBTOTAL;
JString ShippingMethodsData_TAX;
JString ShippingMethodsData_TOTAL;

void ShippingMethodsData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIES = JR_lit("SHIPPINGMETHODS_ORDERSUMMARIES");
   
   ShippingMethodsData_SHIPPINGMETHODORDERSUMMARY = JR_lit("SHIPPINGMETHOD_ORDERSUMMARY");
   
   ShippingMethodsData_SHIPPINGMETHODS = JR_lit("SHIPPINGMETHODS");
   
   ShippingMethodsData_NAME = JR_lit("SHIPPINGMETHODS_NAME");
   
   ShippingMethodsData_SHIPPINGCOST = JR_lit("SHIPPINGMETHOD_SHIPPINGCOST");
   
   ShippingMethodsData_TAXRATE = JR_lit("SHIPPINGMETHOD_TAXRATE");
   
   ShippingMethodsData_SUBTOTAL = JR_lit("SHIPPINGMETHOD_SUBTOTAL");
   
   ShippingMethodsData_TAX = JR_lit("SHIPPINGMETHOD_TAX");
   
   ShippingMethodsData_TOTAL = JR_lit("SHIPPINGMETHOD_TOTAL");
}


