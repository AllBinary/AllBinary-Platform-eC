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
import "BasicArrayList"
import "BasicArrayListD"

public class DomSearchHelper : JObject
{
public:
   DomSearchHelper jinit_DomSearchHelper_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void DomSearchHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Node DomSearchHelper_getNodeNoThrow(JString nodeName, NodeList nodeList)
{
        int numberOfNodes;
        numberOfNodes = nodeList.getLength();
        { int index; for (index = 0; index < numberOfNodes; index++) {
            Node node;
            node = nodeList.item(index);
            
            if (node.getNodeName().compareTo(nodeName) == 0) {
                return node;
            }
        } }
        return null;
}

Node DomSearchHelper_getNode(JString nodeName, NodeList nodeList)
{
        Node node;
        node = DomSearchHelper_getNodeNoThrow(nodeName, nodeList);
        if (node != null) {
            return node;
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(nodeName), JR_ofString(JR_lit(" Node Not Found in search")))));
        }
}

NodeList DomSearchHelper_getChildNodeList(JString nodeName, NodeList nodeList)
{
        Node node;
        node = DomSearchHelper_getNode(nodeName, nodeList);
        return node.getChildNodes();
}

BasicArrayList DomSearchHelper_getAllNodes(JString nodeName, NodeList nodeList)
{
        BasicArrayList vector;
        vector = DomSearchHelper_getAllNodesNoThrow(nodeName, nodeList);
        if (vector == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(nodeName), JR_ofString(JR_lit(" Node Not Found in search")))));
        } else {
            return vector;
        }
}

BasicArrayList DomSearchHelper_getAllNodesNoThrow(JString nodeName, NodeList nodeList)
{
        BasicArrayList nodeVector;
        int numberOfNodes;
        nodeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        numberOfNodes = nodeList.getLength();
        { int index; for (index = 0; index < numberOfNodes; index++) {
            Node node;
            node = nodeList.item(index);
            
            if (node.getNodeName().compareTo(nodeName) == 0) {
                nodeVector.add(node);
            }
        } }
        return nodeVector;
}


