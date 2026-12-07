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
import "BasicProfileActionScriptOutput"
import "ImageActionScriptOutputInterface"
import "LogUtil"
import "ImageTypes"
import "ImageActionScriptOutputJPanel"
import "DomSearchHelper"
import "ImageActionScriptOutputData"
import "Node"
import "NodeList"
import "DomNodeHelper"
import "StdUtil"
import "HashMap"
import "ModDomHelper"
import "Document"
import "ImageActionScriptOutputProcessor"
import "StringMaker"

public class ImageActionScriptOutput : BasicProfileActionScriptOutput
{
public:
   LogUtil logUtil;
   bool saved;
   bool display;
   ImageTypes imageTypes;
   ImageActionScriptOutputJPanel actionScriptOutputJPanel;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageActionScriptOutputInterface") || !strcmp(jname, "ProfileActionScriptOutputInterface") || !strcmp(jname, "ProfileActionScriptProcessorInterface") || !strcmp(jname, "CustomTreeNodeInterface") || !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "MutableTreeNode") || !strcmp(jname, "ProfileActionScriptItemInterface") || BasicProfileActionScriptOutput::jimplements(jname);
   }

   void jfields_ImageActionScriptOutput()
   {
    this.logUtil = LogUtil_getInstance();
    this.saved = false;
    this.display = false;
   }
   ImageActionScriptOutput jinit_ImageActionScriptOutput_1(Node node)
   {
      Boolean jtemp4;
      Boolean jtemp5;
      {
        Node actionNode;
        jinit_BasicProfileActionScriptOutput_2((ImageActionScriptOutput_jclinit(), ImageActionScriptOutput_NAME), node);
        jfields_ImageActionScriptOutput();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        actionNode = DomSearchHelper_getNode((ImageActionScriptOutputData_jclinit(), ImageActionScriptOutputData_NAME), node.getChildNodes());
        if (actionNode != null) {
            NodeList nodeList;
            nodeList = actionNode.getChildNodes();
            { int index; for (index = 0; index < nodeList.getLength(); index++) {
                Node childNode;
                childNode = nodeList.item(index);
                
                if (childNode.getNodeName().compareTo((ImageActionScriptOutputData_jclinit(), ImageActionScriptOutputData_SAVE)) == 0) {
                    JString booleanString;
                    booleanString = DomNodeHelper_getTextNodeValue_1(childNode);
                    jtemp5 = (Boolean { }).jinit_Boolean_1(booleanString);
                    this.setSaved(jtemp5.booleanValue());
                } else if (childNode.getNodeName().compareTo((ImageActionScriptOutputData_jclinit(), ImageActionScriptOutputData_DISPLAY)) == 0) {
                    JString booleanString;
                    booleanString = DomNodeHelper_getTextNodeValue_1(childNode);
                    jtemp4 = (Boolean { }).jinit_Boolean_1(booleanString);
                    this.setSaved(jtemp4.booleanValue());
                } else if (childNode.getNodeName().compareTo((ImageActionScriptOutputData_jclinit(), ImageActionScriptOutputData_TYPES)) == 0) {
                    this.setImageTypes((ImageTypes { }).jinit_ImageTypes_1(childNode));
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("Action Script Output Unknown Node")));
                }
            } }
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Action Script Output Node Null")));
        }
        this.setAllowsChildren(false);
        this.actionScriptOutputJPanel = (ImageActionScriptOutputJPanel { }).jinit_ImageActionScriptOutputJPanel_1(this);
      }
      return this;
   }
   ImageActionScriptOutput jinit_ImageActionScriptOutput_0()
   {
      {
        jinit_BasicProfileActionScriptOutput_1((ImageActionScriptOutput_jclinit(), ImageActionScriptOutput_NAME));
        jfields_ImageActionScriptOutput();
        this.setImageTypes((ImageTypes { }).jinit_ImageTypes_0());
        this.setAllowsChildren(false);
        this.actionScriptOutputJPanel = (ImageActionScriptOutputJPanel { }).jinit_ImageActionScriptOutputJPanel_1(this);
      }
      return this;
   }
   virtual ImageActionScriptOutputJPanel getActionScriptOutputJPanel()
   {
        return this.actionScriptOutputJPanel;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp6;
        HashMap hashMap;
        jtemp6 = StdUtil_getInstance();
        hashMap = jtemp6.createHashMap();
        hashMap.put((ImageActionScriptOutputData_jclinit(), ImageActionScriptOutputData_DISPLAY), JR_ofBool(this.isDisplay()));
        hashMap.put((ImageActionScriptOutputData_jclinit(), ImageActionScriptOutputData_SAVE), JR_ofBool(this.isSaved()));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toHashMap()"));
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      ImageTypes jtemp7;
        Node node;
        Node newNode;
        node = BasicProfileActionScriptOutput::toXmlNode(document);
        newNode = ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, (ImageActionScriptOutputData_jclinit(), ImageActionScriptOutputData_NAME), this.toHashMap());
        jtemp7 = this.getImageTypes();
        newNode.appendChild(jtemp7.toXmlNode(document));
        node.appendChild(newNode);
        return node;
   }
   virtual void process(Long frame)
   {
        ImageActionScriptOutputProcessor_process(this, frame);
   }
   virtual void showDialog()
   {
      JDialog jtemp8;
        jtemp8 = this.actionScriptOutputJPanel.getCapturedImageActionJDialog();
        jtemp8.setVisible(true);
   }
   virtual bool isSaved()
   {
        return this.saved;
   }
   virtual void setSaved(bool saved)
   {
        this.saved = saved;
   }
   virtual bool isDisplay()
   {
        return this.display;
   }
   virtual void setDisplay(bool display)
   {
        this.display = display;
   }
   virtual JString future_toString()
   {
      ImageTypes jtemp9;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit(" Is Save: "));
        stringBuffer.appendboolean(this.isSaved());
        stringBuffer.append(JR_lit(" Is Display: "));
        stringBuffer.appendboolean(this.isDisplay());
        stringBuffer.append(JR_lit(" "));
        jtemp9 = this.getImageTypes();
        stringBuffer.append(jtemp9.toString());
        return stringBuffer.toString();
   }
   virtual void log()
   {
        this.logUtil.putF(this.future_toString(), this, JR_lit("log"));
   }
   virtual ImageTypes getImageTypes()
   {
        return this.imageTypes;
   }
   virtual void setImageTypes(ImageTypes imageTypes)
   {
        this.imageTypes = imageTypes;
   }
};

JString ImageActionScriptOutput_NAME;

void ImageActionScriptOutput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageActionScriptOutput_NAME = JR_lit("Captures");
}


