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
// package views.admin.storefront
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpContextView"
import "ValidationComponentInterface"
import "LogUtil"
import "StoreFrontInterface"
import "StoreFront"
import "HttpServletRequest"
import "TransformInfoInterface"
import "StoreFrontFactory"
import "AbFile"
import "AbPath"
import "StringUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "Document"
import "Node"
import "ValidationOnlyTempUtil"

public class AddValidationStoreFrontView : HttpContextView
{
public:
   LogUtil logUtil;
   JObject newStoreFrontInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || HttpContextView::jimplements(jname);
   }

   void jfields_AddValidationStoreFrontView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AddValidationStoreFrontView jinit_AddValidationStoreFrontView_1(JObject transformInfoInterface)
   {
      PageContext jtemp1;
      WeblisketSession jtemp2;
      {
        jinit_HttpContextView_1(transformInfoInterface);
        jfields_AddValidationStoreFrontView();
        jtemp1 = this.getPageContext();
        this.newStoreFrontInterface = ((JObject)((StoreFront { }).jinit_StoreFront_1_HttpServletRequest(((HttpServletRequest)(jtemp1.getRequest())))));
        if (((JString)((void * (*)(void *))JR_method(this.newStoreFrontInterface, "getName"))(this.newStoreFrontInterface)) == null) {
            jtemp2 = this.getWeblisketSession();
        ((void (*)(void *, void *))JR_method(this.newStoreFrontInterface, "setName"))(this.newStoreFrontInterface, jtemp2.getStoreName());
        }
      }
      return this;
   }
   virtual Boolean isValid()
   {
      AbFile jtemp3;
      StringUtil jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean valid;
            valid = true;
            if (((Boolean)((void * (*)(void *))JR_method(this.newStoreFrontInterface, "isValid"))(this.newStoreFrontInterface)) == false) {
                valid = false;
            }
            if (StoreFrontFactory_getInstance1(((JString)((void * (*)(void *))JR_method(this.newStoreFrontInterface, "getName"))(this.newStoreFrontInterface))) != null) {
                valid = false;
            }
            jtemp4 = StringUtil_getInstance();
            jtemp3 = AbFile_createAbFileFromAbPath((AbPath { }).jinit_AbPath_2(this.getStoreViewsPath(), jtemp4.EMPTY_STRING));
            if (jtemp3.isFile()) {
                valid = false;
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
   JString getStoreViewsPath()
   {
      FREEBLISKET_PATH_GLOBALS jtemp6;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(URLGLOBALS_getMainPath());
        jtemp6 = FREEBLISKET_PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp6.XSLPATH);
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.newStoreFrontInterface, "getName"))(this.newStoreFrontInterface)));
        return stringBuffer.toString();
   }
   virtual JString validationInfo()
   {
      AbFile jtemp7;
      StringUtil jtemp8;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            if (((Boolean)((void * (*)(void *))JR_method(this.newStoreFrontInterface, "isValid"))(this.newStoreFrontInterface)) == false) {
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.newStoreFrontInterface, "validationInfo"))(this.newStoreFrontInterface)));
            }
            if (StoreFrontFactory_getInstance1(((JString)((void * (*)(void *))JR_method(this.newStoreFrontInterface, "getName"))(this.newStoreFrontInterface))) != null) {
                stringBuffer.append(JR_lit("Store name already used<br/>"));
            }
            jtemp8 = StringUtil_getInstance();
            jtemp7 = AbFile_createAbFileFromAbPath((AbPath { }).jinit_AbPath_2(this.getStoreViewsPath(), jtemp8.EMPTY_STRING));
            if (jtemp7.isFile()) {
                stringBuffer.append(JR_lit("Store name clashes with template name<br/>"));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.VIEWERROR)) {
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
   virtual JString view()
   {
      ValidationOnlyTempUtil jtemp10;
        jtemp10 = ValidationOnlyTempUtil_getInstance();
        return jtemp10.view(this);
   }
   virtual JObject getTransformInfoInterface()
   {
        return HttpContextView::getTransformInfoInterface();
   }
};


void AddValidationStoreFrontView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


