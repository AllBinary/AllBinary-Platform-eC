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

public class ShippingMethodData : JObject
{
public:
   ShippingMethodData jinit_ShippingMethodData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString ShippingMethodData_DESCRIPTION;
JString ShippingMethodData_DEFAULT;
JString ShippingMethodData_NAME;
JString ShippingMethodData_GROUP;
JString ShippingMethodData_COST;

void ShippingMethodData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ShippingMethodData_DESCRIPTION = JR_lit("SHIPPINGMETHOD_DESCRIPTION");
   
   ShippingMethodData_DEFAULT = JR_lit("SHIPPINGMETHOD_DEFAULT");
   
   ShippingMethodData_NAME = JR_lit("SHIPPINGMETHOD_NAME");
   
   ShippingMethodData_GROUP = JR_lit("SHIPPINGMETHOD_GROUP");
   
   ShippingMethodData_COST = JR_lit("SHIPPINGMETHOD_COST");
}


