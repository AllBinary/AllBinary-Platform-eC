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

public class StoreFrontAdvertisementsStatisticsData : JObject
{
public:
   JString NAME;

   void jfields_StoreFrontAdvertisementsStatisticsData()
   {
    this.NAME = JR_lit("STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME");
   }
   StoreFrontAdvertisementsStatisticsData jinit_StoreFrontAdvertisementsStatisticsData_0()
   {
      jinit_JObject_0();
      jfields_StoreFrontAdvertisementsStatisticsData();
      {
      }
      return this;
   }
};

StoreFrontAdvertisementsStatisticsData StoreFrontAdvertisementsStatisticsData_instance;

void StoreFrontAdvertisementsStatisticsData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StoreFrontAdvertisementsStatisticsData_instance = (StoreFrontAdvertisementsStatisticsData { }).jinit_StoreFrontAdvertisementsStatisticsData_0();
}

StoreFrontAdvertisementsStatisticsData StoreFrontAdvertisementsStatisticsData_getInstance()
{
        return (StoreFrontAdvertisementsStatisticsData_jclinit(), StoreFrontAdvertisementsStatisticsData_instance);
}


