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
// package org.allbinary.logic.communication.http.request
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RequestParams"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HttpServletRequest"
import "PageContext"
import "Node"
import "Set"
import "ModDomHelper"
import "Document"
import "HashMap"
import "DomData"
import "NameSpaceRequestParamData"
import "NameSpaceRequestParam"
import "DomSearchHelper"
import "XmlDocumentHelper"
import "StringMaker"
import "StringUtil"
import "DomNodeHelper"
import "BasicArrayList"
import "CommonSeps"
import "DomDocumentHelper"
import "StdUtil"

//containing string values and other hashmaps of the like
public class NameSpaceRequestParams : RequestParams
{
public:
   LogUtil logUtil;

   void jfields_NameSpaceRequestParams()
   {
    this.logUtil = LogUtil_getInstance();
   }
   NameSpaceRequestParams jinit_NameSpaceRequestParams_0()
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_RequestParams_0();
        jfields_NameSpaceRequestParams();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.HTTPREQUEST)) {
            this.logUtil.putF(JR_lit("Constructing empty"), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   NameSpaceRequestParams jinit_NameSpaceRequestParams_1_HttpServletRequest(HttpServletRequest httpServletRequest)
   {
      LogConfigTypeFactory jtemp2;
      {
        jinit_RequestParams_1_HttpServletRequest(httpServletRequest);
        jfields_NameSpaceRequestParams();
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.HTTPREQUEST)) {
            this.logUtil.putF(JR_lit("Constructing from HttpServletRequest"), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   NameSpaceRequestParams jinit_NameSpaceRequestParams_1_PageContext(PageContext pageContext)
   {
      LogConfigTypeFactory jtemp3;
      {
        jinit_RequestParams_1_PageContext(pageContext);
        jfields_NameSpaceRequestParams();
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.HTTPREQUEST)) {
            this.logUtil.putF(JR_lit("Constructing from PageContext"), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   Node createPackageNode(Document document, JString packageName, HashMap packagePropertiesHashMap)
   {
        Node node;
        JObject propertyKeySet;
        JObject * propertyKeySetArray;
        int size;
        node = document.createElement(packageName);
        propertyKeySet = packagePropertiesHashMap.keySet();
        propertyKeySetArray = ((JObject *)((void * (*)(void *))JR_method(propertyKeySet, "toArray"))(propertyKeySet));
        size = JR_len(propertyKeySetArray);
        { int index; for (index = 0; index < size; index++) {
            JString propertyName;
            JString propertyValue;
            Node propertyNode;
            propertyName = ((JString)(propertyKeySetArray[index]));
            propertyValue = ((JString)(packagePropertiesHashMap.get_(propertyName)));
            propertyNode = ModDomHelper_createTextNode(document, propertyName, propertyValue);
            node.appendChild(propertyNode);
        } }
        return node;
   }
   Node createPackageMultiNode(Document document, NameSpaceRequestParam nameSpaceRequestParam, JString packageName, HashMap packagePropertiesHashMap)
   {
      LogConfigTypeFactory jtemp4;
        int beginIndex;
        JString indexValue;
        JString multiElementPackage;
        JString selectedValue;
        JString propertyValue;
        Node nextNode;
        Node indexNode;
        beginIndex = packageName.indexOfChar_1(((uint16) '['));
        indexValue = packageName.substring_2(beginIndex + 1, packageName.length() - 1);
        multiElementPackage = packageName.substring_2(0, beginIndex);
        selectedValue = nameSpaceRequestParam.getValue();
        propertyValue = ((JString)(packagePropertiesHashMap.get_((DomData_jclinit(), DomData_VALUE))));
        if (propertyValue.compareTo((NameSpaceRequestParamData_jclinit(), NameSpaceRequestParamData_VALUE)) != 0) {
            selectedValue = propertyValue;
        }
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.HTTPREQUEST)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("\nAppending Multinode Element: ")), JR_ofString(multiElementPackage))), JR_ofString(JR_lit("[")))), JR_ofString(indexValue))), JR_ofString(JR_lit("] ")))), JR_ofString(selectedValue)), this, JR_lit("createPackageMultiNode"));
        }
        nextNode = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, multiElementPackage, selectedValue);
        indexNode = ModDomHelper_createTextNode(document, (DomData_jclinit(), DomData_INDEX), indexValue);
        nextNode.appendChild(indexNode);
        return nextNode;
   }
   Node getRootNode(JString rootElementPackage, HashMap packagePropertiesHashMap, Document document)
   {
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
      LogConfigTypeFactory jtemp7;
        Node rootNode;
        rootNode = DomSearchHelper_getNodeNoThrow(rootElementPackage, document.getChildNodes());
        if (rootNode == null) {
            Node node;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.HTTPREQUEST)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("\nAppending Document Root: ")), JR_ofString(JR_lit("\nElementName: ")))), JR_ofString(rootElementPackage))), JR_ofString(JR_lit("\nProperties: ")))), JR_ofString(packagePropertiesHashMap.toString())), this, JR_lit("getRootNode"));
            }
            node = this.createPackageNode(document, rootElementPackage, packagePropertiesHashMap);
            document.appendChild(node);
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.HTTPREQUEST)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("\nAppended Document Created: ")), JR_ofString(XmlDocumentHelper_toString1(document))), this, JR_lit("getRootNode"));
            }
            return node;
        } else {
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.HTTPREQUEST)) {
                this.logUtil.putF(JR_lit("\nUsing Existing Root Node"), this, JR_lit("getRootNode"));
            }
            return rootNode;
        }
   }
   Node addNewProperties(Document document, Node node, HashMap nextPackagePropertiesHashMap)
   {
      LogConfigTypeFactory jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringUtil jtemp14;
      LogConfigTypeFactory jtemp15;
      LogConfigTypeFactory jtemp16;
      LogConfigTypeFactory jtemp17;
        JObject propertyNameSet;
        JObject * propertyNameSetArray;
        int size;
        jtemp8 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.HTTPREQUEST)) {
            jtemp13 = (StringMaker { }).jinit_StringMaker_0();
            jtemp12 = jtemp13.append(JR_lit("\nAdding Any New Properties: "));
            jtemp11 = jtemp12.append(nextPackagePropertiesHashMap.toString());
            jtemp10 = jtemp11.append(JR_lit("\nto node: "));
            jtemp9 = jtemp10.append(node.getNodeName());
            this.logUtil.putF(jtemp9.toString(), this, JR_lit("addNewProperties"));
        }
        propertyNameSet = nextPackagePropertiesHashMap.keySet();
        propertyNameSetArray = ((JObject *)((void * (*)(void *))JR_method(propertyNameSet, "toArray"))(propertyNameSet));
        size = JR_len(propertyNameSetArray);
        { int index; for (index = 0; index < size; index++) {
            JString nextPropertyName;
            JString propertyValue;
            Node valueNode;
            nextPropertyName = ((JString)(propertyNameSetArray[index]));
            jtemp14 = StringUtil_getInstance();
            propertyValue = jtemp14.getNonNull(((JString)(nextPackagePropertiesHashMap.get_(nextPropertyName))));
            valueNode = DomSearchHelper_getNodeNoThrow(nextPropertyName, node.getChildNodes());
            if (valueNode != null) {
                JString existingElementNodeTextNodeValue;
                existingElementNodeTextNodeValue = DomNodeHelper_getTextNodeValue_1(valueNode);
                jtemp16 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.HTTPREQUEST)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("\nIf property: \"")), JR_ofString(nextPropertyName))), JR_ofString(JR_lit(" is the same as:\n")))), JR_ofString(JR_lit("Node: ")))), JR_ofObject(node.getNodeName()))), JR_ofString(JR_lit(" then: ")))), JR_ofString(propertyValue))), JR_ofString(JR_lit("==")))), JR_ofString(existingElementNodeTextNodeValue)), this, JR_lit("addNewProperties"));
                }
                if (propertyValue.compareTo(existingElementNodeTextNodeValue) != 0) {
                    jtemp17 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.HTTPREQUEST)) {
                        this.logUtil.putF(JR_lit("At least one Property from NameSpaceRequest Package was different from Node"), this, JR_lit("addNewProperties"));
                    }
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("Property Modifications Should Not Occur")));
                }
            } else {
                Node newPropertyNode;
                jtemp15 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.HTTPREQUEST)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Adding a new Property: ")), JR_ofString(nextPropertyName))), JR_ofString(JR_lit("=")))), JR_ofString(propertyValue)), this, JR_lit("addNewProperties"));
                }
                newPropertyNode = ModDomHelper_createTextNode(document, nextPropertyName, propertyValue);
                node.appendChild(newPropertyNode);
            }
        } }
        return node;
   }
   bool isElementValueTextNodeEqual(HashMap nextPackagePropertiesHashMap, Node node)
   {
      LogConfigTypeFactory jtemp18;
      LogConfigTypeFactory jtemp19;
        JString propertyValue;
        Node valueNode;
        jtemp18 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.HTTPREQUEST)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("\nComparing the value property in: ")), JR_ofString(nextPackagePropertiesHashMap.toString()))), JR_ofString(JR_lit("\nto node child leaves of node: ")))), JR_ofObject(node.getNodeName())), this, JR_lit("isElementValueTextNodeEqual"));
        }
        propertyValue = ((JString)(nextPackagePropertiesHashMap.get_((DomData_jclinit(), DomData_VALUE))));
        valueNode = DomSearchHelper_getNodeNoThrow((DomData_jclinit(), DomData_VALUE), node.getChildNodes());
        if (valueNode != null) {
            JString existingElementNodeTextNodeValue;
            existingElementNodeTextNodeValue = DomNodeHelper_getTextNodeValue_1(valueNode);
            if (propertyValue.compareTo(existingElementNodeTextNodeValue) == 0) {
                jtemp19 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.HTTPREQUEST)) {
                    this.logUtil.putF(JR_lit("Value Node is the same"), this, JR_lit("isElementValueTextNodeEqual"));
                }
                return true;
            }
        } else {
            return true;
        }
        return false;
   }
   int isElementValueTextNodeUnique(HashMap nextPackagePropertiesHashMap, BasicArrayList elementNodeVector)
   {
      LogConfigTypeFactory jtemp20;
        int size;
        jtemp20 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.HTTPREQUEST)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("\nComparing Properties of: ")), JR_ofInt(elementNodeVector.size()))), JR_ofString(JR_lit(" Nodes"))), this, JR_lit("isElementValueTextNodeUnique"));
        }
        size = elementNodeVector.size();
        { int index; for (index = 0; index < size; index++) {
            Node existingElementNode;
            existingElementNode = ((Node)(elementNodeVector.get_(index)));
            if (this.isElementValueTextNodeEqual(nextPackagePropertiesHashMap, existingElementNode)) {
                return index;
            }
        } }
        return -1;
   }
   Document addChildren(Document document, Node rootNode, NameSpaceRequestParam nameSpaceRequestParam)
   {
      LogConfigTypeFactory jtemp21;
      StringMaker jtemp22;
      StringMaker jtemp23;
      StringMaker jtemp24;
      StringMaker jtemp25;
      StringMaker jtemp26;
      LogConfigTypeFactory jtemp27;
      CommonSeps jtemp28;
      CommonSeps jtemp29;
      LogConfigTypeFactory jtemp30;
      LogConfigTypeFactory jtemp31;
      LogConfigTypeFactory jtemp32;
      LogConfigTypeFactory jtemp33;
      LogConfigTypeFactory jtemp34;
        Node node;
        BasicArrayList packageVector;
        int size;
        node = rootNode;
        packageVector = nameSpaceRequestParam.getPackages();
        size = packageVector.size();
        { int index; for (index = 1; index < size; index++) {
            JString nextPackageName;
            HashMap nextPackagePropertiesHashMap;
            BasicArrayList elementNodeVector;
            int isElementValueTextNodeUniqueIndex;
            nextPackageName = ((JString)(packageVector.get_(index)));
            jtemp21 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.HTTPREQUEST)) {
                jtemp26 = (StringMaker { }).jinit_StringMaker_0();
                jtemp25 = jtemp26.append(JR_lit("\nTrying to Add Child to Node: "));
                jtemp24 = jtemp25.append(node.getNodeName());
                jtemp23 = jtemp24.append(JR_lit("\nwith new PackageName: "));
                jtemp22 = jtemp23.append(nextPackageName);
                this.logUtil.putF(jtemp22.toString(), this, JR_lit("addChildren"));
            }
            nextPackagePropertiesHashMap = nameSpaceRequestParam.getPackageProperties(index);
            elementNodeVector = DomSearchHelper_getAllNodesNoThrow(nextPackageName, node.getChildNodes());
            jtemp27 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp27.HTTPREQUEST)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("\nDocument Contains ")), JR_ofInt(elementNodeVector.size()))), JR_ofString(JR_lit(" Node(s) With Same Name"))), this, JR_lit("addChildren"));
            }
            isElementValueTextNodeUniqueIndex = this.isElementValueTextNodeUnique(nextPackagePropertiesHashMap, elementNodeVector);
            jtemp28 = CommonSeps_getInstance();
            if ((elementNodeVector.size() == 0 || isElementValueTextNodeUniqueIndex == -1) && !nextPackageName.endsWith(jtemp28.BRACKET_CLOSE)) {
                Node nextNode;
                nextNode = this.createPackageNode(document, nextPackageName, nextPackagePropertiesHashMap);
                node.appendChild(nextNode);
                node = nextNode;
                jtemp34 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp34.HTTPREQUEST)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("\nAppended Package: ")), JR_ofObject(node.getNodeName())), this, JR_lit("addChildren"));
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("\nAppended Document Created: ")), JR_ofString(XmlDocumentHelper_toString1(document))), this, JR_lit("addChildren"));
                }
            } else if (nextPackageName.endsWith(jtemp29.BRACKET_CLOSE)) {
                Node nextNode;
                jtemp32 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp32.HTTPREQUEST)) {
                    this.logUtil.putF(JR_lit("Package is MultiNode: just append"), this, JR_lit("addChildren"));
                }
                nextNode = this.createPackageMultiNode(document, nameSpaceRequestParam, nextPackageName, nextPackagePropertiesHashMap);
                node.appendChild(nextNode);
                node = nextNode;
                jtemp33 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp33.HTTPREQUEST)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("\nAppended Multinode Element: ")), JR_ofString(XmlDocumentHelper_toString1(document))), this, JR_lit("addChildren"));
                }
            } else {
                Node nodeNameDuplicateNode;
                jtemp30 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp30.HTTPREQUEST)) {
                    this.logUtil.putF(JR_lit("Value Node already exists: Now compare (properties to leaf nodes)"), this, JR_lit("addChildren"));
                }
                nodeNameDuplicateNode = ((Node)(elementNodeVector.get_(isElementValueTextNodeUniqueIndex)));
                node = this.addNewProperties(document, nodeNameDuplicateNode, nextPackagePropertiesHashMap);
                jtemp31 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp31.HTTPREQUEST)) {
                    this.logUtil.putF(JR_lit("\nDuplicate Node Found: Moving to next child ^"), this, JR_lit("addChildre"));
                }
            }
        } }
        return document;
   }
   Document addNameSpace(JString key, JString value, Document document)
   {
      LogConfigTypeFactory jtemp35;
      StringMaker jtemp36;
      StringMaker jtemp37;
      StringMaker jtemp38;
      StringMaker jtemp39;
      StringMaker jtemp40;
        NameSpaceRequestParam nameSpaceRequestParam;
        BasicArrayList packageVector;
        int size;
        jtemp35 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp35.HTTPREQUEST)) {
            jtemp40 = (StringMaker { }).jinit_StringMaker_0();
            jtemp39 = jtemp40.append(JR_lit("NameSpace key: "));
            jtemp38 = jtemp39.append(key);
            jtemp37 = jtemp38.append(JR_lit(" Value: "));
            jtemp36 = jtemp37.append(value);
            this.logUtil.putF(jtemp36.toString(), this, JR_lit("addNameSpace"));
        }
        nameSpaceRequestParam = (NameSpaceRequestParam { }).jinit_NameSpaceRequestParam_2(key, value);
        packageVector = nameSpaceRequestParam.getPackages();
        size = packageVector.size();
        { int index; for (index = 0; index < size; index++) {
            JString packageName;
            HashMap packagePropertiesHashMap;
            Node rootNode;
            packageName = ((JString)(packageVector.get_(index)));
            packagePropertiesHashMap = nameSpaceRequestParam.getPackageProperties(packageVector.indexOf(packageName));
            rootNode = this.getRootNode(packageName, packagePropertiesHashMap, document);
            if (index < size - 1) {
                return this.addChildren(document, ((Node)(rootNode)), nameSpaceRequestParam);
            }
        } }
        return document;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp41;
      JObject jtemp42;
      LogConfigTypeFactory jtemp43;
      JObject jtemp44;
      LogConfigTypeFactory jtemp46;
      JObject jtemp47;
      JObject jtemp48;
      JObject jtemp49;
      LogConfigTypeFactory jtemp50;
      JObject jtemp51;
      LogConfigTypeFactory jtemp52;
      LogConfigTypeFactory jtemp53;
      JObject jtemp54;
        Document document;
        HashMap hashMap;
        JObject keys;
        JObject * keyArray;
        int keySize;
        document = DomDocumentHelper_create_0();
        jtemp41 = StdUtil_getInstance();
        hashMap = jtemp41.createHashMap();
        jtemp42 = this.getMap();
        keys = ((JObject)((void * (*)(void *))JR_method(jtemp42, "keySet"))(jtemp42));
        keyArray = ((JObject *)((void * (*)(void *))JR_method(keys, "toArray"))(keys));
        keySize = JR_len(keyArray);
        jtemp43 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp43.HTTPREQUEST)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("NameSpace Request Size: ")), JR_ofInt(((int (*)(void *))JR_method(keys, "size"))(keys))), this, JR_lit("toHashMap"));
        }
        { int i; for (i = 0; i < keySize; i++) {
            JString key;
            JObject anyType;
            JString className;
            key = ((JString)(keyArray[i]));
            jtemp44 = this.getMap();
            anyType = ((JObject)((void * (*)(void *, int))JR_method(jtemp44, "get_"))(jtemp44, key));
            
            className = ((JString)(JR_getClass(anyType).getName()));
            jtemp46 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp46.HTTPREQUEST)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Request Param Class: ")), JR_ofString(className)), this, JR_lit("toHashMap"));
            }
            jtemp47 = this.getMap();
            if (JR_isA(((JObject)((void * (*)(void *, int))JR_method(jtemp47, "get_"))(jtemp47, key)), class(JString))) {
                JString value;
                jtemp51 = this.getMap();
                value = ((JString)(((JObject)((void * (*)(void *, int))JR_method(jtemp51, "get_"))(jtemp51, key))));
                if (key.indexOf_1((NameSpaceRequestParamData_jclinit(), NameSpaceRequestParamData_NAME)) < 0) {
                    jtemp52 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp52.HTTPREQUEST)) {
                        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Not NameSpace key: ")), JR_ofString(key))), JR_ofString(JR_lit(" Value: ")))), JR_ofString(value)), this, JR_lit("toHashMap()"));
                    }
                    hashMap.put(JString_copy(key), JString_copy(value));
                } else {
                    document = this.addNameSpace(JString_copy(key), JString_copy(value), document);
                }
            } else if (JR_isA(((JObject)((void * (*)(void *, int))JR_method(jtemp48, "get_"))(jtemp48, key)), class())) {
                JString * values;
                jtemp49 = this.getMap();
                values = ((JString *)(((JObject)((void * (*)(void *, int))JR_method(jtemp49, "get_"))(jtemp49, key))));
                if (key.indexOf_1((NameSpaceRequestParamData_jclinit(), NameSpaceRequestParamData_NAME)) < 0) {
                    jtemp50 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp50.HTTPREQUEST)) {
                        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Not NameSpace key: ")), JR_ofString(key))), JR_ofString(JR_lit(" Value: ")))), JR_ofString(values[0])), this, JR_lit("toHashMap()"));
                    }
                    hashMap.put(JString_copy(key), JString_copy(values[0]));
                } else {
                    document = this.addNameSpace(JString_copy(key), JString_copy(values[0]), document);
                }
            }
        } }
        jtemp53 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp53.HTTPREQUEST)) {
            jtemp54 = this.getMap();
            this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("NameSpaceRequestParams: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(jtemp54, "toString"))(jtemp54))))), JR_ofString(JR_lit("\ntoHashMap(): ")))), JR_ofString(hashMap.toString()))), JR_ofString(JR_lit("\nDocument Created: ")))), JR_ofString(XmlDocumentHelper_toString1(document))), this, JR_lit("toHashMap()"));
        }
        hashMap.put((NameSpaceRequestParamData_jclinit(), NameSpaceRequestParamData_DOCUMENT), document);
        return hashMap;
   }
};


void NameSpaceRequestParams_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


