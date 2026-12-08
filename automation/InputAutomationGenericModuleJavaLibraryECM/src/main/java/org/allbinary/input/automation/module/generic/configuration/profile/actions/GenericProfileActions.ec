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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "DomDocumentMappingInterface"
import "GenericProfiles"
import "LogUtil"
import "CommonDataFileStrings"
import "GenericProfileActionsJPanel"
import "DefaultListModelHelper"
import "HashMap"
import "AbPath"
import "FileInputStream"
import "FileOutputStream"
import "DataOutputStream"
import "XmlDocumentHelper"
import "File"
import "DomDocumentHelper"
import "Document"
import "GenericProfileActionsData"
import "NodeList"
import "Node"
import "GenericProfileActionData"
import "GenericProfileAction"
import "StdUtil"
import "Set"

public class GenericProfileActions : JObject
{
public:
   LogUtil logUtil;
   CommonDataFileStrings commonFileStrings;
   JString name;
   GenericProfileActionsJPanel genericProfileActionsJPanel;
   DefaultListModelHelper actionsDefaultListModelHelper;
   HashMap hashMap;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "DomDocumentMappingInterface") || JObject::jimplements(jname);
   }

   void jfields_GenericProfileActions()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonFileStrings = CommonDataFileStrings_getInstance();
   }
   GenericProfileActions jinit_GenericProfileActions_2(GenericProfileActionsJPanel genericProfileActionsJPanel, JString name)
   {
      jinit_JObject_0();
      jfields_GenericProfileActions();
      {
        this.setName(name);
        this.init(genericProfileActionsJPanel);
        this.load();
      }
      return this;
   }
   GenericProfileActions jinit_GenericProfileActions_3_GenericProfileActionsJPanelAbPathString(GenericProfileActionsJPanel genericProfileActionsJPanel, AbPath abPath, JString name)
   {
      jinit_JObject_0();
      jfields_GenericProfileActions();
      {
        this.setName(name);
        this.init(genericProfileActionsJPanel);
        this.load();
      }
      return this;
   }
   GenericProfileActions jinit_GenericProfileActions_3_GenericProfileActionsJPanelFileInputStreamString(GenericProfileActionsJPanel genericProfileActionsJPanel, FileInputStream fileInputStream, JString name)
   {
      jinit_JObject_0();
      jfields_GenericProfileActions();
      {
        this.setName(name);
        this.init(genericProfileActionsJPanel);
        this.fileInit(fileInputStream);
      }
      return this;
   }
   void init(GenericProfileActionsJPanel genericProfileActionsJPanel)
   {
        this.setGenericProfileActionsJPanel(genericProfileActionsJPanel);
        this.actionsDefaultListModelHelper = (DefaultListModelHelper { }).jinit_DefaultListModelHelper_0();
        this.setHashMap((HashMap { }).jinit_HashMap_0());
   }
   virtual void save()
   {
        FileOutputStream idFile;
        DataOutputStream idOutData;
        idFile = (FileOutputStream { }).jinit_FileOutputStream_1(JR_concat(JR_ofString(JR_concat(JR_ofString((GenericProfileActions_jclinit(), GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATH)), JR_ofString(this.getName()))), JR_ofString(this.commonFileStrings._XML_)));
        idOutData = (DataOutputStream { }).jinit_DataOutputStream_1(idFile);
        idOutData.writeBytes(XmlDocumentHelper_toString1(this.toXmlDoc()));
   }
   virtual File getFile(JString name)
   {
        JString fileName;
        fileName = JR_concat(JR_ofString(JR_concat(JR_ofString((GenericProfileActions_jclinit(), GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATH)), JR_ofString(name))), JR_ofString(this.commonFileStrings._XML_));
        return (File { }).jinit_File_1(fileName);
   }
   void load()
   {
        File file;
        file = this.getFile(this.getName());
        if (file.isFile()) {
            FileInputStream idFile;
            idFile = (FileInputStream { }).jinit_FileInputStream_1(file);
            this.fileInit(idFile);
        } else {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("No Profile: ")), JR_ofObject(file.getAbsolutePath())), this, JR_lit("Contructor"));
        }
   }
   void fileInit(FileInputStream fileInputStream)
   {
      HashMap jtemp1;
      DefaultListModelHelper jtemp2;
        char * bytes;
        int length;
        JString data;
        int endIndex;
        Document document;
        NodeList nameNodeList;
        bytes = ((char *) JR_newArray(sizeof(char), 100000));
        length = fileInputStream.read((void *)(bytes));
        data = JString_fromBytes((void *)(bytes), 0, JR_len((void *)(bytes)));
        endIndex = data.lastIndexOfChar_1(((uint16) '>'));
        document = DomDocumentHelper_create_1_String(data.substring_2(0, endIndex + 1));
        nameNodeList = document.getElementsByTagName((GenericProfileActionsData_jclinit(), GenericProfileActionsData_NAME));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Number Of Profiles Specified: ")), JR_ofObject(nameNodeList.getLength())), this, JR_lit("Contructor"));
        { int index; for (index = 0; index < nameNodeList.getLength(); index++) {
            Node node;
            NodeList nodeList;
            node = nameNodeList.item(index);
            nodeList = node.getChildNodes();
            if (nodeList != null) {
                this.initActions(nodeList);
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString((GenericProfileActionData_jclinit(), GenericProfileActionData_NAME)), JR_ofString(JR_lit(" Name Node Node Children")))));
            }
        } }
        jtemp1 = this.getHashMap();
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Loaded: ")), JR_ofInt(jtemp1.size()))), JR_ofString(JR_lit(" Configuration Profile Action(s)"))), this, JR_lit("Contructor"));
        jtemp2 = this.getDefaultListModelHelper();
        jtemp2.initDefaultModelList();
   }
   void initActions(NodeList nodeList)
   {
      GenericProfileActionsJPanel jtemp3;
      HashMap jtemp4;
      DefaultListModelHelper jtemp5;
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node actionNode;
            actionNode = nodeList.item(index);
            if (actionNode != null) {
                GenericProfileAction genericConfigurationProfileAction;
                jtemp3 = this.getGenericProfileActionsJPanel();
                genericConfigurationProfileAction = (GenericProfileAction { }).jinit_GenericProfileAction_2(jtemp3.getGenericProfileActionJPanel(), actionNode);
                jtemp4 = this.getHashMap();
                jtemp4.put(genericConfigurationProfileAction.getName(), genericConfigurationProfileAction);
                jtemp5 = this.getDefaultListModelHelper();
                jtemp5.add(genericConfigurationProfileAction.getName());
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString((GenericProfileActionData_jclinit(), GenericProfileActionData_NAME)), JR_ofString(JR_lit(" Node Null")))));
            }
        } }
   }
   virtual DefaultListModelHelper getDefaultListModelHelper()
   {
        return this.actionsDefaultListModelHelper;
   }
   virtual GenericProfileAction getAction(JString string)
   {
      HashMap jtemp6;
        jtemp6 = this.getHashMap();
        return ((GenericProfileAction)(jtemp6.get_(string)));
   }
   virtual void add(JString name)
   {
      HashMap jtemp7;
      DefaultListModelHelper jtemp8;
      DefaultListModelHelper jtemp9;
        GenericProfileAction genericProfileAction;
        genericProfileAction = (GenericProfileAction { }).jinit_GenericProfileAction_1(name);
        jtemp7 = this.getHashMap();
        jtemp7.put(genericProfileAction.getName(), genericProfileAction);
        jtemp8 = this.getDefaultListModelHelper();
        jtemp8.add(genericProfileAction.getName());
        jtemp9 = this.getDefaultListModelHelper();
        jtemp9.initDefaultModelList();
        this.save();
   }
   virtual void remove(JString name)
   {
      HashMap jtemp10;
      DefaultListModelHelper jtemp11;
      DefaultListModelHelper jtemp12;
        jtemp10 = this.getHashMap();
        jtemp10.remove(name);
        jtemp11 = this.getDefaultListModelHelper();
        jtemp11.remove(name);
        jtemp12 = this.getDefaultListModelHelper();
        jtemp12.initDefaultModelList();
        this.save();
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp13;
        HashMap hashMap;
        jtemp13 = StdUtil_getInstance();
        hashMap = jtemp13.createHashMap();
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toHashMap()"));
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      HashMap jtemp14;
        Node node;
        JObject set_;
        JObject * actionNameArray;
        int size;
        node = document.createElement((GenericProfileActionsData_jclinit(), GenericProfileActionsData_NAME));
        jtemp14 = this.getHashMap();
        set_ = jtemp14.keySet();
        actionNameArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
        size = JR_len(actionNameArray);
        { int index; for (index = 0; index < size; index++) {
            JString nextActionName;
            GenericProfileAction nextGenericProfileAction;
            nextActionName = ((JString)(actionNameArray[index]));
            nextGenericProfileAction = ((GenericProfileAction)(this.getAction(nextActionName)));
            node.appendChild(nextGenericProfileAction.toXmlNode(document));
        } }
        return node;
   }
   virtual Document toXmlDoc()
   {
        Document document;
        Node node;
        document = DomDocumentHelper_create_0();
        node = this.toXmlNode(document);
        document.appendChild(node);
        return document;
   }
   virtual GenericProfileActionsJPanel getGenericProfileActionsJPanel()
   {
        return this.genericProfileActionsJPanel;
   }
   virtual void setGenericProfileActionsJPanel(GenericProfileActionsJPanel genericProfileActionsJPanel)
   {
        this.genericProfileActionsJPanel = genericProfileActionsJPanel;
   }
   virtual HashMap getHashMap()
   {
        return this.hashMap;
   }
   virtual void setHashMap(HashMap hashMap)
   {
        this.hashMap = hashMap;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
};

JString GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATH;

void GenericProfileActions_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATH = JR_concat(JR_ofString((GenericProfiles_jclinit(), GenericProfiles_DEFAULT_PROFILES_PATH)), JR_ofString(JR_lit("actions/")));
}


