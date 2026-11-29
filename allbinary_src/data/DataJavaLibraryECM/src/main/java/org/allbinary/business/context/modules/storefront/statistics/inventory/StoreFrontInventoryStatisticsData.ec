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

public class StoreFrontInventoryStatisticsData : JObject
{
public:
   JString NAME;
   JString NUMBEROFITEMS;
   JString TOTALVALUE;

   void jfields_StoreFrontInventoryStatisticsData()
   {
    this.NAME = JR_lit("STOREFRONT_INVENTORY_STATISTICS_NAME");
    this.NUMBEROFITEMS = JR_lit("STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS");
    this.TOTALVALUE = JR_lit("STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE");
   }
   StoreFrontInventoryStatisticsData jinit_StoreFrontInventoryStatisticsData_0()
   {
      jinit_JObject_0();
      jfields_StoreFrontInventoryStatisticsData();
      {
      }
      return this;
   }
};

StoreFrontInventoryStatisticsData StoreFrontInventoryStatisticsData_instance;

void StoreFrontInventoryStatisticsData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StoreFrontInventoryStatisticsData_instance = (StoreFrontInventoryStatisticsData { }).jinit_StoreFrontInventoryStatisticsData_0();
}

StoreFrontInventoryStatisticsData StoreFrontInventoryStatisticsData_getInstance()
{
        return (StoreFrontInventoryStatisticsData_jclinit(), StoreFrontInventoryStatisticsData_instance);
}


