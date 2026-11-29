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
// package views.business.context.modules.storefront.customizer.template.objectConfig
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NoTemplateTransformInfoObjectConfig"
import "LogUtil"
import "TransformInfoInterface"
import "Document"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfosData"
import "NodeList"
import "TransformInfoObjectConfigData"
import "Node"
import "TransformInfoDomNodeView"

public class InsertTemplateCustomizerTransformInfoObjectConfig : NoTemplateTransformInfoObjectConfig
{
public:
   LogUtil logUtil;

   void jfields_InsertTemplateCustomizerTransformInfoObjectConfig()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InsertTemplateCustomizerTransformInfoObjectConfig jinit_InsertTemplateCustomizerTransformInfoObjectConfig_1(JObject transformInfoInterface)
   {
      {
        jinit_NoTemplateTransformInfoObjectConfig_1(transformInfoInterface);
        jfields_InsertTemplateCustomizerTransformInfoObjectConfig();
      }
      return this;
   }
   InsertTemplateCustomizerTransformInfoObjectConfig jinit_InsertTemplateCustomizerTransformInfoObjectConfig_2(JObject transformInfoInterface, Document document)
   {
      {
        jinit_NoTemplateTransformInfoObjectConfig_2(transformInfoInterface, document);
        jfields_InsertTemplateCustomizerTransformInfoObjectConfig();
        this.setDocument(this.generate(this.toXmlDoc()));
      }
      return this;
   }
   InsertTemplateCustomizerTransformInfoObjectConfig jinit_InsertTemplateCustomizerTransformInfoObjectConfig_3(JObject transformInfoInterface, JString name, JString type)
   {
      {
        jinit_NoTemplateTransformInfoObjectConfig_3(transformInfoInterface, name, type);
        jfields_InsertTemplateCustomizerTransformInfoObjectConfig();
        this.setDocument(this.generate(this.toXmlDoc()));
      }
      return this;
   }
   virtual void set_(JString aParentViewName)
   {
      LogConfigTypeFactory jtemp1;
      TransformInfosData jtemp2;
      LogConfigTypeFactory jtemp3;
      TransformInfoObjectConfigData jtemp5;
      TransformInfosData jtemp6;
      LogConfigTypeFactory jtemp7;
      TransformInfoDomNodeView jtemp11;
        Document document;
        NodeList parentComponentsNodeList;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Setting: ")), JR_ofString(aParentViewName)), this, JR_lit("set()"));
        }
        document = this.toXmlDoc();
        jtemp2 = TransformInfosData_getInstance();
        parentComponentsNodeList = document.getElementsByTagName(jtemp2.NAME);
        if (parentComponentsNodeList != null && parentComponentsNodeList.getLength() > 0) {
            Node componentNode;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEW)) {
                this.logUtil.putF(JR_lit("Replacing"), this, JR_lit("set()"));
            }
            
            
            componentNode = parentComponentsNodeList.item(0).getChildNodes().item(0);
            if (componentNode != null) {
                document.removeChild(componentNode);
            }
            jtemp11 = (TransformInfoDomNodeView { }).jinit_TransformInfoDomNodeView_1_String(aParentViewName);
            
            parentComponentsNodeList.item(0).appendChild(jtemp11.toXmlNode(document));
        } else {
            Node objectConfigNode;
            Node parentComponentsNode;
            TransformInfoDomNodeView transformInfoDomNodeView;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
                this.logUtil.putF(JR_lit("Setting"), this, JR_lit("set()"));
            }
            jtemp5 = TransformInfoObjectConfigData_getInstance();
            
            objectConfigNode = document.getElementsByTagName(jtemp5.NAME).item(0);
            jtemp6 = TransformInfosData_getInstance();
            parentComponentsNode = document.createElement(jtemp6.NAME);
            objectConfigNode.appendChild(parentComponentsNode);
            transformInfoDomNodeView = (TransformInfoDomNodeView { }).jinit_TransformInfoDomNodeView_1_String(aParentViewName);
            parentComponentsNode.appendChild(transformInfoDomNodeView.toXmlNode(document));
        }
   }
};


void InsertTemplateCustomizerTransformInfoObjectConfig_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


