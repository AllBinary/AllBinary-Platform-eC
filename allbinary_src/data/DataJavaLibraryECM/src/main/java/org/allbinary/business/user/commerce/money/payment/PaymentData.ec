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
// package org.allbinary.business.user.commerce.money.payment
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class PaymentData : JObject
{
public:

   PaymentData jinit_PaymentData_0()
   {
      jinit_JObject_0();
      return this;
   }
};

int PaymentData_MIN = 4;
int PaymentData_MAX = 19;
JString PaymentData_ADDNEW;
JString PaymentData_VIEW;
JString PaymentData_SELECT;
JString PaymentData_CHANGE;
JString PaymentData_PAYMENT;
JString PaymentData_METHOD;
JString PaymentData_ID;
JString PaymentData_NUMBER;
JString PaymentData_NAME;
JString PaymentData_TYPE;
JString PaymentData_EXPIRATION;
JString PaymentData_TENDERTYPE;
JString PaymentData_TRANSACTIONTYPE;
JString PaymentData_ABA;
JString PaymentData_ACCOUNT;
JString PaymentData_ACCOUNTTYPE;
JString PaymentData_AUTHORIZATIONCODE;
JString PaymentData_CHECKNUMBER;
JString PaymentData_CHECKTYPE;
JString PaymentData_DRIVERSLICENSE;
JString PaymentData_MAGNETICINKCHECKREADER;

void PaymentData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PaymentData_ADDNEW = JR_lit("Add New Payment");
   
   PaymentData_VIEW = JR_lit("View Payment");
   
   PaymentData_SELECT = JR_lit("Select Payment");
   
   PaymentData_CHANGE = JR_lit("Change Payment");
   
   PaymentData_PAYMENT = JR_lit("PAYMENT");
   
   PaymentData_METHOD = JR_lit("PAYMENT_METHOD");
   
   PaymentData_ID = JR_lit("PAYMENT_ID");
   
   PaymentData_NUMBER = JR_lit("PAYMENT_NUMBER");
   
   PaymentData_NAME = JR_lit("PAYMENT_NAME");
   
   PaymentData_TYPE = JR_lit("PAYMENT_TYPE");
   
   PaymentData_EXPIRATION = JR_lit("PAYMENT_EXPIRATION");
   
   PaymentData_TENDERTYPE = JR_lit("PAYMENT_TENDERTYPE");
   
   PaymentData_TRANSACTIONTYPE = JR_lit("PAYMENT_TRANSACTIONTYPE");
   
   PaymentData_ABA = JR_lit("PAYMENT_ABA");
   
   PaymentData_ACCOUNT = JR_lit("PAYMENT_ACCOUNT");
   
   PaymentData_ACCOUNTTYPE = JR_lit("PAYMENT_ACCOUNTTYPE");
   
   PaymentData_AUTHORIZATIONCODE = JR_lit("PAYMENT_AUTHORIZATIONCODE");
   
   PaymentData_CHECKNUMBER = JR_lit("PAYMENT_CHECKNUMBER");
   
   PaymentData_CHECKTYPE = JR_lit("PAYMENT_CHECKTYPE");
   
   PaymentData_DRIVERSLICENSE = JR_lit("PAYMENT_DRIVERSLICENSE");
   
   PaymentData_MAGNETICINKCHECKREADER = JR_lit("PAYMENT_MAGNETICINKCHECKREADER");
}


