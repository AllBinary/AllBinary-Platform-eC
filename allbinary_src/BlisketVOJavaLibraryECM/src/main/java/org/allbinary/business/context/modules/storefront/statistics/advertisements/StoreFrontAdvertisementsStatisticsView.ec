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
import "DomNodeInterface"
import "StoreFrontAdvertisementsStatisticsInterface"
import "HashMap"
import "ModDomHelper"
import "StoreFrontAdvertisementsStatisticsData"
import "Node"
import "Document"

public class StoreFrontAdvertisementsStatisticsView : JObject
{
public:
   JObject storeFrontAdvertisementsStatisticsInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   StoreFrontAdvertisementsStatisticsView jinit_StoreFrontAdvertisementsStatisticsView_1(JObject storeFrontAdvertisementsStatisticsInterface)
   {
      jinit_JObject_0();
      {
        this.storeFrontAdvertisementsStatisticsInterface = storeFrontAdvertisementsStatisticsInterface;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      StoreFrontAdvertisementsStatisticsData jtemp1;
        HashMap hashMap;
        Node node;
        hashMap = ((HashMap)((void * (*)(void *))JR_method(this.storeFrontAdvertisementsStatisticsInterface, "toHashMap"))(this.storeFrontAdvertisementsStatisticsInterface));
        jtemp1 = StoreFrontAdvertisementsStatisticsData_getInstance();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, jtemp1.NAME, hashMap);
        return node;
   }
};


void StoreFrontAdvertisementsStatisticsView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


