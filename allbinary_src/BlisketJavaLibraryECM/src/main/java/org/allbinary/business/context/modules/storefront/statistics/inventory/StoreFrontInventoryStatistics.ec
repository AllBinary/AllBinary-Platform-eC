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
import "StoreFrontInventoryStatisticsInterface"
import "Money"
import "InventoryEntityFactory"
import "InventoryEntityInterface"
import "BasicArrayList"
import "ItemInterface"
import "StoreFrontInterface"
import "StdUtil"
import "HashMap"
import "StoreFrontInventoryStatisticsData"

public class StoreFrontInventoryStatistics : JObject
{
public:
   int64 totalNumberOfItems;
   Money totalInventorySaleValueMoney;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "StoreFrontInventoryStatisticsInterface") || !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }
   StoreFrontInventoryStatistics jinit_StoreFrontInventoryStatistics_1(JObject storeFrontInterface)
   {
      InventoryEntityFactory jtemp1;
      Integer jtemp2;
      jinit_JObject_0();
      {
        JObject inventoryEntityInterface;
        BasicArrayList itemVector;
        int size;
        this.totalInventorySaleValueMoney = (Money { }).jinit_Money_0();
        jtemp1 = InventoryEntityFactory_getInstance();
        inventoryEntityInterface = jtemp1.getInventoryEntityInstance();
        itemVector = ((BasicArrayList)((void * (*)(void *, void *))JR_method(inventoryEntityInterface, "getItems"))(inventoryEntityInterface, storeFrontInterface));
        size = itemVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject itemInterface;
            int numberInStock;
            Money itemPriceMoney;
            itemInterface = ((JObject)(itemVector.get_(index)));
            jtemp2 = Integer_valueOf(((JString)((void * (*)(void *))JR_method(itemInterface, "getNumber"))(itemInterface)));
            numberInStock = jtemp2.intValue();
            this.totalNumberOfItems = this.totalNumberOfItems + ((int64) numberInStock);
            itemPriceMoney = ((Money)((void * (*)(void *))JR_method(itemInterface, "getPrice"))(itemInterface));
            itemPriceMoney.multiply_1_int(numberInStock);
            this.totalInventorySaleValueMoney.add_1_String(itemPriceMoney.toString());
        } }
      }
      return this;
   }
   virtual Long getNumber()
   {
        return (Long { }).jinit_Long_1(this.totalNumberOfItems);
   }
   virtual Money getTotal()
   {
        return this.totalInventorySaleValueMoney;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp3;
      StoreFrontInventoryStatisticsData jtemp4;
      Long jtemp5;
      StoreFrontInventoryStatisticsData jtemp6;
      Money jtemp7;
        HashMap hashMap;
        jtemp3 = StdUtil_getInstance();
        hashMap = jtemp3.createHashMap();
        jtemp4 = StoreFrontInventoryStatisticsData_getInstance();
        jtemp5 = this.getNumber();
        hashMap.put(jtemp4.NUMBEROFITEMS, jtemp5.toString());
        jtemp6 = StoreFrontInventoryStatisticsData_getInstance();
        jtemp7 = this.getTotal();
        hashMap.put(jtemp6.TOTALVALUE, jtemp7.toString());
        return hashMap;
   }
   virtual BasicArrayList toVector()
   {
        return null;
   }
   virtual JObject getKey()
   {
        return null;
   }
};


void StoreFrontInventoryStatistics_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


