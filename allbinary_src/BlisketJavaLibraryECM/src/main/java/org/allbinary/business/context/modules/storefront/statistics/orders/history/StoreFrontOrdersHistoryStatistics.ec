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
import "StoreFrontOrdersHistoryStatisticsInterface"
import "Money"
import "OrderHistoryEntityFactory"
import "OrderHistoryEntityInterface"
import "BasicArrayList"
import "OrderHistoryInterface"
import "StoreFrontInterface"
import "StdUtil"
import "HashMap"
import "StoreFrontOrdersHistoryStatisticsData"

public class StoreFrontOrdersHistoryStatistics : JObject
{
public:
   Long numberOfOrdersLong;
   Money subTotalMoney;
   Money shippingCostMoney;
   Money taxesMoney;
   Money totalMoney;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "StoreFrontOrdersHistoryStatisticsInterface") || !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }
   StoreFrontOrdersHistoryStatistics jinit_StoreFrontOrdersHistoryStatistics_1(JObject storeFrontInterface)
   {
      jinit_JObject_0();
      {
        JObject orderHistoryEntityInterface;
        BasicArrayList orderHistoryInterfaceVector;
        int64 numberOfOrders;
        JObject orderHistoryInterface;
        int size;
        this.subTotalMoney = (Money { }).jinit_Money_0();
        this.shippingCostMoney = (Money { }).jinit_Money_0();
        this.taxesMoney = (Money { }).jinit_Money_0();
        this.totalMoney = (Money { }).jinit_Money_0();
        orderHistoryEntityInterface = OrderHistoryEntityFactory_getInstance();
        orderHistoryInterfaceVector = ((BasicArrayList)((void * (*)(void *, void *))JR_method(orderHistoryEntityInterface, "getStoreOrders"))(orderHistoryEntityInterface, storeFrontInterface));
        numberOfOrders = 0LL;
        orderHistoryInterface = null;
        size = orderHistoryInterfaceVector.size();
        { int index; for (index = 0; index < size; index++) {
            orderHistoryInterface = ((JObject)(orderHistoryInterfaceVector.get_(index)));
            numberOfOrders = numberOfOrders + 1LL;
            this.subTotalMoney.add_1_Money(((Money)((void * (*)(void *))JR_method(orderHistoryInterface, "getSubTotal"))(orderHistoryInterface)));
            this.shippingCostMoney.add_1_Money(((Money)((void * (*)(void *))JR_method(orderHistoryInterface, "getShippingCost"))(orderHistoryInterface)));
            this.taxesMoney.add_1_Money(((Money)((void * (*)(void *))JR_method(orderHistoryInterface, "getTaxes"))(orderHistoryInterface)));
            this.totalMoney.add_1_Money(((Money)((void * (*)(void *))JR_method(orderHistoryInterface, "getTotal"))(orderHistoryInterface)));
        } }
        this.numberOfOrdersLong = (Long { }).jinit_Long_1(numberOfOrders);
      }
      return this;
   }
   virtual Long getNumberOfOrders()
   {
        return this.numberOfOrdersLong;
   }
   virtual Money getSubTotal()
   {
        return this.subTotalMoney;
   }
   virtual Money getShippingCost()
   {
        return this.shippingCostMoney;
   }
   virtual Money getTaxes()
   {
        return this.taxesMoney;
   }
   virtual Money getTotal()
   {
        return this.totalMoney;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp1;
      Long jtemp2;
      Money jtemp3;
      Money jtemp4;
      Money jtemp5;
      Money jtemp6;
        HashMap hashMap;
        StoreFrontOrdersHistoryStatisticsData storeFrontOrdersHistoryStatisticsData;
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        storeFrontOrdersHistoryStatisticsData = StoreFrontOrdersHistoryStatisticsData_getInstance();
        jtemp2 = this.getNumberOfOrders();
        hashMap.put(storeFrontOrdersHistoryStatisticsData.NUMBEROFORDERS, jtemp2.toString());
        jtemp3 = this.getSubTotal();
        hashMap.put(storeFrontOrdersHistoryStatisticsData.SUBTOTAL, jtemp3.toString());
        jtemp4 = this.getShippingCost();
        hashMap.put(storeFrontOrdersHistoryStatisticsData.SHIPPINGCOST, jtemp4.toString());
        jtemp5 = this.getTaxes();
        hashMap.put(storeFrontOrdersHistoryStatisticsData.TAXES, jtemp5.toString());
        jtemp6 = this.getTotal();
        hashMap.put(storeFrontOrdersHistoryStatisticsData.TOTAL, jtemp6.toString());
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


void StoreFrontOrdersHistoryStatistics_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


