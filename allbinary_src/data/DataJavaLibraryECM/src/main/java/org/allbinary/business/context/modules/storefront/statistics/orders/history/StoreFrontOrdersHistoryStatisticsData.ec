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

public class StoreFrontOrdersHistoryStatisticsData : JObject
{
public:
   JString NAME;
   JString NUMBEROFORDERS;
   JString SUBTOTAL;
   JString SHIPPINGCOST;
   JString TAXES;
   JString TOTAL;

   void jfields_StoreFrontOrdersHistoryStatisticsData()
   {
    this.NAME = JR_lit("STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME");
    this.NUMBEROFORDERS = JR_lit("STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS");
    this.SUBTOTAL = JR_lit("STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL");
    this.SHIPPINGCOST = JR_lit("STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST");
    this.TAXES = JR_lit("STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES");
    this.TOTAL = JR_lit("STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL");
   }
   StoreFrontOrdersHistoryStatisticsData jinit_StoreFrontOrdersHistoryStatisticsData_0()
   {
      jinit_JObject_0();
      jfields_StoreFrontOrdersHistoryStatisticsData();
      {
      }
      return this;
   }
};

StoreFrontOrdersHistoryStatisticsData StoreFrontOrdersHistoryStatisticsData_instance;

void StoreFrontOrdersHistoryStatisticsData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StoreFrontOrdersHistoryStatisticsData_instance = (StoreFrontOrdersHistoryStatisticsData { }).jinit_StoreFrontOrdersHistoryStatisticsData_0();
}

StoreFrontOrdersHistoryStatisticsData StoreFrontOrdersHistoryStatisticsData_getInstance()
{
        return (StoreFrontOrdersHistoryStatisticsData_jclinit(), StoreFrontOrdersHistoryStatisticsData_instance);
}


