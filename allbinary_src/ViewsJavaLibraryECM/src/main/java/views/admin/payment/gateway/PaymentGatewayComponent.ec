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
// package views.admin.payment.gateway
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "LogUtil"
import "PaymentGatewayInterface"
import "TransformInfoInterface"
import "BasicPaymentTypeUtil"
import "BasicPaymentType"
import "PaymentGatewayDomNodeFactoryInterface"
import "DomNodeInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class PaymentGatewayComponent : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   JObject paymentGatewayInterface;

   void jfields_PaymentGatewayComponent()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PaymentGatewayComponent jinit_PaymentGatewayComponent_2(JObject transformInfoInterface, JObject paymentGatewayInterface)
   {
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_PaymentGatewayComponent();
        this.paymentGatewayInterface = paymentGatewayInterface;
      }
      return this;
   }
   virtual void addDomNodeInterfaces()
   {
      BasicPaymentTypeUtil jtemp1;
        BasicPaymentType paymentType;
        JObject paymentGatewayDomNodeFactoryInterface;
        JObject domNodeInterface;
        jtemp1 = BasicPaymentTypeUtil_getInstance();
        paymentType = jtemp1.get_(((JString)((void * (*)(void *))JR_method(this.paymentGatewayInterface, "getName"))(this.paymentGatewayInterface)));
        paymentGatewayDomNodeFactoryInterface = paymentType.getPaymentGatewayDomNodeFactoryInterface();
        domNodeInterface = ((JObject)(((JObject)((void * (*)(void *, void *))JR_method(paymentGatewayDomNodeFactoryInterface, "getInstance1"))(paymentGatewayDomNodeFactoryInterface, this.paymentGatewayInterface))));
        this.addDomNodeInterface(domNodeInterface);
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.addDomNodeInterfaces();
            { JString jreturnValue = HttpStoreComponentView::view(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to view payment gateway");
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void PaymentGatewayComponent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


