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
import "DomNodeInterface"
import "LogUtil"
import "CommonStrings"
import "PaymentGatewayInterface"
import "StdUtil"
import "HashMap"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "PaymentGatewayMapping"
import "ModDomHelper"
import "PaymentGatewayData"
import "Node"
import "Document"

public class PaymentGatewayView : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject paymentGatewayInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_PaymentGatewayView()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   PaymentGatewayView jinit_PaymentGatewayView_1(JObject paymentGatewayInterface)
   {
      jinit_JObject_0();
      jfields_PaymentGatewayView();
      {
        this.paymentGatewayInterface = paymentGatewayInterface;
      }
      return this;
   }
   virtual JObject getPaymentGatewayInterface()
   {
        return this.paymentGatewayInterface;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp1;
        HashMap hashMap;
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      LogConfigTypeFactory jtemp2;
      PaymentGatewayMapping jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HashMap hashMap;
            Node paymentGatewayNode;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
                this.logUtil.putF(this.commonStrings.START, this, JR_lit("toXmlNode"));
            }
            jtemp3 = (PaymentGatewayMapping { }).jinit_PaymentGatewayMapping_1(this.paymentGatewayInterface);
            hashMap = jtemp3.toHashMap();
            hashMap.putAll(this.toHashMap());
            paymentGatewayNode = ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, (PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString(), hashMap);
            { Node jreturnValue = paymentGatewayNode; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.XSLLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("toXmlNode"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void PaymentGatewayView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


