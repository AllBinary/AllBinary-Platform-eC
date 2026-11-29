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
// package org.allbinary.logic.visual.transform.template.customizer.includes.globals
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
import "StoreFrontFactory"
import "CommonStrings"
import "Document"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Node"
import "GlobalsData"
import "StoreFrontView"

public class GlobalsValidation : Validation
{
public:
   LogUtil logUtil;
   JObject storeFrontInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || Validation::jimplements(jname);
   }

   void jfields_GlobalsValidation()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GlobalsValidation jinit_GlobalsValidation_1_String(JString storeName)
   {
      jinit_Validation_0();
      jfields_GlobalsValidation();
      {
        this.storeFrontInterface = StoreFrontFactory_getInstance1(storeName);
      }
      return this;
   }
   GlobalsValidation jinit_GlobalsValidation_1_Document(Document document)
   {
      CommonStrings jtemp1;
      jinit_Validation_0();
      jfields_GlobalsValidation();
      {
        jtemp1 = CommonStrings_getInstance();
        JR_throw((Exception { }).jinit_Exception_1(jtemp1.NOT_IMPLEMENTED));
      }
      return this;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp2;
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
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGSERROR)) {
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
      LogConfigTypeFactory jtemp3;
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
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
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
      StoreFrontView jtemp4;
        Node node;
        node = document.createElement((GlobalsData_jclinit(), GlobalsData_NAME));
        jtemp4 = (StoreFrontView { }).jinit_StoreFrontView_1(this.storeFrontInterface);
        node.appendChild(jtemp4.toXmlNode(document));
        return node;
   }
};


void GlobalsValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


