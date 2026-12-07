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
// package org.allbinary.logic.visual.transform.generator
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformFactory"
import "TransformInterface"
import "TransformInfoHttpInterface"
import "InputOutputTypeData"
import "StoreFileGenerator"
import "AbeClientInformationInterface"
import "TransformInfoInterface"
import "TransformInfoDomNode"

public class TransformGeneratorUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_TransformGeneratorUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformGeneratorUtil jinit_TransformGeneratorUtil_0()
   {
      jinit_JObject_0();
      jfields_TransformGeneratorUtil();
      {
      }
      return this;
   }
   virtual void generate_3_AbeClientInformationInterfaceTransformInfoInterfaceTransformInfoInterface(JObject abeClientInformation, JObject transformInfoInterface, JObject ownerTransformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      TransformFactory jtemp2;
      HashMap jtemp3;
      HashMap jtemp4;
      StoreFileGenerator jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject componentInterface;
            JString result;
            JObject httpTransformInfoInterface;
            InputOutputTypeData inputOutputTypeData;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Generating View: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, JR_lit("generate()"));
            }
            jtemp2 = TransformFactory_getInstance();
            componentInterface = jtemp2.getInstance3(abeClientInformation, ((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)), ownerTransformInfoInterface);
            result = ((JString)((void * (*)(void *))JR_method(componentInterface, "view"))(componentInterface));
            httpTransformInfoInterface = ((JObject)(((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface))));
            inputOutputTypeData = InputOutputTypeData_getInstance();
            if (result.indexOf_1(JR_lit("<HTML>")) >= 0) {
                jtemp4 = ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface));
                jtemp4.put(inputOutputTypeData.NAME, inputOutputTypeData.DEFAULT);
            } else {
                jtemp3 = ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface));
                jtemp3.put(inputOutputTypeData.NAME, inputOutputTypeData.DEFAULT_FRAGMENT);
            }
            jtemp5 = (StoreFileGenerator { }).jinit_StoreFileGenerator_1(((JObject)((void * (*)(void *))JR_method(componentInterface, "getTransformInfoInterface"))(componentInterface)));
            jtemp5.process(result);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to generate a view"), this, JR_lit("generate()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void generate_3_AbeClientInformationInterfaceTransformInfoDomNodeTransformInfoInterface(JObject abeClientInformation, TransformInfoDomNode transformInfoDomNode, JObject ownerTransformInfoInterface)
   {
        this.generate_3_AbeClientInformationInterfaceTransformInfoInterfaceTransformInfoInterface(abeClientInformation, transformInfoDomNode.getTransformInfoInterface(), ownerTransformInfoInterface);
   }
};

TransformGeneratorUtil TransformGeneratorUtil_instance;

void TransformGeneratorUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformGeneratorUtil_instance = (TransformGeneratorUtil { }).jinit_TransformGeneratorUtil_0();
}

TransformGeneratorUtil TransformGeneratorUtil_getInstance()
{
        return (TransformGeneratorUtil_jclinit(), TransformGeneratorUtil_instance);
}


