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
// package org.allbinary.logic.visual.dhtml.style.css
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "LogUtil"
import "CommonStrings"
import "BasicArrayList"
import "BasicArrayListD"
import "StringUtil"
import "DomSearchHelper"
import "DomData"
import "Node"
import "DomNodeHelper"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "CssElementData"
import "CssElementsValidationFactory"
import "NodeList"
import "CssPropertiesValidationFactory"
import "StdUtil"
import "HashMap"
import "ModDomHelper"
import "Document"

public class CssElementView : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString TITLE;
   JString DESCRIPTION;
   JString value;
   JString title;
   JString description;
   BasicArrayList cssElementVector;
   BasicArrayList cssPropertyVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_CssElementView()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.TITLE = JR_lit("title");
    this.DESCRIPTION = JR_lit("description");
   }
   CssElementView jinit_CssElementView_0()
   {
      jinit_JObject_0();
      jfields_CssElementView();
      {
        StringUtil stringUtil;
        this.cssPropertyVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        stringUtil = StringUtil_getInstance();
        this.title = stringUtil.EMPTY_STRING;
        this.description = stringUtil.EMPTY_STRING;
        this.value = stringUtil.EMPTY_STRING;
      }
      return this;
   }
   CssElementView jinit_CssElementView_1(Node node)
   {
      StringUtil jtemp1;
      LogConfigTypeFactory jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      CssElementData jtemp10;
      LogConfigTypeFactory jtemp11;
      LogConfigTypeFactory jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      jinit_JObject_0();
      jfields_CssElementView();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Node valueNode;
            Node titleValueNode;
            Node descriptionValueNode;
            BasicArrayList cssElementStyleNodeVector;
            NodeList nodeList;
            valueNode = DomSearchHelper_getNode((DomData_jclinit(), DomData_VALUE), node.getChildNodes());
            this.value = DomNodeHelper_getTextNodeValue_1(valueNode);
            titleValueNode = DomSearchHelper_getNodeNoThrow(this.TITLE, node.getChildNodes());
            if (titleValueNode != null) {
                this.title = DomNodeHelper_getTextNodeValue_1(titleValueNode);
            } else {
                StringUtil stringUtil;
                stringUtil = StringUtil_getInstance();
                this.title = stringUtil.EMPTY_STRING;
            }
            descriptionValueNode = DomSearchHelper_getNodeNoThrow(this.DESCRIPTION, node.getChildNodes());
            if (descriptionValueNode != null) {
                this.description = DomNodeHelper_getTextNodeValue_1(descriptionValueNode);
            } else {
                jtemp1 = StringUtil_getInstance();
                this.description = jtemp1.EMPTY_STRING;
            }
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
                jtemp9 = (StringMaker { }).jinit_StringMaker_0();
                jtemp8 = jtemp9.append(JR_lit("Value: "));
                jtemp7 = jtemp8.append(this.value);
                jtemp6 = jtemp7.append(JR_lit("\nTitle: "));
                jtemp5 = jtemp6.append(this.title);
                jtemp4 = jtemp5.append(JR_lit("\nDescription: "));
                jtemp3 = jtemp4.append(this.description);
                this.logUtil.putF(jtemp3.toString(), this, this.commonStrings.CONSTRUCTOR);
            }
            jtemp10 = CssElementData_getInstance();
            cssElementStyleNodeVector = DomSearchHelper_getAllNodes(jtemp10.NAME, node.getChildNodes());
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Child Css Elements: ")), JR_ofInt(cssElementStyleNodeVector.size())), this, JR_lit("CssElementView()"));
            }
            this.cssElementVector = CssElementsValidationFactory_getInstance1(cssElementStyleNodeVector);
            nodeList = node.getChildNodes();
            this.cssPropertyVector = CssPropertiesValidationFactory_getInstance1(nodeList);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.VIEWERROR)) {
                jtemp19 = (StringMaker { }).jinit_StringMaker_0();
                jtemp18 = jtemp19.append(JR_lit("Value: "));
                jtemp17 = jtemp18.append(this.value);
                jtemp16 = jtemp17.append(JR_lit("\nTitle: "));
                jtemp15 = jtemp16.append(this.title);
                jtemp14 = jtemp15.append(JR_lit("\nDescription: "));
                jtemp13 = jtemp14.append(this.description);
                this.logUtil.put(jtemp13.toString(), this, this.commonStrings.CONSTRUCTOR, e);
            }
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("CssElementView")));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual JString getValue()
   {
        return this.value;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp20;
        HashMap hashMap;
        jtemp20 = StdUtil_getInstance();
        hashMap = jtemp20.createHashMap();
        hashMap.put((DomData_jclinit(), DomData_VALUE), this.value);
        hashMap.put(this.TITLE, this.title);
        hashMap.put(this.DESCRIPTION, this.description);
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      LogConfigTypeFactory jtemp21;
      CssElementData jtemp22;
        HashMap hashMap;
        Node node;
        int size;
        int size2;
        hashMap = this.toHashMap();
        jtemp21 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("CssView HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toXmlNode"));
        }
        jtemp22 = CssElementData_getInstance();
        node = ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, jtemp22.NAME, hashMap);
        size = this.cssPropertyVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject cssPropertyDomNodeInterface;
            cssPropertyDomNodeInterface = ((JObject)(this.cssPropertyVector.get_(index)));
            node.appendChild(((Node)((void * (*)(void *, void *))JR_method(cssPropertyDomNodeInterface, "toXmlNode"))(cssPropertyDomNodeInterface, document)));
        } }
        size2 = this.cssElementVector.size();
        { int index; for (index = 0; index < size2; index++) {
            JObject cssElementDomNodeInterface;
            cssElementDomNodeInterface = ((JObject)(this.cssElementVector.get_(index)));
            node.appendChild(((Node)((void * (*)(void *, void *))JR_method(cssElementDomNodeInterface, "toXmlNode"))(cssElementDomNodeInterface, document)));
        } }
        return node;
   }
};


void CssElementView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


