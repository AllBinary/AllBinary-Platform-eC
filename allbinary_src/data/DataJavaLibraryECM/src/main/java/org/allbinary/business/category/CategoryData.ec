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
import "CommonDataFileStrings"

public class CategoryData : JObject
{
public:
   JString PARENT;
   JString NAME;
   JString PATH;
   JString LABEL;
   JString VIEW;
   JString LEVEL;
   JString REQUEST;
   JString ROOTCATEGORY;
   JString UNCRYPTED_EXTENSION;
   JString ENCRYPTED_EXTENSION;

   void jfields_CategoryData()
   {
      CommonDataFileStrings jtemp1;
      CommonDataFileStrings jtemp2;
    this.PARENT = JR_lit("CATEGORY_PARENT");
    this.NAME = JR_lit("CATEGORY_NAME");
    this.PATH = JR_lit("CATEGORY_PATH");
    this.LABEL = JR_lit("CATEGORY_LABEL");
    this.VIEW = JR_lit("CATEGORY_VIEW_CATEGORY");
    this.LEVEL = JR_lit("CATEGORY_LEVEL");
    this.REQUEST = JR_lit("request");
    this.ROOTCATEGORY = JR_lit("Category");
    jtemp1 = CommonDataFileStrings_getInstance();
    this.UNCRYPTED_EXTENSION = jtemp1.UNCRYPTED_EXTENSION;
    jtemp2 = CommonDataFileStrings_getInstance();
    this.ENCRYPTED_EXTENSION = jtemp2.ENCRYPTED_EXTENSION;
   }
   CategoryData jinit_CategoryData_0()
   {
      jinit_JObject_0();
      jfields_CategoryData();
      {
      }
      return this;
   }
};

CategoryData CategoryData_instance;

void CategoryData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CategoryData_instance = (CategoryData { }).jinit_CategoryData_0();
}

CategoryData CategoryData_getInstance()
{
        return (CategoryData_jclinit(), CategoryData_instance);
}


