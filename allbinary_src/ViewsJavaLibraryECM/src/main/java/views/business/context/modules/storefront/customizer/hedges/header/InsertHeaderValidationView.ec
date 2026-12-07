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
// package views.business.context.modules.storefront.customizer.hedges.header
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TopBarView"
import "ValidationComponentInterface"
import "LogUtil"
import "MultipartRequestParams"
import "HashMap"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "URLGLOBALS"
import "LogoData"
import "HeadingValidation"
import "TransformInfoInterface"
import "Document"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CustomizerUtil"
import "DomNodeInterface"
import "StringMaker"
import "Node"

public class InsertHeaderValidationView : TopBarView
{
public:
   LogUtil logUtil;
   JString LOGOPATH;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || TopBarView::jimplements(jname);
   }

   void jfields_InsertHeaderValidationView()
   {
    this.logUtil = LogUtil_getInstance();
    this.LOGOPATH = JR_lit("logo/");
   }
   InsertHeaderValidationView jinit_InsertHeaderValidationView_1(JObject transformInfoInterface)
   {
      MultipartRequestParams jtemp1;
      WeblisketSession jtemp2;
      LogoData jtemp3;
      {
        HashMap multipartRequestHashMap;
        JObject storeFrontInterface;
        JString fullPath;
        jinit_TopBarView_1(transformInfoInterface);
        jfields_InsertHeaderValidationView();
        jtemp1 = (MultipartRequestParams { }).jinit_MultipartRequestParams_1_PageContext(this.getPageContext());
        multipartRequestHashMap = jtemp1.toHashMap();
        jtemp2 = this.getWeblisketSession();
        storeFrontInterface = StoreFrontFactory_getInstance1(jtemp2.getStoreName());
        fullPath = JR_concat(JR_ofString(JR_concat(JR_ofString(URLGLOBALS_getWebappPath()), JR_ofString(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCurrentHostNamePath"))(storeFrontInterface))))), JR_ofString(this.LOGOPATH));
        jtemp3 = LogoData_getInstance();
        multipartRequestHashMap.put(jtemp3.IMAGEPATH, fullPath);
        this.heading = (HeadingValidation { }).jinit_HeadingValidation_1_HashMap(multipartRequestHashMap);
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
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
                this.logUtil.putF(JR_lit("topbarValidation"), this, this.commonStrings.IS_VALID);
            }
            isValid = this.heading.isValid();
            if (isValid == true) {
                jtemp5 = CustomizerUtil_getInstance();
                jtemp5.insert(this.getTransformInfoInterface(), ((JObject)(this)));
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
            stringBuffer.append(this.heading.validationInfo());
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
   virtual JObject getTransformInfoInterface()
   {
        return TopBarView::getTransformInfoInterface();
   }
};


void InsertHeaderValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


