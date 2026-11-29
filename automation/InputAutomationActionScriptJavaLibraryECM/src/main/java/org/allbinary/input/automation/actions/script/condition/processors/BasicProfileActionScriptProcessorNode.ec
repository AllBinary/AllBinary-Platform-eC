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
// package org.allbinary.input.automation.actions.script.condition.processors
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomSearchHelper"
import "GenericProfileActionScriptProcessorData"
import "Node"
import "Document"

public class BasicProfileActionScriptProcessorNode : JObject
{
public:
   BasicProfileActionScriptProcessorNode jinit_BasicProfileActionScriptProcessorNode_1(Node node)
   {
      jinit_JObject_0();
      {
        Node actionNode;
        actionNode = DomSearchHelper_getNode((GenericProfileActionScriptProcessorData_jclinit(), GenericProfileActionScriptProcessorData_NAME), node.getChildNodes());
      }
      return this;
   }
   BasicProfileActionScriptProcessorNode jinit_BasicProfileActionScriptProcessorNode_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        node = document.createElement((GenericProfileActionScriptProcessorData_jclinit(), GenericProfileActionScriptProcessorData_NAME));
        return node;
   }
};


void BasicProfileActionScriptProcessorNode_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


