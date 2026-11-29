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
// package org.allbinary.business.context.modules.storefront.statistics.inventory
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "StoreFrontInventoryStatisticsInterface"
import "HashMap"
import "ModDomHelper"
import "StoreFrontInventoryStatisticsData"
import "Node"
import "Document"

public class StoreFrontInventoryStatisticsView : JObject
{
public:
   JObject storeFrontInventoryStatisticsInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   StoreFrontInventoryStatisticsView jinit_StoreFrontInventoryStatisticsView_1(JObject storeFrontInventoryStatisticsInterface)
   {
      jinit_JObject_0();
      {
        this.storeFrontInventoryStatisticsInterface = storeFrontInventoryStatisticsInterface;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      StoreFrontInventoryStatisticsData jtemp1;
        HashMap hashMap;
        Node node;
        hashMap = ((HashMap)((void * (*)(void *))JR_method(this.storeFrontInventoryStatisticsInterface, "toHashMap"))(this.storeFrontInventoryStatisticsInterface));
        jtemp1 = StoreFrontInventoryStatisticsData_getInstance();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, jtemp1.NAME, hashMap);
        return node;
   }
};


void StoreFrontInventoryStatisticsView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


