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
// package org.allbinary.business.context.modules.storefront.statistics.orders
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class StoreFrontOrdersStatisticsData : JObject
{
public:
   JString NAME;

   void jfields_StoreFrontOrdersStatisticsData()
   {
    this.NAME = JR_lit("STOREFRONT_ORDERS_STATISTICS_NAME");
   }
   StoreFrontOrdersStatisticsData jinit_StoreFrontOrdersStatisticsData_0()
   {
      jinit_JObject_0();
      jfields_StoreFrontOrdersStatisticsData();
      {
      }
      return this;
   }
};

StoreFrontOrdersStatisticsData StoreFrontOrdersStatisticsData_instance;

void StoreFrontOrdersStatisticsData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StoreFrontOrdersStatisticsData_instance = (StoreFrontOrdersStatisticsData { }).jinit_StoreFrontOrdersStatisticsData_0();
}

StoreFrontOrdersStatisticsData StoreFrontOrdersStatisticsData_getInstance()
{
        return (StoreFrontOrdersStatisticsData_jclinit(), StoreFrontOrdersStatisticsData_instance);
}


