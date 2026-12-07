/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 leIIgal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.bodies.title
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Validation"
import "DomNodeInterface"
import "LogUtil"
import "TitleNotRequiredValidation"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringUtil"
import "BodyData"
import "NodeList"
import "Node"
import "DomSearchHelper"
import "DomData"
import "DomNodeHelper"
import "TitleData"
import "Document"
import "HashMap"
import "StringValidationUtil"
import "AbSqlData"
import "StringMaker"
import "ModDomHelper"

public class TitleBodyValidation : Validation
{
public:
   LogUtil logUtil;
   JString body;
   TitleNotRequiredValidation titleValidation;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || Validation::jimplements(jname);
   }

   void jfields_TitleBodyValidation()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TitleBodyValidation jinit_TitleBodyValidation_0()
   {
      LogConfigTypeFactory jtemp1;
      jinit_Validation_0();
      jfields_TitleBodyValidation();
      {
        StringUtil stringUtil;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        stringUtil = StringUtil_getInstance();
        this.body = stringUtil.EMPTY_STRING;
        this.titleValidation = (TitleNotRequiredValidation { }).jinit_TitleNotRequiredValidation_0();
      }
      return this;
   }
   TitleBodyValidation jinit_TitleBodyValidation_1_Document(Document document)
   {
      LogConfigTypeFactory jtemp2;
      BodyData jtemp3;
      TitleData jtemp4;
      LogConfigTypeFactory jtemp5;
      jinit_Validation_0();
      jfields_TitleBodyValidation();
      {
        NodeList nodeList;
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, JR_lit("Constructor(document)"));
        }
        jtemp3 = BodyData_getInstance();
        nodeList = document.getElementsByTagName(jtemp3.NAME);
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node aBodyNode;
            Node aBodyValueNode;
            Node titleNode;
            aBodyNode = nodeList.item(index);
            aBodyValueNode = DomSearchHelper_getNode((DomData_jclinit(), DomData_VALUE), aBodyNode.getChildNodes());
            this.body = DomNodeHelper_getTextNodeValue_1(aBodyValueNode);
            jtemp4 = TitleData_getInstance();
            titleNode = DomSearchHelper_getNode(jtemp4.NAME, aBodyNode.getChildNodes());
            this.titleValidation = (TitleNotRequiredValidation { }).jinit_TitleNotRequiredValidation_1_Node(titleNode);
            if (index > 1) {
                jtemp5 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
                    this.logUtil.putF(JR_lit("To Many Body Nodes"), this, this.commonStrings.CONSTRUCTOR);
                }
            }
        } }
      }
      return this;
   }
   TitleBodyValidation jinit_TitleBodyValidation_1_HashMap(HashMap hashMap)
   {
      LogConfigTypeFactory jtemp6;
      jinit_Validation_0();
      jfields_TitleBodyValidation();
      {
        jtemp6 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEW)) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("Constructor(hashmap)"));
        }
        this.getFormData(hashMap);
      }
      return this;
   }
   virtual void getFormData(HashMap hashMap)
   {
      BodyData jtemp7;
        jtemp7 = BodyData_getInstance();
        this.body = ((JString)(hashMap.get_(jtemp7.NAME)));
        this.titleValidation = (TitleNotRequiredValidation { }).jinit_TitleNotRequiredValidation_1_HashMap(hashMap);
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp8;
      StringValidationUtil jtemp9;
      BodyData jtemp10;
      Boolean jtemp11;
      LogConfigTypeFactory jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean isValid;
            isValid = true;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEW)) {
                this.logUtil.putF(JR_lit("TitleBodyValidation"), this, this.commonStrings.IS_VALID);
            }
            jtemp10 = BodyData_getInstance();
            jtemp9 = StringValidationUtil_getInstance();
            if (!jtemp9.isValidNotRequired(this.body, jtemp10.MIN, (AbSqlData_jclinit(), AbSqlData_MAXBLOB))) {
                isValid = false;
            }
            jtemp11 = this.titleValidation.isValid();
            if (!jtemp11.booleanValue()) {
                isValid = false;
            }
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("TitleBodyValidation: ")), JR_ofObject(isValid)), this, this.commonStrings.IS_VALID);
            }
            { Boolean jreturnValue = isValid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to validate form"), this, this.commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString validationInfo()
   {
      BodyData jtemp14;
      LogConfigTypeFactory jtemp15;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            {
                stringBuffer.append(JR_lit("Error: Data submitted is < "));
                jtemp14 = BodyData_getInstance();
                stringBuffer.appendint(jtemp14.MIN);
                stringBuffer.append(JR_lit(" or > "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXBLOB));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Validating Form");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
   virtual Node toXmlNode(Document document)
   {
      LogConfigTypeFactory jtemp16;
      BodyData jtemp17;
        Node node;
        jtemp16 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Title Body: ")), JR_ofString(this.body)), this, JR_lit("toXmlNode(document)"));
        }
        jtemp17 = BodyData_getInstance();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, jtemp17.NAME, this.body);
        node.appendChild(this.titleValidation.toXmlNode(document));
        return node;
   }
};


void TitleBodyValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


