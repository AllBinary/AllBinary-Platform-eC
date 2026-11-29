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
import "DomNodeInterface"
import "ContextConfigurationInterface"
import "NodeList"
import "ContextConfiguration"
import "DomSearchHelper"
import "EmailServerConfigurationData"
import "Node"
import "EmailServerConfigurationView"
import "EmailServerConfigurationInterface"
import "ContextConfigurationData"
import "Document"

public class ContextConfigurationView : JObject
{
public:
   JObject contextConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   ContextConfigurationView jinit_ContextConfigurationView_1_Node(Node node)
   {
      jinit_JObject_0();
      {
        NodeList childNodeList;
        Node emailConfigurationNode;
        EmailServerConfigurationView emailServerConfigurationView;
        childNodeList = node.getChildNodes();
        this.contextConfigurationInterface = (ContextConfiguration { }).jinit_ContextConfiguration_0();
        emailConfigurationNode = DomSearchHelper_getNode((EmailServerConfigurationData_jclinit(), EmailServerConfigurationData_NAME), childNodeList);
        emailServerConfigurationView = (EmailServerConfigurationView { }).jinit_EmailServerConfigurationView_1_Node(emailConfigurationNode);
        ((void (*)(void *, void *))JR_method(this.contextConfigurationInterface, "setEmailServerConfigurationInterface"))(this.contextConfigurationInterface, ((JObject)(emailServerConfigurationView.getEmailConfigurationInterface())));
      }
      return this;
   }
   ContextConfigurationView jinit_ContextConfigurationView_1_ContextConfigurationInterface(JObject contextConfigurationInterface)
   {
      jinit_JObject_0();
      {
        this.contextConfigurationInterface = contextConfigurationInterface;
      }
      return this;
   }
   virtual JObject getContextConfigurationInterface()
   {
        return this.contextConfigurationInterface;
   }
   virtual Node toXmlNode(Document document)
   {
      ContextConfigurationData jtemp1;
      JObject jtemp2;
        Node node;
        EmailServerConfigurationView emailServerConfigurationView;
        jtemp1 = ContextConfigurationData_getInstance();
        node = document.createElement(jtemp1.NAME);
        jtemp2 = this.getContextConfigurationInterface();
        emailServerConfigurationView = (EmailServerConfigurationView { }).jinit_EmailServerConfigurationView_1_EmailServerConfigurationInterface(((JObject)((void * (*)(void *))JR_method(jtemp2, "getEmailServerConfigurationInterface"))(jtemp2)));
        node.appendChild(emailServerConfigurationView.toXmlNode(document));
        return node;
   }
};


void ContextConfigurationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


