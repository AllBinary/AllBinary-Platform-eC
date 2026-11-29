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
// package org.allbinary.business.user.commerce.money.payment.gateway.transaction
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "TransformInfoHttpInterface"
import "PageContext"
import "HttpServletRequest"
import "GLOBALS2"
import "HashMap"
import "WeblisketSession"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "OrderInterface"
import "OrderHistoryEntityFactory"
import "OrderHistoryEntityInterface"
import "OrderHistory"
import "Payment"
import "TransactionTypeFactory"
import "TenderTypeFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "PaymentTransactionInterfaceFactory"
import "PaymentTransactionInterface"
import "TransformInfoInterface"
import "StringValidationUtil"
import "PaymentGatewayData"
import "PaymentData"
import "Basket"
import "StringUtil"
import "OrderIdGenerator"
import "StreetAddress"
import "Money"

public class PaymentTransactionInterfaceRequestFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_PaymentTransactionInterfaceRequestFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   PaymentTransactionInterfaceRequestFactory jinit_PaymentTransactionInterfaceRequestFactory_0()
   {
      jinit_JObject_0();
      jfields_PaymentTransactionInterfaceRequestFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance1(JObject transformInfoInterface)
   {
      TransactionTypeFactory jtemp1;
      TenderTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      PaymentTransactionInterfaceFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject httpTransformInfoInterface;
            PageContext pageContext;
            HttpServletRequest httpServletRequest;
            JString command;
            httpTransformInfoInterface = ((JObject)(transformInfoInterface));
            pageContext = ((PageContext)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPageContext"))(httpTransformInfoInterface));
            httpServletRequest = ((HttpServletRequest)(pageContext.getRequest()));
            command = httpServletRequest.getParameter((GLOBALS2_jclinit(), GLOBALS2_ADMINCOMMAND));
            if (command != null && command.compareTo((GLOBALS2_jclinit(), GLOBALS2_AUTHORIZEFORMEVALBODYONERROR)) == 0) {
                { JObject jreturnValue = this.generateFromTestData(transformInfoInterface); JR_pop(&jtry1); return jreturnValue; }
            } else {
                HashMap propertiesHashMap;
                WeblisketSession weblisketSession;
                JObject storeFrontInterface;
                JObject order;
                JString orderId;
                JObject orderHistoryEntityInterface;
                OrderHistory orderReview;
                Payment orderPaymentInfo;
                JObject paymentTransactionInterface;
                propertiesHashMap = ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface));
                weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(propertiesHashMap, pageContext);
                storeFrontInterface = StoreFrontFactory_getInstance1(weblisketSession.getStoreName());
                order = weblisketSession.getOrder();
                orderId = ((JString)((void * (*)(void *))JR_method(order, "getId"))(order));
                orderHistoryEntityInterface = OrderHistoryEntityFactory_getInstance();
                orderReview = ((OrderHistory)((void * (*)(void *, void *))JR_method(orderHistoryEntityInterface, "getOrder"))(orderHistoryEntityInterface, orderId));
                orderPaymentInfo = orderReview.getPaymentInfo();
                jtemp1 = TransactionTypeFactory_getInstance();
                orderPaymentInfo.setTransactionType(jtemp1.SALE.toString());
                jtemp2 = TenderTypeFactory_getInstance();
                orderPaymentInfo.setTenderType(jtemp2.CREDITCARD.toString());
                orderReview.setPaymentInfo(orderPaymentInfo);
                jtemp3 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.PAYMENT)) {
                    this.logUtil.putF(orderReview.getId(), this, JR_lit("getPaymentTransactionInterface()"));
                }
                jtemp4 = PaymentTransactionInterfaceFactory_getInstance();
                paymentTransactionInterface = jtemp4.getInstance1(orderReview);
                { JObject jreturnValue = paymentTransactionInterface; JR_pop(&jtry1); return jreturnValue; }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.PAYMENTERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getPaymentTransactionInterface()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   JObject generateFromTestData(JObject transformInfoInterface)
   {
      StringValidationUtil jtemp6;
      StringUtil jtemp7;
      OrderIdGenerator jtemp8;
      PaymentTransactionInterfaceFactory jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject httpTransformInfoInterface;
            HashMap propertiesHashMap;
            PageContext pageContext;
            WeblisketSession weblisketSession;
            JObject storeFrontInterface;
            HttpServletRequest httpServletRequest;
            JString gatewayName;
            JString transactionType;
            JString tenderType;
            Payment payment;
            OrderHistory orderReview;
            JString orderId;
            JObject paymentTransactionInterface;
            httpTransformInfoInterface = ((JObject)(transformInfoInterface));
            propertiesHashMap = ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface));
            pageContext = ((PageContext)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPageContext"))(httpTransformInfoInterface));
            weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(propertiesHashMap, pageContext);
            storeFrontInterface = StoreFrontFactory_getInstance1(weblisketSession.getStoreName());
            httpServletRequest = ((HttpServletRequest)(pageContext.getRequest()));
            gatewayName = ((JString)(weblisketSession.getPaymentMethod()));
            jtemp6 = StringValidationUtil_getInstance();
            if (jtemp6.isEmpty(gatewayName)) {
                gatewayName = httpServletRequest.getParameter((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString());
            }
            transactionType = httpServletRequest.getParameter((PaymentData_jclinit(), PaymentData_TRANSACTIONTYPE));
            tenderType = httpServletRequest.getParameter((PaymentData_jclinit(), PaymentData_TENDERTYPE));
            payment = (Payment { }).jinit_Payment_0();
            payment.setTransactionType(transactionType);
            payment.setTenderType(tenderType);
            orderReview = (OrderHistory { }).jinit_OrderHistory_1((Basket { }).jinit_Basket_0());
            orderReview.setStoreName(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getName"))(storeFrontInterface)));
            orderReview.setPaymentMethod(gatewayName);
            orderReview.setUserName(JR_lit("testing"));
            orderId = httpServletRequest.getParameter(JR_lit("orderNumber"));
            jtemp7 = StringUtil_getInstance();
            if (orderId == null || orderId.compareTo(jtemp7.EMPTY_STRING) == 0) {
                JString account;
                JString expirationDate;
                JString checkNumber;
                JString driversLicense;
                JString magneticInkCheckReader;
                JString aba;
                JString accountType;
                JString name;
                JString street;
                JString city;
                JString state;
                JString zip;
                StreetAddress streetAddress;
                JString email;
                JString amount;
                jtemp8 = (OrderIdGenerator { }).jinit_OrderIdGenerator_0();
                orderId = jtemp8.getNext();
                orderReview.setId(orderId);
                account = httpServletRequest.getParameter(JR_lit("account"));
                expirationDate = httpServletRequest.getParameter(JR_lit("expirationDate"));
                checkNumber = httpServletRequest.getParameter(JR_lit("checkNumber"));
                driversLicense = httpServletRequest.getParameter(JR_lit("driversLicense"));
                magneticInkCheckReader = httpServletRequest.getParameter(JR_lit("magneticInkCheckReader"));
                aba = httpServletRequest.getParameter(JR_lit("aba"));
                accountType = httpServletRequest.getParameter(JR_lit("accountType"));
                name = httpServletRequest.getParameter(JR_lit("name"));
                payment.setName(name);
                payment.setNumber(account);
                payment.setExpiration(expirationDate);
                payment.setCheckNumber(checkNumber);
                payment.setDriversLicense(driversLicense);
                payment.setMagneticInkCheckReader(magneticInkCheckReader);
                payment.setAba(aba);
                payment.setAccountType(accountType);
                street = httpServletRequest.getParameter(JR_lit("street"));
                city = httpServletRequest.getParameter(JR_lit("city"));
                state = httpServletRequest.getParameter(JR_lit("state"));
                zip = httpServletRequest.getParameter(JR_lit("zip"));
                streetAddress = (StreetAddress { }).jinit_StreetAddress_0();
                streetAddress.setName(name);
                streetAddress.setStreet(street);
                streetAddress.setCity(city);
                streetAddress.setState(state);
                streetAddress.setCode(zip);
                email = httpServletRequest.getParameter(JR_lit("email"));
                amount = httpServletRequest.getParameter(JR_lit("amount"));
                orderReview.setTotal((Money { }).jinit_Money_1_String(amount));
                orderReview.setBillingAddress(streetAddress);
            } else {
                orderReview.setId(orderId);
            }
            orderReview.setPaymentInfo(payment);
            jtemp9 = PaymentTransactionInterfaceFactory_getInstance();
            paymentTransactionInterface = jtemp9.getInstance1(orderReview);
            { JObject jreturnValue = paymentTransactionInterface; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.PAYMENTERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("generatePaymentTransactionInterfaceFromTestData()"), e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};

PaymentTransactionInterfaceRequestFactory PaymentTransactionInterfaceRequestFactory_instance;

void PaymentTransactionInterfaceRequestFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PaymentTransactionInterfaceRequestFactory_instance = (PaymentTransactionInterfaceRequestFactory { }).jinit_PaymentTransactionInterfaceRequestFactory_0();
}

PaymentTransactionInterfaceRequestFactory PaymentTransactionInterfaceRequestFactory_getInstance()
{
        return (PaymentTransactionInterfaceRequestFactory_jclinit(), PaymentTransactionInterfaceRequestFactory_instance);
}


