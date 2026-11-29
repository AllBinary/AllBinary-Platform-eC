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
// package org.allbinary.business.context.modules.storefront.statistics.users
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "StoreFrontUsersStatisticsInterface"
import "HashMap"
import "ModDomHelper"
import "StoreFrontUsersStatisticsData"
import "Node"
import "Document"

public class StoreFrontUsersStatisticsView : JObject
{
public:
   JObject storeFrontUsersStatisticsInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   StoreFrontUsersStatisticsView jinit_StoreFrontUsersStatisticsView_1(JObject storeFrontUsersStatisticsInterface)
   {
      jinit_JObject_0();
      {
        this.storeFrontUsersStatisticsInterface = storeFrontUsersStatisticsInterface;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      StoreFrontUsersStatisticsData jtemp1;
        HashMap hashMap;
        Node node;
        hashMap = ((HashMap)((void * (*)(void *))JR_method(this.storeFrontUsersStatisticsInterface, "toHashMap"))(this.storeFrontUsersStatisticsInterface));
        jtemp1 = StoreFrontUsersStatisticsData_getInstance();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, jtemp1.NAME, hashMap);
        return node;
   }
};


void StoreFrontUsersStatisticsView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


