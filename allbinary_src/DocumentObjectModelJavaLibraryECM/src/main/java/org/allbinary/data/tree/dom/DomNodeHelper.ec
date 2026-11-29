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
// package org.allbinary.data.tree.dom
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Node"
import "NodeList"
import "StringUtil"
import "DomSearchHelper"
import "StringMaker"

public class DomNodeHelper : JObject
{
public:
   DomNodeHelper jinit_DomNodeHelper_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void DomNodeHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Node DomNodeHelper_getFirstChildElement(Node parentNode)
{
        Node node;
        node = parentNode.getFirstChild();
        if (node != null && node.getNodeType() != Node_ELEMENT_NODE) {
            NodeList nodeList;
            nodeList = parentNode.getChildNodes();
            { int index; for (index = 0; index < nodeList.getLength(); index++) {
                node = nodeList.item(index);
                if (node.getNodeType() == 1) {
                    break;
                }
            } }
        }
        return node;
}

JString DomNodeHelper_getTextNodeValue_1(Node node)
{
      StringUtil jtemp1;
        Node nodeTextNode;
        nodeTextNode = node.getFirstChild();
        if (nodeTextNode != null) {
            return nodeTextNode.getNodeValue();
        } else {
            jtemp1 = StringUtil_getInstance();
            return jtemp1.EMPTY_STRING;
        }
}

JString DomNodeHelper_getTextNodeValue_2(JString nodeName, NodeList nodeList)
{
        Node node;
        node = DomSearchHelper_getNode(nodeName, nodeList);
        return DomNodeHelper_getTextNodeValue_1(node);
}

JString DomNodeHelper_getTextNodesValue(Node node)
{
        StringMaker stringBuffer;
        NodeList nodeList;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        nodeList = node.getChildNodes();
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node nodeTextNode;
            nodeTextNode = nodeList.item(index);
            if (nodeTextNode.getNodeType() == Node_TEXT_NODE) {
                if (nodeTextNode != null) {
                    stringBuffer.append(nodeTextNode.getNodeValue());
                }
            }
        } }
        return stringBuffer.toString();
}


