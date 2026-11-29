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
// package org.allbinary.business.user.commerce.inventory.order
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OrderItemsEntity"
import "OrderHistoryEntity"
import "OrderIdGenerator"
import "Order"

public class OrderProcessorUtil : JObject
{
public:
   JString ORDER_PROCESSED;

   void jfields_OrderProcessorUtil()
   {
    this.ORDER_PROCESSED = JR_lit("Order Processed");
   }

   OrderProcessorUtil jinit_OrderProcessorUtil_0()
   {
      jinit_JObject_0();
      jfields_OrderProcessorUtil();
      return this;
   }
   virtual JString process(JString userName, Order order)
   {
      OrderIdGenerator jtemp1;
        OrderItemsEntity orderItems;
        OrderHistoryEntity orderHistory;
        orderItems = (OrderItemsEntity { }).jinit_OrderItemsEntity_0();
        orderHistory = (OrderHistoryEntity { }).jinit_OrderHistoryEntity_0();
        jtemp1 = (OrderIdGenerator { }).jinit_OrderIdGenerator_0();
        order.setId(jtemp1.getNext());
        orderItems.insert_2(userName, order);
        orderHistory.insert(userName, order);
        return this.ORDER_PROCESSED;
   }
};

OrderProcessorUtil OrderProcessorUtil_instance;

void OrderProcessorUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OrderProcessorUtil_instance = (OrderProcessorUtil { }).jinit_OrderProcessorUtil_0();
}

OrderProcessorUtil OrderProcessorUtil_getInstance()
{
        return (OrderProcessorUtil_jclinit(), OrderProcessorUtil_instance);
}


