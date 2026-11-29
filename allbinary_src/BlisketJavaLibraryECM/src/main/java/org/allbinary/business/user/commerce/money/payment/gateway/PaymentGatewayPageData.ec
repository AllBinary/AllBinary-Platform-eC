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
// package org.allbinary.business.user.commerce.money.payment.gateway
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "StringMaker"

public class PaymentGatewayPageData : JObject
{
public:
   JString MAKEPAYMENT;
   JString CHECKOUT;
   JString SHIPPING;
   JString SHIPPINGADDRESS;
   JString SHIPPINGADDRESSACTION;
   JString BILLINGADDRESS;
   JString PAYMENT;
   JString AUTHORIZE;
   JString FINISH;
   PaymentGatewayPageData jinit_PaymentGatewayPageData_2(JString location, JString paymentMethod)
   {
      jinit_JObject_0();
      {
        JString paymentMethodString;
        StringMaker stringBuffer;
        paymentMethodString = JR_concat(JR_ofString((PaymentGatewayPageData_jclinit(), PaymentGatewayPageData_NAME)), JR_ofString(paymentMethod));
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(location);
        stringBuffer.append(JR_lit("MakePayment"));
        stringBuffer.append((PaymentGatewayPageData_jclinit(), PaymentGatewayPageData_EXTENSION));
        this.MAKEPAYMENT = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(paymentMethodString);
        stringBuffer.append(JR_lit("Checkout"));
        stringBuffer.append((PaymentGatewayPageData_jclinit(), PaymentGatewayPageData_EXTENSION));
        this.CHECKOUT = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(paymentMethodString);
        stringBuffer.append(JR_lit("Shipping"));
        stringBuffer.append((PaymentGatewayPageData_jclinit(), PaymentGatewayPageData_EXTENSION));
        this.SHIPPING = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(paymentMethodString);
        stringBuffer.append(JR_lit("ShippingAddress"));
        stringBuffer.append((PaymentGatewayPageData_jclinit(), PaymentGatewayPageData_EXTENSION));
        this.SHIPPINGADDRESS = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(paymentMethodString);
        stringBuffer.append(JR_lit("ShippingAddressAction"));
        stringBuffer.append((PaymentGatewayPageData_jclinit(), PaymentGatewayPageData_EXTENSION));
        this.SHIPPINGADDRESSACTION = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(paymentMethodString);
        stringBuffer.append(JR_lit("BillingAddress"));
        stringBuffer.append((PaymentGatewayPageData_jclinit(), PaymentGatewayPageData_EXTENSION));
        this.BILLINGADDRESS = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(paymentMethodString);
        stringBuffer.append(JR_lit("Payment"));
        stringBuffer.append((PaymentGatewayPageData_jclinit(), PaymentGatewayPageData_EXTENSION));
        this.PAYMENT = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(paymentMethodString);
        stringBuffer.append(JR_lit("Authorize"));
        stringBuffer.append((PaymentGatewayPageData_jclinit(), PaymentGatewayPageData_EXTENSION));
        this.AUTHORIZE = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(paymentMethodString);
        stringBuffer.append(JR_lit("PaymentFinish"));
        stringBuffer.append((PaymentGatewayPageData_jclinit(), PaymentGatewayPageData_EXTENSION));
        this.FINISH = stringBuffer.toString();
      }
      return this;
   }
};

JString PaymentGatewayPageData_EXTENSION;
JString PaymentGatewayPageData_NAME;
JString PaymentGatewayPageData_FORWARDMAKEPAYMENT;
JString PaymentGatewayPageData_PAYMENTOPTIONS;
JString PaymentGatewayPageData_STARTCHECKOUT;

void PaymentGatewayPageData_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
   if (jdone) return;
   jdone = true;
   
   PaymentGatewayPageData_EXTENSION = JR_lit(".jsp");
   jtemp1 = StringUtil_getInstance();
    
   PaymentGatewayPageData_NAME = jtemp1.EMPTY_STRING;
   
   PaymentGatewayPageData_FORWARDMAKEPAYMENT = JR_lit("MakePayment.jsp");
   
   PaymentGatewayPageData_PAYMENTOPTIONS = JR_concat(JR_ofString(JR_lit("PaymentOptions")), JR_ofString((PaymentGatewayPageData_jclinit(), PaymentGatewayPageData_EXTENSION)));
   
   PaymentGatewayPageData_STARTCHECKOUT = JR_concat(JR_ofString(JR_lit("StartCheckout")), JR_ofString((PaymentGatewayPageData_jclinit(), PaymentGatewayPageData_EXTENSION)));
}


