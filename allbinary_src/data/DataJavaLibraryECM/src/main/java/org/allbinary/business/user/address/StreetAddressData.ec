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

public class StreetAddressData : JObject
{
public:
   StreetAddressData jinit_StreetAddressData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

int StreetAddressData_MAX = 255;
int StreetAddressData_MIN = 0;
JString StreetAddressData_FORM;
JString StreetAddressData_STATES;
JString StreetAddressData_NUMBEROFADDRESSES;
JString StreetAddressData_ID;
JString StreetAddressData_DEFAULT;
JString StreetAddressData_ADDRESS;
JString StreetAddressData_NAME;
JString StreetAddressData_STREET;
JString StreetAddressData_CITY;
JString StreetAddressData_STATE;
JString StreetAddressData_CODE;
JString StreetAddressData_COUNTRY;

void StreetAddressData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StreetAddressData_FORM = JR_lit("FORM");
   
   StreetAddressData_STATES = JR_lit("STATES");
   
   StreetAddressData_NUMBEROFADDRESSES = JR_lit("STREETADDRESS_NUMBEROFADDRESSES");
   
   StreetAddressData_ID = JR_lit("STREETADDRESS_ID");
   
   StreetAddressData_DEFAULT = JR_lit("STREETADDRESS_DEFAULT_ADDRESS");
   
   StreetAddressData_ADDRESS = JR_lit("STREETADDRESS_ADDRESS");
   
   StreetAddressData_NAME = JR_lit("STREETADDRESS_NAME");
   
   StreetAddressData_STREET = JR_lit("STREETADDRESS_STREET");
   
   StreetAddressData_CITY = JR_lit("STREETADDRESS_CITY");
   
   StreetAddressData_STATE = JR_lit("STREETADDRESS_STATE");
   
   StreetAddressData_CODE = JR_lit("STREETADDRESS_CODE");
   
   StreetAddressData_COUNTRY = JR_lit("STREETADDRESS_COUNTRY");
}


