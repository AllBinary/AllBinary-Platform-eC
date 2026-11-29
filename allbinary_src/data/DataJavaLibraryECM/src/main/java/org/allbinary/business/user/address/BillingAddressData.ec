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

public class BillingAddressData : JObject
{
public:
   BillingAddressData jinit_BillingAddressData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

int BillingAddressData_MAX = 255;
int BillingAddressData_MIN = 0;
JString BillingAddressData_MULTIPLE;
JString BillingAddressData_STATES;
JString BillingAddressData_SETTOSHIPPINGADDRESS;
JString BillingAddressData_SELECT;
JString BillingAddressData_SETTOSHIPPINGADDRESSNAME;
JString BillingAddressData_BILLINGADDRESSES;
JString BillingAddressData_BILLINGADDRESS;
JString BillingAddressData_ID;
JString BillingAddressData_ADDRESS;
JString BillingAddressData_NAME;
JString BillingAddressData_STREET;
JString BillingAddressData_CITY;
JString BillingAddressData_STATE;
JString BillingAddressData_CODE;
JString BillingAddressData_COUNTRY;

void BillingAddressData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BillingAddressData_MULTIPLE = JR_lit("BILLINGADDRESSES");
   
   BillingAddressData_STATES = JR_lit("BILLINGADDRESS_STATES");
   
   BillingAddressData_SETTOSHIPPINGADDRESS = JR_lit("Set To Shipping Address");
   
   BillingAddressData_SELECT = JR_lit("Select Billing Address");
   
   BillingAddressData_SETTOSHIPPINGADDRESSNAME = JR_lit("SETTOSHIPPINGADDRESS");
   
   BillingAddressData_BILLINGADDRESSES = JR_lit("BILLINGADDRESSES");
   
   BillingAddressData_BILLINGADDRESS = JR_lit("BILLINGADDRESS");
   
   BillingAddressData_ID = JR_lit("BILLINGADDRESS_ID");
   
   BillingAddressData_ADDRESS = JR_lit("BILLINGADDRESS_ADDRESS");
   
   BillingAddressData_NAME = JR_lit("BILLINGADDRESS_NAME");
   
   BillingAddressData_STREET = JR_lit("BILLINGADDRESS_STREET");
   
   BillingAddressData_CITY = JR_lit("BILLINGADDRESS_CITY");
   
   BillingAddressData_STATE = JR_lit("BILLINGADDRESS_STATE");
   
   BillingAddressData_CODE = JR_lit("BILLINGADDRESS_CODE");
   
   BillingAddressData_COUNTRY = JR_lit("BILLINGADDRESS_COUNTRY");
}


