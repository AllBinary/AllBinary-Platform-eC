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
 * III
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.includes.meta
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
import "HtmlMetaAttributeDataFactory"
import "HtmlMetaAttributeData"
import "CommonStrings"
import "Document"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Node"
import "StdUtil"
import "HashMap"
import "HtmlMetaData"
import "ModDomHelper"

public class MetaValidation : Validation
{
public:
   LogUtil logUtil;
   JString label;
   JString name;
   JString httpEquiv;
   JString content;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || Validation::jimplements(jname);
   }

   void jfields_MetaValidation()
   {
    this.logUtil = LogUtil_getInstance();
   }
   MetaValidation jinit_MetaValidation_4(HtmlMetaAttributeData htmlMetaAttributeData, JString label, JString attributeValue, JString contentValue)
   {
      HtmlMetaAttributeDataFactory jtemp1;
      HtmlMetaAttributeDataFactory jtemp2;
      jinit_Validation_0();
      jfields_MetaValidation();
      {
        this.label = label;
        jtemp1 = HtmlMetaAttributeDataFactory_getInstance();
        if (htmlMetaAttributeData.equals(jtemp1.HTTP_EQUIV)) {
            this.httpEquiv = attributeValue;
        } else if (htmlMetaAttributeData.equals(jtemp2.NAME)) {
            this.name = attributeValue;
        }
        this.content = contentValue;
      }
      return this;
   }
   MetaValidation jinit_MetaValidation_1(Document document)
   {
      CommonStrings jtemp3;
      jinit_Validation_0();
      jfields_MetaValidation();
      {
        jtemp3 = CommonStrings_getInstance();
        JR_throw((Exception { }).jinit_Exception_1(jtemp3.NOT_IMPLEMENTED));
      }
      return this;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean valid;
            valid = true;
            { Boolean jreturnValue = valid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGSERROR)) {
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
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGSERROR)) {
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
   virtual HashMap toHashMap()
   {
      StdUtil jtemp6;
      HtmlMetaData jtemp7;
        HashMap hashMap;
        HtmlMetaAttributeDataFactory htmlMetaAttributeDataFactory;
        jtemp6 = StdUtil_getInstance();
        hashMap = jtemp6.createHashMap();
        htmlMetaAttributeDataFactory = HtmlMetaAttributeDataFactory_getInstance();
        jtemp7 = HtmlMetaData_getInstance();
        hashMap.put(jtemp7.LABEL.toString(), this.label);
        hashMap.put(htmlMetaAttributeDataFactory.NAME.toString(), this.name);
        hashMap.put(htmlMetaAttributeDataFactory.HTTP_EQUIV.toString(), this.httpEquiv);
        hashMap.put(htmlMetaAttributeDataFactory.CONTENT.toString(), this.content);
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      HtmlMetaData jtemp8;
        Node node;
        jtemp8 = HtmlMetaData_getInstance();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, jtemp8.NAME.toString(), this.toHashMap());
        return node;
   }
};


void MetaValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


