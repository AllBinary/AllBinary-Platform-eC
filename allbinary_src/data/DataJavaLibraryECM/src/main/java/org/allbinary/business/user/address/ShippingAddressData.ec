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
// package org.allbinary.business.user.address
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ShippingAddressData : JObject
{
public:
   ShippingAddressData jinit_ShippingAddressData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString ShippingAddressData_SETTOBILLINGADDRESS;
JString ShippingAddressData_SELECT;
JString ShippingAddressData_SELECTNAME;
JString ShippingAddressData_MULTIPLE;
JString ShippingAddressData_SHIPPINGADDRESSES;
JString ShippingAddressData_SHIPPINGADDRESS;
JString ShippingAddressData_ID;
JString ShippingAddressData_ADDRESS;
JString ShippingAddressData_NAME;
JString ShippingAddressData_STREET;
JString ShippingAddressData_CITY;
JString ShippingAddressData_STATE;
JString ShippingAddressData_CODE;
JString ShippingAddressData_COUNTRY;
JString ShippingAddressData_TAX;

void ShippingAddressData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ShippingAddressData_SETTOBILLINGADDRESS = JR_lit("Set To Billing Address");
   
   ShippingAddressData_SELECT = JR_lit("Select Shipping Address");
   
   ShippingAddressData_SELECTNAME = JR_lit("SELECTSHIPPINGADDRESS");
   
   ShippingAddressData_MULTIPLE = JR_lit("SHIPPINGADDRESSES");
   
   ShippingAddressData_SHIPPINGADDRESSES = JR_lit("SHIPPINGADDRESSES");
   
   ShippingAddressData_SHIPPINGADDRESS = JR_lit("SHIPPINGADDRESS");
   
   ShippingAddressData_ID = JR_lit("SHIPPINGADDRESS_ID");
   
   ShippingAddressData_ADDRESS = JR_lit("SHIPPINGADDRESS_ADDRESS");
   
   ShippingAddressData_NAME = JR_lit("SHIPPINGADDRESS_NAME");
   
   ShippingAddressData_STREET = JR_lit("SHIPPINGADDRESS_STREET");
   
   ShippingAddressData_CITY = JR_lit("SHIPPINGADDRESS_CITY");
   
   ShippingAddressData_STATE = JR_lit("SHIPPINGADDRESS_STATE");
   
   ShippingAddressData_CODE = JR_lit("SHIPPINGADDRESS_CODE");
   
   ShippingAddressData_COUNTRY = JR_lit("SHIPPINGADDRESS_COUNTRY");
   
   ShippingAddressData_TAX = JR_lit("SHIPPINGADDRESS_TAX");
}


