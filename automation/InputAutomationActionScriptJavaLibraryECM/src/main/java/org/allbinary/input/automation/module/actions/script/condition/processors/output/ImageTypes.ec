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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "NodeList"
import "Node"
import "ImageActionScriptOutputData"
import "DomNodeHelper"
import "InputImageType"
import "ModDomHelper"
import "Document"
import "StringMaker"

public class ImageTypes : JObject
{
public:
   BasicArrayList vector;

   void jfields_ImageTypes()
   {
    this.vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   ImageTypes jinit_ImageTypes_0()
   {
      jinit_JObject_0();
      jfields_ImageTypes();
      {
      }
      return this;
   }
   ImageTypes jinit_ImageTypes_1(Node node)
   {
      BasicArrayList jtemp2;
      jinit_JObject_0();
      jfields_ImageTypes();
      {
        NodeList nodeList;
        nodeList = node.getChildNodes();
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node childNode;
            childNode = nodeList.item(index);
            
            if (childNode.getNodeName().compareTo((ImageActionScriptOutputData_jclinit(), ImageActionScriptOutputData_TYPE)) == 0) {
                JString nextImageTypeString;
                nextImageTypeString = DomNodeHelper_getTextNodeValue_1(childNode);
                jtemp2 = this.getVector();
                jtemp2.add(InputImageType_getInstance1(nextImageTypeString));
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("ImageTypes Unknown Node")));
            }
        } }
      }
      return this;
   }
   virtual BasicArrayList getVector()
   {
        return this.vector;
   }
   virtual Node toXmlNode(Document document)
   {
        Node newNode;
        int size;
        newNode = document.createElement((ImageActionScriptOutputData_jclinit(), ImageActionScriptOutputData_TYPES));
        size = this.vector.size();
        { int index; for (index = 0; index < size; index++) {
            InputImageType imageType;
            imageType = ((InputImageType)(this.vector.get_(index)));
            newNode.appendChild(ModDomHelper_createTextNode(document, (ImageActionScriptOutputData_jclinit(), ImageActionScriptOutputData_TYPE), imageType.getName()));
        } }
        return newNode;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        int size;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("ImageTypes: "));
        size = this.vector.size();
        { int index; for (index = 0; index < size; index++) {
            InputImageType imageType;
            imageType = ((InputImageType)(this.vector.get_(index)));
            stringBuffer.append(imageType.getName());
            if (index < size - 1) {
                stringBuffer.append(JR_lit(", "));
            }
        } }
        return stringBuffer.toString();
   }
};


void ImageTypes_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

ImageTypes ImageTypes_valueOf(JObject * anyType)
{
      BasicArrayList jtemp3;
        ImageTypes imageTypes;
        imageTypes = (ImageTypes { }).jinit_ImageTypes_0();
        { int index; for (index = 0; index < JR_len(anyType); index++) {
            InputImageType imageType;
            imageType = InputImageType_getInstance1(((JString)(anyType[index])));
            jtemp3 = imageTypes.getVector();
            jtemp3.add(imageType);
        } }
        return imageTypes;
}


