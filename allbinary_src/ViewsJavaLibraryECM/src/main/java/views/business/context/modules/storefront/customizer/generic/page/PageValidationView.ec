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
// package views.business.context.modules.storefront.customizer.generic.page
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PageView"
import "ValidationComponentInterface"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoInterface"
import "TransformInfoEntityBuilder"
import "TransformInfoEntity"
import "TransformInfoObjectConfigInterface"
import "BasicArrayList"
import "TransformInfo"
import "StringMaker"
import "TransformInfoHttpInterface"
import "StdUtil"
import "HashMap"
import "TitleData"
import "PageValidation"
import "DomDocumentHelper"
import "Document"
import "XmlDocumentHelper"
import "CustomizerUtil"
import "Node"

public class PageValidationView : PageView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || PageView::jimplements(jname);
   }

   void jfields_PageValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PageValidationView jinit_PageValidationView_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_PageView_1(transformInfoInterface);
        jfields_PageValidationView();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, JR_lit("PageViewValidation()"));
        }
      }
      return this;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp2;
      JObject jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
      JObject jtemp6;
      LogConfigTypeFactory jtemp7;
      JObject jtemp8;
      StdUtil jtemp9;
      JString jtemp10;
      JString jtemp11;
      JObject jtemp12;
      TitleData jtemp13;
      JObject jtemp14;
      TitleData jtemp15;
      JObject jtemp16;
      LogConfigTypeFactory jtemp17;
      AbPath jtemp18;
      CustomizerUtil jtemp19;
      LogConfigTypeFactory jtemp20;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean isValid;
            TransformInfoEntity transformInfoEntityInterface;
            JObject pageObjectConfigInterface;
            BasicArrayList allViewsToBeModifiedVector;
            int size;
            isValid = true;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            transformInfoEntityInterface = TransformInfoEntityBuilder_getInstance();
            jtemp3 = this.getTransformInfoInterface();
            pageObjectConfigInterface = ((JObject)((void * (*)(void *))JR_method(jtemp3, "getObjectConfigInterface"))(jtemp3));
            allViewsToBeModifiedVector = ((BasicArrayList)((void * (*)(void *))JR_method(pageObjectConfigInterface, "getGroupTransforms"))(pageObjectConfigInterface));
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Views To Be Modified: ")), JR_ofInt(allViewsToBeModifiedVector.size())), this, JR_lit("get(transformInfoInterface)"));
            }
            size = allViewsToBeModifiedVector.size();
            { int index; for (index = 0; index < size; index++) {
                TransformInfo transformInfoInterface;
                JString viewNameOfViewToBeModified;
                JObject httpTransformInfoInterface;
                JObject specifiedTransformInfoInterface;
                HashMap hashMap;
                JString title;
                PageValidation pageValidation;
                transformInfoInterface = ((TransformInfo)(allViewsToBeModifiedVector.get_(index)));
                viewNameOfViewToBeModified = transformInfoInterface.getName();
                jtemp5 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    jtemp6 = this.getTransformInfoInterface();
                    stringBuffer.append(((JString)((void * (*)(void *))JR_method(jtemp6, "getName"))(jtemp6)));
                    stringBuffer.append(JR_lit(" is modifying view: "));
                    stringBuffer.append(viewNameOfViewToBeModified);
                    this.logUtil.putF(stringBuffer.toString(), this, JR_lit("insert()"));
                }
                httpTransformInfoInterface = ((JObject)(this.getTransformInfoInterface()));
                specifiedTransformInfoInterface = transformInfoEntityInterface.get_(viewNameOfViewToBeModified, ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface)), ((PageContext)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPageContext"))(httpTransformInfoInterface)));
                jtemp7 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEW)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    jtemp8 = this.getTransformInfoInterface();
                    stringBuffer.append(((JString)((void * (*)(void *))JR_method(jtemp8, "getName"))(jtemp8)));
                    stringBuffer.append(JR_lit(" is adding data to view: "));
                    stringBuffer.append(viewNameOfViewToBeModified);
                    this.logUtil.putF(stringBuffer.toString(), this, JR_lit("insert()"));
                }
                jtemp9 = StdUtil_getInstance();
                hashMap = jtemp9.createHashMap();
                jtemp12 = this.getTransformInfoInterface();
                jtemp11 = ((JString)((void * (*)(void *))JR_method(jtemp12, "getStoreName"))(jtemp12));
                jtemp10 = ((JString)((void * (*)(void *))JR_method(specifiedTransformInfoInterface, "getName"))(specifiedTransformInfoInterface));
                title = jtemp10.substring_1(jtemp11.length());
                if (title.compareTo(JR_lit("index")) == 0) {
                    jtemp16 = this.getTransformInfoInterface();
                    jtemp15 = TitleData_getInstance();
                    hashMap.put(jtemp15.TEXT, JR_concat(JR_ofString(((JString)((void * (*)(void *))JR_method(jtemp16, "getStoreName"))(jtemp16))), JR_ofString(JR_lit(" - Home Page"))));
                } else {
                    jtemp14 = this.getTransformInfoInterface();
                    jtemp13 = TitleData_getInstance();
                    hashMap.put(jtemp13.TEXT, JR_concat(JR_ofString(JR_concat(JR_ofString(((JString)((void * (*)(void *))JR_method(jtemp14, "getStoreName"))(jtemp14))), JR_ofString(JR_lit(" -")))), JR_ofString(title)));
                }
                pageValidation = (PageValidation { }).jinit_PageValidation_1_HashMap(hashMap);
                if (pageValidation.isValid() == false) {
                    isValid = false;
                }
                if (isValid == true) {
                    Document document;
                    JString documentString;
                    document = DomDocumentHelper_create_0();
                    document.appendChild(pageValidation.toXmlNode(document));
                    documentString = XmlDocumentHelper_toString1(document);
                    jtemp17 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.VIEW)) {
                        StringMaker stringBuffer;
                        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                        stringBuffer.append(viewNameOfViewToBeModified);
                        stringBuffer.append(JR_lit(" is changing data in "));
                        jtemp18 = ((AbPath)((void * (*)(void *))JR_method(specifiedTransformInfoInterface, "getDataFilePath"))(specifiedTransformInfoInterface));
                        stringBuffer.append(jtemp18.toString());
                        stringBuffer.append(JR_lit(" to the following data:\n"));
                        stringBuffer.append(documentString);
                        this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
                    }
                    jtemp19 = CustomizerUtil_getInstance();
                    jtemp19.write(specifiedTransformInfoInterface, documentString);
                }
            } }
            { Boolean jreturnValue = isValid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp20 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.VIEWERROR)) {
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
      JObject jtemp21;
      StdUtil jtemp22;
      JString jtemp23;
      JString jtemp24;
      JObject jtemp25;
      TitleData jtemp26;
      JObject jtemp27;
      TitleData jtemp28;
      JObject jtemp29;
      LogConfigTypeFactory jtemp30;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            TransformInfoEntity transformInfoEntityInterface;
            JObject objectConfig;
            JObject httpTransformInfoInterface;
            BasicArrayList allViewsToBeModifiedVector;
            int size;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            transformInfoEntityInterface = TransformInfoEntityBuilder_getInstance();
            jtemp21 = this.getTransformInfoInterface();
            objectConfig = ((JObject)((void * (*)(void *))JR_method(jtemp21, "getObjectConfigInterface"))(jtemp21));
            httpTransformInfoInterface = ((JObject)(this.getTransformInfoInterface()));
            allViewsToBeModifiedVector = ((BasicArrayList)((void * (*)(void *))JR_method(objectConfig, "getGroupTransforms"))(objectConfig));
            size = allViewsToBeModifiedVector.size();
            { int index; for (index = 0; index < size; index++) {
                TransformInfo transformInfoInterface;
                JString viewNameOfViewToBeModified;
                JObject specifiedTransformInfoInterface;
                HashMap hashMap;
                JString title;
                PageValidation pageValidation;
                transformInfoInterface = ((TransformInfo)(allViewsToBeModifiedVector.get_(index)));
                viewNameOfViewToBeModified = transformInfoInterface.getName();
                specifiedTransformInfoInterface = transformInfoEntityInterface.get_(viewNameOfViewToBeModified, ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface)), ((PageContext)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPageContext"))(httpTransformInfoInterface)));
                jtemp22 = StdUtil_getInstance();
                hashMap = jtemp22.createHashMap();
                jtemp25 = this.getTransformInfoInterface();
                jtemp24 = ((JString)((void * (*)(void *))JR_method(jtemp25, "getStoreName"))(jtemp25));
                jtemp23 = ((JString)((void * (*)(void *))JR_method(specifiedTransformInfoInterface, "getName"))(specifiedTransformInfoInterface));
                title = jtemp23.substring_1(jtemp24.length());
                if (title.compareTo(JR_lit("index")) == 0) {
                    jtemp29 = this.getTransformInfoInterface();
                    jtemp28 = TitleData_getInstance();
                    hashMap.put(jtemp28.TEXT, JR_concat(JR_ofString(((JString)((void * (*)(void *))JR_method(jtemp29, "getStoreName"))(jtemp29))), JR_ofString(JR_lit(" - Home Page"))));
                } else {
                    jtemp27 = this.getTransformInfoInterface();
                    jtemp26 = TitleData_getInstance();
                    hashMap.put(jtemp26.TEXT, JR_concat(JR_ofString(JR_concat(JR_ofString(((JString)((void * (*)(void *))JR_method(jtemp27, "getStoreName"))(jtemp27))), JR_ofString(JR_lit(" -")))), JR_ofString(title)));
                }
                pageValidation = (PageValidation { }).jinit_PageValidation_1_HashMap(hashMap);
                if (pageValidation.isValid() == false) {
                    stringBuffer.append(JR_concat(JR_ofString(JR_lit("TransformInfo Name for PageValidation:")), JR_ofString(((JString)((void * (*)(void *))JR_method(specifiedTransformInfoInterface, "getName"))(specifiedTransformInfoInterface)))));
                    stringBuffer.append(JR_concat(JR_ofString(JR_lit("PageValidation:")), JR_ofObject(hashMap)));
                    stringBuffer.append(JR_concat(JR_ofString(JR_lit("PageValidation Info:")), JR_ofObject(pageValidation.validationInfo())));
                }
            } }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp30 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp30.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("An auto generated page name was invalid.");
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
        return PageView::getTransformInfoInterface();
   }
};


void PageValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


