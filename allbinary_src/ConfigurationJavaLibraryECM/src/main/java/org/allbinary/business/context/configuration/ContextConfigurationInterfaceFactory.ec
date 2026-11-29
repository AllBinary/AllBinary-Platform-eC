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
// package org.allbinary.business.context.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ContextConfigurationData"
import "DomSearchHelper"
import "Node"
import "ContextConfigurationView"
import "ContextConfigurationInterface"
import "Document"
import "ContextConfigurationPathUtil"
import "AbPath"
import "CryptFileReader"
import "DomDocumentHelper"

public class ContextConfigurationInterfaceFactory : JObject
{
public:
   ContextConfigurationInterfaceFactory jinit_ContextConfigurationInterfaceFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getInstance_1_Document(Document document)
   {
      ContextConfigurationView jtemp1;
        ContextConfigurationData contextConfigurationData;
        Node contextConfigurationNode;
        contextConfigurationData = ContextConfigurationData_getInstance();
        contextConfigurationNode = DomSearchHelper_getNode(contextConfigurationData.NAME, document.getChildNodes());
        jtemp1 = (ContextConfigurationView { }).jinit_ContextConfigurationView_1_Node(contextConfigurationNode);
        return ((JObject)(jtemp1.getContextConfigurationInterface()));
   }
   virtual JObject getInstance_1_String(JString contextName)
   {
      CryptFileReader jtemp2;
        AbPath abPath;
        ContextConfigurationData contextConfigurationData;
        JString documentString;
        Document document;
        abPath = ContextConfigurationPathUtil_getAbPath(contextName);
        contextConfigurationData = ContextConfigurationData_getInstance();
        jtemp2 = (CryptFileReader { }).jinit_CryptFileReader_2(contextConfigurationData.UNCRYPTED_EXTENSION, contextConfigurationData.ENCRYPTED_EXTENSION);
        documentString = jtemp2.get_(abPath);
        document = DomDocumentHelper_create_1_String(documentString);
        return ContextConfigurationInterfaceFactory_getInstance_1_Document(document);
   }
};

ContextConfigurationInterfaceFactory ContextConfigurationInterfaceFactory_instance;

void ContextConfigurationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ContextConfigurationInterfaceFactory_instance = (ContextConfigurationInterfaceFactory { }).jinit_ContextConfigurationInterfaceFactory_0();
}

ContextConfigurationInterfaceFactory ContextConfigurationInterfaceFactory_getInstance()
{
        return (ContextConfigurationInterfaceFactory_jclinit(), ContextConfigurationInterfaceFactory_instance);
}


