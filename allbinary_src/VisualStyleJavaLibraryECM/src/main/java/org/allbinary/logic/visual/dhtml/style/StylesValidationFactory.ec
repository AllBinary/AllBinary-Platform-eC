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
// package org.allbinary.logic.visual.dhtml.style
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "StylesData"
import "NodeList"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "XmlDocumentHelper"
import "Node"
import "DomSearchHelper"
import "StyleData"
import "BasicArrayList"
import "CssElementData"
import "CssElementsValidationFactory"
import "BasicArrayListD"
import "Document"
import "NameSpaceRequestParamData"
import "HashMap"

public class StylesValidationFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_StylesValidationFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StylesValidationFactory jinit_StylesValidationFactory_0()
   {
      jinit_JObject_0();
      jfields_StylesValidationFactory();
      {
      }
      return this;
   }
   virtual BasicArrayList getInstance_1_Document(Document document)
   {
      StylesData jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      StyleData jtemp4;
      LogConfigTypeFactory jtemp5;
      CssElementData jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        CommonStrings commonStrings;
        NodeList nodeList;
        commonStrings = CommonStrings_getInstance();
        jtemp1 = StylesData_getInstance();
        nodeList = document.getElementsByTagName(jtemp1.NAME);
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Style Present: ")), JR_ofString(XmlDocumentHelper_toString1(document))), this, commonStrings.GET_INSTANCE);
        }
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Styles Present: ")), JR_ofObject(nodeList.getLength())), this, commonStrings.GET_INSTANCE);
        }
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node stylesNode;
            BasicArrayList styleNodeList;
            stylesNode = nodeList.item(index);
            jtemp4 = StyleData_getInstance();
            styleNodeList = DomSearchHelper_getAllNodes(jtemp4.NAME, stylesNode.getChildNodes());
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Number Of Style Nodes Present: ")), JR_ofInt(styleNodeList.size())), this, commonStrings.GET_INSTANCE);
            }
            { int styleNodesIndex; for (styleNodesIndex = 0; styleNodesIndex < styleNodeList.size(); styleNodesIndex++) {
                Node styleNode;
                BasicArrayList cssElementStyleNodeList;
                styleNode = ((Node)(styleNodeList.get_(styleNodesIndex)));
                jtemp6 = CssElementData_getInstance();
                cssElementStyleNodeList = DomSearchHelper_getAllNodes(jtemp6.NAME, styleNode.getChildNodes());
                jtemp7 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEW)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Number Of Element Nodes Present: ")), JR_ofInt(cssElementStyleNodeList.size())), this, commonStrings.GET_INSTANCE);
                }
                return CssElementsValidationFactory_getInstance1(cssElementStyleNodeList);
            } }
        } }
        jtemp8 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEW)) {
            this.logUtil.putF(JR_lit("No Style Present"), this, commonStrings.GET_INSTANCE);
        }
        return (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
};

StylesValidationFactory StylesValidationFactory_instance;

void StylesValidationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StylesValidationFactory_instance = (StylesValidationFactory { }).jinit_StylesValidationFactory_0();
}

StylesValidationFactory StylesValidationFactory_getInstance()
{
        return (StylesValidationFactory_jclinit(), StylesValidationFactory_instance);
}

BasicArrayList StylesValidationFactory_getInstance_1_HashMap(HashMap hashMap)
{
      StylesValidationFactory jtemp9;
        Document stylesDocument;
        stylesDocument = ((Document)(hashMap.get_((NameSpaceRequestParamData_jclinit(), NameSpaceRequestParamData_DOCUMENT))));
        jtemp9 = StylesValidationFactory_getInstance();
        return jtemp9.getInstance_1_Document(stylesDocument);
}


