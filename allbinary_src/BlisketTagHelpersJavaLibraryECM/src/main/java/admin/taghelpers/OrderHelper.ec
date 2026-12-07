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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TagHelper"
import "LogUtil"
import "WeblisketSession"
import "StoreFrontInterface"
import "HashMap"
import "PageContext"
import "HttpServletRequest"
import "StoreFrontData"
import "StringValidationUtil"
import "StoreFrontFactory"
import "OrderInterface"
import "PaymentGatewayData"
import "PaymentGatewayEntityFactory"
import "PaymentGatewayEntity"
import "BasicArrayList"
import "BasicPaymentType"
import "PaymentGatewayInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "OrderProcessorUtil"
import "Order"

public class OrderHelper : TagHelper
{
public:
   LogUtil logUtil;
   WeblisketSession weblisketSession;
   JObject storeFrontInterface;
   HashMap propertiesHashMap;
   PageContext pageContext;
   HttpServletRequest request;

   void jfields_OrderHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   OrderHelper jinit_OrderHelper_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      StoreFrontData jtemp1;
      StringValidationUtil jtemp2;
      jinit_TagHelper_0();
      jfields_OrderHelper();
      {
        JString storeName;
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        jtemp1 = StoreFrontData_getInstance();
        storeName = ((JString)(propertiesHashMap.get_(jtemp1.NAME)));
        jtemp2 = StringValidationUtil_getInstance();
        if (!jtemp2.isEmpty(storeName)) {
            this.storeFrontInterface = StoreFrontFactory_getInstance1(storeName);
        }
        this.weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(this.propertiesHashMap, this.pageContext);
      }
      return this;
   }
   virtual Boolean setPaymentGateway()
   {
      StringValidationUtil jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean paymentGatewayBoolean;
            JObject orderInterface;
            JString requestPaymentGateway;
            PaymentGatewayEntity paymentGatewayEntityInterface;
            BasicArrayList paymentTypeVector;
            paymentGatewayBoolean = false;
            orderInterface = this.weblisketSession.getOrder();
            requestPaymentGateway = ((JString)(this.request.getParameter((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString())));
            jtemp3 = StringValidationUtil_getInstance();
            if (!jtemp3.isEmpty(requestPaymentGateway)) {
                this.weblisketSession.setPaymentMethod(requestPaymentGateway);
                ((void (*)(void *, void *))JR_method(orderInterface, "setPaymentMethod"))(orderInterface, requestPaymentGateway);
                paymentGatewayBoolean = true;
            }
            paymentGatewayEntityInterface = ((PaymentGatewayEntity)(PaymentGatewayEntityFactory_getInstance()));
            paymentTypeVector = paymentGatewayEntityInterface.findPaymentTypeVectorByStore(this.weblisketSession.getStoreName());
            if (paymentTypeVector.size() == 1) {
                BasicPaymentType paymentType;
                JObject paymentGatewayInterface;
                JString paymentGateway;
                paymentType = ((BasicPaymentType)(paymentTypeVector.get_(0)));
                paymentGatewayInterface = ((JObject)(paymentGatewayEntityInterface.getPaymentGatewayInterface(this.weblisketSession.getStoreName(), paymentType)));
                paymentGateway = ((JString)((void * (*)(void *))JR_method(paymentGatewayInterface, "getName"))(paymentGatewayInterface));
                this.weblisketSession.setPaymentMethod(paymentGateway);
                ((void (*)(void *, void *))JR_method(orderInterface, "setPaymentMethod"))(orderInterface, paymentGateway);
                paymentGatewayBoolean = true;
            }
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGS)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Successfully set PaymentGateway Order: "));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(orderInterface, "getId"))(orderInterface)));
                stringBuffer.append(JR_lit(" to: "));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(orderInterface, "getPaymentMethod"))(orderInterface)));
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("setPaymentGateway()"));
            }
            { Boolean jreturnValue = paymentGatewayBoolean; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGSERROR)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Failed to set PaymentGateway for Order: "));
                {
                    JR_Frame jtry2;
                    Throwable jrethrow2 = null;
                    JR_push(&jtry2);
                    if (setjmp(jtry2.buf) == 0) {
                    JObject orderInterface;
                    orderInterface = this.weblisketSession.getOrder();
                    if (orderInterface != null) {
                        stringBuffer.append(((JString)((void * (*)(void *))JR_method(orderInterface, "getId"))(orderInterface)));
                        stringBuffer.append(JR_lit(" to: "));
                        stringBuffer.append(((JString)((void * (*)(void *))JR_method(orderInterface, "getPaymentMethod"))(orderInterface)));
                    }
                    JR_pop(&jtry2);
                    } else {
                    Throwable jcaught2 = jtry2.exception;
                    if (JR_isA(jcaught2, class(Exception))) {
                    Exception ex = (Exception)jcaught2;
                    stringBuffer.append(JR_lit(" Exception Getting"));
                    }
                    else jrethrow2 = jcaught2;
                    }
                    if (jrethrow2 != null) JR_throw(jrethrow2);
                }
                this.logUtil.put(stringBuffer.toString(), this, JR_lit("setPaymentGateway()"), e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString process()
   {
      OrderProcessorUtil jtemp6;
      LogConfigTypeFactory jtemp7;
      JObject jtemp8;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject order;
            JString result;
            order = this.weblisketSession.getOrder();
            ((void (*)(void *, void *))JR_method(order, "setStoreName"))(order, ((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getName"))(this.storeFrontInterface)));
            jtemp6 = OrderProcessorUtil_getInstance();
            result = jtemp6.process(this.weblisketSession.getUserName(), ((Order)(order)));
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLTAGS)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Successfully Processed Order: ")), JR_ofString(result)), this, JR_lit("processOrder()"));
            }
            { JString jreturnValue = result; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            StringMaker stringBuffer;
            JString error;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Failed to Process Order: "));
            {
                JR_Frame jtry4;
                Throwable jrethrow4 = null;
                JR_push(&jtry4);
                if (setjmp(jtry4.buf) == 0) {
                jtemp8 = this.weblisketSession.getOrder();
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(jtemp8, "getId"))(jtemp8)));
                JR_pop(&jtry4);
                } else {
                Throwable jcaught4 = jtry4.exception;
                if (JR_isA(jcaught4, class(Exception))) {
                Exception ex = (Exception)jcaught4;
                stringBuffer.append(JR_lit(" Exception Getting Id"));
                }
                else jrethrow4 = jcaught4;
                }
                if (jrethrow4 != null) JR_throw(jrethrow4);
            }
            error = stringBuffer.toString();
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void OrderHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


