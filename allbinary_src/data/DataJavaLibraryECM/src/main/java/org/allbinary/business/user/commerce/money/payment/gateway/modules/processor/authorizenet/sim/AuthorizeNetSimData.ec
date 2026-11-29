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
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class AuthorizeNetSimData : JObject
{
public:
   AuthorizeNetSimData jinit_AuthorizeNetSimData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString AuthorizeNetSimData_X_FP_HASH;
JString AuthorizeNetSimData_X_FP_SEQUENCE;
JString AuthorizeNetSimData_X_FP_TIMESTAMP;
JString AuthorizeNetSimData_X_SHOW_FORM;
JString AuthorizeNetSimData_X_HEADER_HTML_PAYMENT_FORM;
JString AuthorizeNetSimData_X_FOOTER_HTML_PAYMENT_FORM;
JString AuthorizeNetSimData_X_HEADER_HTML_RECEIPT;
JString AuthorizeNetSimData_X_FOOTER_HTML_RECEIPT;
JString AuthorizeNetSimData_X_RECEIPT_LINK_TEXT;
JString AuthorizeNetSimData_X_RECEIPT_LINK_URL;
JString AuthorizeNetSimData_X_LOGO_URL;
JString AuthorizeNetSimData_X_BACKGROUND_URL;
JString AuthorizeNetSimData_X_COLOR_BACKGROUND;
JString AuthorizeNetSimData_X_COLOR_LINK;
JString AuthorizeNetSimData_X_COLOR_TEXT;
JString AuthorizeNetSimData_X_RELAY_URL;

void AuthorizeNetSimData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AuthorizeNetSimData_X_FP_HASH = JR_lit("x_fp_hash");
   
   AuthorizeNetSimData_X_FP_SEQUENCE = JR_lit("x_fp_sequence");
   
   AuthorizeNetSimData_X_FP_TIMESTAMP = JR_lit("x_fp_timestamp");
   
   AuthorizeNetSimData_X_SHOW_FORM = JR_lit("x_show_form");
   
   AuthorizeNetSimData_X_HEADER_HTML_PAYMENT_FORM = JR_lit("x_header_html_payment_form");
   
   AuthorizeNetSimData_X_FOOTER_HTML_PAYMENT_FORM = JR_lit("x_footer_html_payment_form");
   
   AuthorizeNetSimData_X_HEADER_HTML_RECEIPT = JR_lit("x_header_html_receipt");
   
   AuthorizeNetSimData_X_FOOTER_HTML_RECEIPT = JR_lit("x_footer_html_receipt");
   
   AuthorizeNetSimData_X_RECEIPT_LINK_TEXT = JR_lit("x_receipt_link_text");
   
   AuthorizeNetSimData_X_RECEIPT_LINK_URL = JR_lit("x_receipt_link_url");
   
   AuthorizeNetSimData_X_LOGO_URL = JR_lit("x_logo_url");
   
   AuthorizeNetSimData_X_BACKGROUND_URL = JR_lit("x_background_url");
   
   AuthorizeNetSimData_X_COLOR_BACKGROUND = JR_lit("x_color_background");
   
   AuthorizeNetSimData_X_COLOR_LINK = JR_lit("x_color_link");
   
   AuthorizeNetSimData_X_COLOR_TEXT = JR_lit("x_color_text");
   
   AuthorizeNetSimData_X_RELAY_URL = JR_lit("x_relay_url");
}


