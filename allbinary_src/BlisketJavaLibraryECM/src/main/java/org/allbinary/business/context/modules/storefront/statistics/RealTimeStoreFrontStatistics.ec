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
// package org.allbinary.business.context.modules.storefront.statistics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StoreFrontStatisticsInterface"
import "StoreFrontAdvertisementsStatisticsInterface"
import "StoreFrontUsersStatisticsInterface"
import "StoreFrontInventoryStatisticsInterface"
import "StoreFrontOrdersHistoryStatisticsInterface"
import "StoreFrontAdvertisementsStatistics"
import "StoreFrontUsersStatistics"
import "StoreFrontInventoryStatistics"
import "StoreFrontOrdersHistoryStatistics"
import "StoreFrontInterface"

public class RealTimeStoreFrontStatistics : JObject
{
public:
   JObject storeFrontAdvertisementsStatisticsInterface;
   JObject storeFrontUsersStatisticsInterface;
   JObject storeFrontInventoryStatisticsInterface;
   JObject storeFrontOrderHistoryStatisticsInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "StoreFrontStatisticsInterface") || JObject::jimplements(jname);
   }
   RealTimeStoreFrontStatistics jinit_RealTimeStoreFrontStatistics_1(JObject storeFrontInterface)
   {
      jinit_JObject_0();
      {
        this.storeFrontAdvertisementsStatisticsInterface = ((JObject)((StoreFrontAdvertisementsStatistics { }).jinit_StoreFrontAdvertisementsStatistics_1(storeFrontInterface)));
        this.storeFrontUsersStatisticsInterface = ((JObject)((StoreFrontUsersStatistics { }).jinit_StoreFrontUsersStatistics_1(storeFrontInterface)));
        this.storeFrontInventoryStatisticsInterface = ((JObject)((StoreFrontInventoryStatistics { }).jinit_StoreFrontInventoryStatistics_1(storeFrontInterface)));
        this.storeFrontOrderHistoryStatisticsInterface = ((JObject)((StoreFrontOrdersHistoryStatistics { }).jinit_StoreFrontOrdersHistoryStatistics_1(storeFrontInterface)));
      }
      return this;
   }
   virtual JObject getAdvertisements()
   {
        return this.storeFrontAdvertisementsStatisticsInterface;
   }
   virtual JObject getUsers()
   {
        return this.storeFrontUsersStatisticsInterface;
   }
   virtual JObject getInventory()
   {
        return this.storeFrontInventoryStatisticsInterface;
   }
   virtual JObject getOrders()
   {
        return this.storeFrontOrderHistoryStatisticsInterface;
   }
};


void RealTimeStoreFrontStatistics_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


