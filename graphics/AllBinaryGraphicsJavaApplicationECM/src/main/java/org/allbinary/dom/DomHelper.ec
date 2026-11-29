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
// package org.allbinary.dom
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "DocumentBuilderFactory"
import "DocumentBuilder"
import "Document"
import "File"
import "DOMSource"
import "ByteArrayOutputStream"
import "StreamResult"
import "TransformerFactory"
import "Transformer"
import "Node"
import "NodeList"
import "BasicArrayListD"
import "BasicArrayList"

public class DomHelper : JObject
{
public:
   LogUtil logUtil;

   void jfields_DomHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   DomHelper jinit_DomHelper_0()
   {
      jinit_JObject_0();
      jfields_DomHelper();
      {
      }
      return this;
   }
   virtual Document createDocument_0()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            DocumentBuilderFactory factory;
            DocumentBuilder builder;
            Document document;
            factory = DocumentBuilderFactory_newInstance();
            builder = factory.newDocumentBuilder();
            document = builder.newDocument();
            { Document jreturnValue = document; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Document createDocument_1(File xmlFile)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            DocumentBuilderFactory factory;
            DocumentBuilder builder;
            Document document;
            factory = DocumentBuilderFactory_newInstance();
            builder = factory.newDocumentBuilder();
            document = builder.parse(xmlFile);
            { Document jreturnValue = document; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString toString1(Document document)
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            DOMSource domSource;
            ByteArrayOutputStream byteArrayOutputStream;
            StreamResult streamResult;
            TransformerFactory copyTransformerFactory;
            Transformer copyTransformer;
            domSource = (DOMSource { }).jinit_DOMSource_1(document);
            byteArrayOutputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            streamResult = (StreamResult { }).jinit_StreamResult_1(byteArrayOutputStream);
            copyTransformerFactory = TransformerFactory_newInstance();
            copyTransformer = copyTransformerFactory.newTransformer();
            copyTransformer.transform(domSource, streamResult);
            { JString jreturnValue = byteArrayOutputStream.toString(); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JR_throw(e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void save(File file, Document document)
   {
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            TransformerFactory copyTransformerFactory;
            Transformer copyTransformer;
            DOMSource domSource;
            StreamResult streamResult;
            copyTransformerFactory = TransformerFactory_newInstance();
            copyTransformer = copyTransformerFactory.newTransformer();
            domSource = (DOMSource { }).jinit_DOMSource_1(document);
            file.createNewFile();
            streamResult = (StreamResult { }).jinit_StreamResult_1(file);
            copyTransformer.transform(domSource, streamResult);
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            JR_throw(e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual NodeList getChildNodeList(JString nodeName, NodeList nodeList)
   {
        int numberOfNodes;
        numberOfNodes = nodeList.getLength();
        { int index; for (index = 0; index < numberOfNodes; index++) {
            Node node;
            node = nodeList.item(index);
            
            if (node.getNodeName().compareTo(nodeName) == 0) {
                return node.getChildNodes();
            }
        } }
        JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(nodeName), JR_ofString(JR_lit(" Node Not Found")))));
   }
   virtual BasicArrayList getChildrenWithoutTextNodes(JString nodeName, NodeList nodeList)
   {
        BasicArrayList list;
        NodeList childNodeList;
        int numberOfChildren;
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        childNodeList = this.getChildNodeList(nodeName, nodeList);
        numberOfChildren = childNodeList.getLength();
        { int index; for (index = 0; index < numberOfChildren; index++) {
            Node node;
            node = childNodeList.item(index);
            if (node.getNodeType() != Node_TEXT_NODE) {
                list.add(node);
            }
        } }
        return list;
   }
   virtual BasicArrayList getWithoutTextNodes(NodeList nodeList)
   {
        BasicArrayList list;
        int numberOfChildren;
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        numberOfChildren = nodeList.getLength();
        { int index; for (index = 0; index < numberOfChildren; index++) {
            Node node;
            node = nodeList.item(index);
            if (node.getNodeType() != Node_TEXT_NODE) {
                list.add(node);
            }
        } }
        return list;
   }
   virtual Node searchNodeList_2_StringNodeList(JString nodeName, NodeList nodeList)
   {
        int numberOfNodes;
        numberOfNodes = nodeList.getLength();
        { int index; for (index = 0; index < numberOfNodes; index++) {
            Node node;
            node = nodeList.item(index);
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("NodeName: ")), JR_ofObject(node.getNodeName())), this, JR_lit("searchNodeList"));
            
            if (node.getNodeName().compareTo(nodeName) == 0) {
                return node;
            }
        } }
        JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(nodeName), JR_ofString(JR_lit(" Node Not Found in search")))));
   }
   virtual Node searchNodeList_2_StringBasicArrayList(JString nodeName, BasicArrayList nodeList)
   {
        int numberOfNodes;
        numberOfNodes = nodeList.size();
        { int index; for (index = 0; index < numberOfNodes; index++) {
            Node node;
            node = ((Node)(nodeList.get_(index)));
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("NodeName: ")), JR_ofObject(node.getNodeName())), this, JR_lit("searchNodeList"));
            
            if (node.getNodeName().compareTo(nodeName) == 0) {
                return node;
            }
        } }
        JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(nodeName), JR_ofString(JR_lit(" Node Not Found in search")))));
   }
};

DomHelper DomHelper_instance;

void DomHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DomHelper_instance = (DomHelper { }).jinit_DomHelper_0();
}

DomHelper DomHelper_getInstance()
{
        return (DomHelper_jclinit(), DomHelper_instance);
}


