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
import "TransformInfoDomNode"
import "DomNodeInterface"
import "TransformInfoInterface"
import "TransformInfoData"
import "Node"
import "Attr"
import "NamedNodeMap"
import "Document"

public class TransformInfoDomNodeView : TransformInfoDomNode
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || TransformInfoDomNode::jimplements(jname);
   }
   TransformInfoDomNodeView jinit_TransformInfoDomNodeView_2_TransformInfoInterfaceString(JObject transformInfoInterface, JString mapping)
   {
      {
        jinit_TransformInfoDomNode_2_TransformInfoInterfaceString(transformInfoInterface, mapping);
      }
      return this;
   }
   TransformInfoDomNodeView jinit_TransformInfoDomNodeView_1_TransformInfoInterface(JObject transformInfoInterface)
   {
      {
        jinit_TransformInfoDomNode_1_TransformInfoInterface(transformInfoInterface);
      }
      return this;
   }
   TransformInfoDomNodeView jinit_TransformInfoDomNodeView_2_StringString(JString name, JString mappedName)
   {
      {
        jinit_TransformInfoDomNode_2_StringString(name, mappedName);
      }
      return this;
   }
   TransformInfoDomNodeView jinit_TransformInfoDomNodeView_1_String(JString name)
   {
      {
        jinit_TransformInfoDomNode_2_StringString(name, null);
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      JObject jtemp1;
        TransformInfoData transformInfoData;
        Node subViewNode;
        Attr viewNameAttr;
        NamedNodeMap componentNodeAttributes;
        transformInfoData = TransformInfoData_getInstance();
        subViewNode = document.createElement(transformInfoData.NAME);
        viewNameAttr = document.createAttribute(transformInfoData.NAME);
        jtemp1 = this.getTransformInfoInterface();
        viewNameAttr.setValue(((JString)((void * (*)(void *))JR_method(jtemp1, "getName"))(jtemp1)));
        componentNodeAttributes = subViewNode.getAttributes();
        componentNodeAttributes.setNamedItem(viewNameAttr);
        if (this.getMappedName() != null) {
            Attr mappedNameAttr;
            mappedNameAttr = document.createAttribute(transformInfoData.MAPPED);
            mappedNameAttr.setValue(this.getMappedName());
            componentNodeAttributes.setNamedItem(mappedNameAttr);
        }
        return subViewNode;
   }
};


void TransformInfoDomNodeView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


