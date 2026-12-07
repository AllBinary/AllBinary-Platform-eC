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
// package org.allbinary.business.user.commerce.money.tax.modules
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TaxModuleInterface"
import "LogUtil"
import "CommonStrings"
import "StreetAddress"
import "StoreFrontInterface"
import "CommonPhoneStrings"
import "Document"
import "AbPath"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "CryptFileReader"
import "TransformInfoObjectConfigData"
import "DomDocumentHelper"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "XmlDocumentHelper"
import "TaxData"
import "NodeList"
import "Node"
import "DomSearchHelper"
import "StreetAddressData"
import "StringValidationUtil"
import "DomNodeHelper"
import "StringMaker"

public class SimpleStateTaxModule : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   StreetAddress streetAddress;
   JObject storeFrontInterface;
   JString ALL;
   JString STATETAXPATH;
   JString STATETAXFILE;
   Document document;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TaxModuleInterface") || JObject::jimplements(jname);
   }

   void jfields_SimpleStateTaxModule()
   {
      CommonPhoneStrings jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    jtemp1 = CommonPhoneStrings_getInstance();
    this.ALL = jtemp1.STAR;
    this.STATETAXPATH = JR_lit("/generic/taxes/");
    this.STATETAXFILE = JR_lit("stateTaxation.xml");
   }
   SimpleStateTaxModule jinit_SimpleStateTaxModule_0()
   {
      jinit_JObject_0();
      jfields_SimpleStateTaxModule();
      {
      }
      return this;
   }
   virtual Float getTaxRate(StreetAddress streetAddress, JObject storeFrontInterface)
   {
      FREEBLISKET_PATH_GLOBALS jtemp2;
      CryptFileReader jtemp3;
      TransformInfoObjectConfigData jtemp4;
      TransformInfoObjectConfigData jtemp5;
      LogConfigTypeFactory jtemp6;
      Float jtemp7;
        AbPath fileAbPath;
        JString data;
        JString state;
        JString country;
        NodeList nodeList;
        this.streetAddress = streetAddress;
        this.storeFrontInterface = storeFrontInterface;
        jtemp2 = FREEBLISKET_PATH_GLOBALS_getInstance();
        fileAbPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp2.XSLPATH))), JR_ofString(((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getName"))(this.storeFrontInterface))))), JR_ofString(this.STATETAXPATH)), this.STATETAXFILE);
        jtemp4 = TransformInfoObjectConfigData_getInstance();
        jtemp5 = TransformInfoObjectConfigData_getInstance();
        jtemp3 = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp4.UNCRYPTED_EXTENSION, jtemp5.ENCRYPTED_EXTENSION);
        data = jtemp3.get_(fileAbPath);
        this.document = DomDocumentHelper_create_1_String(data);
        jtemp6 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.TAX)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Tax Doc: ")), JR_ofString(XmlDocumentHelper_toString1(this.document))), this, JR_lit("getTaxRate"));
        }
        state = this.streetAddress.getState();
        country = this.streetAddress.getCountry();
        state = state.toUpperCase();
        nodeList = this.document.getElementsByTagName((TaxData_jclinit(), TaxData_NAME));
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node node;
            NodeList taxNodeChildren;
            Node streetAddressNode;
            StreetAddress taxableStreetAddress;
            StringValidationUtil stringValidationUtil;
            node = nodeList.item(index);
            taxNodeChildren = node.getChildNodes();
            streetAddressNode = DomSearchHelper_getNode((StreetAddressData_jclinit(), StreetAddressData_NAME), taxNodeChildren);
            taxableStreetAddress = (StreetAddress { }).jinit_StreetAddress_1_Node(streetAddressNode);
            stringValidationUtil = StringValidationUtil_getInstance();
            if (!stringValidationUtil.isEmpty(country) && !stringValidationUtil.isEmpty(taxableStreetAddress.getCountry()) && country.compareTo(taxableStreetAddress.getCountry()) == 0) {
                if (state != null && taxableStreetAddress.getState() != null && state.compareTo(taxableStreetAddress.getState()) == 0) {
                    Node rateNode;
                    JString taxRate;
                    Float taxRateFloat;
                    rateNode = DomSearchHelper_getNode((TaxData_jclinit(), TaxData_RATE), taxNodeChildren);
                    taxRate = DomNodeHelper_getTextNodeValue_1(rateNode);
                    jtemp7 = (Float { }).jinit_Float_1_String(taxRate);
                    taxRateFloat = (Float { }).jinit_Float_1(jtemp7.floatValue() * .01);
                    return taxRateFloat;
                }
            }
        } }
        return (Float { }).jinit_Float_1(0);
   }
   virtual Boolean isValid(StreetAddress streetAddress, JObject storeFrontInterface)
   {
      FREEBLISKET_PATH_GLOBALS jtemp8;
      CryptFileReader jtemp9;
      TransformInfoObjectConfigData jtemp10;
      TransformInfoObjectConfigData jtemp11;
      LogConfigTypeFactory jtemp12;
      TransformInfoObjectConfigData jtemp14;
      LogConfigTypeFactory jtemp15;
      JString jtemp17;
      LogConfigTypeFactory jtemp18;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbPath fileAbPath;
            JString data;
            JString country;
            Node rootNode;
            NodeList nodeList;
            this.streetAddress = streetAddress;
            this.storeFrontInterface = storeFrontInterface;
            jtemp8 = FREEBLISKET_PATH_GLOBALS_getInstance();
            fileAbPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp8.XSLPATH))), JR_ofString(((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getName"))(this.storeFrontInterface))))), JR_ofString(this.STATETAXPATH)), this.STATETAXFILE);
            jtemp10 = TransformInfoObjectConfigData_getInstance();
            jtemp11 = TransformInfoObjectConfigData_getInstance();
            jtemp9 = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp10.UNCRYPTED_EXTENSION, jtemp11.ENCRYPTED_EXTENSION);
            data = jtemp9.get_(fileAbPath);
            this.document = DomDocumentHelper_create_1_String(data);
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.TAX)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Tax Doc: ")), JR_ofString(XmlDocumentHelper_toString1(this.document))), this, this.commonStrings.IS_VALID);
            }
            country = this.streetAddress.getCountry();
            jtemp14 = TransformInfoObjectConfigData_getInstance();
            
            rootNode = this.document.getElementsByTagName(jtemp14.NAME).item(0);
            nodeList = this.document.getElementsByTagName((TaxData_jclinit(), TaxData_NAME));
            { int index; for (index = 0; index < nodeList.getLength(); index++) {
                Node node;
                NodeList taxNodeChildren;
                Node streetAddressNode;
                StreetAddress taxableStreetAddress;
                StringValidationUtil stringValidationUtil;
                node = nodeList.item(index);
                taxNodeChildren = node.getChildNodes();
                streetAddressNode = DomSearchHelper_getNode((StreetAddressData_jclinit(), StreetAddressData_NAME), taxNodeChildren);
                jtemp15 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.TAX)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("StreetAddress Node: "));
                    stringBuffer.append(streetAddressNode.getNodeName());
                    stringBuffer.append(JR_lit(" Value: "));
                    stringBuffer.append(streetAddressNode.getNodeValue());
                    stringBuffer.append(JR_lit(" Number Of Children: "));
                    
                    stringBuffer.appendint(((int) streetAddressNode.getChildNodes().getLength()));
                    this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
                }
                taxableStreetAddress = (StreetAddress { }).jinit_StreetAddress_1_Node(streetAddressNode);
                stringValidationUtil = StringValidationUtil_getInstance();
                jtemp17 = taxableStreetAddress.getCountry();
                if (!stringValidationUtil.isEmpty(country) && !stringValidationUtil.isEmpty(taxableStreetAddress.getCountry()) && jtemp17.compareTo(this.ALL) == 0) {
                    { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
                }
                if (!stringValidationUtil.isEmpty(country) && !stringValidationUtil.isEmpty(taxableStreetAddress.getCountry()) && country.compareTo(taxableStreetAddress.getCountry()) == 0) {
                    JString state;
                    state = this.streetAddress.getState();
                    if (state != null) {
                        { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
                    }
                }
            } }
            { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to validate"), this, this.commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void SimpleStateTaxModule_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


