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
// package org.allbinary.logic.visual.transform.template.customizer.widgets.title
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
import "DomSearchHelper"
import "TitleData"
import "Node"
import "DomData"
import "DomNodeHelper"
import "StringValidationUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HashMap"
import "StdUtil"
import "ModDomHelper"
import "Document"

public class TitleView : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString title;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_TitleView()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   TitleView jinit_TitleView_0()
   {
      jinit_JObject_0();
      jfields_TitleView();
      {
        this.title = (TitleView_jclinit(), TitleView_NAME);
      }
      return this;
   }
   TitleView jinit_TitleView_1_Node(Node node)
   {
      TitleData jtemp1;
      StringValidationUtil jtemp2;
      LogConfigTypeFactory jtemp3;
      jinit_JObject_0();
      jfields_TitleView();
      {
        Node titleTextNode;
        Node valueNode;
        jtemp1 = TitleData_getInstance();
        titleTextNode = DomSearchHelper_getNode(jtemp1.TEXT, node.getChildNodes());
        valueNode = DomSearchHelper_getNode((DomData_jclinit(), DomData_VALUE), titleTextNode.getChildNodes());
        this.title = DomNodeHelper_getTextNodeValue_1(valueNode);
        jtemp2 = StringValidationUtil_getInstance();
        if (jtemp2.isEmpty(this.title)) {
            this.title = (TitleView_jclinit(), TitleView_NAME);
        }
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Title: ")), JR_ofObject(this.getTitle())), this, JR_lit("Consructor()"));
        }
      }
      return this;
   }
   TitleView jinit_TitleView_1_HashMap(HashMap hashMap)
   {
      LogConfigTypeFactory jtemp4;
      jinit_JObject_0();
      jfields_TitleView();
      {
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("HashMap: ")), JR_ofString(hashMap.toString())), this, this.commonStrings.CONSTRUCTOR);
        }
        this.getFormData(hashMap);
      }
      return this;
   }
   virtual JString getTitle()
   {
        return this.title;
   }
   virtual void getFormData(HashMap hashMap)
   {
      TitleData jtemp5;
      StringValidationUtil jtemp6;
        jtemp5 = TitleData_getInstance();
        this.title = ((JString)(hashMap.get_(jtemp5.TEXT)));
        jtemp6 = StringValidationUtil_getInstance();
        if (jtemp6.isEmpty(this.title)) {
            this.title = (TitleView_jclinit(), TitleView_NAME);
        }
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp7;
      TitleData jtemp8;
        HashMap hashMap;
        jtemp7 = StdUtil_getInstance();
        hashMap = jtemp7.createHashMap();
        jtemp8 = TitleData_getInstance();
        hashMap.put(jtemp8.TEXT, this.getTitle());
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      LogConfigTypeFactory jtemp9;
      TitleData jtemp10;
        HashMap hashMap;
        hashMap = this.toHashMap();
        jtemp9 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("TitleView HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toXmlNode()"));
        }
        jtemp10 = TitleData_getInstance();
        return ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, jtemp10.NAME, hashMap);
   }
};

JString TitleView_NAME;

void TitleView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TitleView_NAME = JR_lit("None");
}


