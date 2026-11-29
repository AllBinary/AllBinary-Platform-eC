/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "TransformInfoObjectConfigAndManipulatorFactoryInterface"
import "CommonStrings"
import "TransformInfoObjectConfigInterface"
import "AbeClientInformationInterface"
import "TransformInfoInterface"
import "AbPath"
import "Document"

public class TransformInfoObjectConfigAndManipulatorFactoryBase : JObject
{
public:
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInfoObjectConfigAndManipulatorFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_TransformInfoObjectConfigAndManipulatorFactoryBase()
   {
    this.commonStrings = CommonStrings_getInstance();
   }

   TransformInfoObjectConfigAndManipulatorFactoryBase jinit_TransformInfoObjectConfigAndManipulatorFactoryBase_0()
   {
      jinit_JObject_0();
      jfields_TransformInfoObjectConfigAndManipulatorFactoryBase();
      return this;
   }
   virtual JObject getInstance_3_AbeClientInformationInterfaceTransformInfoInterfaceAbPath(JObject abeClientInformation, JObject transformInfoInterface, AbPath objectConfigFileAbPath)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getInstance2(JObject abeClientInformation, JObject transformInfoInterface)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getInstance_3_AbeClientInformationInterfaceTransformInfoInterfaceDocument(JObject abeClientInformation, JObject transformInfoInterface, Document document)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void TransformInfoObjectConfigAndManipulatorFactoryBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


