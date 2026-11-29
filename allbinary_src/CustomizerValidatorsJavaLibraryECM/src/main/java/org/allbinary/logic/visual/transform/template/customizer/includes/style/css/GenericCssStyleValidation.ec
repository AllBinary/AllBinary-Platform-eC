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
// package org.allbinary.logic.visual.transform.template.customizer.includes.style.css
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
import "StylesData"
import "NodeList"
import "Document"
import "HashMap"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Node"
import "ModDomHelper"
import "BodyData"
import "StringUtil"

public class GenericCssStyleValidation : Validation
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || Validation::jimplements(jname);
   }

   void jfields_GenericCssStyleValidation()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GenericCssStyleValidation jinit_GenericCssStyleValidation_0()
   {
      jinit_Validation_0();
      jfields_GenericCssStyleValidation();
      {
      }
      return this;
   }
   GenericCssStyleValidation jinit_GenericCssStyleValidation_1_Document(Document document)
   {
      StylesData jtemp1;
      jinit_Validation_0();
      jfields_GenericCssStyleValidation();
      {
        NodeList nodeList;
        jtemp1 = StylesData_getInstance();
        nodeList = document.getElementsByTagName(jtemp1.NAME);
      }
      return this;
   }
   GenericCssStyleValidation jinit_GenericCssStyleValidation_1_HashMap(HashMap hashMap)
   {
      jinit_Validation_0();
      jfields_GenericCssStyleValidation();
      {
        this.getFormData(hashMap);
      }
      return this;
   }
   virtual void getFormData(HashMap hashMap)
   {
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean isValid;
            isValid = true;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("End: ")), JR_ofObject(isValid)), this, this.commonStrings.IS_VALID);
            }
            { Boolean jreturnValue = isValid; JR_pop(&jtry1); return jreturnValue; }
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
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEWERROR)) {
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
      BodyData jtemp6;
      StringUtil jtemp7;
        Node node;
        jtemp6 = BodyData_getInstance();
        jtemp7 = StringUtil_getInstance();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, jtemp6.NAME, jtemp7.EMPTY_STRING);
        return node;
   }
};


void GenericCssStyleValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


