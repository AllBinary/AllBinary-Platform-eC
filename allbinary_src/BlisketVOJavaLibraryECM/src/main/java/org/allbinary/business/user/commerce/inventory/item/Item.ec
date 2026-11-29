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
import "BasicItem"
import "OrderItemInterface"
import "StreetAddress"
import "HashMap"
import "MoneyException"
import "StringUtil"
import "ShippingMethodData"
import "OrderHistoryData"
import "StreetAddressData"
import "ShippingAddressData"
import "EntryData"

public class Item : BasicItem
{
public:
   JString group;
   JString tax;
   JString shippingType;
   JString shippingCost;
   JString shippedDate;
   StreetAddress shippingAddress;
   JString special;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "OrderItemInterface") || !strcmp(jname, "ItemInterface") || !strcmp(jname, "TableMappingInterface") || BasicItem::jimplements(jname);
   }
   Item jinit_Item_1(HashMap itemHashMap)
   {
      {
        jinit_BasicItem_1(itemHashMap);
        this.setData(itemHashMap);
      }
      return this;
   }
   Item jinit_Item_0()
   {
      StringUtil jtemp1;
      jinit_BasicItem_0();
      {
        JString EMPTY;
        jtemp1 = StringUtil_getInstance();
        EMPTY = jtemp1.EMPTY_STRING;
        this.group = EMPTY;
        this.tax = EMPTY;
        this.shippingType = EMPTY;
        this.shippingCost = EMPTY;
        this.shippingAddress = (StreetAddress { }).jinit_StreetAddress_0();
      }
      return this;
   }
   void setData(HashMap itemHashMap)
   {
        this.group = ((JString)(itemHashMap.get_((ShippingMethodData_jclinit(), ShippingMethodData_GROUP))));
        this.tax = ((JString)(itemHashMap.get_((OrderHistoryData_jclinit(), OrderHistoryData_TAX))));
        this.shippingType = ((JString)(itemHashMap.get_((ShippingMethodData_jclinit(), ShippingMethodData_NAME))));
        this.shippingCost = ((JString)(itemHashMap.get_((ShippingMethodData_jclinit(), ShippingMethodData_COST))));
        this.shippedDate = ((JString)(itemHashMap.get_((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDDATE))));
        itemHashMap.put((StreetAddressData_jclinit(), StreetAddressData_NAME), itemHashMap.get_((ShippingAddressData_jclinit(), ShippingAddressData_NAME)));
        itemHashMap.put((StreetAddressData_jclinit(), StreetAddressData_STREET), itemHashMap.get_((ShippingAddressData_jclinit(), ShippingAddressData_STREET)));
        itemHashMap.put((StreetAddressData_jclinit(), StreetAddressData_CITY), itemHashMap.get_((ShippingAddressData_jclinit(), ShippingAddressData_CITY)));
        itemHashMap.put((StreetAddressData_jclinit(), StreetAddressData_STATE), itemHashMap.get_((ShippingAddressData_jclinit(), ShippingAddressData_STATE)));
        itemHashMap.put((StreetAddressData_jclinit(), StreetAddressData_CODE), itemHashMap.get_((ShippingAddressData_jclinit(), ShippingAddressData_CODE)));
        itemHashMap.put((StreetAddressData_jclinit(), StreetAddressData_COUNTRY), itemHashMap.get_((ShippingAddressData_jclinit(), ShippingAddressData_COUNTRY)));
        this.shippingAddress = (StreetAddress { }).jinit_StreetAddress_1_HashMap(itemHashMap);
   }
   virtual void setGroup(JString value)
   {
        this.group = value;
   }
   virtual void setTax(JString value)
   {
        this.tax = value;
   }
   virtual void setShippingType(JString value)
   {
        this.shippingType = value;
   }
   virtual void setShippingCost(JString value)
   {
        this.shippingCost = value;
   }
   virtual void setShippingAddress(StreetAddress value)
   {
        this.shippingAddress = value;
   }
   virtual void setSpecial(JString value)
   {
        this.special = value;
   }
   virtual JString getGroup()
   {
        return this.group;
   }
   virtual JString getTax()
   {
        return this.tax;
   }
   virtual JString getShippingType()
   {
        return this.shippingType;
   }
   virtual JString getShippingCost()
   {
        return this.shippingCost;
   }
   virtual StreetAddress getShippingAddress()
   {
        return this.shippingAddress;
   }
   virtual JString getSpecial()
   {
        return this.special;
   }
   virtual HashMap toHashMap()
   {
      EntryData jtemp2;
        HashMap hashMap;
        hashMap = BasicItem::toHashMap();
        hashMap.put((ShippingMethodData_jclinit(), ShippingMethodData_GROUP), this.group);
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_TAX), this.tax);
        hashMap.put((ShippingMethodData_jclinit(), ShippingMethodData_NAME), this.shippingType);
        hashMap.put((ShippingMethodData_jclinit(), ShippingMethodData_COST), this.shippingCost);
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDDATE), this.shippedDate);
        jtemp2 = EntryData_getInstance();
        hashMap.put(jtemp2.SPECIAL, this.special);
        return hashMap;
   }
};


void Item_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


