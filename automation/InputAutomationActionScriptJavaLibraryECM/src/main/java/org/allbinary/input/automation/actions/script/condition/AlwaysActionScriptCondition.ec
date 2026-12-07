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
// package org.allbinary.input.automation.actions.script.condition
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicProfileActionScriptCondition"
import "AlwaysActionScriptConditionInterface"
import "LogUtil"
import "AlwaysActionScriptConditionJPanel"
import "DomSearchHelper"
import "AlwaysActionScriptConditionData"
import "Node"
import "NodeList"
import "DomNodeHelper"
import "StdUtil"
import "HashMap"
import "ModDomHelper"
import "Document"

public class AlwaysActionScriptCondition : BasicProfileActionScriptCondition
{
public:
   LogUtil logUtil;
   AlwaysActionScriptConditionJPanel alwaysActionScriptConditionJPanel;
   bool isOn;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AlwaysActionScriptConditionInterface") || BasicProfileActionScriptCondition::jimplements(jname);
   }

   void jfields_AlwaysActionScriptCondition()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AlwaysActionScriptCondition jinit_AlwaysActionScriptCondition_1(Node node)
   {
      Boolean jtemp2;
      {
        Node actionNode;
        jinit_BasicProfileActionScriptCondition_2((AlwaysActionScriptCondition_jclinit(), AlwaysActionScriptCondition_NAME), node);
        jfields_AlwaysActionScriptCondition();
        actionNode = DomSearchHelper_getNode((AlwaysActionScriptConditionData_jclinit(), AlwaysActionScriptConditionData_NAME), node.getChildNodes());
        if (actionNode != null) {
            NodeList nodeList;
            nodeList = actionNode.getChildNodes();
            { int index; for (index = 0; index < nodeList.getLength(); index++) {
                Node childNode;
                childNode = nodeList.item(index);
                
                if (childNode.getNodeName().compareTo((AlwaysActionScriptConditionData_jclinit(), AlwaysActionScriptConditionData_IS_ON)) == 0) {
                    JString booleanString;
                    booleanString = DomNodeHelper_getTextNodeValue_1(childNode);
                    jtemp2 = (Boolean { }).jinit_Boolean_1(booleanString);
                    this.setIsOn(jtemp2.booleanValue());
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("Action Script Condition Unknown Node")));
                }
            } }
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Action Script Condition Node Null")));
        }
        this.init();
      }
      return this;
   }
   AlwaysActionScriptCondition jinit_AlwaysActionScriptCondition_0()
   {
      {
        jinit_BasicProfileActionScriptCondition_1((AlwaysActionScriptCondition_jclinit(), AlwaysActionScriptCondition_NAME));
        jfields_AlwaysActionScriptCondition();
        this.init();
      }
      return this;
   }
   void init()
   {
        this.alwaysActionScriptConditionJPanel = (AlwaysActionScriptConditionJPanel { }).jinit_AlwaysActionScriptConditionJPanel_1(this);
   }
   virtual bool isIsOn()
   {
        return this.isOn;
   }
   virtual void setIsOn(bool isOn)
   {
        this.isOn = isOn;
   }
   virtual void showDialog()
   {
      JDialog jtemp3;
        jtemp3 = this.alwaysActionScriptConditionJPanel.getAlwaysActionJDialog();
        jtemp3.setVisible(true);
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp4;
        HashMap hashMap;
        jtemp4 = StdUtil_getInstance();
        hashMap = jtemp4.createHashMap();
        hashMap.put((AlwaysActionScriptConditionData_jclinit(), AlwaysActionScriptConditionData_IS_ON), JR_ofBool(this.isIsOn()));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toHashMap()"));
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        node = BasicProfileActionScriptCondition::toXmlNode(document);
        node.appendChild(ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, (AlwaysActionScriptConditionData_jclinit(), AlwaysActionScriptConditionData_NAME), this.toHashMap()));
        return node;
   }
   virtual bool shouldProcess(Long frame)
   {
        if (this.isIsOn()) {
            return BasicProfileActionScriptCondition::shouldProcess(frame);
        }
        return false;
   }
   virtual void log()
   {
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Is On: ")), JR_ofBool(this.isIsOn())), this, JR_lit("log"));
   }
};

JString AlwaysActionScriptCondition_NAME;

void AlwaysActionScriptCondition_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AlwaysActionScriptCondition_NAME = JR_lit("Always On/Off");
}


