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
// package org.allbinary.business.user.commerce.money.payment.types
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "BasicArrayListD"
import "BasicArrayList"
import "StringMaker"
import "AbPathData"
import "PaymentType"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringValidationUtil"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "AbPath"
import "CryptFileReader"
import "TransformInfoObjectConfigData"
import "DomDocumentHelper"
import "Document"
import "PaymentGatewaysData"
import "NodeList"
import "Node"
import "DomSearchHelper"
import "EntryData"
import "DomNodeHelper"

public class PaymentTypeUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString PAYMENTGATEWAYFILEPATHSTRING;
   JString SHIPPINGMETHODSFILENAME;
   JString defaultName;
   BasicArrayList paymentTypeVector;

   void jfields_PaymentTypeUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.SHIPPINGMETHODSFILENAME = JR_lit("paymentGatewayTypes.xml");
    this.defaultName = null;
    this.paymentTypeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   PaymentTypeUtil jinit_PaymentTypeUtil_0()
   {
      AbPathData jtemp1;
      jinit_JObject_0();
      jfields_PaymentTypeUtil();
      {
        StringMaker stringBuffer;
        JString sep;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp1 = AbPathData_getInstance();
        sep = jtemp1.SEPARATOR;
        stringBuffer.append(sep);
        stringBuffer.append(JR_lit("generic"));
        stringBuffer.append(sep);
        stringBuffer.append(JR_lit("user"));
        stringBuffer.append(sep);
        stringBuffer.append(JR_lit("commerce"));
        stringBuffer.append(sep);
        stringBuffer.append(JR_lit("money"));
        stringBuffer.append(sep);
        stringBuffer.append(JR_lit("payment"));
        stringBuffer.append(sep);
        stringBuffer.append(JR_lit("gateway"));
        stringBuffer.append(sep);
        this.PAYMENTGATEWAYFILEPATHSTRING = stringBuffer.toString();
      }
      return this;
   }
   virtual void add(PaymentType paymentType)
   {
        this.paymentTypeVector.add(paymentType);
   }
   virtual PaymentType get_(JString paymentTypeString)
   {
      JString jtemp2;
      BasicPaymentType jtemp3;
        int size;
        size = this.paymentTypeVector.size();
        { int i; for (i = 0; i < size; i++) {
            PaymentType paymentType;
            paymentType = ((PaymentType)(this.paymentTypeVector.get_(i)));
            jtemp3 = paymentType.getBasicPaymentType();
            jtemp2 = jtemp3.getName();
            if (jtemp2.compareTo(paymentTypeString) == 0) {
                return paymentType;
            }
        } }
        JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Unknown PaymentType: ")), JR_ofString(paymentTypeString))));
   }
   virtual void initDefault(JString storeName)
   {
      LogConfigTypeFactory jtemp4;
      StringValidationUtil jtemp5;
      FREEBLISKET_PATH_GLOBALS jtemp6;
      AbPathData jtemp7;
      CryptFileReader jtemp8;
      TransformInfoObjectConfigData jtemp9;
      TransformInfoObjectConfigData jtemp10;
      EntryData jtemp11;
      LogConfigTypeFactory jtemp12;
      StringValidationUtil jtemp13;
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.PAYMENT)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("initDefault Payment: ")), JR_ofString(this.defaultName)), this, JR_lit("initDefault"));
        }
        jtemp5 = StringValidationUtil_getInstance();
        if (jtemp5.isEmpty(this.defaultName)) {
            StringMaker stringBuffer;
            AbPath abPath;
            JString data;
            Document document;
            NodeList nodeList;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(URLGLOBALS_getMainPath());
            jtemp6 = FREEBLISKET_PATH_GLOBALS_getInstance();
            stringBuffer.append(jtemp6.XSLPATH);
            stringBuffer.append(storeName);
            jtemp7 = AbPathData_getInstance();
            stringBuffer.append(jtemp7.SEPARATOR);
            stringBuffer.append(this.PAYMENTGATEWAYFILEPATHSTRING);
            abPath = ((AbPath)((AbPath { }).jinit_AbPath_2(stringBuffer.toString(), this.SHIPPINGMETHODSFILENAME)));
            jtemp9 = TransformInfoObjectConfigData_getInstance();
            jtemp10 = TransformInfoObjectConfigData_getInstance();
            jtemp8 = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp9.UNCRYPTED_EXTENSION, jtemp10.ENCRYPTED_EXTENSION);
            data = jtemp8.get_(abPath);
            document = DomDocumentHelper_create_1_String(data);
            nodeList = document.getElementsByTagName((PaymentGatewaysData_jclinit(), PaymentGatewaysData_NAME));
            { int index; for (index = 0; index < nodeList.getLength(); index++) {
                Node node;
                Node defaultPaymentGatewayNode;
                JString defaultPaymentGatewayNodeValue;
                node = nodeList.item(index);
                jtemp11 = EntryData_getInstance();
                defaultPaymentGatewayNode = DomSearchHelper_getNode(jtemp11.DEFAULT, node.getChildNodes());
                defaultPaymentGatewayNodeValue = DomNodeHelper_getTextNodeValue_1(defaultPaymentGatewayNode);
                jtemp12 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.PAYMENT)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("DefaultPaymentGatewayNodeValue: ")), JR_ofString(defaultPaymentGatewayNodeValue)), this, JR_lit("initDefault"));
                }
                jtemp13 = StringValidationUtil_getInstance();
                if (!jtemp13.isEmpty(defaultPaymentGatewayNodeValue)) {
                    this.defaultName = defaultPaymentGatewayNodeValue;
                }
            } }
        }
   }
   virtual PaymentType getDefault(JString storeName)
   {
      LogConfigTypeFactory jtemp14;
      StringValidationUtil jtemp15;
        jtemp14 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.PAYMENT)) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("getDefault"));
        }
        this.initDefault(storeName);
        jtemp15 = StringValidationUtil_getInstance();
        if (!jtemp15.isEmpty(this.defaultName)) {
            return this.get_(this.defaultName);
        }
        JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("No Default: ")), JR_ofString(this.defaultName))));
   }
   virtual bool isContain(PaymentType paymentType)
   {
        return this.paymentTypeVector.contains(paymentType);
   }
   virtual BasicArrayList difference(BasicArrayList a_PaymentTypeVector)
   {
        BasicArrayList diff;
        int size;
        diff = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = this.paymentTypeVector.size();
        { int i; for (i = 0; i < size; i++) {
            PaymentType paymentType;
            paymentType = ((PaymentType)(this.paymentTypeVector.get_(i)));
            if (!a_PaymentTypeVector.contains(paymentType)) {
                diff.add(paymentType);
            }
        } }
        return diff;
   }
};

PaymentTypeUtil PaymentTypeUtil_instance;

void PaymentTypeUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PaymentTypeUtil_instance = (PaymentTypeUtil { }).jinit_PaymentTypeUtil_0();
   {
   }
}

PaymentTypeUtil PaymentTypeUtil_getInstance()
{
        return (PaymentTypeUtil_jclinit(), PaymentTypeUtil_instance);
}


