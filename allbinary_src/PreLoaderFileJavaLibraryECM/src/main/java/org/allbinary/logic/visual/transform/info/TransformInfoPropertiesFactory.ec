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
import "NodeList"
import "TransformInfoData"
import "NamedNodeMap"
import "Attr"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonLabels"
import "DomSearchHelper"
import "Node"
import "DomNodeHelper"
import "TransformInfoProperties"

public class TransformInfoPropertiesFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_TransformInfoPropertiesFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformInfoPropertiesFactory jinit_TransformInfoPropertiesFactory_0()
   {
      jinit_JObject_0();
      jfields_TransformInfoPropertiesFactory();
      {
      }
      return this;
   }
   virtual TransformInfoProperties getInstance1(Node node)
   {
      LogConfigTypeFactory jtemp1;
      CommonLabels jtemp2;
        NodeList transformInfoChildNodeList;
        TransformInfoData transformInfoData;
        NamedNodeMap attributes;
        Attr attrNode;
        JString name;
        Node labelNode;
        JString label;
        Node descriptionNode;
        JString description;
        Node objectFileNode;
        JString objectFileName;
        Node objectConfigFileNode;
        JString objectConfigFileName;
        Node templateFileNode;
        JString templateFileName;
        TransformInfoProperties transformInfoProperties;
        transformInfoChildNodeList = node.getChildNodes();
        transformInfoData = TransformInfoData_getInstance();
        attributes = node.getAttributes();
        attrNode = ((Attr)(attributes.getNamedItem(transformInfoData.NAME)));
        name = attrNode.getValue();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            jtemp2 = CommonLabels_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(jtemp2.NEXT), JR_ofString(JR_lit(" View Name: ")))), JR_ofString(name)), this, JR_lit("toTransformInfoPropertiesHashMap()"));
        }
        labelNode = DomSearchHelper_getNodeNoThrow(transformInfoData.LABEL, transformInfoChildNodeList);
        label = DomNodeHelper_getTextNodesValue(labelNode);
        if (label == null) {
            label = name;
        }
        descriptionNode = DomSearchHelper_getNode(transformInfoData.DESCRIPTION, transformInfoChildNodeList);
        description = DomNodeHelper_getTextNodesValue(descriptionNode);
        objectFileNode = DomSearchHelper_getNode(transformInfoData.OBJECTFILENAME, transformInfoChildNodeList);
        objectFileName = DomNodeHelper_getTextNodeValue_1(objectFileNode);
        objectConfigFileNode = DomSearchHelper_getNode(transformInfoData.OBJECTCONFIGFILENAME, transformInfoChildNodeList);
        objectConfigFileName = DomNodeHelper_getTextNodeValue_1(objectConfigFileNode);
        templateFileNode = DomSearchHelper_getNode(transformInfoData.TEMPLATEFILENAME, transformInfoChildNodeList);
        templateFileName = DomNodeHelper_getTextNodeValue_1(templateFileNode);
        transformInfoProperties = (TransformInfoProperties { }).jinit_TransformInfoProperties_6(name, label, description, objectFileName, objectConfigFileName, templateFileName);
        return transformInfoProperties;
   }
};

TransformInfoPropertiesFactory TransformInfoPropertiesFactory_instance;

void TransformInfoPropertiesFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformInfoPropertiesFactory_instance = (TransformInfoPropertiesFactory { }).jinit_TransformInfoPropertiesFactory_0();
}

TransformInfoPropertiesFactory TransformInfoPropertiesFactory_getInstance()
{
        return (TransformInfoPropertiesFactory_jclinit(), TransformInfoPropertiesFactory_instance);
}


