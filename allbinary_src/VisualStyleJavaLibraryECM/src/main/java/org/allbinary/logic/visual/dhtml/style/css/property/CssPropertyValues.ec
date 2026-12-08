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
// package org.allbinary.logic.visual.dhtml.style.css.property
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "LogUtil"
import "BasicArrayList"
import "BasicArrayListD"
import "StdUtil"
import "HashMap"
import "DomSearchHelper"
import "CssPropertyValueData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Node"
import "DomData"
import "DomNodeHelper"
import "CommonSeps"
import "StringMaker"
import "ModDomHelper"
import "CssPropertyData"
import "Document"

public class CssPropertyValues : JObject
{
public:
   LogUtil logUtil;
   BasicArrayList propertyValueVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_CssPropertyValues()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CssPropertyValues jinit_CssPropertyValues_0()
   {
      jinit_JObject_0();
      jfields_CssPropertyValues();
      {
        this.propertyValueVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   CssPropertyValues jinit_CssPropertyValues_1(Node node)
   {
      StdUtil jtemp1;
      CssPropertyValueData jtemp2;
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
      jinit_JObject_0();
      jfields_CssPropertyValues();
      {
        HashMap indexPropertyValueHashMap;
        BasicArrayList cssPropertyNodeVector;
        int size;
        int size2;
        jtemp1 = StdUtil_getInstance();
        indexPropertyValueHashMap = jtemp1.createHashMap();
        this.propertyValueVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp2 = CssPropertyValueData_getInstance();
        cssPropertyNodeVector = DomSearchHelper_getAllNodes(jtemp2.NAME, node.getChildNodes());
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.STYLE)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Number Of Properties: ")), JR_ofInt(cssPropertyNodeVector.size())), this, JR_lit("CssProperties()"));
        }
        size = cssPropertyNodeVector.size();
        { int index; for (index = 0; index < size; index++) {
            Node cssPropertyValueNode;
            Node valueNode;
            JString propertyValue;
            Node indexNode;
            JString indexValue;
            cssPropertyValueNode = ((Node)(cssPropertyNodeVector.get_(index)));
            valueNode = DomSearchHelper_getNode((DomData_jclinit(), DomData_VALUE), cssPropertyValueNode.getChildNodes());
            propertyValue = DomNodeHelper_getTextNodeValue_1(valueNode);
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.STYLE)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Property Value: ")), JR_ofString(propertyValue)), this, JR_lit("CssProperties()"));
            }
            indexNode = DomSearchHelper_getNode((DomData_jclinit(), DomData_INDEX), cssPropertyValueNode.getChildNodes());
            indexValue = DomNodeHelper_getTextNodeValue_1(indexNode);
            indexPropertyValueHashMap.put(indexValue, propertyValue);
        } }
        
        size2 = ((int (*)(void *))JR_method(indexPropertyValueHashMap.keySet(), "size"))(indexPropertyValueHashMap.keySet());
        { int index; for (index = 0; index < size2; index++) {
            Integer indexInt;
            JString propertyValue;
            indexInt = (Integer { }).jinit_Integer_1(index);
            propertyValue = ((JString)(indexPropertyValueHashMap.get_(indexInt.toString())));
            this.propertyValueVector.add(propertyValue);
        } }
      }
      return this;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp6;
        CommonSeps commonSeps;
        CssPropertyValueData cssPropertyValueData;
        HashMap hashMap;
        StringMaker stringBuffer;
        int size;
        commonSeps = CommonSeps_getInstance();
        cssPropertyValueData = CssPropertyValueData_getInstance();
        jtemp6 = StdUtil_getInstance();
        hashMap = jtemp6.createHashMap();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        size = this.propertyValueVector.size();
        { int index; for (index = 0; index < size; index++) {
            JString value;
            value = ((JString)(this.propertyValueVector.get_(index)));
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(cssPropertyValueData.NAME);
            stringBuffer.append(commonSeps.BRACKET_OPEN);
            stringBuffer.appendint(index);
            stringBuffer.append(commonSeps.BRACKET_CLOSE);
            hashMap.put(stringBuffer.toString(), value);
            index++;
        } }
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      LogConfigTypeFactory jtemp7;
      CssPropertyData jtemp8;
      CssPropertyValueData jtemp9;
        jtemp7 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEW)) {
            HashMap hashMap;
            hashMap = this.toHashMap();
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("CssPropertyValues HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toXmlNode()"));
        }
        jtemp8 = CssPropertyData_getInstance();
        jtemp9 = CssPropertyValueData_getInstance();
        return ModDomHelper_createNameValueIndexNodes_4_DocumentStringStringBasicArrayList(document, jtemp8.VALUES, jtemp9.NAME, this.propertyValueVector);
   }
};


void CssPropertyValues_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


