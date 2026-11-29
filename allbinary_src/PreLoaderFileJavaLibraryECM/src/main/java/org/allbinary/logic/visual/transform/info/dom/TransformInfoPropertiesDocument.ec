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
// package org.allbinary.logic.visual.transform.info.dom
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "Document"
import "AbFile"
import "DomDocumentFileHelper"
import "StdUtil"
import "HashMap"
import "TransformInfosData"
import "Node"
import "NodeList"
import "DomSearchHelper"
import "TransformInfoData"
import "BasicArrayList"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoProperties"
import "TransformInfoPropertiesFactory"
import "CommonStrings"

public class TransformInfoPropertiesDocument : JObject
{
public:
   LogUtil logUtil;
   Document document;

   void jfields_TransformInfoPropertiesDocument()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformInfoPropertiesDocument jinit_TransformInfoPropertiesDocument_1(JString filePath)
   {
      jinit_JObject_0();
      jfields_TransformInfoPropertiesDocument();
      {
        AbFile xmlFile;
        xmlFile = AbFile_createAbFile(filePath);
        this.document = DomDocumentFileHelper_createDocument(xmlFile);
      }
      return this;
   }
   virtual HashMap toTransformInfoPropertiesHashMap()
   {
      StdUtil jtemp1;
      TransformInfosData jtemp3;
      TransformInfoData jtemp4;
      LogConfigTypeFactory jtemp5;
      TransformInfoPropertiesFactory jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HashMap transformInfoPropertiesHashMap;
            Node transformInfosNode;
            NodeList transformInfosChildNodeList;
            BasicArrayList transformInfoNodeVector;
            int size;
            Node node;
            TransformInfoProperties transformInfoProperties;
            jtemp1 = StdUtil_getInstance();
            transformInfoPropertiesHashMap = jtemp1.createHashMap();
            jtemp3 = TransformInfosData_getInstance();
            
            transformInfosNode = this.document.getElementsByTagName(jtemp3.NAME).item(0);
            transformInfosChildNodeList = transformInfosNode.getChildNodes();
            jtemp4 = TransformInfoData_getInstance();
            transformInfoNodeVector = DomSearchHelper_getAllNodes(jtemp4.NAME, transformInfosChildNodeList);
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Size: ")), JR_ofInt(transformInfoNodeVector.size())), this, JR_lit("toTransformInfoPropertiesHashMap()"));
            }
            size = transformInfoNodeVector.size();
            node = null;
            transformInfoProperties = null;
            { int index; for (index = 0; index < size; index++) {
                node = ((Node)(transformInfoNodeVector.get_(index)));
                jtemp6 = TransformInfoPropertiesFactory_getInstance();
                transformInfoProperties = jtemp6.getInstance1(node);
                transformInfoPropertiesHashMap.put(transformInfoProperties.getName(), transformInfoProperties);
            } }
            { HashMap jreturnValue = transformInfoPropertiesHashMap; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEWERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("toTransformInfoPropertiesHashMap()"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void TransformInfoPropertiesDocument_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


