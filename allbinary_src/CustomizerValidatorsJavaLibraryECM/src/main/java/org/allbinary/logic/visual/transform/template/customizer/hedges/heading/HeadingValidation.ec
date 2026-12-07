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
// package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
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
import "TitleValidation"
import "LogoValidation"
import "HeadingData"
import "NodeList"
import "DomSearchHelper"
import "TitleData"
import "Node"
import "LogoData"
import "Document"
import "HashMap"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"

public class HeadingValidation : Validation
{
public:
   LogUtil logUtil;
   TitleValidation title;
   LogoValidation logo;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || Validation::jimplements(jname);
   }

   void jfields_HeadingValidation()
   {
    this.logUtil = LogUtil_getInstance();
   }
   HeadingValidation jinit_HeadingValidation_0()
   {
      jinit_Validation_0();
      jfields_HeadingValidation();
      {
        this.title = (TitleValidation { }).jinit_TitleValidation_0();
        this.logo = (LogoValidation { }).jinit_LogoValidation_0();
      }
      return this;
   }
   HeadingValidation jinit_HeadingValidation_1_Document(Document document)
   {
      TitleData jtemp1;
      LogoData jtemp3;
      jinit_Validation_0();
      jfields_HeadingValidation();
      {
        NodeList headingNodeList;
        Node titleNode;
        Node logoNode;
        headingNodeList = document.getElementsByTagName((HeadingData_jclinit(), HeadingData_NAME));
        jtemp1 = TitleData_getInstance();
        
        titleNode = DomSearchHelper_getNode(jtemp1.NAME, headingNodeList.item(0).getChildNodes());
        jtemp3 = LogoData_getInstance();
        
        logoNode = DomSearchHelper_getNode(jtemp3.NAME, headingNodeList.item(0).getChildNodes());
        this.title = (TitleValidation { }).jinit_TitleValidation_1_Node(titleNode);
        this.logo = (LogoValidation { }).jinit_LogoValidation_1_Node(logoNode);
      }
      return this;
   }
   HeadingValidation jinit_HeadingValidation_1_HashMap(HashMap hashMap)
   {
      jinit_Validation_0();
      jfields_HeadingValidation();
      {
        this.getFormData(hashMap);
      }
      return this;
   }
   virtual void getFormData(HashMap hashMap)
   {
        this.title = (TitleValidation { }).jinit_TitleValidation_1_HashMap(hashMap);
        this.logo = (LogoValidation { }).jinit_LogoValidation_1_HashMap(hashMap);
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp5;
      Boolean jtemp6;
      Boolean jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean valid;
            Boolean titleValid;
            Boolean logoValid;
            valid = true;
            titleValid = true;
            logoValid = true;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            jtemp6 = this.title.isValid();
            if (!jtemp6.booleanValue()) {
                titleValid = false;
            }
            jtemp7 = this.logo.isValid();
            if (!jtemp7.booleanValue()) {
                logoValid = false;
            } else {
                this.logo.processLogoFile();
            }
            if (!titleValid.booleanValue() && !logoValid.booleanValue()) {
                valid = false;
            }
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("HeadingValidation: ")), JR_ofObject(valid)), this, this.commonStrings.IS_VALID);
            }
            { Boolean jreturnValue = valid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGSERROR)) {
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
      Boolean jtemp10;
      Boolean jtemp11;
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Boolean valid;
            Boolean titleValid;
            Boolean logoValid;
            StringMaker stringBuffer;
            valid = true;
            titleValid = true;
            logoValid = true;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp10 = this.title.isValid();
            if (!jtemp10.booleanValue()) {
                titleValid = false;
            }
            jtemp11 = this.logo.isValid();
            if (!jtemp11.booleanValue()) {
                logoValid = false;
            }
            if (!titleValid.booleanValue() && !logoValid.booleanValue()) {
                valid = false;
            }
            if (!valid.booleanValue()) {
                stringBuffer.append(JR_lit("Include a title and/or logo for the header."));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLTAGSERROR)) {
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
        Node node;
        node = document.createElement((HeadingData_jclinit(), HeadingData_NAME));
        node.appendChild(this.logo.toXmlNode(document));
        node.appendChild(this.title.toXmlNode(document));
        return node;
   }
};


void HeadingValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


