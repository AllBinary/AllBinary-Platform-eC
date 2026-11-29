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
// package org.allbinary.business.user.commerce.shipping
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ShippingInterface"
import "StringMaker"
import "AbPathData"
import "Document"
import "BasicArrayList"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "AbPath"
import "CryptFileReader"
import "TransformInfoObjectConfigData"
import "DomDocumentHelper"
import "BasicArrayListD"
import "ShippingMethodsData"
import "NodeList"
import "Node"
import "DomSearchHelper"
import "ShippingMethodData"
import "DynamicObjectData"
import "DomNodeHelper"
import "AbeFactory"
import "BasicWeightShippingModuleView"
import "NoShippingModuleView"
import "AbeClientInformationInterface"
import "StoreFrontInterface"

public class ShippingMethodsFactory : JObject
{
public:
   JObject defaultShippingMethodInterface;
   Document document;
   BasicArrayList shippingVector;
   ShippingMethodsFactory jinit_ShippingMethodsFactory_2(JObject abeClientInformation, JObject storeFrontInterface)
   {
      AbPathData jtemp2;
      FREEBLISKET_PATH_GLOBALS jtemp3;
      CryptFileReader jtemp4;
      TransformInfoObjectConfigData jtemp5;
      TransformInfoObjectConfigData jtemp6;
      AbeFactory jtemp7;
      jinit_JObject_0();
      {
        StringMaker stringBuffer;
        JString sep;
        AbPath abPath;
        JString data;
        NodeList nodeList;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = AbPathData_getInstance();
        sep = jtemp2.SEPARATOR;
        stringBuffer.append(URLGLOBALS_getMainPath());
        jtemp3 = FREEBLISKET_PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp3.XSLPATH);
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getName"))(storeFrontInterface)));
        stringBuffer.append(sep);
        stringBuffer.append(ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRING);
        abPath = ((AbPath)((AbPath { }).jinit_AbPath_2(stringBuffer.toString(), (ShippingMethodsFactory_jclinit(), ShippingMethodsFactory_SHIPPINGMETHODSFILENAME))));
        jtemp5 = TransformInfoObjectConfigData_getInstance();
        jtemp6 = TransformInfoObjectConfigData_getInstance();
        jtemp4 = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp5.UNCRYPTED_EXTENSION, jtemp6.ENCRYPTED_EXTENSION);
        data = jtemp4.get_(abPath);
        this.document = DomDocumentHelper_create_1_String(data);
        this.shippingVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        nodeList = this.document.getElementsByTagName((ShippingMethodsData_jclinit(), ShippingMethodsData_NAME));
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node node;
            NodeList shippingMethodNodeChildren;
            Node shippingMethodNameNode;
            Node classNameNode;
            JString shippingMethodClassName;
            JObject shippingMethodInterface;
            Node defaultShippingMethodNameNode;
            JString defaultShippingMethodNameNodeValue;
            node = nodeList.item(index);
            shippingMethodNodeChildren = node.getChildNodes();
            shippingMethodNameNode = DomSearchHelper_getNode((ShippingMethodData_jclinit(), ShippingMethodData_NAME), shippingMethodNodeChildren);
            classNameNode = DomSearchHelper_getNode((DynamicObjectData_jclinit(), DynamicObjectData_NAME), shippingMethodNameNode.getChildNodes());
            shippingMethodClassName = DomNodeHelper_getTextNodeValue_1(classNameNode);
            jtemp7 = AbeFactory_getInstance();
            shippingMethodInterface = ((JObject)(jtemp7.getInstance2(abeClientInformation, shippingMethodClassName)));
            this.shippingVector.add(shippingMethodInterface);
            defaultShippingMethodNameNode = DomSearchHelper_getNode((ShippingMethodData_jclinit(), ShippingMethodData_DEFAULT), shippingMethodNameNode.getChildNodes());
            defaultShippingMethodNameNodeValue = DomNodeHelper_getTextNodeValue_1(defaultShippingMethodNameNode);
            if (defaultShippingMethodNameNodeValue != null && defaultShippingMethodNameNodeValue.compareTo((ShippingMethodData_jclinit(), ShippingMethodData_DEFAULT)) == 0) {
                this.defaultShippingMethodInterface = shippingMethodInterface;
            }
        } }
        if (this.shippingVector.size() < 1) {
            this.defaultShippingMethodInterface = (BasicWeightShippingModuleView { }).jinit_BasicWeightShippingModuleView_0();
            this.shippingVector.add(this.defaultShippingMethodInterface);
            this.shippingVector.add((NoShippingModuleView { }).jinit_NoShippingModuleView_0());
        }
      }
      return this;
   }
   virtual BasicArrayList getInstance()
   {
        return this.shippingVector;
   }
   virtual JObject getDefaultInstance()
   {
        return this.defaultShippingMethodInterface;
   }
};

JString ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRING = null;
JString ShippingMethodsFactory_SHIPPINGMETHODSFILENAME;

void ShippingMethodsFactory_jclinit()
{
   static bool jdone = false;
      AbPathData jtemp1;
   if (jdone) return;
   jdone = true;
   {
        StringMaker stringBuffer;
        JString sep;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp1 = AbPathData_getInstance();
        sep = jtemp1.SEPARATOR;
        stringBuffer.append(sep);
        stringBuffer.append(JR_lit("generic"));
        stringBuffer.append(sep);
        stringBuffer.append(JR_lit("shipping"));
        stringBuffer.append(sep);
        ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRING = stringBuffer.toString();
   }
   
   ShippingMethodsFactory_SHIPPINGMETHODSFILENAME = JR_lit("shippingMethods.xml");
}


