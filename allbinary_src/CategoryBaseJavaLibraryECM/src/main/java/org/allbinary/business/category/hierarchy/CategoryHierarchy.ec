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
// package org.allbinary.business.category.hierarchy
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CategoryHierarchyInterface"
import "CategoryInterface"
import "StringUtil"
import "CategoryData"
import "HashMap"

public class CategoryHierarchy : JObject
{
public:
   JObject rootCategoryInterface;
   JObject parentCategoryInterface;
   int level;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CategoryHierarchyInterface") || JObject::jimplements(jname);
   }
   CategoryHierarchy jinit_CategoryHierarchy_2(JObject rootCategoryInterface, JObject parentCategoryInterface)
   {
      jinit_JObject_0();
      {
        this.level = 0;
        this.setRoot(rootCategoryInterface);
        this.setParent(parentCategoryInterface);
      }
      return this;
   }
   CategoryHierarchy jinit_CategoryHierarchy_3_CategoryInterfaceCategoryInterfaceint(JObject rootCategoryInterface, JObject parentCategoryInterface, int level)
   {
      jinit_JObject_0();
      {
        this.level = level;
        this.setRoot(rootCategoryInterface);
        this.setParent(parentCategoryInterface);
      }
      return this;
   }
   CategoryHierarchy jinit_CategoryHierarchy_3_CategoryInterfaceCategoryInterfaceHashMap(JObject rootCategoryInterface, JObject parentCategoryInterface, HashMap categoryPropertiesHashMap)
   {
      StringUtil jtemp1;
      CategoryData jtemp2;
      Integer jtemp3;
      jinit_JObject_0();
      {
        JString levelString;
        jtemp2 = CategoryData_getInstance();
        jtemp1 = StringUtil_getInstance();
        levelString = jtemp1.getNonNull(((JString)(categoryPropertiesHashMap.get_(jtemp2.LEVEL))));
        jtemp3 = Integer_valueOfString(levelString);
        this.level = jtemp3.intValue();
        this.setRoot(rootCategoryInterface);
        this.setParent(parentCategoryInterface);
      }
      return this;
   }
   virtual int getLevel()
   {
        return this.level;
   }
   virtual JString getLevelString()
   {
        return JR_ofInt(this.level);
   }
   virtual void setLevel(int level)
   {
        this.level = level;
   }
   virtual void setParent(JObject categoryInterface)
   {
        this.parentCategoryInterface = categoryInterface;
   }
   virtual void setRoot(JObject categoryInterface)
   {
        this.rootCategoryInterface = categoryInterface;
   }
   virtual JObject getRoot()
   {
        return this.rootCategoryInterface;
   }
   virtual JObject getParent()
   {
        return this.parentCategoryInterface;
   }
};


void CategoryHierarchy_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


