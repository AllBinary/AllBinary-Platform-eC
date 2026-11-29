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
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class AuthorizeNetData : JObject
{
public:
   AuthorizeNetData jinit_AuthorizeNetData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString AuthorizeNetData_X_LOGIN;
JString AuthorizeNetData_X_TRAN_KEY;
JString AuthorizeNetData_X_VERSION;
JString AuthorizeNetData_X_TEST_REQUEST;
JString AuthorizeNetData_X_RELAY_RESPONSE;
JString AuthorizeNetData_X_DUPLICATE_WINDOW;
JString AuthorizeNetData_X_FIRST_NAME;
JString AuthorizeNetData_X_LAST_NAME;
JString AuthorizeNetData_X_COMPANY;
JString AuthorizeNetData_X_ADDRESS;
JString AuthorizeNetData_X_CITY;
JString AuthorizeNetData_X_STATE;
JString AuthorizeNetData_X_ZIP;
JString AuthorizeNetData_X_COUNTRY;
JString AuthorizeNetData_X_PHONE;
JString AuthorizeNetData_X_FAX;
JString AuthorizeNetData_X_CUST_ID;
JString AuthorizeNetData_X_CUSTOMER_IP;
JString AuthorizeNetData_X_CUSTOMER_TAX_ID;
JString AuthorizeNetData_X_EMAIL_CUSTOMER;
JString AuthorizeNetData_X_EMAIL;
JString AuthorizeNetData_X_EMAIL_MERCHANT;
JString AuthorizeNetData_X_INVOICE_NUM;
JString AuthorizeNetData_X_DESCRIPTION;
JString AuthorizeNetData_X_SHIP_TO_FIRST_NAME;
JString AuthorizeNetData_X_SHIP_TO_LAST_NAME;
JString AuthorizeNetData_X_SHIP_TO_COMPANY;
JString AuthorizeNetData_X_SHIP_TO_ADDRESS;
JString AuthorizeNetData_X_SHIP_TO_CITY;
JString AuthorizeNetData_X_SHIP_TO_STATE;
JString AuthorizeNetData_X_SHIP_TO_ZIP;
JString AuthorizeNetData_X_SHIP_TO_COUNTRY;
JString AuthorizeNetData_X_AMOUNT;
JString AuthorizeNetData_X_CURRENCY_CODE;
JString AuthorizeNetData_X_METHOD;
JString AuthorizeNetData_X_TYPE;
JString AuthorizeNetData_X_RECURRING_BILLING;
JString AuthorizeNetData_X_BANK_ABA_CODE;
JString AuthorizeNetData_X_BANK_ACCT_NUM;
JString AuthorizeNetData_X_BANK_ACCT_TYPE;
JString AuthorizeNetData_X_BANK_NAME;
JString AuthorizeNetData_X_BANK_ACCT_NAME;
JString AuthorizeNetData_X_ECHECK_TYPE;
JString AuthorizeNetData_X_CARD_NUM;
JString AuthorizeNetData_X_EXP_DATE;
JString AuthorizeNetData_X_CARD_CODE;
JString AuthorizeNetData_X_TRANS_ID;
JString AuthorizeNetData_X_AUTH_CODE;
JString AuthorizeNetData_X_PO_NUM;
JString AuthorizeNetData_X_TAX;
JString AuthorizeNetData_X_TAX_EXEMPT;
JString AuthorizeNetData_X_FREIGHT;
JString AuthorizeNetData_X_DUTY;

void AuthorizeNetData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AuthorizeNetData_X_LOGIN = JR_lit("x_login");
   
   AuthorizeNetData_X_TRAN_KEY = JR_lit("x_tran_key");
   
   AuthorizeNetData_X_VERSION = JR_lit("x_version");
   
   AuthorizeNetData_X_TEST_REQUEST = JR_lit("x_test_request");
   
   AuthorizeNetData_X_RELAY_RESPONSE = JR_lit("x_relay_response");
   
   AuthorizeNetData_X_DUPLICATE_WINDOW = JR_lit("x_duplicate_window");
   
   AuthorizeNetData_X_FIRST_NAME = JR_lit("x_first_name");
   
   AuthorizeNetData_X_LAST_NAME = JR_lit("x_last_name");
   
   AuthorizeNetData_X_COMPANY = JR_lit("x_company");
   
   AuthorizeNetData_X_ADDRESS = JR_lit("x_address");
   
   AuthorizeNetData_X_CITY = JR_lit("x_city");
   
   AuthorizeNetData_X_STATE = JR_lit("x_state");
   
   AuthorizeNetData_X_ZIP = JR_lit("x_zip");
   
   AuthorizeNetData_X_COUNTRY = JR_lit("x_country");
   
   AuthorizeNetData_X_PHONE = JR_lit("x_phone");
   
   AuthorizeNetData_X_FAX = JR_lit("x_fax");
   
   AuthorizeNetData_X_CUST_ID = JR_lit("x_cust_id");
   
   AuthorizeNetData_X_CUSTOMER_IP = JR_lit("x_customer_ip");
   
   AuthorizeNetData_X_CUSTOMER_TAX_ID = JR_lit("x_customer_tax_id");
   
   AuthorizeNetData_X_EMAIL_CUSTOMER = JR_lit("x_email_customer");
   
   AuthorizeNetData_X_EMAIL = JR_lit("x_email");
   
   AuthorizeNetData_X_EMAIL_MERCHANT = JR_lit("x_email_merchant");
   
   AuthorizeNetData_X_INVOICE_NUM = JR_lit("x_invoice_num");
   
   AuthorizeNetData_X_DESCRIPTION = JR_lit("x_description");
   
   AuthorizeNetData_X_SHIP_TO_FIRST_NAME = JR_lit("x_ship_to_first_name");
   
   AuthorizeNetData_X_SHIP_TO_LAST_NAME = JR_lit("x_ship_to_last_name");
   
   AuthorizeNetData_X_SHIP_TO_COMPANY = JR_lit("x_ship_to_company");
   
   AuthorizeNetData_X_SHIP_TO_ADDRESS = JR_lit("x_ship_to_address");
   
   AuthorizeNetData_X_SHIP_TO_CITY = JR_lit("x_ship_to_city");
   
   AuthorizeNetData_X_SHIP_TO_STATE = JR_lit("x_ship_to_state");
   
   AuthorizeNetData_X_SHIP_TO_ZIP = JR_lit("x_ship_to_zip");
   
   AuthorizeNetData_X_SHIP_TO_COUNTRY = JR_lit("x_ship_to_country");
   
   AuthorizeNetData_X_AMOUNT = JR_lit("x_amount");
   
   AuthorizeNetData_X_CURRENCY_CODE = JR_lit("x_currency_code");
   
   AuthorizeNetData_X_METHOD = JR_lit("x_method");
   
   AuthorizeNetData_X_TYPE = JR_lit("x_type");
   
   AuthorizeNetData_X_RECURRING_BILLING = JR_lit("x_recurring_billing");
   
   AuthorizeNetData_X_BANK_ABA_CODE = JR_lit("x_bank_aba_code");
   
   AuthorizeNetData_X_BANK_ACCT_NUM = JR_lit("x_bank_acct_num");
   
   AuthorizeNetData_X_BANK_ACCT_TYPE = JR_lit("x_bank_acct_type");
   
   AuthorizeNetData_X_BANK_NAME = JR_lit("x_bank_name");
   
   AuthorizeNetData_X_BANK_ACCT_NAME = JR_lit("x_bank_acct_name");
   
   AuthorizeNetData_X_ECHECK_TYPE = JR_lit("x_echeck_type");
   
   AuthorizeNetData_X_CARD_NUM = JR_lit("x_card_num");
   
   AuthorizeNetData_X_EXP_DATE = JR_lit("x_exp_date");
   
   AuthorizeNetData_X_CARD_CODE = JR_lit("x_card_code");
   
   AuthorizeNetData_X_TRANS_ID = JR_lit("x_trans_id");
   
   AuthorizeNetData_X_AUTH_CODE = JR_lit("x_auth_code");
   
   AuthorizeNetData_X_PO_NUM = JR_lit("x_po_num");
   
   AuthorizeNetData_X_TAX = JR_lit("x_tax");
   
   AuthorizeNetData_X_TAX_EXEMPT = JR_lit("x_tax_exempt");
   
   AuthorizeNetData_X_FREIGHT = JR_lit("x_freight");
   
   AuthorizeNetData_X_DUTY = JR_lit("x_duty");
}


