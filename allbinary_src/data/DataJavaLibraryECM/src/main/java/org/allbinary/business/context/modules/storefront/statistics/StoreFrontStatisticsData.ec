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

public class StoreFrontStatisticsData : JObject
{
public:
   JString NAME;

   void jfields_StoreFrontStatisticsData()
   {
    this.NAME = JR_lit("STOREFRONT_STATISTICS_NAME");
   }
   StoreFrontStatisticsData jinit_StoreFrontStatisticsData_0()
   {
      jinit_JObject_0();
      jfields_StoreFrontStatisticsData();
      {
      }
      return this;
   }
};

StoreFrontStatisticsData StoreFrontStatisticsData_instance;

void StoreFrontStatisticsData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StoreFrontStatisticsData_instance = (StoreFrontStatisticsData { }).jinit_StoreFrontStatisticsData_0();
}

StoreFrontStatisticsData StoreFrontStatisticsData_getInstance()
{
        return (StoreFrontStatisticsData_jclinit(), StoreFrontStatisticsData_instance);
}


