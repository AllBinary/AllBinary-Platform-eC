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
// package views.business.context.modules.storefront.customizer.template
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "ValidationComponentInterface"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "RequestParams"
import "HashMap"
import "TransformInfoData"
import "TransformInfoInterface"
import "StringValidationUtil"
import "NoTemplateTransformInfoObjectConfig"
import "BasicArrayList"
import "StringMaker"
import "TransformInfo"
import "TransformFactory"
import "TransformInterface"
import "InsertTemplateCustomizerTransformInfoObjectConfig"
import "CommonSeps"
import "TransformInfosData"
import "GeneratorTransformInfoData"
import "TransformInfoEntityBuilder"
import "Document"
import "Node"
import "ValidationOnlyTempUtil"

//Sets Template Type
public class InsertCustomizerValidationView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   JString viewName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_InsertCustomizerValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InsertCustomizerValidationView jinit_InsertCustomizerValidationView_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      RequestParams jtemp2;
      TransformInfoData jtemp3;
      {
        HashMap requestHashMap;
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_InsertCustomizerValidationView();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, this.commonStrings.CONSTRUCTOR);
        }
        jtemp2 = (RequestParams { }).jinit_RequestParams_1_PageContext(this.getPageContext());
        requestHashMap = jtemp2.toHashMap();
        jtemp3 = TransformInfoData_getInstance();
        this.viewName = ((JString)(requestHashMap.get_(jtemp3.NAME)));
      }
      return this;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp4;
      StringValidationUtil jtemp5;
      JObject jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
      TransformFactory jtemp10;
      JObject jtemp13;
      LogConfigTypeFactory jtemp14;
      LogConfigTypeFactory jtemp15;
      TransformInfoEntity jtemp18;
      LogConfigTypeFactory jtemp19;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean isValid;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
                this.logUtil.putF(JR_lit("Started Validation"), this, this.commonStrings.IS_VALID);
            }
            isValid = true;
            jtemp5 = StringValidationUtil_getInstance();
            if (jtemp5.isEmpty(this.viewName)) {
                isValid = false;
            } else {
                NoTemplateTransformInfoObjectConfig objectConfig;
                BasicArrayList componentVector;
                int size;
                jtemp7 = this.getTransformInfoInterface();
                
                objectConfig = (NoTemplateTransformInfoObjectConfig { }).jinit_NoTemplateTransformInfoObjectConfig_2(this.getTransformInfoInterface(), ((Document)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(jtemp7, "getObjectConfigInterface"))(jtemp7)), "toXmlDoc"))(((JObject)((void * (*)(void *))JR_method(jtemp7, "getObjectConfigInterface"))(jtemp7)))));
                componentVector = objectConfig.getGroupTransforms();
                size = componentVector.size();
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEW)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("Pointing "));
                    stringBuffer.appendint(componentVector.size());
                    stringBuffer.append(JR_lit(" Components"));
                    this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
                }
                { int index; for (index = 0; index < size; index++) {
                    TransformInfo transformInfo;
                    JString transformInfoName;
                    JObject componentInterface;
                    InsertTemplateCustomizerTransformInfoObjectConfig templateViewObjectConfig;
                    JString storeName;
                    int endIndex;
                    JString storePrepend;
                    JString viewNamePostfix;
                    StringMaker newViewNameStringBuffer;
                    CommonSeps commonSeps;
                    TransformInfosData transformInfosData;
                    JString newViewName;
                    HashMap updatedTransformInfoHashMap;
                    transformInfo = ((TransformInfo)(componentVector.get_(index)));
                    transformInfoName = transformInfo.getName();
                    jtemp9 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.VIEW)) {
                        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Setting Template Component with ViewName: ")), JR_ofString(transformInfoName)), this, this.commonStrings.IS_VALID);
                    }
                    jtemp10 = TransformFactory_getInstance();
                    componentInterface = jtemp10.getInstance3(this.abeClientInformation, transformInfoName, this.getTransformInfoInterface());
                    
                    
                    templateViewObjectConfig = (InsertTemplateCustomizerTransformInfoObjectConfig { }).jinit_InsertTemplateCustomizerTransformInfoObjectConfig_2(((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface)), ((Document)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface)), "getObjectConfigInterface"))(((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface)))), "toXmlDoc"))(((JObject)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface)), "getObjectConfigInterface"))(((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface)))))));
                    jtemp13 = this.getTransformInfoInterface();
                    storeName = ((JString)((void * (*)(void *))JR_method(jtemp13, "getStoreName"))(jtemp13));
                    endIndex = this.viewName.indexOf_1(storeName) + storeName.length();
                    storePrepend = this.viewName.substring_2(0, endIndex);
                    viewNamePostfix = this.viewName.substring_2(endIndex, this.viewName.length());
                    newViewNameStringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    newViewNameStringBuffer.append(storePrepend);
                    commonSeps = CommonSeps_getInstance();
                    transformInfosData = TransformInfosData_getInstance();
                    if (transformInfoName.indexOf_1(transformInfosData.SMALL_PREVIEW) >= 0) {
                        newViewNameStringBuffer.append(commonSeps.SPACE);
                        newViewNameStringBuffer.append(transformInfosData.SMALL_PREVIEW);
                    } else if (transformInfoName.indexOf_1(transformInfosData.PREVIEW) >= 0) {
                        newViewNameStringBuffer.append(commonSeps.SPACE);
                        newViewNameStringBuffer.append(transformInfosData.PREVIEW);
                    }
                    newViewNameStringBuffer.append(commonSeps.SPACE);
                    newViewNameStringBuffer.append(viewNamePostfix);
                    if (transformInfoName.indexOf_1((GeneratorTransformInfoData_jclinit(), GeneratorTransformInfoData_NAME)) >= 0) {
                        newViewNameStringBuffer.append(commonSeps.SPACE);
                        newViewNameStringBuffer.append((GeneratorTransformInfoData_jclinit(), GeneratorTransformInfoData_NAME));
                    }
                    newViewName = newViewNameStringBuffer.toString();
                    jtemp14 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.VIEW)) {
                        StringMaker stringBuffer;
                        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                        stringBuffer.append(JR_lit("Template Component: "));
                        stringBuffer.append(transformInfoName);
                        stringBuffer.append(JR_lit("\n Now Pointing To View Name: "));
                        stringBuffer.append(newViewName);
                        this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
                    }
                    templateViewObjectConfig.set_(newViewName);
                    jtemp15 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.VIEW)) {
                        StringMaker stringBuffer;
                        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                        stringBuffer.append(JR_lit("Template Component: "));
                        stringBuffer.append(transformInfoName);
                        stringBuffer.append(JR_lit("\n with ObjectConfig: "));
                        stringBuffer.append(templateViewObjectConfig.toString());
                        this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
                    }
                    
                    ((void (*)(void *, void *))JR_method(((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface)), "setObjectConfigInterface"))(((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface)), templateViewObjectConfig);
                    
                    updatedTransformInfoHashMap = ((HashMap)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface)), "toHashMap"))(((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface))));
                    jtemp18 = TransformInfoEntityBuilder_getInstance();
                    jtemp18.update(updatedTransformInfoHashMap);
                } }
            }
            { Boolean jreturnValue = isValid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.VIEWERROR)) {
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
      LogConfigTypeFactory jtemp20;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Error: Template Name Is Empty."));
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp20 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.VIEWERROR)) {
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
      ValidationOnlyTempUtil jtemp21;
        jtemp21 = ValidationOnlyTempUtil_getInstance();
        return jtemp21.view(this);
   }
   virtual JObject getTransformInfoInterface()
   {
        return HttpStoreComponentView::getTransformInfoInterface();
   }
};


void InsertCustomizerValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


