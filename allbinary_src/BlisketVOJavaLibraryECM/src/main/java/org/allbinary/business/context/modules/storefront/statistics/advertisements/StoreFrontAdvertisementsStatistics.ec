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
// package org.allbinary.business.context.modules.storefront.statistics.advertisements
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StoreFrontAdvertisementsStatisticsInterface"
import "StoreFrontInterface"
import "StdUtil"
import "HashMap"
import "BasicArrayList"

public class StoreFrontAdvertisementsStatistics : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "StoreFrontAdvertisementsStatisticsInterface") || !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }
   StoreFrontAdvertisementsStatistics jinit_StoreFrontAdvertisementsStatistics_1(JObject storeFrontInterface)
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp1;
        HashMap hashMap;
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        return hashMap;
   }
   virtual BasicArrayList toVector()
   {
        return null;
   }
   virtual JObject getKey()
   {
        return null;
   }
};


void StoreFrontAdvertisementsStatistics_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


