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

public class OrderHistoryData : JObject
{
public:

   OrderHistoryData jinit_OrderHistoryData_0()
   {
      jinit_JObject_0();
      return this;
   }
};

int OrderHistoryData_MAXIDLEN = 19;
JString OrderHistoryData_DATEDELTA;
JString OrderHistoryData_DATETYPE;
JString OrderHistoryData_TYPELONG;
JString OrderHistoryData_TYPECAESAR;
JString OrderHistoryData_TODATE;
JString OrderHistoryData_FROMHOUR;
JString OrderHistoryData_FROMDAY;
JString OrderHistoryData_FROMMONTH;
JString OrderHistoryData_FROMYEAR;
JString OrderHistoryData_TOHOUR;
JString OrderHistoryData_TODAY;
JString OrderHistoryData_TOMONTH;
JString OrderHistoryData_TOYEAR;
JString OrderHistoryData_ORDERHISTORY;
JString OrderHistoryData_SHIPPEDDATE;
JString OrderHistoryData_ORDERDATE;
JString OrderHistoryData_TRANSDATE;
JString OrderHistoryData_CANCELDATE;
JString OrderHistoryData_SHIPPEDDATEFORMATTED;
JString OrderHistoryData_ORDERDATEFORMATTED;
JString OrderHistoryData_TRANSDATEFORMATTED;
JString OrderHistoryData_CANCELDATEFORMATTED;
JString OrderHistoryData_SUBTOTAL;
JString OrderHistoryData_SHIPPINGCOST;
JString OrderHistoryData_TAX;
JString OrderHistoryData_TOTAL;
JString OrderHistoryData_CANCELINFO;
JString OrderHistoryData_CANCELTYPE;
JString OrderHistoryData_STATUS;
JString OrderHistoryData_PREPROCESSINGNAME;
JString OrderHistoryData_PROCESSINGNAME;
JString OrderHistoryData_CANCELLEDNAME;
JString OrderHistoryData_PARTIALLYSHIPPEDNAME;
JString OrderHistoryData_SHIPPEDNAME;
JString OrderHistoryData_PREPROCESSING;
JString OrderHistoryData_PROCESSING;
JString OrderHistoryData_CANCELLED;
JString OrderHistoryData_PARTIALLYSHIPPED;
JString OrderHistoryData_SHIPPED;
JString OrderHistoryData_SETSTATUS;

void OrderHistoryData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OrderHistoryData_DATEDELTA = JR_lit("DATE_DELTA");
   
   OrderHistoryData_DATETYPE = JR_lit("DATE_TYPE");
   
   OrderHistoryData_TYPELONG = JR_lit("TYPE_LONG");
   
   OrderHistoryData_TYPECAESAR = JR_lit("TYPE_CAESAR");
   
   OrderHistoryData_TODATE = JR_lit("TO_DATE");
   
   OrderHistoryData_FROMHOUR = JR_lit("FROM_HOUR");
   
   OrderHistoryData_FROMDAY = JR_lit("FROM_DAY");
   
   OrderHistoryData_FROMMONTH = JR_lit("FROM_MONTH");
   
   OrderHistoryData_FROMYEAR = JR_lit("FROM_YEAR");
   
   OrderHistoryData_TOHOUR = JR_lit("TO_HOUR");
   
   OrderHistoryData_TODAY = JR_lit("TO_DAY");
   
   OrderHistoryData_TOMONTH = JR_lit("TO_MONTH");
   
   OrderHistoryData_TOYEAR = JR_lit("TO_YEAR");
   
   OrderHistoryData_ORDERHISTORY = JR_lit("ORDERHISTORY");
   
   OrderHistoryData_SHIPPEDDATE = JR_lit("ORDERHISTORY_SHIPPED_DATE");
   
   OrderHistoryData_ORDERDATE = JR_lit("ORDERHISTORY_ORDER_DATE");
   
   OrderHistoryData_TRANSDATE = JR_lit("ORDERHISTORY_TRANS_DATE");
   
   OrderHistoryData_CANCELDATE = JR_lit("ORDERHISTORY_CANCEL_DATE");
   
   OrderHistoryData_SHIPPEDDATEFORMATTED = JR_lit("ORDERHISTORY_SHIPPED_DATE_FORMATTED");
   
   OrderHistoryData_ORDERDATEFORMATTED = JR_lit("ORDERHISTORY_ORDER_DATE_FORMATTED");
   
   OrderHistoryData_TRANSDATEFORMATTED = JR_lit("ORDERHISTORY_TRANS_DATE_FORMATTED");
   
   OrderHistoryData_CANCELDATEFORMATTED = JR_lit("ORDERHISTORY_CANCEL_DATE_FORMATTED");
   
   OrderHistoryData_SUBTOTAL = JR_lit("ORDERHISTORY_SUB_TOTAL");
   
   OrderHistoryData_SHIPPINGCOST = JR_lit("ORDERHISTORY_SHIPPING_COST");
   
   OrderHistoryData_TAX = JR_lit("ORDERHISTORY_TAX");
   
   OrderHistoryData_TOTAL = JR_lit("ORDERHISTORY_TOTAL");
   
   OrderHistoryData_CANCELINFO = JR_lit("ORDERHISTORY_CANCEL_INFO");
   
   OrderHistoryData_CANCELTYPE = JR_lit("ORDERHISTORY_CANCEL_TYPE");
   
   OrderHistoryData_STATUS = JR_lit("ORDERHISTORY_STATUS");
   
   OrderHistoryData_PREPROCESSINGNAME = JR_lit("PREPROCESSING");
   
   OrderHistoryData_PROCESSINGNAME = JR_lit("PROCESSING");
   
   OrderHistoryData_CANCELLEDNAME = JR_lit("CANCELLED");
   
   OrderHistoryData_PARTIALLYSHIPPEDNAME = JR_lit("PARTIALLYSHIPPED");
   
   OrderHistoryData_SHIPPEDNAME = JR_lit("SHIPPED");
   
   OrderHistoryData_PREPROCESSING = JR_lit("Order Preprocessing");
   
   OrderHistoryData_PROCESSING = JR_lit("Order Processing");
   
   OrderHistoryData_CANCELLED = JR_lit("Order Cancelled");
   
   OrderHistoryData_PARTIALLYSHIPPED = JR_lit("Order Partially Shipped");
   
   OrderHistoryData_SHIPPED = JR_lit("Order Shipped");
   
   OrderHistoryData_SETSTATUS = JR_lit("Set Status");
}


