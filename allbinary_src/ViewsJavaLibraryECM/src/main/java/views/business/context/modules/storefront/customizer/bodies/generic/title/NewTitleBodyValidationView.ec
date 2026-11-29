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
// package views.business.context.modules.storefront.customizer.bodies.generic.title
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TitleBodyCustomizerView"
import "ValidationComponentInterface"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TitleBodyValidation"
import "TransformInfoInterface"
import "Document"
import "CustomizerUtil"
import "DomNodeInterface"
import "StringMaker"
import "Node"
import "ValidationOnlyTempUtil"

public class NewTitleBodyValidationView : TitleBodyCustomizerView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || TitleBodyCustomizerView::jimplements(jname);
   }

   void jfields_NewTitleBodyValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   NewTitleBodyValidationView jinit_NewTitleBodyValidationView_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_TitleBodyCustomizerView_1(transformInfoInterface);
        jfields_NewTitleBodyValidationView();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, JR_lit("NewTitleBodyValidationView()"));
        }
        this.titleBody = (TitleBodyValidation { }).jinit_TitleBodyValidation_0();
      }
      return this;
   }
   virtual Document toXmlDoc()
   {
        return null;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp2;
      JObject jtemp3;
      CustomizerUtil jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
                jtemp3 = this.getTransformInfoInterface();
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(jtemp3, "getName"))(jtemp3)))), this, this.commonStrings.IS_VALID);
            }
            {
                jtemp4 = CustomizerUtil_getInstance();
                jtemp4.insert(this.getTransformInfoInterface(), ((JObject)(this.titleBody)));
            }
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to validate"), this, this.commonStrings.IS_VALID, e);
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
            stringBuffer.append(this.titleBody.validationInfo());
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
            return JR_lit("Error Getting Validation Info");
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
   virtual JString view()
   {
      ValidationOnlyTempUtil jtemp7;
        jtemp7 = ValidationOnlyTempUtil_getInstance();
        return jtemp7.view(this);
   }
   virtual JObject getTransformInfoInterface()
   {
        return TitleBodyCustomizerView::getTransformInfoInterface();
   }
};


void NewTitleBodyValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


