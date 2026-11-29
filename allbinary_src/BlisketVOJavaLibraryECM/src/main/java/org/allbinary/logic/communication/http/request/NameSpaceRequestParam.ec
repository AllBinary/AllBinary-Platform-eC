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
// package org.allbinary.logic.communication.http.request
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BasicArrayList"
import "HashMap"
import "BasicArrayListD"
import "StdUtil"
import "NameSpaceRequestParamData"
import "Tokenizer"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HtmlNameMathData"
import "StringUtil"

public class NameSpaceRequestParam : JObject
{
public:
   LogUtil logUtil;
   BasicArrayList nameSpaceVector;
   HashMap nameSpacePropertiesHashMap;
   JString value;

   void jfields_NameSpaceRequestParam()
   {
    this.logUtil = LogUtil_getInstance();
   }
   NameSpaceRequestParam jinit_NameSpaceRequestParam_2(JString nameSpace, JString value)
   {
      StdUtil jtemp1;
      LogConfigTypeFactory jtemp2;
      int jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
      jinit_JObject_0();
      jfields_NameSpaceRequestParam();
      {
        int beginIndex;
        JString packages;
        Tokenizer sepTokenizer;
        BasicArrayList nameSpaceWithPropertiesVector;
        Tokenizer nameSpaceAndPropertiesTokenizer;
        int packageIndex;
        BasicArrayList list;
        int index;
        int size;
        this.nameSpaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp1 = StdUtil_getInstance();
        this.nameSpacePropertiesHashMap = jtemp1.createHashMap();
        this.value = value;
        beginIndex = nameSpace.indexOf_1((NameSpaceRequestParamData_jclinit(), NameSpaceRequestParamData_NAME));
        if (beginIndex < 0) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not a NameSpaceRequest")));
        }
        packages = nameSpace.substring_1(beginIndex + (NameSpaceRequestParamData_jclinit(), NameSpaceRequestParamData_NAME).length() + (NameSpaceRequestParamData_jclinit(), NameSpaceRequestParamData_SEP).length());
        sepTokenizer = (Tokenizer { }).jinit_Tokenizer_1((NameSpaceRequestParamData_jclinit(), NameSpaceRequestParamData_SEP));
        nameSpaceWithPropertiesVector = sepTokenizer.getTokensFromString(packages, (BasicArrayListD { }).jinit_BasicArrayListD_0());
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.HTTPREQUEST)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("\nSep Tokens: ")), JR_ofString(nameSpaceWithPropertiesVector.toString())), this, JR_lit("NameSpaceRequestParam()"));
        }
        nameSpaceAndPropertiesTokenizer = (Tokenizer { }).jinit_Tokenizer_1((NameSpaceRequestParamData_jclinit(), NameSpaceRequestParamData_PROPERTIES));
        packageIndex = 0;
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        index = 0;
        size = nameSpaceWithPropertiesVector.size();
        while (index < size) {
            JString nameSpaceWithProperties;
            BasicArrayList nameSpaceAndPropertiesVector;
            jtemp3 = index; index++;
            nameSpaceWithProperties = ((JString)(nameSpaceWithPropertiesVector.get_(jtemp3)));
            list.clear();
            nameSpaceAndPropertiesVector = nameSpaceAndPropertiesTokenizer.getTokensFromString(nameSpaceWithProperties, list);
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.HTTPREQUEST)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("\nPackageName and PackageName Properties Tokens: ")), JR_ofString(nameSpaceAndPropertiesVector.toString())), this, JR_lit("NameSpaceRequestParam()"));
            }
            if (nameSpaceAndPropertiesVector.size() > 0) {
                JString packageName;
                packageName = ((JString)(nameSpaceAndPropertiesVector.get_(0)));
                if (packageName == null) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("Package Name Is Null")));
                }
                this.nameSpaceVector.add(packageName);
                if (nameSpaceAndPropertiesVector.size() > 1) {
                    JString properties;
                    HashMap packagePropertiesHashMap;
                    properties = ((JString)(nameSpaceAndPropertiesVector.get_(1)));
                    packagePropertiesHashMap = this.generatePackagePropertiesHashMap(properties);
                    this.nameSpacePropertiesHashMap.put(JR_ofInt(packageIndex), packagePropertiesHashMap);
                }
                packageIndex++;
            }
        }
        jtemp5 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.HTTPREQUEST)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("NameSpace: ")), JR_ofString(this.nameSpaceVector.toString())), this, JR_lit("NameSpaceRequestParam()"));
        }
      }
      return this;
   }
   virtual BasicArrayList getPackages()
   {
      LogConfigTypeFactory jtemp6;
        jtemp6 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.HTTPREQUEST)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("NameSpace: ")), JR_ofString(this.nameSpaceVector.toString())), this, JR_lit("getPackages()"));
        }
        return this.nameSpaceVector;
   }
   virtual HashMap getPackageProperties(int packageIndex)
   {
      StdUtil jtemp7;
      LogConfigTypeFactory jtemp8;
        HashMap packagePropertiesHashMap;
        packagePropertiesHashMap = ((HashMap)(this.nameSpacePropertiesHashMap.get_(JR_ofInt(packageIndex))));
        if (packagePropertiesHashMap == null) {
            jtemp7 = StdUtil_getInstance();
            packagePropertiesHashMap = jtemp7.createHashMap();
        }
        jtemp8 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.HTTPREQUEST)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Package Properties: ")), JR_ofString(packagePropertiesHashMap.toString())), this, JR_lit("getPackagesProperties()"));
        }
        return packagePropertiesHashMap;
   }
   virtual JString getValue()
   {
      LogConfigTypeFactory jtemp9;
        jtemp9 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.HTTPREQUEST)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("\nValue: ")), JR_ofString(this.value)), this, JR_lit("getValue()"));
        }
        return this.value;
   }
   HashMap generatePackagePropertiesHashMap(JString properties)
   {
      StdUtil jtemp10;
      HtmlNameMathData jtemp11;
      int jtemp12;
      StringUtil jtemp13;
      int jtemp14;
      LogConfigTypeFactory jtemp15;
        Tokenizer propertiesTokenizer;
        HashMap packagePropertiesHashMap;
        BasicArrayList propertyVector;
        BasicArrayList list;
        Tokenizer propertyTokenizer;
        int index;
        int size;
        propertiesTokenizer = (Tokenizer { }).jinit_Tokenizer_1((NameSpaceRequestParamData_jclinit(), NameSpaceRequestParamData_PROPERTIESSEPARATOR));
        jtemp10 = StdUtil_getInstance();
        packagePropertiesHashMap = jtemp10.createHashMap();
        propertyVector = propertiesTokenizer.getTokensFromString(properties, (BasicArrayListD { }).jinit_BasicArrayListD_0());
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp11 = HtmlNameMathData_getInstance();
        propertyTokenizer = (Tokenizer { }).jinit_Tokenizer_1(jtemp11.EQUALS);
        index = 0;
        size = propertyVector.size();
        while (index < size) {
            JString property_;
            BasicArrayList propertyNameValueVector;
            int index2;
            property_ = ((JString)(propertyVector.get_(index)));
            list.clear();
            propertyNameValueVector = propertyTokenizer.getTokensFromString(property_, list);
            index2 = 0;
            while (index2 < propertyNameValueVector.size()) {
                JString propertyName;
                jtemp12 = index2; index2++;
                propertyName = ((JString)(propertyNameValueVector.get_(jtemp12)));
                if (propertyNameValueVector.size() > 1) {
                    JString propertyValue;
                    jtemp14 = index2; index2++;
                    propertyValue = ((JString)(propertyNameValueVector.get_(jtemp14)));
                    jtemp15 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.HTTPREQUEST)) {
                        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("\nProperty Name: ")), JR_ofString(propertyName))), JR_ofString(JR_lit("\nProperty Value: ")))), JR_ofString(propertyValue)), this, JR_lit("generatePackagePropertiesHashMap()"));
                    }
                    packagePropertiesHashMap.put(propertyName, propertyValue);
                } else {
                    jtemp13 = StringUtil_getInstance();
                    packagePropertiesHashMap.put(propertyName, jtemp13.EMPTY_STRING);
                }
            }
        }
        return packagePropertiesHashMap;
   }
};


void NameSpaceRequestParam_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


