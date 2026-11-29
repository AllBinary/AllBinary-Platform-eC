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
import "LogUtil"
import "TransformInfoObjectConfigData"
import "CryptFileReader"
import "TransformInfoObjectConfig"
import "DomDocumentHelper"
import "CommonStrings"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoObjectConfigInterface"
import "TransformInfoInterface"
import "AbPath"

public class TransformInfoObjectConfigNoManipulationFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_TransformInfoObjectConfigNoManipulationFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformInfoObjectConfigNoManipulationFactory jinit_TransformInfoObjectConfigNoManipulationFactory_0()
   {
      jinit_JObject_0();
      jfields_TransformInfoObjectConfigNoManipulationFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance2(JObject transformInfoInterface, AbPath objectConfigFileAbPath)
   {
      CryptFileReader jtemp1;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TransformInfoObjectConfigData transformInfoObjectConfigData;
            JString data;
            transformInfoObjectConfigData = TransformInfoObjectConfigData_getInstance();
            
            jtemp1 = (CryptFileReader { }).jinit_CryptFileReader_2(transformInfoObjectConfigData.UNCRYPTED_EXTENSION, transformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION);
            data = jtemp1.get_(objectConfigFileAbPath);
            { JObject jreturnValue = (TransformInfoObjectConfig { }).jinit_TransformInfoObjectConfig_2(transformInfoInterface, DomDocumentHelper_create_1_String(data)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEWERROR)) {
                this.logUtil.put(JR_lit("Could Not Load Object Config"), this, commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

TransformInfoObjectConfigNoManipulationFactory TransformInfoObjectConfigNoManipulationFactory_instance;

void TransformInfoObjectConfigNoManipulationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformInfoObjectConfigNoManipulationFactory_instance = (TransformInfoObjectConfigNoManipulationFactory { }).jinit_TransformInfoObjectConfigNoManipulationFactory_0();
}

TransformInfoObjectConfigNoManipulationFactory TransformInfoObjectConfigNoManipulationFactory_getInstance()
{
        return (TransformInfoObjectConfigNoManipulationFactory_jclinit(), TransformInfoObjectConfigNoManipulationFactory_instance);
}


