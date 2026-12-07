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
// package org.allbinary.business.category
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "CategoryInterface"
import "CategoryView"
import "Node"
import "Document"

public class CategoriesView : JObject
{
public:
   JObject categoryInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   CategoriesView jinit_CategoriesView_1(JObject categoryInterface)
   {
      jinit_JObject_0();
      {
        this.categoryInterface = categoryInterface;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      CategoryView jtemp1;
      BasicArrayList jtemp2;
      CategoriesView jtemp3;
        Node node;
        JObject * childArray;
        int size;
        jtemp1 = (CategoryView { }).jinit_CategoryView_1(this.categoryInterface);
        node = jtemp1.toXmlNode(document);
        jtemp2 = ((BasicArrayList)((void * (*)(void *))JR_method(this.categoryInterface, "getChildNodes"))(this.categoryInterface));
        childArray = jtemp2.toArray();
        size = JR_len(childArray);
        { int i; for (i = 0; i < size; i++) {
            JObject childCategoryInterface;
            Node childCategoryNode;
            childCategoryInterface = ((JObject)(childArray[i]));
            jtemp3 = (CategoriesView { }).jinit_CategoriesView_1(childCategoryInterface);
            childCategoryNode = jtemp3.toXmlNode(document);
            node.appendChild(childCategoryNode);
        } }
        return node;
   }
};


void CategoriesView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


