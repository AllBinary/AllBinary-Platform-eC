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

public class OrderData : JObject
{
public:

   OrderData jinit_OrderData_0()
   {
      jinit_JObject_0();
      return this;
   }
};

JString OrderData_ORDERS;
JString OrderData_ORDER;
JString OrderData_ID;
JString OrderData_CUSTOMERCOMMENT;
JString OrderData_CUSTOMERCANCELCOMMENT;
JString OrderData_STORECOMMENT;
JString OrderData_STORECANCELCOMMENT;

void OrderData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OrderData_ORDERS = JR_lit("ORDERS");
   
   OrderData_ORDER = JR_lit("ORDER");
   
   OrderData_ID = JR_lit("ORDER_ID");
   
   OrderData_CUSTOMERCOMMENT = JR_lit("ORDER_CUSTOMER_COMMENT");
   
   OrderData_CUSTOMERCANCELCOMMENT = JR_lit("ORDER_CUSTOMER_CANCEL_COMMENT");
   
   OrderData_STORECOMMENT = JR_lit("ORDER_STORE_COMMENT");
   
   OrderData_STORECANCELCOMMENT = JR_lit("ORDER_STORE_CANCEL_COMMENT");
}


