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
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicProfileActionScriptProcessor"
import "ProfileActionScriptInputInterface"
import "LogUtil"
import "InputRobotInterface"
import "DomSearchHelper"
import "GenericProfileActionScriptInputData"
import "Node"
import "DomNodeHelper"
import "InputRobotFactory"
import "ABHashtable"
import "Set"
import "Iterator"
import "StdUtil"
import "HashMap"
import "ModDomHelper"
import "Document"
import "StringMaker"
import "StringUtil"

public class BasicProfileActionScriptInput : BasicProfileActionScriptProcessor
{
public:
   LogUtil logUtil;
   JObject inputRobotInterface;
   int time;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ProfileActionScriptInputInterface") || !strcmp(jname, "ProfileActionScriptProcessorInterface") || !strcmp(jname, "CustomTreeNodeInterface") || !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "MutableTreeNode") || !strcmp(jname, "ProfileActionScriptItemInterface") || BasicProfileActionScriptProcessor::jimplements(jname);
   }

   void jfields_BasicProfileActionScriptInput()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BasicProfileActionScriptInput jinit_BasicProfileActionScriptInput_2(JString label, Node node)
   {
      Integer jtemp1;
      InputRobotFactory jtemp2;
      {
        Node actionNode;
        JString inputTypeString;
        Node timeNode;
        jinit_BasicProfileActionScriptProcessor_2(label, node);
        jfields_BasicProfileActionScriptInput();
        this.logUtil.putF(JR_concat(JR_ofString(this.commonStrings.START), JR_ofString(label)), this, this.commonStrings.CONSTRUCTOR);
        actionNode = DomSearchHelper_getNode((GenericProfileActionScriptInputData_jclinit(), GenericProfileActionScriptInputData_TYPE), node.getChildNodes());
        inputTypeString = DomNodeHelper_getTextNodeValue_1(actionNode);
        timeNode = DomSearchHelper_getNodeNoThrow((GenericProfileActionScriptInputData_jclinit(), GenericProfileActionScriptInputData_DELAY), node.getChildNodes());
        if (timeNode != null) {
            JString delayString;
            delayString = DomNodeHelper_getTextNodeValue_1(timeNode);
            jtemp1 = Integer_valueOfString(delayString);
            this.setTime(jtemp1.intValue());
        } else {
            this.setTime(0);
        }
        jtemp2 = InputRobotFactory_getInstance();
        this.setInputRobotInterface(jtemp2.get__1(inputTypeString));
      }
      return this;
   }
   BasicProfileActionScriptInput jinit_BasicProfileActionScriptInput_1(JString label)
   {
      {
        InputRobotFactory inputRobotFactory;
        ABHashtable hashtable;
        JObject set_;
        JObject iterator;
        jinit_BasicProfileActionScriptProcessor_1(label);
        jfields_BasicProfileActionScriptInput();
        this.logUtil.putF(JR_concat(JR_ofString(this.commonStrings.START), JR_ofString(label)), this, this.commonStrings.CONSTRUCTOR);
        inputRobotFactory = InputRobotFactory_getInstance();
        hashtable = ((ABHashtable)(inputRobotFactory.get__0()));
        set_ = hashtable.keySet();
        iterator = ((JObject)((void * (*)(void *))JR_method(set_, "iterator"))(set_));
        this.setInputRobotInterface(inputRobotFactory.get__1(((JString)(((JObject)((void * (*)(void *))JR_method(iterator, "next"))(iterator))))));
        this.setTime(0);
      }
      return this;
   }
   virtual int getTime()
   {
        return this.time;
   }
   virtual void setTime(int time)
   {
        this.time = time;
   }
   virtual HashMap BasicProfileActionScriptInput_toHashMap()
   {
      StdUtil jtemp3;
      JObject jtemp4;
        HashMap hashMap;
        jtemp3 = StdUtil_getInstance();
        hashMap = jtemp3.createHashMap();
        jtemp4 = this.getInputRobotInterface();
        hashMap.put((GenericProfileActionScriptInputData_jclinit(), GenericProfileActionScriptInputData_TYPE), ((JString)((void * (*)(void *))JR_method(jtemp4, "getName"))(jtemp4)));
        hashMap.put((GenericProfileActionScriptInputData_jclinit(), GenericProfileActionScriptInputData_DELAY), JR_ofInt(this.getTime()));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toHashMap()"));
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        node = ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, (GenericProfileActionScriptInputData_jclinit(), GenericProfileActionScriptInputData_NAME), this.BasicProfileActionScriptInput_toHashMap());
        return node;
   }
   virtual void setInputRobotInterface(JObject inputRobotInterface)
   {
        this.inputRobotInterface = inputRobotInterface;
   }
   virtual JObject getInputRobotInterface()
   {
        return this.inputRobotInterface;
   }
   virtual JString toString()
   {
      StringUtil jtemp5;
      JObject jtemp6;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(BasicProfileActionScriptProcessor::toString());
        stringBuffer.append(JR_lit(" Input Type: "));
        if (this.getInputRobotInterface() != null) {
            jtemp6 = this.getInputRobotInterface();
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(jtemp6, "getName"))(jtemp6)));
        } else {
            jtemp5 = StringUtil_getInstance();
            stringBuffer.append(jtemp5.NULL_STRING);
        }
        stringBuffer.append(JR_lit(" Time: "));
        stringBuffer.appendlong(((int64) this.getTime()));
        return stringBuffer.toString();
   }
};


void BasicProfileActionScriptInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


