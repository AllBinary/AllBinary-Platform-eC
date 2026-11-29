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
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class AuthorizeNetAimData : JObject
{
public:
   AuthorizeNetAimData jinit_AuthorizeNetAimData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString AuthorizeNetAimData_X_DELIM_DATA;
JString AuthorizeNetAimData_X_DELIM_CHAR;
JString AuthorizeNetAimData_X_ENCAP_CHAR;
JString AuthorizeNetAimData_X_AUTHENTICATION_INDICATOR;
JString AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUE;
JString AuthorizeNetAimData_X_DRIVERS_LICENSE_NUM;
JString AuthorizeNetAimData_X_DRIVERS_LICENSE_STATE;
JString AuthorizeNetAimData_X_DRIVERS_LICENSE_DOB;

void AuthorizeNetAimData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AuthorizeNetAimData_X_DELIM_DATA = JR_lit("x_delim_data");
   
   AuthorizeNetAimData_X_DELIM_CHAR = JR_lit("x_delim_char");
   
   AuthorizeNetAimData_X_ENCAP_CHAR = JR_lit("x_encap_char");
   
   AuthorizeNetAimData_X_AUTHENTICATION_INDICATOR = JR_lit("x_authentication_indicator");
   
   AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUE = JR_lit("x_cardholder_authentication_value");
   
   AuthorizeNetAimData_X_DRIVERS_LICENSE_NUM = JR_lit("x_drivers_license_num");
   
   AuthorizeNetAimData_X_DRIVERS_LICENSE_STATE = JR_lit("x_drivers_license_state");
   
   AuthorizeNetAimData_X_DRIVERS_LICENSE_DOB = JR_lit("x_drivers_license_dob");
}


