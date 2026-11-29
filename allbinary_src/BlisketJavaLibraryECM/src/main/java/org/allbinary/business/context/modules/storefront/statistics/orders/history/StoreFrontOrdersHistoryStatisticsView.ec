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
// package org.allbinary.business.context.modules.storefront.statistics.orders.history
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "StoreFrontOrdersHistoryStatisticsInterface"
import "HashMap"
import "ModDomHelper"
import "StoreFrontOrdersHistoryStatisticsData"
import "Node"
import "Document"

public class StoreFrontOrdersHistoryStatisticsView : JObject
{
public:
   JObject storeFrontOrdersHistoryStatisticsInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   StoreFrontOrdersHistoryStatisticsView jinit_StoreFrontOrdersHistoryStatisticsView_1(JObject storeFrontOrdersHistoryStatisticsInterface)
   {
      jinit_JObject_0();
      {
        this.storeFrontOrdersHistoryStatisticsInterface = storeFrontOrdersHistoryStatisticsInterface;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      StoreFrontOrdersHistoryStatisticsData jtemp1;
        HashMap hashMap;
        Node node;
        hashMap = ((HashMap)((void * (*)(void *))JR_method(this.storeFrontOrdersHistoryStatisticsInterface, "toHashMap"))(this.storeFrontOrdersHistoryStatisticsInterface));
        jtemp1 = StoreFrontOrdersHistoryStatisticsData_getInstance();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, jtemp1.NAME, hashMap);
        return node;
   }
};


void StoreFrontOrdersHistoryStatisticsView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


