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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DefaultMutableTreeNode"
import "ProfileActionScriptNodeInterface"
import "LogUtil"
import "CommonStrings"
import "GenericProfileActionJPanel"
import "BasicArrayList"
import "BasicArrayListD"
import "DomSearchHelper"
import "GenericProfileActionData"
import "Node"
import "NodeList"
import "ProfileActionScriptConditionFactory"
import "StdUtil"
import "HashMap"
import "ProfileActionScriptConditionInterface"
import "Document"

public class GenericProfileActionScript : DefaultMutableTreeNode
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   GenericProfileActionJPanel genericProfileActionJPanel;
   BasicArrayList profileActionConditionInterfaceVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ProfileActionScriptNodeInterface") || !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "MutableTreeNode") || DefaultMutableTreeNode::jimplements(jname);
   }

   void jfields_GenericProfileActionScript()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   GenericProfileActionScript jinit_GenericProfileActionScript_2(GenericProfileActionJPanel genericProfileActionJPanel, Node node)
   {
      {
        Node actionScriptNode;
        jinit_DefaultMutableTreeNode_1((GenericProfileActionScript_jclinit(), GenericProfileActionScript_NAME));
        jfields_GenericProfileActionScript();
        this.genericProfileActionJPanel = genericProfileActionJPanel;
        this.setProfileActionConditionInterfaceVector((BasicArrayListD { }).jinit_BasicArrayListD_0());
        actionScriptNode = DomSearchHelper_getNode((GenericProfileActionData_jclinit(), GenericProfileActionData_SCRIPT), node.getChildNodes());
        if (actionScriptNode != null) {
            NodeList nodeList;
            nodeList = actionScriptNode.getChildNodes();
            { int index; for (index = 0; index < nodeList.getLength(); index++) {
                Node actionConditionNode;
                actionConditionNode = nodeList.item(index);
                if (actionConditionNode.getNodeType() == Node_ELEMENT_NODE) {
                    this.addCondition(ProfileActionScriptConditionFactory_getInstance1(actionConditionNode));
                }
            } }
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Profile Action Script Node Null")));
        }
      }
      return this;
   }
   GenericProfileActionScript jinit_GenericProfileActionScript_1(GenericProfileActionJPanel genericProfileActionJPanel)
   {
      jinit_DefaultMutableTreeNode_0();
      jfields_GenericProfileActionScript();
      {
        this.genericProfileActionJPanel = genericProfileActionJPanel;
        this.setProfileActionConditionInterfaceVector((BasicArrayListD { }).jinit_BasicArrayListD_0());
      }
      return this;
   }
   virtual void addCondition(JObject profileActionScriptNodeInterface)
   {
      BasicArrayList jtemp1;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("addCondition"));
        jtemp1 = this.getProfileActionConditionInterfaceVector();
        jtemp1.add(profileActionScriptNodeInterface);
        this.add(profileActionScriptNodeInterface);
   }
   virtual void removeCondition(JObject profileActionScriptNodeInterface)
   {
      BasicArrayList jtemp2;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("removeCondition"));
        jtemp2 = this.getProfileActionConditionInterfaceVector();
        jtemp2.remove(profileActionScriptNodeInterface);
        this.remove(profileActionScriptNodeInterface);
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp3;
        HashMap hashMap;
        jtemp3 = StdUtil_getInstance();
        hashMap = jtemp3.createHashMap();
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toHashMap()"));
        return hashMap;
   }
   virtual BasicArrayList getProfileActionConditionInterfaceVector()
   {
        return this.profileActionConditionInterfaceVector;
   }
   virtual void setProfileActionConditionInterfaceVector(BasicArrayList profileActionConditionInterfaceVector)
   {
        this.profileActionConditionInterfaceVector = profileActionConditionInterfaceVector;
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        BasicArrayList vector;
        int size;
        node = document.createElement((GenericProfileActionData_jclinit(), GenericProfileActionData_SCRIPT));
        vector = this.getProfileActionConditionInterfaceVector();
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject profileActionConditionInterface;
            profileActionConditionInterface = ((JObject)(vector.get_(index)));
            node.appendChild(((Node)((void * (*)(void *, void *))JR_method(profileActionConditionInterface, "toXmlNode"))(profileActionConditionInterface, document)));
        } }
        return node;
   }
};

JString GenericProfileActionScript_NAME;

void GenericProfileActionScript_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GenericProfileActionScript_NAME = JR_lit("Root");
}


