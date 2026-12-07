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
// package org.allbinary.input.automation.module.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "InputAutomationModuleFactoryInterface"
import "AbeClientInformationInterface"
import "Node"
import "NodeList"
import "InputAutomationData"
import "DomSearchHelper"
import "DynamicObjectData"
import "DomNodeHelper"
import "AbeFactory"
import "InputAutomationModuleData"
import "ModDomHelper"
import "Document"
import "XmlAccessType"

public class InputAutomationModuleConfiguration : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString className;
   JString name;
   InputAutomationModuleFactoryInterface inputAutomationModuleInterface;

   void jfields_InputAutomationModuleConfiguration()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   InputAutomationModuleConfiguration jinit_InputAutomationModuleConfiguration_0()
   {
      jinit_JObject_0();
      jfields_InputAutomationModuleConfiguration();
      {
      }
      return this;
   }
   InputAutomationModuleConfiguration jinit_InputAutomationModuleConfiguration_2(JObject abeClientInformation, Node node)
   {
      jinit_JObject_0();
      jfields_InputAutomationModuleConfiguration();
      {
        this.init_2(abeClientInformation, node);
      }
      return this;
   }
   InputAutomationModuleConfiguration jinit_InputAutomationModuleConfiguration_3(JObject abeClientInformation, JString name, JString className)
   {
      jinit_JObject_0();
      jfields_InputAutomationModuleConfiguration();
      {
        this.setName(name);
        this.setClassName(className);
        this.init_1(abeClientInformation);
      }
      return this;
   }
   InputAutomationModuleConfiguration jinit_InputAutomationModuleConfiguration_1(InputAutomationModuleFactoryInterface inputAutomationModuleInterface)
   {
      jinit_JObject_0();
      jfields_InputAutomationModuleConfiguration();
      {
        this.setInputAutomationModuleInterface(inputAutomationModuleInterface);
        
        this.setClassName(JR_getClass(this.inputAutomationModuleInterface).getName());
      }
      return this;
   }
   virtual void init_2(JObject abeClientInformation, Node node)
   {
        NodeList nodeList;
        nodeList = node.getChildNodes();
        if (nodeList != null) {
            Node classNameNode;
            classNameNode = DomSearchHelper_getNode((DynamicObjectData_jclinit(), DynamicObjectData_NAME), nodeList);
            if (classNameNode != null) {
                this.setClassName(DomNodeHelper_getTextNodeValue_1(classNameNode));
                this.init_1(abeClientInformation);
            } else {
                this.logUtil.putF(JR_lit("Class Node Null"), this, this.commonStrings.INIT);
            }
        } else {
            this.logUtil.putF(JR_concat(JR_ofString((InputAutomationData_jclinit(), InputAutomationData_NAME)), JR_ofString(JR_lit(" Node Has No Children"))), this, JR_lit("Contructor"));
        }
   }
   virtual void init_1(JObject abeClientInformation)
   {
      AbeFactory jtemp2;
      AbeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Name: ")), JR_ofString(this.getName())), this, this.commonStrings.INIT);
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("ClassName: ")), JR_ofString(this.className)), this, this.commonStrings.INIT);
            jtemp3 = AbeFactory_getInstance();
            jtemp2 = jtemp3.getInstance();
            this.setInputAutomationModuleInterface(((InputAutomationModuleFactoryInterface)(jtemp2.getInstance2(abeClientInformation, this.getClassName()))));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            JR_throw((RuntimeException { }).jinit_RuntimeException_0());
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Node toDomNode(Document document)
   {
        Node node;
        Node classNameNode;
        node = document.createElement((InputAutomationModuleData_jclinit(), InputAutomationModuleData_NAME));
        classNameNode = ModDomHelper_createTextNode(document, (DynamicObjectData_jclinit(), DynamicObjectData_NAME), this.getClassName());
        node.appendChild(classNameNode);
        return node;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setName(JString name)
   {
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Name: ")), JR_ofString(name)), this, JR_lit("setName"));
        this.name = name;
   }
   virtual JString getClassName()
   {
        return this.className;
   }
   virtual void setClassName(JString className)
   {
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("ClassName : ")), JR_ofString(className)), this, JR_lit("setClassName"));
        this.className = className;
   }
   virtual InputAutomationModuleFactoryInterface getInputAutomationModuleInterface()
   {
        return this.inputAutomationModuleInterface;
   }
   virtual void setInputAutomationModuleInterface(InputAutomationModuleFactoryInterface inputAutomationModuleInterface)
   {
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("InputAutomationModuleFactoryInterface : ")), JR_ofObject(inputAutomationModuleInterface)), this, JR_lit("setInputAutomationModuleInterface"));
        this.inputAutomationModuleInterface = inputAutomationModuleInterface;
        this.setName(this.inputAutomationModuleInterface.getName());
   }
};


void InputAutomationModuleConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


