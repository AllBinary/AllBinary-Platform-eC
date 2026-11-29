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
// package org.allbinary.logic.visual.transform
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoHttpInterface"
import "TransformInfoEntityBuilder"
import "TransformInfoEntity"
import "TransformInfoInterface"
import "TransformInfoObjectFactory"
import "TransformInterface"
import "AbeClientInformationInterface"
import "TransformInfoData"
import "TransformInfoHttpFactory"
import "StringMaker"
import "HashMap"
import "PageContext"

public class TransformFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_TransformFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   TransformFactory jinit_TransformFactory_0()
   {
      jinit_JObject_0();
      jfields_TransformFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance_3_AbeClientInformationInterfaceStringTransformInfoInterface(JObject abeClientInformation, JString viewName, JObject ownerTransformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      TransformInfoObjectFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject ownerTransformInfoHttpInterface;
            TransformInfoEntity transformInfoEntity;
            JObject transformInfoInterface;
            JObject anyType;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.TAGHELPERFACTORY)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Creating Transform: ")), JR_ofString(viewName)), this, this.commonStrings.GET_INSTANCE);
            }
            ownerTransformInfoHttpInterface = ((JObject)(ownerTransformInfoInterface));
            transformInfoEntity = TransformInfoEntityBuilder_getInstance();
            transformInfoInterface = transformInfoEntity.get_(viewName, ((HashMap)((void * (*)(void *))JR_method(ownerTransformInfoHttpInterface, "getPropertiesHashMap"))(ownerTransformInfoHttpInterface)), ((PageContext)((void * (*)(void *))JR_method(ownerTransformInfoHttpInterface, "getPageContext"))(ownerTransformInfoHttpInterface)));
            if (transformInfoInterface == null) {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("No Such View In DB: ")), JR_ofString(viewName))));
            }
            ((void (*)(void *))JR_method(transformInfoInterface, "setChild"))(transformInfoInterface);
            jtemp2 = TransformInfoObjectFactory_getInstance();
            anyType = jtemp2.getInstance2(abeClientInformation, transformInfoInterface);
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.TAGHELPERFACTORY)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Created Transform: ")), JR_ofString(viewName)), this, this.commonStrings.GET_INSTANCE);
            }
            { JObject jreturnValue = ((JObject)(anyType)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.TAGHELPERFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JObject getInstance_3_AbeClientInformationInterfaceHashMapPageContext(JObject abeClientInformation, HashMap propertiesHashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp5;
      TransformInfoObjectFactory jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
      TransformInfoData jtemp9;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            TransformInfoData transformInfoData;
            TransformInfoEntity transformInfoEntity;
            JObject transformInfoInterface;
            JObject anyType;
            transformInfoData = TransformInfoData_getInstance();
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.TAGHELPERFACTORY)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Creating Transform: ")), JR_ofObject(propertiesHashMap.get_(transformInfoData.NAME))), this, this.commonStrings.GET_INSTANCE);
            }
            transformInfoEntity = TransformInfoEntityBuilder_getInstance();
            transformInfoInterface = transformInfoEntity.get_(((JString)(propertiesHashMap.get_(transformInfoData.NAME))), propertiesHashMap, pageContext);
            if (transformInfoInterface != null) {
                ((void (*)(void *, void *))JR_method(transformInfoInterface, "override"))(transformInfoInterface, propertiesHashMap);
            } else {
                transformInfoInterface = ((JObject)(TransformInfoHttpFactory_getInstance2(propertiesHashMap, pageContext)));
            }
            jtemp6 = TransformInfoObjectFactory_getInstance();
            anyType = jtemp6.getInstance2(abeClientInformation, transformInfoInterface);
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.TAGHELPERFACTORY)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Created Transform: ")), JR_ofObject(propertiesHashMap.get_(transformInfoData.NAME))), this, this.commonStrings.GET_INSTANCE);
            }
            { JObject jreturnValue = ((JObject)(anyType)); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.TAGHELPERFACTORYERROR)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Failed To Get Instance: "));
                jtemp9 = TransformInfoData_getInstance();
                stringBuffer.append(((JString)(propertiesHashMap.get_(jtemp9.NAME))));
                stringBuffer.append(JR_lit("->TransformFactory"));
                this.logUtil.put(stringBuffer.toString(), this, this.commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JObject getInstance2(JObject abeClientInformation, JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp10;
      TransformInfoObjectFactory jtemp11;
      LogConfigTypeFactory jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject anyType;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.TAGHELPERFACTORY)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Creating Transform: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, JR_lit("getInstance(TransformInfoInterface)"));
            }
            jtemp11 = TransformInfoObjectFactory_getInstance();
            anyType = jtemp11.getInstance2(abeClientInformation, transformInfoInterface);
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.TAGHELPERFACTORY)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Created Transform: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, JR_lit("getInstance(TransformInfoInterface)"));
            }
            { JObject jreturnValue = ((JObject)(anyType)); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.TAGHELPERFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(TransformInfoInterface)"), e);
            }
            JR_throw(e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};

TransformFactory TransformFactory_instance;

void TransformFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformFactory_instance = (TransformFactory { }).jinit_TransformFactory_0();
}

TransformFactory TransformFactory_getInstance()
{
        return (TransformFactory_jclinit(), TransformFactory_instance);
}


