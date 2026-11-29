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
// package org.allbinary.business.category.properties
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "CategoryPropertiesInterface"
import "CategoryData"
import "Node"
import "Element"
import "Document"

public class CategoryPropertiesView : JObject
{
public:
   JObject categoryPropertiesInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   CategoryPropertiesView jinit_CategoryPropertiesView_1(JObject categoryPropertiesInterface)
   {
      jinit_JObject_0();
      {
        this.categoryPropertiesInterface = categoryPropertiesInterface;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      CategoryData jtemp1;
      CategoryData jtemp2;
        Node categoryNode;
        Element newCategoryNode;
        jtemp1 = CategoryData_getInstance();
        categoryNode = document.createElement(jtemp1.NAME);
        newCategoryNode = ((Element)(categoryNode));
        jtemp2 = CategoryData_getInstance();
        newCategoryNode.setAttribute(jtemp2.LABEL, ((JString)((void * (*)(void *))JR_method(this.categoryPropertiesInterface, "getValue"))(this.categoryPropertiesInterface)));
        return categoryNode;
   }
};


void CategoryPropertiesView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


