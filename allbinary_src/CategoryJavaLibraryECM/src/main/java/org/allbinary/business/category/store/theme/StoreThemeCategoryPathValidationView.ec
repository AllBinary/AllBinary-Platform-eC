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
import "StoreThemeCategoryPathView"
import "ValidationInterface"
import "StoreThemeCategoryInterface"
import "Document"
import "Node"

public class StoreThemeCategoryPathValidationView : StoreThemeCategoryPathView
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationInterface") || StoreThemeCategoryPathView::jimplements(jname);
   }
   StoreThemeCategoryPathValidationView jinit_StoreThemeCategoryPathValidationView_1(JObject categoryInterface)
   {
      {
        jinit_StoreThemeCategoryPathView_1(((JObject)(categoryInterface)));
      }
      return this;
   }
   virtual Boolean isValid()
   {
        return true;
   }
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
   virtual JString validationInfo()
   {
        return JR_lit("Error");
   }
};


void StoreThemeCategoryPathValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


