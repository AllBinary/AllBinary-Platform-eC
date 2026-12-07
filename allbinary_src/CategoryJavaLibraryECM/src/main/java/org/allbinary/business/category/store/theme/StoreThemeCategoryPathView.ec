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
import "CategoryView"
import "DomNodeInterface"
import "StoreThemeCategoryInterface"
import "Node"
import "ThemeValidation"
import "ThemePropertiesView"
import "ThemeInterface"
import "Document"

public class StoreThemeCategoryPathView : CategoryView
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || CategoryView::jimplements(jname);
   }
   StoreThemeCategoryPathView jinit_StoreThemeCategoryPathView_1(JObject categoryInterface)
   {
      {
        jinit_CategoryView_1(((JObject)(categoryInterface)));
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      BasicArrayList jtemp1;
        Node node;
        JObject storeThemeCategoryInterface;
        JObject * themeArray;
        int size;
        node = CategoryView::toXmlNode(document);
        storeThemeCategoryInterface = ((JObject)(this.getCategoryInterface()));
        jtemp1 = ((BasicArrayList)((void * (*)(void *))JR_method(storeThemeCategoryInterface, "getThemes"))(storeThemeCategoryInterface));
        themeArray = jtemp1.toArray();
        size = JR_len(themeArray);
        { int i; for (i = 0; i < size; i++) {
            ThemeValidation themeValidation;
            JObject domNodeInterface;
            themeValidation = ((ThemeValidation)(themeArray[i]));
            domNodeInterface = ((JObject)((ThemePropertiesView { }).jinit_ThemePropertiesView_1(((JObject)(themeValidation)))));
            node.appendChild(((Node)((void * (*)(void *, void *))JR_method(domNodeInterface, "toXmlNode"))(domNodeInterface, document)));
        } }
        return node;
   }
};


void StoreThemeCategoryPathView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


