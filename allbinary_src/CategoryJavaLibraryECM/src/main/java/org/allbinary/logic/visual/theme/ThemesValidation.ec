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
// package org.allbinary.logic.visual.theme
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Validation"
import "DomNodeInterface"
import "BasicArrayList"
import "BasicArrayListD"
import "Node"
import "HashMap"
import "Document"
import "ThemesData"

public class ThemesValidation : Validation
{
public:
   BasicArrayList themeVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || Validation::jimplements(jname);
   }
   ThemesValidation jinit_ThemesValidation_0()
   {
      jinit_Validation_0();
      {
        this.themeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   ThemesValidation jinit_ThemesValidation_1_Node(Node node)
   {
      jinit_Validation_0();
      {
      }
      return this;
   }
   ThemesValidation jinit_ThemesValidation_1_HashMap(HashMap hashMap)
   {
      jinit_Validation_0();
      {
      }
      return this;
   }
   virtual Boolean isValid()
   {
        return true;
   }
   virtual JString validationInfo()
   {
        return null;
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
      ThemesData jtemp1;
        Node node;
        int size;
        jtemp1 = ThemesData_getInstance();
        node = document.createElement(jtemp1.NAME);
        size = this.themeVector.size();
        { int i; for (i = 0; i < size; i++) {
            JObject themeDomNodeInterface;
            themeDomNodeInterface = ((JObject)(this.themeVector.get_(i)));
            node.appendChild(((Node)((void * (*)(void *, void *))JR_method(themeDomNodeInterface, "toXmlNode"))(themeDomNodeInterface, document)));
        } }
        return node;
   }
};


void ThemesValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


