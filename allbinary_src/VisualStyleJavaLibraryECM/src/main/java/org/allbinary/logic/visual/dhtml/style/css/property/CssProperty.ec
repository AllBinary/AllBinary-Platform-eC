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
import "CssPropertyValues"
import "DomSearchHelper"
import "DomData"
import "Node"
import "DomNodeHelper"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CssPropertyData"
import "StdUtil"
import "HashMap"
import "ModDomHelper"
import "Document"

public class CssProperty : JObject
{
public:
   LogUtil logUtil;
   JString propertyName;
   CssPropertyValues cssPropertyValues;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_CssProperty()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CssProperty jinit_CssProperty_1_String(JString name)
   {
      jinit_JObject_0();
      jfields_CssProperty();
      {
        this.propertyName = name;
        this.cssPropertyValues = (CssPropertyValues { }).jinit_CssPropertyValues_0();
      }
      return this;
   }
   CssProperty jinit_CssProperty_1_Node(Node node)
   {
      LogConfigTypeFactory jtemp1;
      CssPropertyData jtemp2;
      jinit_JObject_0();
      jfields_CssProperty();
      {
        Node propertyNode;
        Node propertyValuesNode;
        propertyNode = DomSearchHelper_getNode((DomData_jclinit(), DomData_VALUE), node.getChildNodes());
        this.propertyName = DomNodeHelper_getTextNodeValue_1(propertyNode);
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.STYLE)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Name: ")), JR_ofString(this.getName())), this, JR_lit("CssProperty()"));
        }
        jtemp2 = CssPropertyData_getInstance();
        propertyValuesNode = DomSearchHelper_getNode(jtemp2.VALUES, node.getChildNodes());
        this.cssPropertyValues = (CssPropertyValues { }).jinit_CssPropertyValues_1(propertyValuesNode);
      }
      return this;
   }
   virtual JString getName()
   {
        return this.propertyName;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp3;
      CssPropertyData jtemp4;
        HashMap hashMap;
        jtemp3 = StdUtil_getInstance();
        hashMap = jtemp3.createHashMap();
        jtemp4 = CssPropertyData_getInstance();
        hashMap.put(jtemp4.NAME, this.propertyName);
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      LogConfigTypeFactory jtemp5;
      CssPropertyData jtemp6;
        HashMap hashMap;
        Node node;
        hashMap = this.toHashMap();
        jtemp5 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("CssView HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toXmlNode()"));
        }
        jtemp6 = CssPropertyData_getInstance();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, jtemp6.NAME, this.propertyName);
        node.appendChild(this.cssPropertyValues.toXmlNode(document));
        return node;
   }
};


void CssProperty_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


