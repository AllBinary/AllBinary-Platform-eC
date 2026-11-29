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
// package org.allbinary.logic.visual.transform.info.objectConfig
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformInfoObjectConfigAndManipulatorFactoryBase"
import "LogUtil"
import "CryptFileReader"
import "TransformInfoObjectConfigData"
import "DomDocumentHelper"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoObjectConfigInterface"
import "AbeClientInformationInterface"
import "TransformInfoInterface"
import "AbPath"
import "StringValidationUtil"
import "TransformInfoObjectConfig"
import "GenericStoreTransformInfoObjectConfig"
import "Document"

public class TransformInfoObjectConfigAndManipulatorFactory : TransformInfoObjectConfigAndManipulatorFactoryBase
{
public:
   LogUtil logUtil;

   void jfields_TransformInfoObjectConfigAndManipulatorFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformInfoObjectConfigAndManipulatorFactory jinit_TransformInfoObjectConfigAndManipulatorFactory_0()
   {
      jinit_TransformInfoObjectConfigAndManipulatorFactoryBase_0();
      jfields_TransformInfoObjectConfigAndManipulatorFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance_3_AbeClientInformationInterfaceTransformInfoInterfaceAbPath(JObject abeClientInformation, JObject transformInfoInterface, AbPath objectConfigFileAbPath)
   {
      CryptFileReader jtemp1;
      TransformInfoObjectConfigData jtemp2;
      TransformInfoObjectConfigData jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString data;
            jtemp2 = TransformInfoObjectConfigData_getInstance();
            jtemp3 = TransformInfoObjectConfigData_getInstance();
            jtemp1 = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp2.UNCRYPTED_EXTENSION, jtemp3.ENCRYPTED_EXTENSION);
            data = jtemp1.get_(objectConfigFileAbPath);
            { JObject jreturnValue = TransformInfoObjectConfigAndManipulatorFactory_getInstance_3_AbeClientInformationInterfaceTransformInfoInterfaceDocument(abeClientInformation, transformInfoInterface, DomDocumentHelper_create_1_String(data)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEWERROR)) {
                this.logUtil.put(JR_lit("Could Not Load Object Config"), TransformInfoObjectConfigAndManipulatorFactory_getInstance(), this.commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JObject getInstance2(JObject abeClientInformation, JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringValidationUtil stringValidationUtil;
            stringValidationUtil = StringValidationUtil_getInstance();
            if (transformInfoInterface != null && !stringValidationUtil.isEmpty(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getStoreName"))(transformInfoInterface)))) {
                { JObject jreturnValue = ((JObject)((GenericStoreTransformInfoObjectConfig { }).jinit_GenericStoreTransformInfoObjectConfig_2(abeClientInformation, transformInfoInterface))); JR_pop(&jtry2); return jreturnValue; }
            } else {
                { JObject jreturnValue = ((JObject)((TransformInfoObjectConfig { }).jinit_TransformInfoObjectConfig_1(transformInfoInterface))); JR_pop(&jtry2); return jreturnValue; }
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed To Get Instance: ");
            if (transformInfoInterface != null) {
                error = JR_concat(JR_ofString(error), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface))));
            }
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.TAGHELPERFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory_getInstance(), this.commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JObject getInstance_3_AbeClientInformationInterfaceTransformInfoInterfaceDocument(JObject abeClientInformation, JObject transformInfoInterface, Document document)
   {
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            StringValidationUtil stringValidationUtil;
            stringValidationUtil = StringValidationUtil_getInstance();
            if (transformInfoInterface != null && !stringValidationUtil.isEmpty(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getStoreName"))(transformInfoInterface)))) {
                { JObject jreturnValue = ((JObject)((GenericStoreTransformInfoObjectConfig { }).jinit_GenericStoreTransformInfoObjectConfig_3(abeClientInformation, transformInfoInterface, document))); JR_pop(&jtry3); return jreturnValue; }
            } else {
                { JObject jreturnValue = ((JObject)((TransformInfoObjectConfig { }).jinit_TransformInfoObjectConfig_2(transformInfoInterface, document))); JR_pop(&jtry3); return jreturnValue; }
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed To Get Instance: ");
            if (transformInfoInterface != null) {
                error = JR_concat(JR_ofString(error), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface))));
            }
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.TAGHELPERFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory_getInstance(), JR_lit("getInstance(document)"), e);
            }
            JR_throw(e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};

TransformInfoObjectConfigAndManipulatorFactory TransformInfoObjectConfigAndManipulatorFactory_instance;

void TransformInfoObjectConfigAndManipulatorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformInfoObjectConfigAndManipulatorFactory_instance = (TransformInfoObjectConfigAndManipulatorFactory { }).jinit_TransformInfoObjectConfigAndManipulatorFactory_0();
}

TransformInfoObjectConfigAndManipulatorFactory TransformInfoObjectConfigAndManipulatorFactory_getInstance()
{
        return (TransformInfoObjectConfigAndManipulatorFactory_jclinit(), TransformInfoObjectConfigAndManipulatorFactory_instance);
}


