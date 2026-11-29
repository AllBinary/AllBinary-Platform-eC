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
// package org.allbinary.business.user
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class UserData : JObject
{
public:
   UserData jinit_UserData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

int UserData_MAXLEN = 250;
JString UserData_NAME;
JString UserData_USERNAME;
JString UserData_PASSWORD;
JString UserData_PREFIXNAME;
JString UserData_FIRSTNAME;
JString UserData_LASTNAME;
JString UserData_MIDDLENAME;
JString UserData_SUFFIXNAME;
JString UserData_COMPANY;
JString UserData_POSITIONATCOMPANY;
JString UserData_MAINEMAIL;
JString UserData_SECONDARYEMAIL;
JString UserData_HOMEPHONE;
JString UserData_CELLPHONE;
JString UserData_WORKPHONE;
JString UserData_OTHERCONTACT;
JString UserData_ELECTRONICDEVICE;
JString UserData_FAX;
JString UserData_SECRET;
JString UserData_PERMISSIONS;
JString UserData_CONFIGURATION;

void UserData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UserData_NAME = JR_lit("USER_NAME");
   
   UserData_USERNAME = JR_lit("CUSTOMER_USER_NAME");
   
   UserData_PASSWORD = JR_lit("CUSTOMER_PASSWORD");
   
   UserData_PREFIXNAME = JR_lit("CUSTOMER_PREFIX_NAME");
   
   UserData_FIRSTNAME = JR_lit("CUSTOMER_FIRST_NAME");
   
   UserData_LASTNAME = JR_lit("CUSTOMER_LAST_NAME");
   
   UserData_MIDDLENAME = JR_lit("CUSTOMER_MIDDLE_NAME");
   
   UserData_SUFFIXNAME = JR_lit("CUSTOMER_SUFFIX_NAME");
   
   UserData_COMPANY = JR_lit("CUSTOMER_COMPANY");
   
   UserData_POSITIONATCOMPANY = JR_lit("CUSTOMER_POSITION_AT_COMPANY");
   
   UserData_MAINEMAIL = JR_lit("CUSTOMER_MAIN_EMAIL");
   
   UserData_SECONDARYEMAIL = JR_lit("CUSTOMER_SECONDARY_EMAIL");
   
   UserData_HOMEPHONE = JR_lit("CUSTOMER_HOME_PHONE");
   
   UserData_CELLPHONE = JR_lit("CUSTOMER_CELL_PHONE");
   
   UserData_WORKPHONE = JR_lit("CUSTOMER_WORK_PHONE");
   
   UserData_OTHERCONTACT = JR_lit("CUSTOMER_OTHER_CONTACT");
   
   UserData_ELECTRONICDEVICE = JR_lit("CUSTOMER_ELECTRONIC_DEVICE");
   
   UserData_FAX = JR_lit("CUSTOMER_FAX");
   
   UserData_SECRET = JR_lit("CUSTOMER_SECRET");
   
   UserData_PERMISSIONS = JR_lit("CUSTOMER_PERMISSIONS");
   
   UserData_CONFIGURATION = JR_lit("CUSTOMER_CONFIGURATION");
}


