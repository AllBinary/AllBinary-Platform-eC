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
// package org.allbinary.business.user.modules.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomDocumentMappingInterface"
import "UserConfigurationInterface"
import "DomDocumentHelper"
import "Document"
import "UserConfigurationView"
import "Node"
import "XmlDocumentHelper"

public class UserConfigurationDomDocumentMapping : JObject
{
public:
   JObject userConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomDocumentMappingInterface") || JObject::jimplements(jname);
   }
   UserConfigurationDomDocumentMapping jinit_UserConfigurationDomDocumentMapping_1(JObject userConfigurationInterface)
   {
      jinit_JObject_0();
      {
        this.userConfigurationInterface = userConfigurationInterface;
      }
      return this;
   }
   virtual Document toXmlDoc()
   {
      UserConfigurationView jtemp1;
        Document document;
        Node node;
        document = DomDocumentHelper_create_0();
        jtemp1 = (UserConfigurationView { }).jinit_UserConfigurationView_1_UserConfigurationInterface(this.userConfigurationInterface);
        node = jtemp1.toXmlNode(document);
        document.appendChild(node);
        return document;
   }
   virtual JString toDomDocumentString()
   {
        return XmlDocumentHelper_toString1(this.toXmlDoc());
   }
};


void UserConfigurationDomDocumentMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


