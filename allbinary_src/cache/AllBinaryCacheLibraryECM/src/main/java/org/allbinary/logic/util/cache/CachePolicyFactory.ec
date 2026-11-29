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
// package org.allbinary.logic.util.cache
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CachePolicy"

public class CachePolicyFactory : JObject
{
public:
   JString NAME;
   CachePolicy MAX_TIME_THOUSAND_MAX;
   CachePolicy THIRTY_MINUTES_TEN_THOUSAND_MAX;
   CachePolicy THIRTY_MINUTES_FIFTY_THOUSAND_MAX;
   CachePolicy ONE_MINUTE_FIVE_MAX;
   CachePolicy ONE_MINUTE_TEN_MAX;
   CachePolicy ONE_MINUTE_ONE_HUNDRED_MAX;

   void jfields_CachePolicyFactory()
   {
    this.NAME = JR_lit("lru");
    this.MAX_TIME_THOUSAND_MAX = (CachePolicy { }).jinit_CachePolicy_3(this.NAME, (Long_jclinit(), Long_MAX_VALUE), 1000);
    this.THIRTY_MINUTES_TEN_THOUSAND_MAX = (CachePolicy { }).jinit_CachePolicy_3(this.NAME, 1000 * 60 * 30, 10000);
    this.THIRTY_MINUTES_FIFTY_THOUSAND_MAX = (CachePolicy { }).jinit_CachePolicy_3(this.NAME, 1000 * 60 * 30, 100000);
    this.ONE_MINUTE_FIVE_MAX = (CachePolicy { }).jinit_CachePolicy_3(this.NAME, 1000 * 60 * 1, 5);
    this.ONE_MINUTE_TEN_MAX = (CachePolicy { }).jinit_CachePolicy_3(this.NAME, 1000 * 60 * 1, 10);
    this.ONE_MINUTE_ONE_HUNDRED_MAX = (CachePolicy { }).jinit_CachePolicy_3(this.NAME, 1000 * 60 * 1, 100);
   }

   CachePolicyFactory jinit_CachePolicyFactory_0()
   {
      jinit_JObject_0();
      jfields_CachePolicyFactory();
      return this;
   }
};

CachePolicyFactory CachePolicyFactory_instance;

void CachePolicyFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CachePolicyFactory_instance = (CachePolicyFactory { }).jinit_CachePolicyFactory_0();
}

CachePolicyFactory CachePolicyFactory_getInstance()
{
        return (CachePolicyFactory_jclinit(), CachePolicyFactory_instance);
}


