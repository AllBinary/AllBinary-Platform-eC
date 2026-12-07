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
// package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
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
import "BasicArrayList"
import "BasicArrayListD"
import "StylesValidationFactory"
import "Document"
import "HashMap"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "ValidationInterface"
import "StringMaker"
import "Node"
import "StylesData"
import "StyleData"

public class CssStyleValidation : Validation
{
public:
   LogUtil logUtil;
   BasicArrayList cssStyleElementVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || Validation::jimplements(jname);
   }

   void jfields_CssStyleValidation()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CssStyleValidation jinit_CssStyleValidation_0()
   {
      jinit_Validation_0();
      jfields_CssStyleValidation();
      {
        this.cssStyleElementVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   CssStyleValidation jinit_CssStyleValidation_1_Document(Document document)
   {
      StylesValidationFactory jtemp1;
      jinit_Validation_0();
      jfields_CssStyleValidation();
      {
        jtemp1 = StylesValidationFactory_getInstance();
        this.cssStyleElementVector = jtemp1.getInstance1(document);
      }
      return this;
   }
   CssStyleValidation jinit_CssStyleValidation_1_HashMap(HashMap hashMap)
   {
      jinit_Validation_0();
      jfields_CssStyleValidation();
      {
        this.cssStyleElementVector = StylesValidationFactory_getInstance1(hashMap);
      }
      return this;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp2;
      Boolean jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean isValid;
            int size;
            isValid = true;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            size = this.cssStyleElementVector.size();
            { int i; for (i = 0; i < size; i++) {
                JObject styleValidationInterface;
                styleValidationInterface = ((JObject)(this.cssStyleElementVector.get_(i)));
                jtemp3 = ((Boolean)((void * (*)(void *))JR_method(styleValidationInterface, "isValid"))(styleValidationInterface));
                if (!jtemp3.booleanValue()) {
                    isValid = false;
                }
            } }
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("End: ")), JR_ofObject(isValid)), this, this.commonStrings.IS_VALID);
            }
            { Boolean jreturnValue = isValid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGSERROR)) {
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
      LogConfigTypeFactory jtemp6;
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
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEWERROR)) {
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
      StylesData jtemp7;
      StyleData jtemp8;
        Node node;
        Node styleNode;
        int size;
        jtemp7 = StylesData_getInstance();
        node = document.createElement(jtemp7.NAME);
        jtemp8 = StyleData_getInstance();
        styleNode = document.createElement(jtemp8.NAME);
        node.appendChild(styleNode);
        size = this.cssStyleElementVector.size();
        { int i; for (i = 0; i < size; i++) {
            JObject styleDomNodeInterface;
            styleDomNodeInterface = ((JObject)(this.cssStyleElementVector.get_(i)));
            styleNode.appendChild(((Node)((void * (*)(void *, void *))JR_method(styleDomNodeInterface, "toXmlNode"))(styleDomNodeInterface, document)));
        } }
        return node;
   }
};


void CssStyleValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


