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
import "GenericStoreTransformInfoObjectConfig"
import "AbeClientInformationInterface"
import "TransformInfoInterface"
import "Document"

public class OverrideStoreTransformInfoObjectConfig : GenericStoreTransformInfoObjectConfig
{
public:
   OverrideStoreTransformInfoObjectConfig jinit_OverrideStoreTransformInfoObjectConfig_2(JObject abeClientInformation, JObject transformInfoInterface)
   {
      {
        jinit_GenericStoreTransformInfoObjectConfig_2(abeClientInformation, transformInfoInterface);
      }
      return this;
   }
   OverrideStoreTransformInfoObjectConfig jinit_OverrideStoreTransformInfoObjectConfig_3(JObject abeClientInformation, JObject transformInfoInterface, Document document)
   {
      {
        jinit_GenericStoreTransformInfoObjectConfig_3(abeClientInformation, transformInfoInterface, document);
        this.setDocument(this.generate_1(this.toXmlDoc()));
      }
      return this;
   }
   OverrideStoreTransformInfoObjectConfig jinit_OverrideStoreTransformInfoObjectConfig_4(JObject abeClientInformation, JObject transformInfoInterface, JString name, JString type)
   {
      {
        jinit_GenericStoreTransformInfoObjectConfig_4(abeClientInformation, transformInfoInterface, name, type);
        this.setDocument(this.generate_1(this.toXmlDoc()));
      }
      return this;
   }
   virtual Document generate_1(Document objectConfigDocument)
   {
        Document newObjectConfigDocument;
        newObjectConfigDocument = GenericStoreTransformInfoObjectConfig::generate_1(objectConfigDocument);
        return newObjectConfigDocument;
   }
};


void OverrideStoreTransformInfoObjectConfig_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


