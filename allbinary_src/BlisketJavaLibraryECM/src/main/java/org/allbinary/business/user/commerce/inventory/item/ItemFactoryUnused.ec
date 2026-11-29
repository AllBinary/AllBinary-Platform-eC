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
// package org.allbinary.business.user.commerce.inventory.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Item"
import "TableMappingInterface"
import "HashMap"
import "MoneyException"
import "RequestParams"
import "HttpServletRequest"

public class ItemFactoryUnused : JObject
{
public:
   ItemFactoryUnused jinit_ItemFactoryUnused_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void ItemFactoryUnused_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject ItemFactoryUnused_getInstance_1_HashMap(HashMap hashMap)
{
        return ((JObject)((Item { }).jinit_Item_1(hashMap)));
}

JObject ItemFactoryUnused_getInstance_1_HttpServletRequest(HttpServletRequest request)
{
      RequestParams jtemp1;
        jtemp1 = (RequestParams { }).jinit_RequestParams_1_HttpServletRequest(request);
        return ((JObject)((Item { }).jinit_Item_1(jtemp1.toHashMap())));
}


