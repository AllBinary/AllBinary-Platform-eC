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
// package org.allbinary.input.automation.module.generic.configuration.profile
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "DomDocumentMappingInterface"
import "LogUtil"
import "HashMap"
import "DefaultListModelHelper"
import "StdUtil"
import "File"
import "FileInputStream"
import "DomDocumentHelper"
import "Document"
import "GenericProfilesData"
import "NodeList"
import "GenericProfileActionData"
import "Node"
import "GenericProfileData"
import "GenericProfile"
import "CommonStrings"
import "Set"
import "FileOutputStream"
import "DataOutputStream"
import "XmlDocumentHelper"

public class GenericProfiles : JObject
{
public:
   LogUtil logUtil;
   HashMap hashMap;
   DefaultListModelHelper profilesDefaultListModelHelper;
   JString fileName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "DomDocumentMappingInterface") || JObject::jimplements(jname);
   }

   void jfields_GenericProfiles()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GenericProfiles jinit_GenericProfiles_1(JString fileName)
   {
      StdUtil jtemp1;
      File jtemp2;
      DefaultListModelHelper jtemp3;
      jinit_JObject_0();
      jfields_GenericProfiles();
      {
        this.fileName = fileName;
        this.profilesDefaultListModelHelper = (DefaultListModelHelper { }).jinit_DefaultListModelHelper_0();
        jtemp1 = StdUtil_getInstance();
        this.hashMap = jtemp1.createHashMap();
        jtemp2 = (File { }).jinit_File_1(fileName);
        if (jtemp2.isFile()) {
            char * bytes;
            FileInputStream idFile;
            int length;
            JString data;
            int endIndex;
            Document document;
            NodeList nodeList;
            bytes = ((char *) JR_newArray(sizeof(char), 100000));
            idFile = (FileInputStream { }).jinit_FileInputStream_1(fileName);
            length = idFile.read((void *)(bytes));
            data = JString_fromBytes((void *)(bytes), 0, JR_len((void *)(bytes)));
            endIndex = data.lastIndexOfChar_1(((uint16) '>'));
            document = DomDocumentHelper_create_1_String(data.substring_2(0, endIndex + 1));
            nodeList = document.getElementsByTagName((GenericProfilesData_jclinit(), GenericProfilesData_NAME));
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Number Of Profiles Specified: ")), JR_ofObject(nodeList.getLength())), this, JR_lit("Contructor"));
            if (nodeList != null) {
                this.initProfiles(nodeList.item(0));
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString((GenericProfileActionData_jclinit(), GenericProfileActionData_NAME)), JR_ofString(JR_lit(" Name Node Node Children")))));
            }
            this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Loaded: ")), JR_ofInt(this.hashMap.size()))), JR_ofString(JR_lit(" Configuration Profile Actions"))), this, JR_lit("Contructor"));
        } else {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("No Generic Profile: ")), JR_ofString(fileName)), this, JR_lit("Contructor"));
        }
        jtemp3 = this.getDefaultListModelHelper();
        jtemp3.initDefaultModelList();
      }
      return this;
   }
   void initProfiles(Node node)
   {
      DefaultListModelHelper jtemp5;
        NodeList nodeList;
        nodeList = node.getChildNodes();
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node profileNameNode;
            profileNameNode = nodeList.item(index);
            
            if (profileNameNode.getNodeName().compareTo((GenericProfileData_jclinit(), GenericProfileData_NAME)) == 0) {
                GenericProfile genericProfile;
                genericProfile = (GenericProfile { }).jinit_GenericProfile_1_Node(profileNameNode);
                this.hashMap.put(genericProfile.getName(), genericProfile);
                jtemp5 = this.getDefaultListModelHelper();
                jtemp5.add(genericProfile.getName());
            }
        } }
   }
   virtual DefaultListModelHelper getDefaultListModelHelper()
   {
        return this.profilesDefaultListModelHelper;
   }
   virtual GenericProfile get_(JString name)
   {
        GenericProfile genericProfile;
        genericProfile = ((GenericProfile)(this.hashMap.get_(name)));
        if (genericProfile == null) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("No Generic Profile Named: ")), JR_ofString(name))), JR_ofString(JR_lit(" availability was: ")))), JR_ofObject(this.hashMap)), this, commonStrings.GET);
        }
        return genericProfile;
   }
   virtual void add(JString name)
   {
      DefaultListModelHelper jtemp6;
      DefaultListModelHelper jtemp7;
        this.hashMap.put(name, (GenericProfile { }).jinit_GenericProfile_1_String(name));
        jtemp6 = this.getDefaultListModelHelper();
        jtemp6.add(name);
        jtemp7 = this.getDefaultListModelHelper();
        jtemp7.initDefaultModelList();
        this.save();
   }
   virtual void remove(JString name)
   {
      DefaultListModelHelper jtemp8;
      DefaultListModelHelper jtemp9;
        this.hashMap.remove(name);
        jtemp8 = this.getDefaultListModelHelper();
        jtemp8.remove(name);
        jtemp9 = this.getDefaultListModelHelper();
        jtemp9.initDefaultModelList();
        this.save();
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        JObject set_;
        JObject * nameArray;
        int size;
        node = document.createElement((GenericProfilesData_jclinit(), GenericProfilesData_NAME));
        set_ = this.hashMap.keySet();
        nameArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
        size = JR_len(nameArray);
        { int index; for (index = 0; index < size; index++) {
            GenericProfile genericProfile;
            genericProfile = ((GenericProfile)(this.hashMap.get_(((JString)(nameArray[index])))));
            node.appendChild(genericProfile.toXmlNode(document));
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
   virtual void save()
   {
        FileOutputStream idFile;
        DataOutputStream idOutData;
        JString documentString;
        idFile = (FileOutputStream { }).jinit_FileOutputStream_1(this.fileName);
        idOutData = (DataOutputStream { }).jinit_DataOutputStream_1(idFile);
        documentString = XmlDocumentHelper_toString1(this.toXmlDoc());
        idOutData.writeBytes(documentString);
   }
};

JString GenericProfiles_DEFAULT_PROFILES_PATH;
JString GenericProfiles_DEFAULT_PROFILE_ACTIONS_PATH;
JString GenericProfiles_DEFAULT_FILE;

void GenericProfiles_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GenericProfiles_DEFAULT_PROFILES_PATH = JR_lit("./modules/configs/profiles/");
   
   GenericProfiles_DEFAULT_PROFILE_ACTIONS_PATH = JR_concat(JR_ofString((GenericProfiles_jclinit(), GenericProfiles_DEFAULT_PROFILES_PATH)), JR_ofString(JR_lit("actions/")));
   
   GenericProfiles_DEFAULT_FILE = JR_concat(JR_ofString((GenericProfiles_jclinit(), GenericProfiles_DEFAULT_PROFILES_PATH)), JR_ofString(JR_lit("profiles.xml")));
}


