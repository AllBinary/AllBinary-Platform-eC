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
// package org.allbinary.logic.visual.transform.info.objectConfig.generator
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformInfoObjectConfigGeneratorFactoryInterface"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "InputOutputTypeData"
import "StoreFileGenerator"
import "BasicGenerator"
import "TransformInfoObjectConfigGenerator"
import "TransformInfoInterface"

public class TransformInfoObjectConfigGeneratorFactory : JObject
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInfoObjectConfigGeneratorFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_TransformInfoObjectConfigGeneratorFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformInfoObjectConfigGeneratorFactory jinit_TransformInfoObjectConfigGeneratorFactory_0()
   {
      jinit_JObject_0();
      jfields_TransformInfoObjectConfigGeneratorFactory();
      {
      }
      return this;
   }
   virtual TransformInfoObjectConfigGenerator getInstance1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp2;
      InputOutputTypeData jtemp3;
      InputOutputTypeData jtemp4;
        JString type;
        
        type = ((JString)(((JString)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(transformInfoInterface, "getObjectConfigInterface"))(transformInfoInterface)), "getOutputTypeName"))(((JObject)((void * (*)(void *))JR_method(transformInfoInterface, "getObjectConfigInterface"))(transformInfoInterface))))));
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Generating Instance for type: ")), JR_ofString(type)), this, commonStrings.GET_INSTANCE);
        }
        jtemp3 = InputOutputTypeData_getInstance();
        if (type == null || type.compareTo(jtemp3.RESPONSE) == 0 || ((bool (*)(void *))JR_method(transformInfoInterface, "isChild"))(transformInfoInterface)) {
            return (BasicGenerator { }).jinit_BasicGenerator_0();
        } else if (type.compareTo(jtemp4.FILE) == 0) {
            return (StoreFileGenerator { }).jinit_StoreFileGenerator_1(transformInfoInterface);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Such TransformInfoObjectConfigGenerator Type")));
        }
   }
};

TransformInfoObjectConfigGeneratorFactory TransformInfoObjectConfigGeneratorFactory_instance;

void TransformInfoObjectConfigGeneratorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformInfoObjectConfigGeneratorFactory_instance = (TransformInfoObjectConfigGeneratorFactory { }).jinit_TransformInfoObjectConfigGeneratorFactory_0();
}

TransformInfoObjectConfigGeneratorFactory TransformInfoObjectConfigGeneratorFactory_getInstance()
{
        return (TransformInfoObjectConfigGeneratorFactory_jclinit(), TransformInfoObjectConfigGeneratorFactory_instance);
}


