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
import "HashMap"
import "FileInputStream"
import "DomDocumentHelper"
import "Document"
import "NewInputAutomationModulesData"
import "NodeList"
import "InputAutomationModuleData"
import "Node"
import "InputAutomationModuleConfiguration"
import "AbeClientInformationInterface"
import "File"
import "List"

public class InputAutomationModuleConfigurations : JObject
{
public:
   LogUtil logUtil;
   HashMap hashMap;

   void jfields_InputAutomationModuleConfigurations()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InputAutomationModuleConfigurations jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterfaceFile(JObject abeClientInformation, File file)
   {
      jinit_JObject_0();
      jfields_InputAutomationModuleConfigurations();
      {
        char * bytes;
        FileInputStream idFile;
        int length;
        JString data;
        int endIndex;
        Document document;
        NodeList nodeList;
        this.setHashMap((HashMap { }).jinit_HashMap_0());
        bytes = ((char *) JR_newArray(sizeof(char), 100000));
        idFile = (FileInputStream { }).jinit_FileInputStream_1(file);
        length = idFile.read((void *)(bytes));
        data = JString_fromBytes((void *)(bytes), 0, JR_len((void *)(bytes)));
        endIndex = data.lastIndexOfChar_1(((uint16) '>'));
        document = DomDocumentHelper_create_1_String(data.substring_2(0, endIndex + 1));
        nodeList = document.getElementsByTagName((NewInputAutomationModulesData_jclinit(), NewInputAutomationModulesData_NAME));
        if (nodeList.getLength() > 0) {
            NodeList nameNodeList;
            nameNodeList = document.getElementsByTagName((InputAutomationModuleData_jclinit(), InputAutomationModuleData_NAME));
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Number Of Module(s) Specified: ")), JR_ofObject(nameNodeList.getLength())), this, JR_lit("Contructor"));
            { int index; for (index = 0; index < nameNodeList.getLength(); index++) {
                Node node;
                node = nameNodeList.item(index);
                this.add((InputAutomationModuleConfiguration { }).jinit_InputAutomationModuleConfiguration_2(abeClientInformation, node));
            } }
        }
      }
      return this;
   }
   InputAutomationModuleConfigurations jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterfaceDocument(JObject abeClientInformation, Document document)
   {
      jinit_JObject_0();
      jfields_InputAutomationModuleConfigurations();
      {
        NodeList nameNodeList;
        this.setHashMap((HashMap { }).jinit_HashMap_0());
        nameNodeList = document.getElementsByTagName((InputAutomationModuleData_jclinit(), InputAutomationModuleData_NAME));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Number Of Module(s) Specified: ")), JR_ofObject(nameNodeList.getLength())), this, JR_lit("Contructor"));
        { int index; for (index = 0; index < nameNodeList.getLength(); index++) {
            Node node;
            node = nameNodeList.item(index);
            this.add((InputAutomationModuleConfiguration { }).jinit_InputAutomationModuleConfiguration_2(abeClientInformation, node));
        } }
      }
      return this;
   }
   InputAutomationModuleConfigurations jinit_InputAutomationModuleConfigurations_1(List inputAutomationModuleConfigurationList)
   {
      jinit_JObject_0();
      jfields_InputAutomationModuleConfigurations();
      {
        int size;
        InputAutomationModuleConfiguration inputAutomationModuleConfiguration;
        this.setHashMap((HashMap { }).jinit_HashMap_0());
        size = inputAutomationModuleConfigurationList.size();
        inputAutomationModuleConfiguration = null;
        { int index; for (index = 0; index < size; index++) {
            inputAutomationModuleConfiguration = inputAutomationModuleConfigurationList.get_(index);
            this.add(inputAutomationModuleConfiguration);
        } }
      }
      return this;
   }
   InputAutomationModuleConfigurations jinit_InputAutomationModuleConfigurations_0()
   {
      jinit_JObject_0();
      jfields_InputAutomationModuleConfigurations();
      {
        this.setHashMap((HashMap { }).jinit_HashMap_0());
      }
      return this;
   }
   virtual void add(InputAutomationModuleConfiguration inputAutomationModuleConfiguration)
   {
      HashMap jtemp1;
        jtemp1 = this.getHashMap();
        jtemp1.put(inputAutomationModuleConfiguration.getClassName(), inputAutomationModuleConfiguration);
   }
   virtual void remove(InputAutomationModuleConfiguration inputAutomationModuleConfiguration)
   {
      HashMap jtemp2;
        jtemp2 = this.getHashMap();
        jtemp2.remove(inputAutomationModuleConfiguration.getClassName());
   }
   virtual HashMap getHashMap()
   {
        return this.hashMap;
   }
   virtual void setHashMap(HashMap hashMap)
   {
        this.hashMap = hashMap;
   }
};


void InputAutomationModuleConfigurations_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


