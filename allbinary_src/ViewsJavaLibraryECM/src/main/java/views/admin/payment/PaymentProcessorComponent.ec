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
// package views.admin.payment
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "LogUtil"
import "TransformInfoInterface"
import "PaymentProcessorInterfaceFactory"
import "PaymentProcessorInterface"
import "TransformInfoHttpInterface"
import "DomNodeInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class PaymentProcessorComponent : HttpStoreComponentView
{
public:
   LogUtil logUtil;

   void jfields_PaymentProcessorComponent()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PaymentProcessorComponent jinit_PaymentProcessorComponent_1(JObject transformInfoInterface)
   {
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_PaymentProcessorComponent();
      }
      return this;
   }
   virtual void addDomNodeInterfaces()
   {
      PaymentProcessorInterfaceFactory jtemp1;
        JObject paymentProcessorInterface;
        JObject httpTransformInfoInterface;
        jtemp1 = PaymentProcessorInterfaceFactory_getInstance();
        paymentProcessorInterface = jtemp1.getInstance1(this.getTransformInfoInterface());
        ((void (*)(void *))JR_method(paymentProcessorInterface, "process"))(paymentProcessorInterface);
        httpTransformInfoInterface = ((JObject)(this.getTransformInfoInterface()));
        
        ((void (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getWeblisketSession"))(httpTransformInfoInterface)), "removeBasket"))(((JObject)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getWeblisketSession"))(httpTransformInfoInterface)));
        this.addDomNodeInterface(((JObject)(paymentProcessorInterface)));
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp3;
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
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void PaymentProcessorComponent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


