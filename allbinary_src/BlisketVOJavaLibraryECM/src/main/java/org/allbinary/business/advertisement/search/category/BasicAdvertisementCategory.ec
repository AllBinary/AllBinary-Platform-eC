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
// package org.allbinary.business.advertisement.search.category
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AdvertisementCategoryInterface"

public class BasicAdvertisementCategory : JObject
{
public:
   JString categoryId;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AdvertisementCategoryInterface") || JObject::jimplements(jname);
   }
   BasicAdvertisementCategory jinit_BasicAdvertisementCategory_1(JString categoryId)
   {
      jinit_JObject_0();
      {
        this.categoryId = categoryId;
      }
      return this;
   }
   virtual JString toString()
   {
        return this.categoryId;
   }
};


void BasicAdvertisementCategory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


