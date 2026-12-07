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
// package org.allbinary.logic.communication.log.config
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomSearchHelper"
import "EntryData"
import "Node"
import "DomNodeHelper"
import "BooleanUtil"
import "LogConfigData"
import "StringMaker"
import "URLGLOBALS"
import "PATH_GLOBALS"
import "AbFile"
import "DomDocumentHelper"
import "AbFileLocalInputStream"
import "Document"
import "BasicArrayListD"
import "BasicArrayList"
import "LogConfigTypesData"
import "NodeList"
import "LogConfigTypeData"
import "LogConfigTypes"
import "LogConfigType"

public class LogConfig : JObject
{
public:
   bool isEnabled;
   JString name;
   JString description;
   JString path;
   JString fileName;
   LogConfig jinit_LogConfig_4(JString aName, JString aDescription, JString aPath, JString aFileName)
   {
      jinit_JObject_0();
      {
        this.isEnabled = false;
        this.name = aName;
        this.description = aDescription;
        this.path = aPath;
        this.fileName = aFileName;
      }
      return this;
   }
   LogConfig jinit_LogConfig_1(Node node)
   {
      EntryData jtemp1;
      BooleanUtil jtemp2;
      jinit_JObject_0();
      {
        Node enabledValueNode;
        JString isEnabledString;
        LogConfigData logConfigData;
        Node nameValueNode;
        Node descriptionValueNode;
        Node fileValueNode;
        jtemp1 = EntryData_getInstance();
        enabledValueNode = DomSearchHelper_getNode(jtemp1.ENABLE, node.getChildNodes());
        isEnabledString = DomNodeHelper_getTextNodeValue_1(enabledValueNode);
        jtemp2 = BooleanUtil_getInstance();
        this.isEnabled = jtemp2.getFromString(isEnabledString);
        logConfigData = LogConfigData_getInstance();
        nameValueNode = DomSearchHelper_getNode(logConfigData.NAME, node.getChildNodes());
        this.name = DomNodeHelper_getTextNodeValue_1(nameValueNode);
        descriptionValueNode = DomSearchHelper_getNode(logConfigData.DESCRIPTION, node.getChildNodes());
        this.description = DomNodeHelper_getTextNodeValue_1(descriptionValueNode);
        fileValueNode = DomSearchHelper_getNode(logConfigData.FILE_, node.getChildNodes());
        this.fileName = DomNodeHelper_getTextNodeValue_1(fileValueNode);
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual bool isEnabled()
   {
        return this.isEnabled;
   }
   virtual void enable()
   {
        this.isEnabled = true;
   }
   virtual void disable()
   {
        this.isEnabled = false;
   }
   virtual JString getDescription()
   {
        return this.description;
   }
   virtual JString getFileName()
   {
        return this.fileName;
   }
   virtual void setName(JString value)
   {
        this.name = value;
   }
   virtual void setDescription(JString value)
   {
        this.description = value;
   }
   virtual void setPath(JString value)
   {
        this.path = value;
   }
   virtual void setFileName(JString value)
   {
        this.fileName = value;
   }
   Document getDoc()
   {
      PATH_GLOBALS jtemp3;
        StringMaker stringBuffer;
        AbFile file;
        Document document;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(URLGLOBALS_getWebappPath());
        jtemp3 = PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp3.INIT_PATH);
        stringBuffer.append(this.getFileName());
        file = AbFile_createAbFile(stringBuffer.toString());
        document = DomDocumentHelper_create_1_InputStream((AbFileLocalInputStream { }).jinit_AbFileLocalInputStream_1(file));
        return document;
   }
   virtual BasicArrayList getTypeVector()
   {
      LogConfigTypesData jtemp4;
      LogConfigTypeData jtemp5;
        BasicArrayList logKeyVector;
        Document document;
        NodeList logConfigTypesNodeList;
        Node logConfigTypesNode;
        BasicArrayList logConfigTypeNodeVector;
        int size;
        logKeyVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        document = this.getDoc();
        jtemp4 = LogConfigTypesData_getInstance();
        logConfigTypesNodeList = document.getElementsByTagName(jtemp4.NAME);
        logConfigTypesNode = logConfigTypesNodeList.item(0);
        jtemp5 = LogConfigTypeData_getInstance();
        logConfigTypeNodeVector = DomSearchHelper_getAllNodes(jtemp5.NAME, logConfigTypesNode.getChildNodes());
        size = logConfigTypeNodeVector.size();
        { int i; for (i = 0; i < size; i++) {
            Node node;
            LogConfigType logType;
            node = ((Node)(logConfigTypeNodeVector.get_(i)));
            logType = LogConfigTypes_getInstance1(node);
            logKeyVector.add(logType);
        } }
        return logKeyVector;
   }
};


void LogConfig_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


