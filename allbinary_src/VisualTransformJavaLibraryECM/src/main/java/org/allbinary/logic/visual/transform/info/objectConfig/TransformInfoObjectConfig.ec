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
// package org.allbinary.logic.visual.transform.info.objectConfig
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformInfoObjectConfigInterface"
import "LogUtil"
import "CommonStrings"
import "TransformInfoInterface"
import "Document"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "DomSearchHelper"
import "OutputTypeData"
import "Node"
import "DomNodeHelper"
import "TransformInfoObjectConfigData"
import "Attr"
import "DomDocumentHelper"
import "NodeList"
import "NamedNodeMap"
import "TransformInfoData"
import "BasicArrayList"
import "BasicArrayListD"
import "TransformInfoDomNode"
import "TransformInfosData"
import "InputOutputTypeData"
import "XslData"
import "XmlDocumentHelper"

public class TransformInfoObjectConfig : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject ownerTransformInfoInterface;
   Document document;
   JString outputTypeName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInfoObjectConfigInterface") || !strcmp(jname, "DomDocumentMappingInterface") || JObject::jimplements(jname);
   }

   void jfields_TransformInfoObjectConfig()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   TransformInfoObjectConfig jinit_TransformInfoObjectConfig_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_TransformInfoObjectConfig();
      {
        this.ownerTransformInfoInterface = transformInfoInterface;
        this.createDocument();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("TransformInfo: "));
            if (this.ownerTransformInfoInterface != null) {
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.ownerTransformInfoInterface, "getName"))(this.ownerTransformInfoInterface)));
            } else {
                stringBuffer.append(JR_lit("No Owner!?#@"));
            }
            stringBuffer.append(JR_lit("\nConstructed with document: "));
            stringBuffer.append(this.toString());
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("Constructor(TransformInfoInterface)"));
        }
      }
      return this;
   }
   TransformInfoObjectConfig jinit_TransformInfoObjectConfig_2(JObject transformInfoInterface, Document document)
   {
      OutputTypeData jtemp2;
      Node jtemp3;
      LogConfigTypeFactory jtemp4;
      jinit_JObject_0();
      jfields_TransformInfoObjectConfig();
      {
        Node node;
        this.ownerTransformInfoInterface = transformInfoInterface;
        this.document = document;
        jtemp2 = OutputTypeData_getInstance();
        jtemp3 = this.getRootNode();
        node = DomSearchHelper_getNodeNoThrow(jtemp2.NAME, jtemp3.getChildNodes());
        if (node != null) {
            this.setOutputTypeName(DomNodeHelper_getTextNodeValue_1(node));
        }
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("TransformInfo: "));
            if (this.ownerTransformInfoInterface != null) {
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.ownerTransformInfoInterface, "getName"))(this.ownerTransformInfoInterface)));
            } else {
                stringBuffer.append(JR_lit("No Owner!?#@"));
            }
            stringBuffer.append(JR_lit("\nConstructed with document: "));
            stringBuffer.append(this.toString());
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("Constructor(TransformInfoInterface, Document)"));
        }
      }
      return this;
   }
   TransformInfoObjectConfig jinit_TransformInfoObjectConfig_3(JObject transformInfoInterface, JString name, JString type)
   {
      TransformInfoObjectConfigData jtemp5;
      TransformInfoObjectConfigData jtemp7;
      LogConfigTypeFactory jtemp8;
      jinit_JObject_0();
      jfields_TransformInfoObjectConfig();
      {
        Attr configNameAttr;
        Node objectConfigNode;
        this.ownerTransformInfoInterface = transformInfoInterface;
        this.createDocument();
        jtemp5 = TransformInfoObjectConfigData_getInstance();
        configNameAttr = this.document.createAttribute(jtemp5.NAME);
        configNameAttr.setValue(name);
        jtemp7 = TransformInfoObjectConfigData_getInstance();
        
        objectConfigNode = this.document.getElementsByTagName(jtemp7.NAME).item(0);
        objectConfigNode.appendChild(configNameAttr);
        jtemp8 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEW)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("TransformInfo: "));
            if (this.ownerTransformInfoInterface != null) {
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.ownerTransformInfoInterface, "getName"))(this.ownerTransformInfoInterface)));
            } else {
                stringBuffer.append(JR_lit("No Owner!?#@"));
            }
            stringBuffer.append(JR_lit("\nConstructed with document: "));
            stringBuffer.append(this.toString());
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("Constructor(TransformInfoInterface, name, type)"));
        }
      }
      return this;
   }
   void createDocument()
   {
      TransformInfoObjectConfigData jtemp9;
        Node objectConfigNode;
        this.document = DomDocumentHelper_create_0();
        jtemp9 = TransformInfoObjectConfigData_getInstance();
        objectConfigNode = this.document.createElement(jtemp9.NAME);
        this.document.appendChild(objectConfigNode);
   }
   virtual JObject getTransformInfoInterface()
   {
        return this.ownerTransformInfoInterface;
   }
   virtual Document toXmlDoc()
   {
        return this.document;
   }
   virtual void setDocument(Document document)
   {
        this.document = document;
   }
   virtual bool containsView(JObject transformInfoInterface)
   {
      TransformInfoObjectConfigData jtemp11;
      TransformInfoData jtemp12;
      JString jtemp13;
        Node objectConfigNode;
        NodeList viewNodeList;
        int numberOfViews;
        jtemp11 = TransformInfoObjectConfigData_getInstance();
        
        objectConfigNode = this.document.getElementsByTagName(jtemp11.NAME).item(0);
        viewNodeList = objectConfigNode.getChildNodes();
        numberOfViews = viewNodeList.getLength();
        { int index; for (index = 0; index < numberOfViews; index++) {
            Node viewNode;
            NamedNodeMap viewAttributes;
            Attr attrNode;
            viewNode = viewNodeList.item(index);
            viewAttributes = viewNode.getAttributes();
            jtemp12 = TransformInfoData_getInstance();
            attrNode = ((Attr)(viewAttributes.getNamedItem(jtemp12.NAME)));
            jtemp13 = ((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface));
            if (jtemp13.compareTo(attrNode.getValue()) == 0) {
                return true;
            }
        } }
        return false;
   }
   NamedNodeMap getTemplateAttributes()
   {
      TransformInfoObjectConfigData jtemp15;
        Node componentNode;
        jtemp15 = TransformInfoObjectConfigData_getInstance();
        
        componentNode = this.document.getElementsByTagName(jtemp15.NAME).item(0);
        return componentNode.getAttributes();
   }
   virtual JString getName()
   {
      NamedNodeMap jtemp16;
      TransformInfoObjectConfigData jtemp17;
        Attr attrNode;
        jtemp17 = TransformInfoObjectConfigData_getInstance();
        jtemp16 = this.getTemplateAttributes();
        attrNode = ((Attr)(jtemp16.getNamedItem(jtemp17.NAME)));
        return attrNode.getValue();
   }
   virtual void setName(JString name)
   {
      NamedNodeMap jtemp18;
      TransformInfoObjectConfigData jtemp19;
        Attr attrNode;
        jtemp19 = TransformInfoObjectConfigData_getInstance();
        jtemp18 = this.getTemplateAttributes();
        attrNode = ((Attr)(jtemp18.getNamedItem(jtemp19.NAME)));
        attrNode.setValue(name);
   }
   BasicArrayList getNodeVector(JString nodeName)
   {
      TransformInfoData jtemp20;
      LogConfigTypeFactory jtemp22;
        NodeList componentsNodeList;
        componentsNodeList = this.document.getElementsByTagName(nodeName);
        if (componentsNodeList != null && componentsNodeList.getLength() > 0) {
            BasicArrayList viewNodeVector;
            int numberOfViews;
            jtemp20 = TransformInfoData_getInstance();
            
            viewNodeVector = DomSearchHelper_getAllNodes(jtemp20.NAME, componentsNodeList.item(0).getChildNodes());
            numberOfViews = viewNodeVector.size();
            jtemp22 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp22.VIEW)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Number Of "));
                stringBuffer.append(nodeName);
                stringBuffer.append(JR_lit(" Nodes: "));
                stringBuffer.appendint(numberOfViews);
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("getNodeVector(nodename)"));
            }
            return viewNodeVector;
        }
        return (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   BasicArrayList getTransformDomNodes_1(JString nodeName)
   {
        BasicArrayList viewVector;
        BasicArrayList viewNodeVector;
        int size;
        viewVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        viewNodeVector = this.getNodeVector(nodeName);
        size = viewNodeVector.size();
        { int index; for (index = 0; index < size; index++) {
            Node viewNode;
            viewNode = ((Node)(viewNodeVector.get_(index)));
            viewVector.add((TransformInfoDomNode { }).jinit_TransformInfoDomNode_1_Node(viewNode));
        } }
        return viewVector;
   }
   virtual BasicArrayList getTransforms_1(JString nodeName)
   {
      TransformInfoDomNode jtemp23;
        BasicArrayList viewVector;
        BasicArrayList viewNodeVector;
        int size;
        viewVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        viewNodeVector = this.getNodeVector(nodeName);
        size = viewNodeVector.size();
        { int index; for (index = 0; index < size; index++) {
            Node viewNode;
            viewNode = ((Node)(viewNodeVector.get_(index)));
            jtemp23 = (TransformInfoDomNode { }).jinit_TransformInfoDomNode_1_Node(viewNode);
            viewVector.add(jtemp23.getTransformInfoInterface());
        } }
        return viewVector;
   }
   virtual BasicArrayList getTransformsGroup(JString group)
   {
      LogConfigTypeFactory jtemp24;
      TransformInfosData jtemp25;
      LogConfigTypeFactory jtemp26;
      TransformInfoData jtemp27;
      LogConfigTypeFactory jtemp28;
        BasicArrayList viewVector;
        JString GROUP;
        NodeList componentsNodeList;
        jtemp24 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp24.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Started: ")), JR_ofString(group)), this, JR_lit("getTransformsGroup()"));
        }
        viewVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp25 = TransformInfosData_getInstance();
        GROUP = jtemp25.GROUP;
        componentsNodeList = this.document.getElementsByTagName(GROUP);
        if (componentsNodeList != null && componentsNodeList.getLength() > 0) {
            Node componentsNode;
            int length;
            BasicArrayList viewNodeVector;
            int numberOfViews;
            int size;
            componentsNode = componentsNodeList.item(0);
            length = componentsNodeList.getLength();
            { int index; for (index = 0; index < length; index++) {
                Node node;
                NamedNodeMap attributes;
                Attr attrNode;
                JString value;
                node = componentsNodeList.item(index);
                attributes = node.getAttributes();
                attrNode = ((Attr)(attributes.getNamedItem(GROUP)));
                value = attrNode.getValue();
                if (value.compareTo(group) == 0) {
                    componentsNode = node;
                    break;
                }
            } }
            jtemp27 = TransformInfoData_getInstance();
            viewNodeVector = DomSearchHelper_getAllNodes(jtemp27.NAME, componentsNode.getChildNodes());
            numberOfViews = viewNodeVector.size();
            jtemp28 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp28.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Number Of Nodes: ")), JR_ofInt(numberOfViews)), this, JR_lit("getTransformsGroup()"));
            }
            size = viewNodeVector.size();
            { int index; for (index = 0; index < size; index++) {
                Node viewNode;
                viewNode = ((Node)(viewNodeVector.get_(index)));
                viewVector.add((TransformInfoDomNode { }).jinit_TransformInfoDomNode_1_Node(viewNode));
            } }
        } else {
            jtemp26 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp26.VIEW)) {
                if (componentsNodeList == null) {
                    this.logUtil.putF(JR_lit("Number Of Nodes: NULL"), this, JR_lit("getTransformsGroup()"));
                } else {
                    this.logUtil.putF(JR_lit("Number Of Nodes: 0"), this, JR_lit("getTransformsGroup()"));
                }
            }
        }
        return viewVector;
   }
   virtual BasicArrayList getTransformDomNodes_0()
   {
      TransformInfosData jtemp29;
        jtemp29 = TransformInfosData_getInstance();
        return this.getTransformDomNodes_1(jtemp29.GROUP);
   }
   virtual BasicArrayList getTransforms()
   {
      TransformInfosData jtemp30;
        jtemp30 = TransformInfosData_getInstance();
        return this.getTransforms_1(jtemp30.NAME);
   }
   virtual BasicArrayList getGroupTransforms()
   {
      TransformInfosData jtemp31;
        jtemp31 = TransformInfosData_getInstance();
        return this.getTransforms_1(jtemp31.GROUP);
   }
   virtual BasicArrayList getParentTransforms()
   {
      TransformInfoData jtemp32;
        jtemp32 = TransformInfoData_getInstance();
        return this.getTransforms_1(jtemp32.PARENT);
   }
   Node getRootNode()
   {
      TransformInfoObjectConfigData jtemp34;
        jtemp34 = TransformInfoObjectConfigData_getInstance();
        
        return this.document.getElementsByTagName(jtemp34.NAME).item(0);
   }
   virtual void setOutputTypeName(JString outputTypeName)
   {
        this.outputTypeName = outputTypeName;
   }
   virtual JString getOutputTypeName()
   {
        return this.outputTypeName;
   }
   virtual JString getInputOutputTypeName()
   {
      InputOutputTypeData jtemp35;
      Node jtemp36;
        Node node;
        jtemp35 = InputOutputTypeData_getInstance();
        jtemp36 = this.getRootNode();
        node = DomSearchHelper_getNode(jtemp35.NAME, jtemp36.getChildNodes());
        return DomNodeHelper_getTextNodeValue_1(node);
   }
   virtual JString getInputOutputTypeFile()
   {
      InputOutputTypeData jtemp37;
      Node jtemp38;
        Node node;
        jtemp37 = InputOutputTypeData_getInstance();
        jtemp38 = this.getRootNode();
        node = DomSearchHelper_getNode(jtemp37.FILE_, jtemp38.getChildNodes());
        return DomNodeHelper_getTextNodeValue_1(node);
   }
   virtual JString getImportUriPath()
   {
      XslData jtemp39;
      Node jtemp40;
        Node node;
        jtemp39 = XslData_getInstance();
        jtemp40 = this.getRootNode();
        node = DomSearchHelper_getNode(jtemp39.ROOT_IMPORT_URI, jtemp40.getChildNodes());
        return DomNodeHelper_getTextNodeValue_1(node);
   }
   virtual JString toString()
   {
      LogConfigTypeFactory jtemp41;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.document != null) {
                { JString jreturnValue = XmlDocumentHelper_toString1(this.document); JR_pop(&jtry1); return jreturnValue; }
            } else {
                { JString jreturnValue = null; JR_pop(&jtry1); return jreturnValue; }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp41 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp41.VIEWERROR)) {
                this.logUtil.putF(JR_lit("DOM Document error"), this, this.commonStrings.TOSTRING);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void TransformInfoObjectConfig_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


