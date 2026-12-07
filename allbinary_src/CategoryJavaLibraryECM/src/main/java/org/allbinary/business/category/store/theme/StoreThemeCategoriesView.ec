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
// package org.allbinary.business.category.store.theme
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "StoreThemeCategoryInterface"
import "StoreThemeCategoryView"
import "Node"
import "CategoryInterface"
import "Document"

public class StoreThemeCategoriesView : JObject
{
public:
   JObject categoryInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   StoreThemeCategoriesView jinit_StoreThemeCategoriesView_1(JObject categoryInterface)
   {
      jinit_JObject_0();
      {
        this.categoryInterface = categoryInterface;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      StoreThemeCategoryView jtemp1;
      BasicArrayList jtemp2;
      StoreThemeCategoriesView jtemp3;
        Node node;
        JObject * childArray;
        int size;
        jtemp1 = (StoreThemeCategoryView { }).jinit_StoreThemeCategoryView_1(this.categoryInterface);
        node = jtemp1.toXmlNode(document);
        jtemp2 = ((BasicArrayList)((void * (*)(void *))JR_method(this.categoryInterface, "getChildNodes"))(this.categoryInterface));
        childArray = jtemp2.toArray();
        size = JR_len(childArray);
        { int i; for (i = 0; i < size; i++) {
            JObject childCategoryInterface;
            Node childCategoryNode;
            childCategoryInterface = ((JObject)(childArray[i]));
            jtemp3 = (StoreThemeCategoriesView { }).jinit_StoreThemeCategoriesView_1(((JObject)(childCategoryInterface)));
            childCategoryNode = jtemp3.toXmlNode(document);
            node.appendChild(childCategoryNode);
        } }
        return node;
   }
};


void StoreThemeCategoriesView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


