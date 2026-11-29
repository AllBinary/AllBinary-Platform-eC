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
import "DomDocumentMappingInterface"
import "ContextConfigurationInterface"
import "DomDocumentHelper"
import "Document"
import "ContextConfigurationView"
import "Node"
import "XmlDocumentHelper"

public class ContextConfigurationDomDocumentMapping : JObject
{
public:
   JObject contextConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomDocumentMappingInterface") || JObject::jimplements(jname);
   }
   ContextConfigurationDomDocumentMapping jinit_ContextConfigurationDomDocumentMapping_1(JObject contextConfigurationInterface)
   {
      jinit_JObject_0();
      {
        this.contextConfigurationInterface = contextConfigurationInterface;
      }
      return this;
   }
   virtual Document toXmlDoc()
   {
      ContextConfigurationView jtemp1;
        Document document;
        Node node;
        document = DomDocumentHelper_create_0();
        jtemp1 = (ContextConfigurationView { }).jinit_ContextConfigurationView_1_ContextConfigurationInterface(this.contextConfigurationInterface);
        node = jtemp1.toXmlNode(document);
        document.appendChild(node);
        return document;
   }
   virtual JString toDomDocumentString()
   {
        return XmlDocumentHelper_toString1(this.toXmlDoc());
   }
};


void ContextConfigurationDomDocumentMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


