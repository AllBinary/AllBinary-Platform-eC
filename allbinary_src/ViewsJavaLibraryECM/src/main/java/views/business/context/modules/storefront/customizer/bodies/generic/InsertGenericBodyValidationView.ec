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
// package views.business.context.modules.storefront.customizer.bodies.generic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GenericBodyCustomizerView"
import "ValidationComponentInterface"
import "LogUtil"
import "RequestParams"
import "HashMap"
import "GenericBodyValidation"
import "TransformInfoInterface"
import "Document"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CustomizerUtil"
import "DomNodeInterface"
import "StringMaker"
import "Node"
import "StoreCustomizerComponentUtil"

public class InsertGenericBodyValidationView : GenericBodyCustomizerView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || GenericBodyCustomizerView::jimplements(jname);
   }

   void jfields_InsertGenericBodyValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InsertGenericBodyValidationView jinit_InsertGenericBodyValidationView_1(JObject transformInfoInterface)
   {
      RequestParams jtemp1;
      {
        HashMap requestHashMap;
        jinit_GenericBodyCustomizerView_1(transformInfoInterface);
        jfields_InsertGenericBodyValidationView();
        jtemp1 = (RequestParams { }).jinit_RequestParams_1_PageContext(this.getPageContext());
        requestHashMap = jtemp1.toHashMap();
        this.body = (GenericBodyValidation { }).jinit_GenericBodyValidation_1_HashMap(requestHashMap);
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
      CustomizerUtil jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean isValid;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
                this.logUtil.putF(JR_lit("Started Validation"), this, this.commonStrings.IS_VALID);
            }
            isValid = this.body.isValid();
            if (isValid == true) {
                jtemp3 = CustomizerUtil_getInstance();
                jtemp3.insert(this.getTransformInfoInterface(), ((JObject)(this.body)));
            }
            { Boolean jreturnValue = isValid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEWERROR)) {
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
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(this.body.validationInfo());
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
      StoreCustomizerComponentUtil jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            jtemp6 = StoreCustomizerComponentUtil_getInstance();
            { JString jreturnValue = jtemp6.generate_2(this.abeClientInformation, this.getTransformInfoInterface()); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JObject getTransformInfoInterface()
   {
        return GenericBodyCustomizerView::getTransformInfoInterface();
   }
};


void InsertGenericBodyValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


