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
// package org.allbinary.logic.visual.transform.template.customizer.page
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
import "DomSearchHelper"
import "TitleData"
import "PageData"
import "Node"
import "Document"
import "HashMap"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"

public class PageValidation : Validation
{
public:
   LogUtil logUtil;
   TitleValidation title;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || Validation::jimplements(jname);
   }

   void jfields_PageValidation()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PageValidation jinit_PageValidation_0()
   {
      jinit_Validation_0();
      jfields_PageValidation();
      {
        this.title = (TitleValidation { }).jinit_TitleValidation_0();
      }
      return this;
   }
   PageValidation jinit_PageValidation_1_Document(Document document)
   {
      TitleData jtemp1;
      PageData jtemp2;
      jinit_Validation_0();
      jfields_PageValidation();
      {
        Node node;
        jtemp2 = PageData_getInstance();
        jtemp1 = TitleData_getInstance();
        node = DomSearchHelper_getNode(jtemp1.NAME, document.getElementsByTagName(jtemp2.NAME));
        this.title = (TitleValidation { }).jinit_TitleValidation_1_Node(node);
      }
      return this;
   }
   PageValidation jinit_PageValidation_1_HashMap(HashMap hashMap)
   {
      jinit_Validation_0();
      jfields_PageValidation();
      {
        this.getFormData(hashMap);
      }
      return this;
   }
   virtual void getFormData(HashMap hashMap)
   {
        this.title = (TitleValidation { }).jinit_TitleValidation_1_HashMap(hashMap);
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp3;
      Boolean jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean valid;
            valid = true;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
                this.logUtil.putF(JR_lit("PageValidation"), this, this.commonStrings.IS_VALID);
            }
            jtemp4 = this.title.isValid();
            if (!jtemp4.booleanValue()) {
                valid = false;
            }
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("PageValidation: ")), JR_ofObject(valid)), this, this.commonStrings.IS_VALID);
            }
            { Boolean jreturnValue = valid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLTAGSERROR)) {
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
      Boolean jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp7 = this.title.isValid();
            if (!jtemp7.booleanValue()) {
                stringBuffer.append(this.title.validationInfo());
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLTAGSERROR)) {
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
      PageData jtemp9;
        Node node;
        jtemp9 = PageData_getInstance();
        node = document.createElement(jtemp9.NAME);
        node.appendChild(this.title.toXmlNode(document));
        return node;
   }
};


void PageValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


