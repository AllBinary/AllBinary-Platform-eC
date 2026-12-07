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
// package views.business.context
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoInterface"
import "TransformInfoHttp"
import "StringMaker"
import "CommonSeps"
import "GeneratorTransformInfoData"
import "RootTransformInfoData"
import "Document"
import "XmlDocumentHelper"
import "TransformFactory"
import "TransformInterface"
import "TransformTemplateInterface"
import "TransformInfoObjectConfigAndManipulatorFactory"
import "TransformInfoObjectConfigInterface"

public class OverrideObjectConfigRootContextView : HttpStoreComponentView
{
public:
   LogUtil logUtil;

   void jfields_OverrideObjectConfigRootContextView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   OverrideObjectConfigRootContextView jinit_OverrideObjectConfigRootContextView_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_OverrideObjectConfigRootContextView();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, JR_lit("OverrideObjectRootContextView()"));
        }
      }
      return this;
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp2;
      JObject jtemp3;
      JObject jtemp4;
      CommonSeps jtemp5;
      JString jtemp6;
      JObject jtemp7;
      JString jtemp8;
      JObject jtemp9;
      JObject jtemp10;
      JObject jtemp11;
      LogConfigTypeFactory jtemp12;
      TransformInfoObjectConfigAndManipulatorFactory jtemp13;
      JObject jtemp14;
      LogConfigTypeFactory jtemp15;
      JObject jtemp16;
      JObject jtemp17;
      LogConfigTypeFactory jtemp18;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject rootTransformInfoInterface;
            StringMaker stringBuffer;
            JString nameStart;
            Document overrideObjectConfigDocument;
            TransformFactory transformFactory;
            JObject rootComponentInterface;
            JObject transformTemplateInterface;
            JObject componentInterface;
            JObject transformInfoObjectConfigInterface;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
                jtemp3 = this.getTransformInfoInterface();
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(jtemp3, "getName"))(jtemp3)))), this, JR_lit("view()"));
            }
            rootTransformInfoInterface = ((JObject)((TransformInfoHttp { }).jinit_TransformInfoHttp_1(((TransformInfoHttp)(this.getTransformInfoInterface())))));
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp4 = this.getTransformInfoInterface();
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(jtemp4, "getStoreName"))(jtemp4)));
            jtemp5 = CommonSeps_getInstance();
            stringBuffer.append(jtemp5.SPACE);
            nameStart = stringBuffer.toString();
            jtemp7 = this.getTransformInfoInterface();
            jtemp6 = ((JString)((void * (*)(void *))JR_method(jtemp7, "getName"))(jtemp7));
            if (jtemp6.indexOf_1((GeneratorTransformInfoData_jclinit(), GeneratorTransformInfoData_NAME)) > 0) {
                ((void (*)(void *, void *))JR_method(rootTransformInfoInterface, "setName"))(rootTransformInfoInterface, JR_concat(JR_ofString(nameStart), JR_ofString((GeneratorTransformInfoData_jclinit(), GeneratorTransformInfoData_NAME))));
            } else if (jtemp8.indexOf_1((RootTransformInfoData_jclinit(), RootTransformInfoData_NAME)) > 0) {
                ((void (*)(void *, void *))JR_method(rootTransformInfoInterface, "setName"))(rootTransformInfoInterface, JR_concat(JR_ofString(nameStart), JR_ofString((RootTransformInfoData_jclinit(), RootTransformInfoData_NAME))));
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Override Currently Not Supported")));
            }
            jtemp11 = this.getTransformInfoInterface();
            jtemp10 = ((JObject)((void * (*)(void *))JR_method(jtemp11, "getObjectConfigInterface"))(jtemp11));
            overrideObjectConfigDocument = ((Document)((void * (*)(void *))JR_method(jtemp10, "toXmlDoc"))(jtemp10));
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Retrieved OverrideObjectConfig: ")), JR_ofString(XmlDocumentHelper_toString1(overrideObjectConfigDocument))), this, JR_lit("view()"));
            }
            transformFactory = TransformFactory_getInstance();
            rootComponentInterface = transformFactory.getInstance3(this.abeClientInformation, ((JString)((void * (*)(void *))JR_method(rootTransformInfoInterface, "getName"))(rootTransformInfoInterface)), rootTransformInfoInterface);
            transformTemplateInterface = ((JObject)(rootComponentInterface));
            componentInterface = transformFactory.getInstance3(this.abeClientInformation, ((JString)((void * (*)(void *))JR_method(transformTemplateInterface, "getName"))(transformTemplateInterface)), ((JObject)((void * (*)(void *))JR_method(rootComponentInterface, "getTransformInfoInterface"))(rootComponentInterface)));
            jtemp13 = TransformInfoObjectConfigAndManipulatorFactory_getInstance();
            transformInfoObjectConfigInterface = jtemp13.getInstance3(this.abeClientInformation, ((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface)), overrideObjectConfigDocument);
            jtemp14 = ((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface));
            ((void (*)(void *, void *))JR_method(jtemp14, "setObjectConfigInterface"))(jtemp14, transformInfoObjectConfigInterface);
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.VIEW)) {
                jtemp17 = ((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface));
                jtemp16 = ((JObject)((void * (*)(void *))JR_method(jtemp17, "getObjectConfigInterface"))(jtemp17));
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Set OverrideObjectConfig: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(jtemp16, "toString"))(jtemp16)))), this, JR_lit("view()"));
            }
            { JString jreturnValue = ((JString)((void * (*)(void *))JR_method(componentInterface, "view"))(componentInterface)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void OverrideObjectConfigRootContextView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


