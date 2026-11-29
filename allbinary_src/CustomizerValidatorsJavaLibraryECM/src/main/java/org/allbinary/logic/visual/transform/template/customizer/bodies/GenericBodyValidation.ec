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
// package org.allbinary.logic.visual.transform.template.customizer.bodies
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
import "StringUtil"
import "BodyData"
import "NodeList"
import "Node"
import "DomSearchHelper"
import "DomData"
import "DomNodeHelper"
import "Document"
import "HashMap"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringValidationUtil"
import "AbSqlData"
import "StringMaker"
import "ModDomHelper"

public class GenericBodyValidation : Validation
{
public:
   LogUtil logUtil;
   JString body;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || Validation::jimplements(jname);
   }

   void jfields_GenericBodyValidation()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GenericBodyValidation jinit_GenericBodyValidation_0()
   {
      StringUtil jtemp1;
      jinit_Validation_0();
      jfields_GenericBodyValidation();
      {
        jtemp1 = StringUtil_getInstance();
        this.body = jtemp1.EMPTY_STRING;
      }
      return this;
   }
   GenericBodyValidation jinit_GenericBodyValidation_1_Document(Document document)
   {
      BodyData jtemp2;
      jinit_Validation_0();
      jfields_GenericBodyValidation();
      {
        NodeList nodeList;
        jtemp2 = BodyData_getInstance();
        nodeList = document.getElementsByTagName(jtemp2.NAME);
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node aBodyNode;
            Node aBodyValueNode;
            aBodyNode = nodeList.item(index);
            aBodyValueNode = DomSearchHelper_getNode((DomData_jclinit(), DomData_VALUE), aBodyNode.getChildNodes());
            this.body = DomNodeHelper_getTextNodeValue_1(aBodyValueNode);
        } }
      }
      return this;
   }
   GenericBodyValidation jinit_GenericBodyValidation_1_HashMap(HashMap hashMap)
   {
      jinit_Validation_0();
      jfields_GenericBodyValidation();
      {
        this.getFormData(hashMap);
      }
      return this;
   }
   virtual void getFormData(HashMap hashMap)
   {
      BodyData jtemp3;
        jtemp3 = BodyData_getInstance();
        this.body = ((JString)(hashMap.get_(jtemp3.NAME)));
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp4;
      StringValidationUtil jtemp5;
      BodyData jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean isValid;
            isValid = true;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            jtemp6 = BodyData_getInstance();
            jtemp5 = StringValidationUtil_getInstance();
            if (!jtemp5.isValidNotRequired(this.body, jtemp6.MIN, (AbSqlData_jclinit(), AbSqlData_MAXBLOB))) {
                isValid = false;
            }
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("BodyValidation: ")), JR_ofObject(isValid)), this, this.commonStrings.IS_VALID);
            }
            { Boolean jreturnValue = isValid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLTAGSERROR)) {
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
      BodyData jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            {
                stringBuffer.append(JR_lit("Error: Data submitted is < "));
                jtemp9 = BodyData_getInstance();
                stringBuffer.appendint(jtemp9.MIN);
                stringBuffer.append(JR_lit(" or > "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXBLOB));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLTAGSERROR)) {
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
      BodyData jtemp11;
        Node node;
        jtemp11 = BodyData_getInstance();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, jtemp11.NAME, this.body);
        return node;
   }
};


void GenericBodyValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


