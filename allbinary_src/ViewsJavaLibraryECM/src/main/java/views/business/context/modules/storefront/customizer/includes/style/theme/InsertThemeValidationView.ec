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
// package views.business.context.modules.storefront.customizer.includes.style.theme
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ThemeCustomizerView"
import "ValidationComponentInterface"
import "LogUtil"
import "HashMap"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "NameSpaceRequestParams"
import "TransformInfoInterface"
import "Document"
import "ThemeValidation"
import "CustomizerUtil"
import "DomNodeInterface"
import "StringMaker"
import "Node"
import "StoreCustomizerComponentUtil"

public class InsertThemeValidationView : ThemeCustomizerView
{
public:
   LogUtil logUtil;
   HashMap requestHashMap;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || ThemeCustomizerView::jimplements(jname);
   }

   void jfields_InsertThemeValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InsertThemeValidationView jinit_InsertThemeValidationView_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      NameSpaceRequestParams jtemp2;
      LogConfigTypeFactory jtemp3;
      {
        jinit_ThemeCustomizerView_1(transformInfoInterface);
        jfields_InsertThemeValidationView();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, JR_lit("started"));
        }
        jtemp2 = (NameSpaceRequestParams { }).jinit_NameSpaceRequestParams_1_PageContext(this.getPageContext());
        this.requestHashMap = jtemp2.toHashMap();
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, JR_lit("begin loading theme"));
        }
      }
      return this;
   }
   virtual Document toXmlDoc()
   {
        return null;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp4;
      CustomizerUtil jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean isValid;
            ThemeValidation themeValidation;
            isValid = true;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
                this.logUtil.putF(JR_lit("Started Validation"), this, this.commonStrings.IS_VALID);
            }
            themeValidation = (ThemeValidation { }).jinit_ThemeValidation_2_TransformInfoInterfaceHashMap(this.getTransformInfoInterface(), this.requestHashMap);
            if (themeValidation.isValid() == false) {
                isValid = false;
            }
            this.validationInterface = themeValidation.getCssStyleValidation();
            isValid = ((Boolean)((void * (*)(void *))JR_method(this.validationInterface, "isValid"))(this.validationInterface));
            if (isValid == true) {
                jtemp5 = CustomizerUtil_getInstance();
                jtemp5.insert(this.getTransformInfoInterface(), ((JObject)(this.validationInterface)));
            }
            { Boolean jreturnValue = isValid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEWERROR)) {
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
      LogConfigTypeFactory jtemp7;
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
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEWERROR)) {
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
      StoreCustomizerComponentUtil jtemp8;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            jtemp8 = StoreCustomizerComponentUtil_getInstance();
            { JString jreturnValue = jtemp8.generate_2(this.abeClientInformation, this.getTransformInfoInterface()); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.TAGHELPERERROR)) {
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
        return ThemeCustomizerView::getTransformInfoInterface();
   }
};


void InsertThemeValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


