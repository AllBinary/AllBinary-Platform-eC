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
import "TransformInfoInterface"
import "StoreThemeCategoryFactory"
import "CategoryFactoryInterface"
import "CategoryLoaderFactory"
import "CategoryLoaderInterface"
import "StoreThemeCategoryInterface"
import "CategoryInterface"
import "StoreThemeCategoryPathValidationView"
import "DomNodeInterface"
import "DomDocumentHelper"
import "Document"
import "XmlDocumentHelper"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Node"

public class EditThemeValidationView : ThemeCustomizerView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || ThemeCustomizerView::jimplements(jname);
   }

   void jfields_EditThemeValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   EditThemeValidationView jinit_EditThemeValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_ThemeCustomizerView_1(transformInfoInterface);
        jfields_EditThemeValidationView();
      }
      return this;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp1;
      JObject jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean isValid;
            JObject categoryFactoryInterface;
            JObject categoryLoaderInterface;
            JObject rootStoreThemeCategoryInterface;
            JObject storeThemeCategoryInterface;
            JObject domNodeInterface;
            Document document;
            JString documentString;
            isValid = true;
            categoryFactoryInterface = (StoreThemeCategoryFactory { }).jinit_StoreThemeCategoryFactory_1(this.getTransformInfoInterface());
            categoryLoaderInterface = CategoryLoaderFactory_getInstance1(categoryFactoryInterface);
            rootStoreThemeCategoryInterface = ((JObject)(((JObject)((void * (*)(void *))JR_method(categoryFactoryInterface, "getRootInstance_0"))(categoryFactoryInterface))));
            storeThemeCategoryInterface = ((JObject)(((JObject)((void * (*)(void *, void *))JR_method(categoryLoaderInterface, "getAll"))(categoryLoaderInterface, ((JObject)(rootStoreThemeCategoryInterface))))));
            this.validationInterface = (StoreThemeCategoryPathValidationView { }).jinit_StoreThemeCategoryPathValidationView_1(((JObject)(storeThemeCategoryInterface)));
            isValid = ((Boolean)((void * (*)(void *))JR_method(this.validationInterface, "isValid"))(this.validationInterface));
            domNodeInterface = ((JObject)(this.validationInterface));
            document = DomDocumentHelper_create_0();
            document.appendChild(((Node)((void * (*)(void *, void *))JR_method(domNodeInterface, "toXmlNode"))(domNodeInterface, document)));
            documentString = XmlDocumentHelper_toString1(document);
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEWERROR)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Setting Data: ")), JR_ofString(documentString)), this, this.commonStrings.CONSTRUCTOR);
            }
            jtemp2 = this.getTransformInfoInterface();
            ((void (*)(void *, void *))JR_method(jtemp2, "setData"))(jtemp2, documentString);
            { Boolean jreturnValue = isValid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEWERROR)) {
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
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.validationInterface, "validationInfo"))(this.validationInterface)));
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEWERROR)) {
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
        return ThemeCustomizerView::getTransformInfoInterface();
   }
};


void EditThemeValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


