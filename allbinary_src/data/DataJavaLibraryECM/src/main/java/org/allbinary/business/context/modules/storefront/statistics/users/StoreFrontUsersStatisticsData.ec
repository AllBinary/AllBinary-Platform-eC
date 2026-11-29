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

public class StoreFrontUsersStatisticsData : JObject
{
public:
   JString NAME;
   JString NUMBEROFUSERS;

   void jfields_StoreFrontUsersStatisticsData()
   {
    this.NAME = JR_lit("STOREFRONT_USERS_STATISTICS_NAME");
    this.NUMBEROFUSERS = JR_lit("STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS");
   }
   StoreFrontUsersStatisticsData jinit_StoreFrontUsersStatisticsData_0()
   {
      jinit_JObject_0();
      jfields_StoreFrontUsersStatisticsData();
      {
      }
      return this;
   }
};

StoreFrontUsersStatisticsData StoreFrontUsersStatisticsData_instance;

void StoreFrontUsersStatisticsData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StoreFrontUsersStatisticsData_instance = (StoreFrontUsersStatisticsData { }).jinit_StoreFrontUsersStatisticsData_0();
}

StoreFrontUsersStatisticsData StoreFrontUsersStatisticsData_getInstance()
{
        return (StoreFrontUsersStatisticsData_jclinit(), StoreFrontUsersStatisticsData_instance);
}


