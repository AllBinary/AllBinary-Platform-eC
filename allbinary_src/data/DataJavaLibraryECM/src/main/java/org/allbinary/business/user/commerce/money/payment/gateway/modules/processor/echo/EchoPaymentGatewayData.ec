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
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class EchoPaymentGatewayData : JObject
{
public:
   EchoPaymentGatewayData jinit_EchoPaymentGatewayData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString EchoPaymentGatewayData_TRANSACTION_TYPE;
JString EchoPaymentGatewayData_MERCHANT_ECHO_ID;
JString EchoPaymentGatewayData_ORDER_TYPE;
JString EchoPaymentGatewayData_MERCHANT_PIN;
JString EchoPaymentGatewayData_ISP_ECHO_ID;
JString EchoPaymentGatewayData_ISP_PIN;
JString EchoPaymentGatewayData_BILLING_IP_ADDRESS;
JString EchoPaymentGatewayData_MERCHANT_EMAIL;
JString EchoPaymentGatewayData_AUTHORIZATION;
JString EchoPaymentGatewayData_BILLING_PREFIX;
JString EchoPaymentGatewayData_BILLING_NAME;
JString EchoPaymentGatewayData_BILLING_FIRST_NAME;
JString EchoPaymentGatewayData_BILLING_LAST_NAME;
JString EchoPaymentGatewayData_BILLING_COMPANY_NAME;
JString EchoPaymentGatewayData_BILLING_ADDRESS1;
JString EchoPaymentGatewayData_BILLING_ADDRESS2;
JString EchoPaymentGatewayData_BILLING_CITY;
JString EchoPaymentGatewayData_BILLING_STATE;
JString EchoPaymentGatewayData_BILLING_ZIP;
JString EchoPaymentGatewayData_BILLING_COUNTRY;
JString EchoPaymentGatewayData_BILLING_PHONE;
JString EchoPaymentGatewayData_BILLING_FAX;
JString EchoPaymentGatewayData_BILLING_EMAIL;
JString EchoPaymentGatewayData_CC_NUMBER;
JString EchoPaymentGatewayData_CCEXP_MONTH;
JString EchoPaymentGatewayData_CCEXP_YEAR;
JString EchoPaymentGatewayData_CNP_RECURRING;
JString EchoPaymentGatewayData_cnp_security;
JString EchoPaymentGatewayData_COUNTER;
JString EchoPaymentGatewayData_DEBUG;
JString EchoPaymentGatewayData_EC_ACCOUNT;
JString EchoPaymentGatewayData_EC_ACCOUNT_TYPE;
JString EchoPaymentGatewayData_EC_ADDRESS1;
JString EchoPaymentGatewayData_EC_ADDRESS2;
JString EchoPaymentGatewayData_EC_BANK_NAME;
JString EchoPaymentGatewayData_EC_CITY;
JString EchoPaymentGatewayData_EC_EMAIL;
JString EchoPaymentGatewayData_EC_FIRST_NAME;
JString EchoPaymentGatewayData_EC_ID_COUNTRY;
JString EchoPaymentGatewayData_EC_ID_EXP_MM;
JString EchoPaymentGatewayData_EC_ID_EXP_DD;
JString EchoPaymentGatewayData_EC_ID_EXP_YY;
JString EchoPaymentGatewayData_EC_ID_NUMBER;
JString EchoPaymentGatewayData_EC_ID_STATE;
JString EchoPaymentGatewayData_EC_ID_TYPE;
JString EchoPaymentGatewayData_EC_LAST_NAME;
JString EchoPaymentGatewayData_EC_BUSINESS_NAME;
JString EchoPaymentGatewayData_EC_LICENSE_NUMBER;
JString EchoPaymentGatewayData_EC_LICENSE_STATE;
JString EchoPaymentGatewayData_EC_MERCHANT_REF;
JString EchoPaymentGatewayData_EC_NBDS_CODE;
JString EchoPaymentGatewayData_EC_OTHER_NAME;
JString EchoPaymentGatewayData_EC_PAYEE;
JString EchoPaymentGatewayData_EC_PAYMENT_TYPE;
JString EchoPaymentGatewayData_EC_RT;
JString EchoPaymentGatewayData_EC_SERIAL_NUMBER;
JString EchoPaymentGatewayData_EC_STATE;
JString EchoPaymentGatewayData_EC_TRANSACTION_DT;
JString EchoPaymentGatewayData_EC_ZIP;
JString EchoPaymentGatewayData_GRAND_TOTAL;
JString EchoPaymentGatewayData_MERCHANT_TRACE_NBR;
JString EchoPaymentGatewayData_ORDER_NUMBER;
JString EchoPaymentGatewayData_ORIGINAL_AMOUNT;
JString EchoPaymentGatewayData_ORIGINAL_TRANDATE_MM;
JString EchoPaymentGatewayData_ORIGINAL_TRANDATE_DD;
JString EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYY;
JString EchoPaymentGatewayData_ORIGINAL_REFERENCE;
JString EchoPaymentGatewayData_PRODUCT_DESCRIPTION;
JString EchoPaymentGatewayData_PURCHASE_ORDER_NUMBER;
JString EchoPaymentGatewayData_SALES_TAX;

void EchoPaymentGatewayData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   EchoPaymentGatewayData_TRANSACTION_TYPE = JR_lit("transaction_type");
   
   EchoPaymentGatewayData_MERCHANT_ECHO_ID = JR_lit("merchant_echo_id");
   
   EchoPaymentGatewayData_ORDER_TYPE = JR_lit("order_type");
   
   EchoPaymentGatewayData_MERCHANT_PIN = JR_lit("merchant_pin");
   
   EchoPaymentGatewayData_ISP_ECHO_ID = JR_lit("isp_echo_id");
   
   EchoPaymentGatewayData_ISP_PIN = JR_lit("isp_pin");
   
   EchoPaymentGatewayData_BILLING_IP_ADDRESS = JR_lit("billing_ip_address");
   
   EchoPaymentGatewayData_MERCHANT_EMAIL = JR_lit("merchant_email");
   
   EchoPaymentGatewayData_AUTHORIZATION = JR_lit("authorization");
   
   EchoPaymentGatewayData_BILLING_PREFIX = JR_lit("billing_prefix");
   
   EchoPaymentGatewayData_BILLING_NAME = JR_lit("billing_name");
   
   EchoPaymentGatewayData_BILLING_FIRST_NAME = JR_lit("billing_first_name");
   
   EchoPaymentGatewayData_BILLING_LAST_NAME = JR_lit("billing_last_name");
   
   EchoPaymentGatewayData_BILLING_COMPANY_NAME = JR_lit("billing_company_name");
   
   EchoPaymentGatewayData_BILLING_ADDRESS1 = JR_lit("billing_address1");
   
   EchoPaymentGatewayData_BILLING_ADDRESS2 = JR_lit("billing_address2");
   
   EchoPaymentGatewayData_BILLING_CITY = JR_lit("billing_city");
   
   EchoPaymentGatewayData_BILLING_STATE = JR_lit("billing_state");
   
   EchoPaymentGatewayData_BILLING_ZIP = JR_lit("billing_zip");
   
   EchoPaymentGatewayData_BILLING_COUNTRY = JR_lit("billing_country");
   
   EchoPaymentGatewayData_BILLING_PHONE = JR_lit("billing_phone");
   
   EchoPaymentGatewayData_BILLING_FAX = JR_lit("billing_fax");
   
   EchoPaymentGatewayData_BILLING_EMAIL = JR_lit("billing_email");
   
   EchoPaymentGatewayData_CC_NUMBER = JR_lit("cc_number");
   
   EchoPaymentGatewayData_CCEXP_MONTH = JR_lit("ccexp_month");
   
   EchoPaymentGatewayData_CCEXP_YEAR = JR_lit("ccexp_year");
   
   EchoPaymentGatewayData_CNP_RECURRING = JR_lit("cnp_recurring");
   
   EchoPaymentGatewayData_cnp_security = JR_lit("cnp_security");
   
   EchoPaymentGatewayData_COUNTER = JR_lit("counter");
   
   EchoPaymentGatewayData_DEBUG = JR_lit("debug");
   
   EchoPaymentGatewayData_EC_ACCOUNT = JR_lit("ec_account");
   
   EchoPaymentGatewayData_EC_ACCOUNT_TYPE = JR_lit("ec_account_type");
   
   EchoPaymentGatewayData_EC_ADDRESS1 = JR_lit("ec_address1");
   
   EchoPaymentGatewayData_EC_ADDRESS2 = JR_lit("ec_address2");
   
   EchoPaymentGatewayData_EC_BANK_NAME = JR_lit("ec_bank_name");
   
   EchoPaymentGatewayData_EC_CITY = JR_lit("ec_city");
   
   EchoPaymentGatewayData_EC_EMAIL = JR_lit("ec_email");
   
   EchoPaymentGatewayData_EC_FIRST_NAME = JR_lit("ec_first_name");
   
   EchoPaymentGatewayData_EC_ID_COUNTRY = JR_lit("ec_id_country");
   
   EchoPaymentGatewayData_EC_ID_EXP_MM = JR_lit("ec_id_exp_mm");
   
   EchoPaymentGatewayData_EC_ID_EXP_DD = JR_lit("ec_id_exp_dd");
   
   EchoPaymentGatewayData_EC_ID_EXP_YY = JR_lit("ec_id_exp_yy");
   
   EchoPaymentGatewayData_EC_ID_NUMBER = JR_lit("ec_id_number");
   
   EchoPaymentGatewayData_EC_ID_STATE = JR_lit("ec_id_state");
   
   EchoPaymentGatewayData_EC_ID_TYPE = JR_lit("ec_id_type");
   
   EchoPaymentGatewayData_EC_LAST_NAME = JR_lit("ec_last_name");
   
   EchoPaymentGatewayData_EC_BUSINESS_NAME = JR_lit("ec_BUSINESS_NAME");
   
   EchoPaymentGatewayData_EC_LICENSE_NUMBER = JR_lit("ec_LICENSE_NUMBER");
   
   EchoPaymentGatewayData_EC_LICENSE_STATE = JR_lit("ec_LICENSE_STATE");
   
   EchoPaymentGatewayData_EC_MERCHANT_REF = JR_lit("ec_MERCHANT_REF");
   
   EchoPaymentGatewayData_EC_NBDS_CODE = JR_lit("ec_NBDS_CODE");
   
   EchoPaymentGatewayData_EC_OTHER_NAME = JR_lit("ec_other_name");
   
   EchoPaymentGatewayData_EC_PAYEE = JR_lit("ec_payee");
   
   EchoPaymentGatewayData_EC_PAYMENT_TYPE = JR_lit("ec_payment_type");
   
   EchoPaymentGatewayData_EC_RT = JR_lit("ec_rt");
   
   EchoPaymentGatewayData_EC_SERIAL_NUMBER = JR_lit("ec_serial_number");
   
   EchoPaymentGatewayData_EC_STATE = JR_lit("ec_state");
   
   EchoPaymentGatewayData_EC_TRANSACTION_DT = JR_lit("ec_transaction_dt");
   
   EchoPaymentGatewayData_EC_ZIP = JR_lit("ec_zip");
   
   EchoPaymentGatewayData_GRAND_TOTAL = JR_lit("grand_total");
   
   EchoPaymentGatewayData_MERCHANT_TRACE_NBR = JR_lit("merchant_trace_nbr");
   
   EchoPaymentGatewayData_ORDER_NUMBER = JR_lit("order_number");
   
   EchoPaymentGatewayData_ORIGINAL_AMOUNT = JR_lit("original_amount");
   
   EchoPaymentGatewayData_ORIGINAL_TRANDATE_MM = JR_lit("original_trandate_mm");
   
   EchoPaymentGatewayData_ORIGINAL_TRANDATE_DD = JR_lit("original_trandate_dd");
   
   EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYY = JR_lit("original_trandate_yyyy");
   
   EchoPaymentGatewayData_ORIGINAL_REFERENCE = JR_lit("original_reference");
   
   EchoPaymentGatewayData_PRODUCT_DESCRIPTION = JR_lit("product_description");
   
   EchoPaymentGatewayData_PURCHASE_ORDER_NUMBER = JR_lit("purchase_order_number");
   
   EchoPaymentGatewayData_SALES_TAX = JR_lit("sales_tax");
}


