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
import "ProfileActionScriptItem"
import "ProfileActionScriptProcessorInterface"
import "Node"
import "ProfileActionScriptConditionInterface"
import "JTreeInterfaceFactory"
import "ActionEvent"
import "GenericProfileActionScriptProcessorData"
import "Document"

public class BasicProfileActionScriptProcessor : ProfileActionScriptItem
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ProfileActionScriptProcessorInterface") || !strcmp(jname, "CustomTreeNodeInterface") || !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "MutableTreeNode") || !strcmp(jname, "ProfileActionScriptItemInterface") || ProfileActionScriptItem::jimplements(jname);
   }
   BasicProfileActionScriptProcessor jinit_BasicProfileActionScriptProcessor_2(JString label, Node node)
   {
      {
        jinit_ProfileActionScriptItem_2(label, node);
      }
      return this;
   }
   BasicProfileActionScriptProcessor jinit_BasicProfileActionScriptProcessor_1(JString label)
   {
      {
        jinit_ProfileActionScriptItem_1(label);
      }
      return this;
   }
   virtual void actionPerformed(ActionEvent actionEvent)
   {
      JObject jtemp2;
      JTreeInterfaceFactory jtemp3;
        ProfileActionScriptItem::actionPerformed(actionEvent);
        
        if (actionEvent.getActionCommand().compareTo((ProfileActionScriptItem_jclinit(), ProfileActionScriptItem_DELETE)) == 0) {
            if (JR_implements(this.getParent(), "ProfileActionScriptConditionInterface")) {
                JObject profileActionScriptConditionInterface;
                profileActionScriptConditionInterface = ((JObject)(this.getParent()));
                ((void (*)(void *, void *))JR_method(profileActionScriptConditionInterface, "removeProcessor"))(profileActionScriptConditionInterface, ((JObject)(this)));
                jtemp3 = JTreeInterfaceFactory_getInstance();
                jtemp2 = jtemp3.getJTreeInterface();
                ((void (*)(void *))JR_method(jtemp2, "updateJTree"))(jtemp2);
            }
        }
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        node = document.createElement((GenericProfileActionScriptProcessorData_jclinit(), GenericProfileActionScriptProcessorData_NAME));
        return node;
   }
};


void BasicProfileActionScriptProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


