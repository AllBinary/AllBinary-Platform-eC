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
 * II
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
import "StoreFrontInterface"
import "BasicArrayList"
import "StoreFrontFactory"
import "BasicArrayListD"
import "MetaValidation"
import "HtmlMetaAttributeDataFactory"
import "HtmlMetaAttributeValuesData"
import "CommonStrings"
import "Document"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Node"
import "HtmlMetasData"

public class MetasValidation : Validation
{
public:
   LogUtil logUtil;
   JObject storeFrontInterface;
   BasicArrayList metaValidationVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || Validation::jimplements(jname);
   }

   void jfields_MetasValidation()
   {
    this.logUtil = LogUtil_getInstance();
   }
   MetasValidation jinit_MetasValidation_1_String(JString storeName)
   {
      HtmlMetaAttributeDataFactory jtemp1;
      HtmlMetaAttributeValuesData jtemp2;
      HtmlMetaAttributeDataFactory jtemp3;
      HtmlMetaAttributeValuesData jtemp4;
      HtmlMetaAttributeDataFactory jtemp5;
      HtmlMetaAttributeValuesData jtemp6;
      jinit_Validation_0();
      jfields_MetasValidation();
      {
        JString contentValue;
        MetaValidation keywordsMetaValidation;
        MetaValidation abstractMetaValidation;
        MetaValidation descriptionMetaValidation;
        this.storeFrontInterface = StoreFrontFactory_getInstance1(storeName);
        this.metaValidationVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        contentValue = JR_concat(JR_ofString(((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getName"))(this.storeFrontInterface))), JR_ofString(JR_lit(" E-Commerce Site")));
        jtemp1 = HtmlMetaAttributeDataFactory_getInstance();
        jtemp2 = HtmlMetaAttributeValuesData_getInstance();
        keywordsMetaValidation = (MetaValidation { }).jinit_MetaValidation_4(jtemp1.NAME, JR_lit("Keywords"), jtemp2.KEYWORDS, contentValue);
        jtemp3 = HtmlMetaAttributeDataFactory_getInstance();
        jtemp4 = HtmlMetaAttributeValuesData_getInstance();
        abstractMetaValidation = (MetaValidation { }).jinit_MetaValidation_4(jtemp3.NAME, JR_lit("Abstract"), jtemp4.ABSTRACT, contentValue);
        jtemp5 = HtmlMetaAttributeDataFactory_getInstance();
        jtemp6 = HtmlMetaAttributeValuesData_getInstance();
        descriptionMetaValidation = (MetaValidation { }).jinit_MetaValidation_4(jtemp5.NAME, JR_lit("Description"), jtemp6.DESCRIPTION, contentValue);
        this.metaValidationVector.add(keywordsMetaValidation);
        this.metaValidationVector.add(abstractMetaValidation);
        this.metaValidationVector.add(descriptionMetaValidation);
      }
      return this;
   }
   MetasValidation jinit_MetasValidation_1_Document(Document document)
   {
      CommonStrings jtemp7;
      jinit_Validation_0();
      jfields_MetasValidation();
      {
        jtemp7 = CommonStrings_getInstance();
        JR_throw((Exception { }).jinit_Exception_1(jtemp7.NOT_IMPLEMENTED));
      }
      return this;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp8;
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
      LogConfigTypeFactory jtemp9;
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
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGSERROR)) {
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
      HtmlMetasData jtemp10;
        Node node;
        MetaValidation * metaArray;
        int size;
        jtemp10 = HtmlMetasData_getInstance();
        node = document.createElement(jtemp10.NAME);
        metaArray = ((MetaValidation *)(this.metaValidationVector.toArrayType((void *)(((MetaValidation *) JR_newArray(sizeof(MetaValidation), this.metaValidationVector.size()))))));
        size = JR_len(metaArray);
        { int i; for (i = 0; i < size; i++) {
            MetaValidation metaValidation;
            metaValidation = metaArray[i];
            node.appendChild(metaValidation.toXmlNode(document));
        } }
        return node;
   }
};


void MetasValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


