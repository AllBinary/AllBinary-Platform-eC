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
import "Arrays"
import "ThemeComparator"
import "Document"

public class StoreThemeCategoryView : CategoryView
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || CategoryView::jimplements(jname);
   }
   StoreThemeCategoryView jinit_StoreThemeCategoryView_1(JObject categoryInterface)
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
        ThemeValidation * themeValidationArray;
        int size;
        node = CategoryView::toXmlNode(document);
        storeThemeCategoryInterface = ((JObject)(this.getCategoryInterface()));
        jtemp1 = ((BasicArrayList)((void * (*)(void *))JR_method(storeThemeCategoryInterface, "getThemes"))(storeThemeCategoryInterface));
        themeValidationArray = ((ThemeValidation *)(jtemp1.toArray()));
        Arrays_sort((void *)(themeValidationArray), (ThemeComparator { }).jinit_ThemeComparator_0());
        size = JR_len(themeValidationArray);
        { int index; for (index = 0; index < size; index++) {
            ThemeValidation themeValidation;
            themeValidation = ((ThemeValidation)(themeValidationArray[index]));
            node.appendChild(themeValidation.toXmlNode(document));
        } }
        return node;
   }
};


void StoreThemeCategoryView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


