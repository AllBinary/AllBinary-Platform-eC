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
// package views.admin.payment.gateways
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "DomNodeInterface"
import "LogUtil"
import "BasicArrayList"
import "TransformInfoInterface"
import "PaymentGatewaysData"
import "Node"
import "BasicPaymentType"
import "HashMap"
import "EntryData"
import "PaymentTypeUtil"
import "ModDomHelper"
import "PaymentGatewayData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Document"

public class PaymentGatewaysView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   BasicArrayList paymentGatewayVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_PaymentGatewaysView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PaymentGatewaysView jinit_PaymentGatewaysView_2(JObject transformInfoInterface, BasicArrayList gatewayVector)
   {
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_PaymentGatewaysView();
        this.paymentGatewayVector = gatewayVector;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      JObject jtemp1;
      EntryData jtemp2;
      BasicPaymentType jtemp3;
      PaymentType jtemp4;
      PaymentTypeUtil jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString storeName;
            Node paymentGatewaysNode;
            int size;
            jtemp1 = this.getTransformInfoInterface();
            storeName = ((JString)((void * (*)(void *))JR_method(jtemp1, "getStoreName"))(jtemp1));
            paymentGatewaysNode = document.createElement((PaymentGatewaysData_jclinit(), PaymentGatewaysData_NAME));
            size = this.paymentGatewayVector.size();
            { int index; for (index = 0; index < size; index++) {
                BasicPaymentType paymentType;
                HashMap hashMap;
                Node paymentGatewayNode;
                paymentType = ((BasicPaymentType)(this.paymentGatewayVector.get_(index)));
                hashMap = paymentType.toHashMap();
                jtemp5 = PaymentTypeUtil_getInstance();
                jtemp4 = jtemp5.getDefault(storeName);
                jtemp2 = EntryData_getInstance();
                jtemp3 = jtemp4.getBasicPaymentType();
                hashMap.put(jtemp2.DEFAULT, jtemp3.getName());
                paymentGatewayNode = ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, (PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString(), hashMap);
                paymentGatewaysNode.appendChild(paymentGatewayNode);
            } }
            { Node jreturnValue = paymentGatewaysNode; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.XSLLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("toXmlNode"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void addDomNodeInterfaces()
   {
        this.addDomNodeInterface(((JObject)(this)));
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            this.addDomNodeInterfaces();
            { JString jreturnValue = HttpStoreComponentView::view(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to view payment gateways");
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void PaymentGatewaysView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


