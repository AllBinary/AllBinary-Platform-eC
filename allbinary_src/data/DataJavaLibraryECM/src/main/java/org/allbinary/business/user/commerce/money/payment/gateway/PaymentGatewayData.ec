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

public class PaymentGatewayData : JObject
{
public:
   JString key;
   PaymentGatewayData jinit_PaymentGatewayData_1(JString value)
   {
      jinit_JObject_0();
      {
        this.key = value;
      }
      return this;
   }
   virtual JString toString()
   {
        return this.key;
   }
};

int PaymentGatewayData_CRYPTNUM = 5;
PaymentGatewayData PaymentGatewayData_ID;
PaymentGatewayData PaymentGatewayData_NAME;
PaymentGatewayData PaymentGatewayData_VALUE;
PaymentGatewayData PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE;
PaymentGatewayData PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE;
PaymentGatewayData PaymentGatewayData_MODE;
PaymentGatewayData PaymentGatewayData_SERVERPROTOCOL;
PaymentGatewayData PaymentGatewayData_SERVER;
PaymentGatewayData PaymentGatewayData_SERVERPORT;
PaymentGatewayData PaymentGatewayData_SERVERPATH;
PaymentGatewayData PaymentGatewayData_TESTPROTOCOL;
PaymentGatewayData PaymentGatewayData_TESTSERVER;
PaymentGatewayData PaymentGatewayData_TESTPORT;
PaymentGatewayData PaymentGatewayData_TESTPATH;
PaymentGatewayData PaymentGatewayData_TIMEOUT;
PaymentGatewayData PaymentGatewayData_PROXYPROTOCOL;
PaymentGatewayData PaymentGatewayData_PROXYSERVER;
PaymentGatewayData PaymentGatewayData_PROXYPATH;
PaymentGatewayData PaymentGatewayData_PROXYUSERNAME;
PaymentGatewayData PaymentGatewayData_PROXYPASSWORD;
PaymentGatewayData PaymentGatewayData_PROXYPORT;
PaymentGatewayData PaymentGatewayData_PROXYTIMEOUT;
PaymentGatewayData PaymentGatewayData_SPECIAL1;
PaymentGatewayData PaymentGatewayData_SPECIAL2;
PaymentGatewayData PaymentGatewayData_SPECIAL3;
PaymentGatewayData PaymentGatewayData_SPECIAL4;
PaymentGatewayData PaymentGatewayData_SPECIAL5;
PaymentGatewayData PaymentGatewayData_SPECIAL6;
PaymentGatewayData PaymentGatewayData_SPECIAL7;
PaymentGatewayData PaymentGatewayData_SPECIAL8;
PaymentGatewayData PaymentGatewayData_SPECIAL9;

void PaymentGatewayData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PaymentGatewayData_ID = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("PAYMENTGATEWAY_ID"));
   
   PaymentGatewayData_NAME = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("PAYMENTGATEWAY_NAME"));
   
   PaymentGatewayData_VALUE = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("PAYMENTGATEWAY_VALUE"));
   
   PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE"));
   
   PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE"));
   
   PaymentGatewayData_MODE = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("MODE"));
   
   PaymentGatewayData_SERVERPROTOCOL = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("SERVERPROTOCOL"));
   
   PaymentGatewayData_SERVER = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("SERVER"));
   
   PaymentGatewayData_SERVERPORT = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("SERVERPORT"));
   
   PaymentGatewayData_SERVERPATH = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("SERVERPATH"));
   
   PaymentGatewayData_TESTPROTOCOL = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("TESTSERVERPROTOCOL"));
   
   PaymentGatewayData_TESTSERVER = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("TESTSERVER"));
   
   PaymentGatewayData_TESTPORT = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("TESTPORT"));
   
   PaymentGatewayData_TESTPATH = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("TESTSERVERPATH"));
   
   PaymentGatewayData_TIMEOUT = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("TIMEOUT"));
   
   PaymentGatewayData_PROXYPROTOCOL = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("PROXYPROTOCOL"));
   
   PaymentGatewayData_PROXYSERVER = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("PROXYSERVER"));
   
   PaymentGatewayData_PROXYPATH = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("PROXYPATH"));
   
   PaymentGatewayData_PROXYUSERNAME = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("PROXYUSERNAME"));
   
   PaymentGatewayData_PROXYPASSWORD = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("PROXYPASSWORD"));
   
   PaymentGatewayData_PROXYPORT = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("PROXYPORT"));
   
   PaymentGatewayData_PROXYTIMEOUT = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("PROXYTIMEOUT"));
   
   PaymentGatewayData_SPECIAL1 = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("SPECIAL1"));
   
   PaymentGatewayData_SPECIAL2 = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("SPECIAL2"));
   
   PaymentGatewayData_SPECIAL3 = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("SPECIAL3"));
   
   PaymentGatewayData_SPECIAL4 = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("SPECIAL4"));
   
   PaymentGatewayData_SPECIAL5 = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("SPECIAL5"));
   
   PaymentGatewayData_SPECIAL6 = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("SPECIAL6"));
   
   PaymentGatewayData_SPECIAL7 = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("SPECIAL7"));
   
   PaymentGatewayData_SPECIAL8 = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("SPECIAL8"));
   
   PaymentGatewayData_SPECIAL9 = (PaymentGatewayData { }).jinit_PaymentGatewayData_1(JR_lit("SPECIAL9"));
}


