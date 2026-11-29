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
// package org.allbinary.business.context.modules.storefront
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class StoreFrontsData : JObject
{
public:
   JString TYPE;
   JString RETAIL;
   JString SUBSCRIPTION;
   JString AUCTION;
   JString NEWS;
   JString BLOG;
   JString FORUM;

   void jfields_StoreFrontsData()
   {
    this.TYPE = JR_lit("STOREFRONTS_TYPE");
    this.RETAIL = JR_lit("STOREFRONTS_RETAIL");
    this.SUBSCRIPTION = JR_lit("STOREFRONTS_SUBSCRIPTION");
    this.AUCTION = JR_lit("STOREFRONTS_AUCTION");
    this.NEWS = JR_lit("STOREFRONTS_NEWS");
    this.BLOG = JR_lit("STOREFRONTS_BLOG");
    this.FORUM = JR_lit("STOREFRONTS_FORUM");
   }

   StoreFrontsData jinit_StoreFrontsData_0()
   {
      jinit_JObject_0();
      jfields_StoreFrontsData();
      return this;
   }
};

StoreFrontsData StoreFrontsData_instance;

void StoreFrontsData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StoreFrontsData_instance = (StoreFrontsData { }).jinit_StoreFrontsData_0();
}

StoreFrontsData StoreFrontsData_getInstance()
{
        return (StoreFrontsData_jclinit(), StoreFrontsData_instance);
}


