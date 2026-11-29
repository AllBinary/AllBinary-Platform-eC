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
// package org.allbinary.business.user.commerce.money.tax
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "StringMaker"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "AbPathData"
import "AbPath"
import "TransformInfoObjectConfigData"
import "CryptFileReader"
import "DomDocumentHelper"
import "Document"
import "TaxData"
import "NodeList"
import "Node"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "DomSearchHelper"
import "DynamicObjectData"
import "DomNodeHelper"
import "AbeFactory"
import "TaxModuleInterface"
import "SimpleStateTaxModule"
import "AbeClientInformationInterface"
import "StoreFrontInterface"

public class TaxFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString TAXATIONFILENAME;

   void jfields_TaxFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.TAXATIONFILENAME = JR_lit("taxationMethod.xml");
   }
   TaxFactory jinit_TaxFactory_0()
   {
      jinit_JObject_0();
      jfields_TaxFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance2(JObject abeClientInformation, JObject storeFrontInterface)
   {
      FREEBLISKET_PATH_GLOBALS jtemp1;
      AbPathData jtemp2;
      AbPathData jtemp3;
      AbPathData jtemp4;
      CryptFileReader jtemp5;
      LogConfigTypeFactory jtemp6;
      LogConfigTypeFactory jtemp7;
      AbeFactory jtemp8;
        StringMaker stringBuffer;
        AbPath abPath;
        TransformInfoObjectConfigData transformInfoObjectConfigData;
        JString data;
        Document document;
        NodeList taxNameNodeList;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(URLGLOBALS_getMainPath());
        jtemp1 = FREEBLISKET_PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp1.XSLPATH);
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getName"))(storeFrontInterface)));
        jtemp2 = AbPathData_getInstance();
        stringBuffer.append(jtemp2.SEPARATOR);
        stringBuffer.append(JR_lit("generic"));
        jtemp3 = AbPathData_getInstance();
        stringBuffer.append(jtemp3.SEPARATOR);
        stringBuffer.append(JR_lit("taxes"));
        jtemp4 = AbPathData_getInstance();
        stringBuffer.append(jtemp4.SEPARATOR);
        abPath = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), this.TAXATIONFILENAME);
        transformInfoObjectConfigData = TransformInfoObjectConfigData_getInstance();
        jtemp5 = (CryptFileReader { }).jinit_CryptFileReader_2(transformInfoObjectConfigData.UNCRYPTED_EXTENSION, transformInfoObjectConfigData.ENCRYPTED_EXTENSION);
        data = jtemp5.get_(abPath);
        document = DomDocumentHelper_create_1_String(data);
        taxNameNodeList = document.getElementsByTagName((TaxData_jclinit(), TaxData_NAME));
        { int index; for (index = 0; index < taxNameNodeList.getLength(); index++) {
            Node node;
            NodeList nodeList;
            node = taxNameNodeList.item(index);
            nodeList = node.getChildNodes();
            if (nodeList != null) {
                Node classNameNode;
                classNameNode = DomSearchHelper_getNode((DynamicObjectData_jclinit(), DynamicObjectData_NAME), nodeList);
                if (classNameNode != null) {
                    JString className;
                    className = DomNodeHelper_getTextNodeValue_1(classNameNode);
                    jtemp8 = AbeFactory_getInstance();
                    return ((JObject)(jtemp8.getInstance2(abeClientInformation, className)));
                } else {
                    jtemp7 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.TAX)) {
                        this.logUtil.putF(JR_lit("Class Node Null"), this, this.commonStrings.GET_INSTANCE);
                    }
                }
            } else {
                jtemp6 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.TAX)) {
                    this.logUtil.putF(JR_lit("Tax Name Node Node Children"), this, this.commonStrings.GET_INSTANCE);
                }
            }
        } }
        return ((JObject)((SimpleStateTaxModule { }).jinit_SimpleStateTaxModule_0()));
   }
};

TaxFactory TaxFactory_instance;

void TaxFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TaxFactory_instance = (TaxFactory { }).jinit_TaxFactory_0();
}

TaxFactory TaxFactory_getInstance()
{
        return (TaxFactory_jclinit(), TaxFactory_instance);
}


