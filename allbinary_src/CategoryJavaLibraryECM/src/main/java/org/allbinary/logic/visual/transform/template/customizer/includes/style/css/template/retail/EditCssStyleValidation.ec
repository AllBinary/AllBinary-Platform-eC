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
// package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CssStyleValidation"
import "ValidationInterface"
import "DomNodeInterface"
import "Document"
import "HashMap"
import "Node"
import "StylesData"
import "StyleData"
import "ColorsView"

public class EditCssStyleValidation : CssStyleValidation
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomNodeInterface") || CssStyleValidation::jimplements(jname);
   }
   EditCssStyleValidation jinit_EditCssStyleValidation_0()
   {
      jinit_CssStyleValidation_0();
      {
      }
      return this;
   }
   EditCssStyleValidation jinit_EditCssStyleValidation_1_Document(Document document)
   {
      {
        jinit_CssStyleValidation_1_Document(document);
      }
      return this;
   }
   EditCssStyleValidation jinit_EditCssStyleValidation_1_HashMap(HashMap hashMap)
   {
      {
        jinit_CssStyleValidation_1_HashMap(hashMap);
      }
      return this;
   }
   virtual Boolean isValid()
   {
        return CssStyleValidation::isValid();
   }
   virtual JString validationInfo()
   {
        return CssStyleValidation::validationInfo();
   }
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
   virtual Node toXmlNode(Document document)
   {
      StylesData jtemp1;
      StyleData jtemp2;
      ColorsView jtemp3;
        Node node;
        Node styleNode;
        int size;
        jtemp1 = StylesData_getInstance();
        node = document.createElement(jtemp1.NAME);
        jtemp2 = StyleData_getInstance();
        styleNode = document.createElement(jtemp2.NAME);
        node.appendChild(styleNode);
        jtemp3 = (ColorsView { }).jinit_ColorsView_0();
        styleNode.appendChild(jtemp3.toXmlNode(document));
        size = this.cssStyleElementVector.size();
        { int i; for (i = 0; i < size; i++) {
            JObject styleDomNodeInterface;
            styleDomNodeInterface = ((JObject)(this.cssStyleElementVector.get_(i)));
            styleNode.appendChild(((Node)((void * (*)(void *, void *))JR_method(styleDomNodeInterface, "toXmlNode"))(styleDomNodeInterface, document)));
        } }
        return node;
   }
};


void EditCssStyleValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


