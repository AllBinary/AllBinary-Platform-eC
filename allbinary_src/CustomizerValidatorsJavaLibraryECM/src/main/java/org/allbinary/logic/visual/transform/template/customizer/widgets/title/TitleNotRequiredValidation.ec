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
import "TitleView"
import "ValidationInterface"
import "LogUtil"
import "Node"
import "HashMap"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringValidationUtil"
import "TitleData"
import "StringMaker"
import "Document"

public class TitleNotRequiredValidation : TitleView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationInterface") || TitleView::jimplements(jname);
   }

   void jfields_TitleNotRequiredValidation()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TitleNotRequiredValidation jinit_TitleNotRequiredValidation_0()
   {
      {
        jinit_TitleView_0();
        jfields_TitleNotRequiredValidation();
      }
      return this;
   }
   TitleNotRequiredValidation jinit_TitleNotRequiredValidation_1_Node(Node node)
   {
      {
        jinit_TitleView_1_Node(node);
        jfields_TitleNotRequiredValidation();
      }
      return this;
   }
   TitleNotRequiredValidation jinit_TitleNotRequiredValidation_1_HashMap(HashMap hashMap)
   {
      {
        jinit_TitleView_1_HashMap(hashMap);
        jfields_TitleNotRequiredValidation();
      }
      return this;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp1;
      StringValidationUtil jtemp2;
      TitleData jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean valid;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            valid = true;
            jtemp3 = TitleData_getInstance();
            jtemp2 = StringValidationUtil_getInstance();
            if (!jtemp2.isValidNotRequired(this.getTitle(), 0, jtemp3.MAXLEN)) {
                valid = false;
            }
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Title: "));
                stringBuffer.append(this.getTitle());
                stringBuffer.append(JR_lit("End: "));
                stringBuffer.appendboolean(valid);
                this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
            }
            { Boolean jreturnValue = valid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEWERROR)) {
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
            stringBuffer.append(JR_lit("Title is not valid."));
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
};


void TitleNotRequiredValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


