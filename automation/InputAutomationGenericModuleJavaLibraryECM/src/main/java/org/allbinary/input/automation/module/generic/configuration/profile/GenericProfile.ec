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
import "LogUtil"
import "BasicArrayList"
import "GenericProfileActions"
import "DomNodeHelper"
import "BasicArrayListD"
import "NodeList"
import "Node"
import "GenericProfileDataWorkerData"
import "GenericProfileDataWorkerType"
import "ModDomHelper"
import "GenericProfileData"
import "Document"

public class GenericProfile : JObject
{
public:
   LogUtil logUtil;
   JString name;
   BasicArrayList vector;
   GenericProfileActions genericProfileActions;

   void jfields_GenericProfile()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GenericProfile jinit_GenericProfile_1_Node(Node node)
   {
      jinit_JObject_0();
      jfields_GenericProfile();
      {
        NodeList nodeList;
        this.setName(DomNodeHelper_getTextNodeValue_1(node));
        this.vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        nodeList = node.getChildNodes();
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Name: ")), JR_ofString(this.getName()))), JR_ofString(JR_lit(" Child Nodes: ")))), JR_ofObject(nodeList.getLength())), this, JR_lit("Contructor"));
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node profileNode;
            profileNode = nodeList.item(index);
            
            if (profileNode.getNodeName().compareTo((GenericProfileDataWorkerData_jclinit(), GenericProfileDataWorkerData_NAME)) == 0) {
                GenericProfileDataWorkerType genericProfileDataWorkerType;
                genericProfileDataWorkerType = GenericProfileDataWorkerType_getInstance1(profileNode);
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Adding GenericProfileDataWorkerType: ")), JR_ofString(genericProfileDataWorkerType.toString())), this, JR_lit("Contructor"));
                this.vector.add(genericProfileDataWorkerType);
            }
        } }
      }
      return this;
   }
   GenericProfile jinit_GenericProfile_1_String(JString name)
   {
      jinit_JObject_0();
      jfields_GenericProfile();
      {
        this.setName(name);
        this.vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual BasicArrayList getGenericProfileDataWorkerTypeVector()
   {
        return this.vector;
   }
   virtual void add(GenericProfileDataWorkerType genericProfileDataWorkerType)
   {
        if (!this.vector.contains(genericProfileDataWorkerType)) {
            this.vector.add(genericProfileDataWorkerType);
        }
   }
   virtual void remove(GenericProfileDataWorkerType genericProfileDataWorkerType)
   {
        this.vector.remove(genericProfileDataWorkerType);
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        int size;
        node = ModDomHelper_createTextNode(document, (GenericProfileData_jclinit(), GenericProfileData_NAME), this.name);
        size = this.vector.size();
        { int index; for (index = 0; index < size; index++) {
            GenericProfileDataWorkerType genericProfileDataWorkerType;
            genericProfileDataWorkerType = ((GenericProfileDataWorkerType)(this.vector.get_(index)));
            node.appendChild(genericProfileDataWorkerType.toXmlNode(document));
        } }
        return node;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual GenericProfileActions getGenericProfileActions()
   {
        return this.genericProfileActions;
   }
   virtual void setGenericProfileActions(GenericProfileActions genericProfileActions)
   {
        this.genericProfileActions = genericProfileActions;
   }
};


void GenericProfile_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


