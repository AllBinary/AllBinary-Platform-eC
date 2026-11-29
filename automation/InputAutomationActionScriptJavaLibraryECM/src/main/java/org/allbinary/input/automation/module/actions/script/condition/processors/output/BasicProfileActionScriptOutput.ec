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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicProfileActionScriptProcessor"
import "ProfileActionScriptOutputInterface"
import "Node"
import "GenericProfileActionScriptOutputData"
import "Document"

public class BasicProfileActionScriptOutput : BasicProfileActionScriptProcessor
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ProfileActionScriptOutputInterface") || !strcmp(jname, "ProfileActionScriptProcessorInterface") || !strcmp(jname, "CustomTreeNodeInterface") || !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "MutableTreeNode") || !strcmp(jname, "ProfileActionScriptItemInterface") || BasicProfileActionScriptProcessor::jimplements(jname);
   }
   BasicProfileActionScriptOutput jinit_BasicProfileActionScriptOutput_2(JString label, Node node)
   {
      {
        jinit_BasicProfileActionScriptProcessor_2(label, node);
      }
      return this;
   }
   BasicProfileActionScriptOutput jinit_BasicProfileActionScriptOutput_1(JString label)
   {
      {
        jinit_BasicProfileActionScriptProcessor_1(label);
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        node = document.createElement((GenericProfileActionScriptOutputData_jclinit(), GenericProfileActionScriptOutputData_NAME));
        return node;
   }
};


void BasicProfileActionScriptOutput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


