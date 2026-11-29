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
// package org.allbinary.logic.visual.transform.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "TransformInfoInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoData"
import "NamedNodeMap"
import "Attr"
import "NodeList"
import "StringMaker"
import "TransformInfo"
import "DomSearchHelper"
import "Node"
import "DomNodeHelper"

public class TransformInfoDomNode : JObject
{
public:
   LogUtil logUtil;
   JObject transformInfoInterface;
   JString mappedName;

   void jfields_TransformInfoDomNode()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformInfoDomNode jinit_TransformInfoDomNode_1_Node(Node node)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      JObject jtemp4;
      jinit_JObject_0();
      jfields_TransformInfoDomNode();
      {
        TransformInfoData transformInfoData;
        NamedNodeMap attributes;
        Attr attrNode;
        JString name;
        NodeList nodeList;
        Attr templateAttrNode;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Constructing TransformInfo From TransformInfoDomNode: ")), JR_ofObject(node.getNodeName())), this, JR_lit("TransformInfoDomNode(Node node)"));
        }
        transformInfoData = TransformInfoData_getInstance();
        attributes = node.getAttributes();
        attrNode = ((Attr)(attributes.getNamedItem(transformInfoData.NAME)));
        name = attrNode.getValue();
        nodeList = node.getChildNodes();
        if (nodeList.getLength() > 1) {
            Node objectFileNameNode;
            JString objectFileName;
            Node objectConfigFileNameNode;
            JString objectConfigFileName;
            Node templateFileNameNode;
            JString templateFileName;
            Node dataFileNameNode;
            JString dataFileName;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Constructing Complete TransformInfo Node For: "));
                stringBuffer.append(name);
                stringBuffer.append(JR_lit(" with "));
                stringBuffer.appendint(((int) nodeList.getLength()));
                stringBuffer.append(JR_lit(" children"));
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("TransformInfoObjectConfigComponent(Node node)"));
            }
            objectFileNameNode = DomSearchHelper_getNode(transformInfoData.OBJECTFILENAME, nodeList);
            objectFileName = DomNodeHelper_getTextNodeValue_1(objectFileNameNode);
            objectConfigFileNameNode = DomSearchHelper_getNode(transformInfoData.OBJECTCONFIGFILENAME, nodeList);
            objectConfigFileName = DomNodeHelper_getTextNodeValue_1(objectConfigFileNameNode);
            templateFileNameNode = DomSearchHelper_getNode(transformInfoData.TEMPLATEFILENAME, nodeList);
            templateFileName = DomNodeHelper_getTextNodeValue_1(templateFileNameNode);
            dataFileNameNode = DomSearchHelper_getNode(transformInfoData.DATAFILENAME, nodeList);
            dataFileName = DomNodeHelper_getTextNodeValue_1(dataFileNameNode);
            this.transformInfoInterface = ((JObject)((TransformInfo { }).jinit_TransformInfo_5(name, objectFileName, objectConfigFileName, templateFileName, dataFileName)));
        } else {
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Constructing Partial TransformInfo Node For: "));
                stringBuffer.append(name);
                stringBuffer.append(JR_lit(" with "));
                stringBuffer.appendint(((int) nodeList.getLength()));
                stringBuffer.append(JR_lit(" children"));
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("TransformInfoObjectConfigComponent(Node node)"));
            }
            this.transformInfoInterface = ((JObject)((TransformInfo { }).jinit_TransformInfo_1(name)));
        }
        templateAttrNode = ((Attr)(attributes.getNamedItem(transformInfoData.MAPPED)));
        if (templateAttrNode != null) {
            this.mappedName = templateAttrNode.getValue();
        } else {
            jtemp4 = this.getTransformInfoInterface();
            this.mappedName = ((JString)((void * (*)(void *))JR_method(jtemp4, "getName"))(jtemp4));
        }
      }
      return this;
   }
   TransformInfoDomNode jinit_TransformInfoDomNode_1_TransformInfoInterface(JObject transformInfoInterface)
   {
      jinit_JObject_0();
      jfields_TransformInfoDomNode();
      {
        this.transformInfoInterface = transformInfoInterface;
        this.mappedName = ((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface));
      }
      return this;
   }
   TransformInfoDomNode jinit_TransformInfoDomNode_2_TransformInfoInterfaceString(JObject transformInfoInterface, JString mappedName)
   {
      jinit_JObject_0();
      jfields_TransformInfoDomNode();
      {
        this.transformInfoInterface = transformInfoInterface;
        this.mappedName = mappedName;
      }
      return this;
   }
   TransformInfoDomNode jinit_TransformInfoDomNode_2_StringString(JString name, JString mappedName)
   {
      jinit_JObject_0();
      jfields_TransformInfoDomNode();
      {
        this.transformInfoInterface = (TransformInfo { }).jinit_TransformInfo_1(name);
        this.mappedName = mappedName;
      }
      return this;
   }
   virtual JObject getTransformInfoInterface()
   {
        return this.transformInfoInterface;
   }
   virtual JString getMappedName()
   {
        return this.mappedName;
   }
   virtual JString getReplaceKey()
   {
      LogConfigTypeFactory jtemp5;
        StringMaker stringBuffer;
        JString key;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("<transform:component name=\""));
        stringBuffer.append(JR_lit("body"));
        stringBuffer.append(JR_lit("\"/>"));
        key = stringBuffer.toString();
        jtemp5 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Component Key: ")), JR_ofString(key)), this, JR_lit("getReplaceKey()"));
        }
        return key;
   }
};


void TransformInfoDomNode_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


