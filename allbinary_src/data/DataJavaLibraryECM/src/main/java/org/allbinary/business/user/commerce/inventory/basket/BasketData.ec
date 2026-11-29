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
// package org.allbinary.business.user.commerce.inventory.basket
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class BasketData : JObject
{
public:
   BasketData jinit_BasketData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString BasketData_BASKET;
JString BasketData_NAME;
JString BasketData_BASKETREVIEW;
JString BasketData_TOTALWEIGHT;
JString BasketData_ITEMTOTAL;
JString BasketData_ITEMTOTALINBASKET;
JString BasketData_SUBTOTAL;
JString BasketData_ISEMPTY;
JString BasketData_INSERT;
JString BasketData_DELETE;
JString BasketData_ADJUST;

void BasketData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasketData_BASKET = JR_lit("BASKET");
   
   BasketData_NAME = JR_lit("NAME");
   
   BasketData_BASKETREVIEW = JR_lit("BASKET_REVIEW");
   
   BasketData_TOTALWEIGHT = JR_lit("BASKET_TOTALWEIGTH");
   
   BasketData_ITEMTOTAL = JR_lit("BASKET_ITEMTOTAL");
   
   BasketData_ITEMTOTALINBASKET = JR_lit("BASKET_ITEMTOTALINBASKET");
   
   BasketData_SUBTOTAL = JR_lit("BASKET_SUBTOTAL");
   
   BasketData_ISEMPTY = JR_lit("BASKET_ISEMPTY");
   
   BasketData_INSERT = JR_lit("BASKET_INSERT");
   
   BasketData_DELETE = JR_lit("BASKET_DELETE");
   
   BasketData_ADJUST = JR_lit("BASKET_ADJUST");
}


