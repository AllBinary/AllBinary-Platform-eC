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
import "Document"
import "DomData"
import "HashMap"
import "StringUtil"
import "Set"
import "ClassUtil"
import "CommonSeps"
import "BasicArrayList"

public class ModDomHelper : JObject
{
public:
   ModDomHelper jinit_ModDomHelper_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void ModDomHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Node ModDomHelper_createTextNode(Document document, JString name, JString text)
{
        Node newValueNode;
        Node newValueTextNode;
        newValueNode = document.createElement(name);
        newValueTextNode = document.createTextNode(text);
        newValueNode.appendChild(newValueTextNode);
        return newValueNode;
}

Node ModDomHelper_createValueNode(Document document, JString text)
{
        return ModDomHelper_createTextNode(document, (DomData_jclinit(), DomData_VALUE), text);
}

Node ModDomHelper_createNameNode(Document document, JString text)
{
        return ModDomHelper_createTextNode(document, (DomData_jclinit(), DomData_NAME), text);
}

Node ModDomHelper_createIndexNode(Document document, int index)
{
      Integer jtemp1;
        jtemp1 = (Integer { }).jinit_Integer_1(index);
        return ModDomHelper_createTextNode(document, (DomData_jclinit(), DomData_INDEX), jtemp1.toString());
}

Node ModDomHelper_createNameValueNodes_4_DocumentStringStringString(Document document, JString elementName, JString nameText, JString valueText)
{
        Node newNode;
        newNode = document.createElement(elementName);
        newNode.appendChild(ModDomHelper_createNameNode(document, nameText));
        newNode.appendChild(ModDomHelper_createValueNode(document, valueText));
        return newNode;
}

Node ModDomHelper_createNameValueNodes_3_DocumentStringString(Document document, JString elementNameAndNameText, JString valueText)
{
        Node newNode;
        newNode = ModDomHelper_createNameValueNodes_4_DocumentStringStringString(document, elementNameAndNameText, elementNameAndNameText, valueText);
        return newNode;
}

Node ModDomHelper_createNameValueIndexNodes_4_DocumentStringintString(Document document, JString elementNameAndNameText, int index, JString valueText)
{
        Node newNode;
        newNode = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, elementNameAndNameText, valueText);
        newNode.appendChild(ModDomHelper_createIndexNode(document, index));
        return newNode;
}

Node ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(Document document, JString rootNode, HashMap hashMap)
{
        Node node;
        node = document.createElement(rootNode);
        return ModDomHelper_createNameValueNodes_3_DocumentNodeHashMap(document, node, hashMap);
}

Node ModDomHelper_createNameValueNodes_3_DocumentNodeHashMap(Document document, Node node, HashMap hashMap)
{
      CommonSeps jtemp2;
        StringUtil stringUtil;
        JObject keySet;
        JObject * keyArray;
        int size;
        stringUtil = StringUtil_getInstance();
        keySet = hashMap.keySet();
        keyArray = ((JObject *)((void * (*)(void *))JR_method(keySet, "toArray"))(keySet));
        size = JR_len(keyArray);
        { int i; for (i = 0; i < size; i++) {
            JObject objectKey;
            JString name;
            JObject anyType;
            objectKey = keyArray[i];
            name = ((JString)(objectKey));
            anyType = ((JObject)(hashMap.get_(objectKey)));
            if (anyType == null) {
                JString value;
                value = stringUtil.EMPTY_STRING;
                node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, name, value));
            } else if (JR_isA(anyType, class(JString))) {
                JString value;
                value = stringUtil.getNonNull(((JString)(anyType)));
                node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, name, value));
            } else if (JR_isA(anyType, class(HashMap))) {
                node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, name, hashMap));
            } else {
                jtemp2 = CommonSeps_getInstance();
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("HashMap value is the wrong instance and is: ")), JR_ofString(ClassUtil_viewAll_2_ObjectString(anyType, jtemp2.NEW_LINE)))));
            }
        } }
        return node;
}

Node ModDomHelper_createNameValueNodes_4_DocumentStringStringBasicArrayList(Document document, JString rootNodeName, JString duplicateNodeName, BasicArrayList valueVector)
{
        StringUtil stringUtil;
        Node node;
        int size;
        stringUtil = StringUtil_getInstance();
        node = document.createElement(rootNodeName);
        size = valueVector.size();
        { int i; for (i = 0; i < size; i++) {
            JString value;
            value = stringUtil.getNonNull(((JString)(valueVector.get_(i))));
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, duplicateNodeName, value));
        } }
        return node;
}

Node ModDomHelper_createNameValueIndexNodes_4_DocumentStringStringBasicArrayList(Document document, JString rootNodeName, JString duplicateNodeName, BasicArrayList valueVector)
{
        StringUtil stringUtil;
        Node node;
        int size;
        stringUtil = StringUtil_getInstance();
        node = document.createElement(rootNodeName);
        size = valueVector.size();
        { int index; for (index = 0; index < size; index++) {
            JString value;
            value = stringUtil.getNonNull(((JString)(valueVector.get_(index))));
            node.appendChild(ModDomHelper_createNameValueIndexNodes_4_DocumentStringintString(document, duplicateNodeName, index, value));
        } }
        return node;
}

Node ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(Document document, JString rootNode, HashMap hashMap)
{
        Node node;
        node = document.createElement(rootNode);
        return ModDomHelper_createNodeWithValueNodes_3_DocumentNodeHashMap(document, node, hashMap);
}

Node ModDomHelper_createNodeWithValueNodes_3_DocumentNodeHashMap(Document document, Node node, HashMap hashMap)
{
        StringUtil stringUtil;
        JObject keySet;
        JObject * keyArray;
        int size;
        stringUtil = StringUtil_getInstance();
        keySet = hashMap.keySet();
        keyArray = ((JObject *)((void * (*)(void *))JR_method(keySet, "toArray"))(keySet));
        size = JR_len(keyArray);
        { int i; for (i = 0; i < size; i++) {
            JString name;
            JObject anyType;
            JString value;
            name = ((JString)(keyArray[i]));
            anyType = ((JObject)(hashMap.get_(name)));
            value = stringUtil.getNonNull(((JString)(anyType)));
            node.appendChild(ModDomHelper_createTextNode(document, name, value));
        } }
        return node;
}


