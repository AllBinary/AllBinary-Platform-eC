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
// package views.business.context.modules.storefront.customizer.includes.style.css.template.retail
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CssCustomizerView"
import "ValidationComponentInterface"
import "LogUtil"
import "TransformInfoInterface"
import "CustomizerUtil"
import "Document"
import "EditCssStyleValidation"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Node"

public class EditCssValidationView : CssCustomizerView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || CssCustomizerView::jimplements(jname);
   }

   void jfields_EditCssValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   EditCssValidationView jinit_EditCssValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_CssCustomizerView_1(transformInfoInterface);
        jfields_EditCssValidationView();
      }
      return this;
   }
   virtual Boolean isValid()
   {
      CustomizerUtil jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Document document;
            Boolean isValid;
            jtemp1 = CustomizerUtil_getInstance();
            document = jtemp1.getViewDataForComponentsInObjectConfig(this.getTransformInfoInterface());
            this.styleValidationInterface = (EditCssStyleValidation { }).jinit_EditCssStyleValidation_1_Document(document);
            isValid = ((Boolean)((void * (*)(void *))JR_method(this.styleValidationInterface, "isValid"))(this.styleValidationInterface));
            { Boolean jreturnValue = isValid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEWERROR)) {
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
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.styleValidationInterface, "validationInfo"))(this.styleValidationInterface)));
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEWERROR)) {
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
   virtual JObject getTransformInfoInterface()
   {
        return CssCustomizerView::getTransformInfoInterface();
   }
};


void EditCssValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


