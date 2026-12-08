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
import "BasketInterface"
import "Serializable"
import "StdUtil"
import "HashMap"
import "Money"
import "Set"
import "InventoryEntity"
import "InventoryEntityFactory"
import "ItemInterface"
import "MoneyException"

public class Basket : JObject
{
public:
   HashMap items;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BasketInterface") || !strcmp(jname, "Serializable") || JObject::jimplements(jname);
   }

   void jfields_Basket()
   {
      StdUtil jtemp1;
    jtemp1 = StdUtil_getInstance();
    this.items = jtemp1.createHashMap();
   }
   Basket jinit_Basket_0()
   {
      jinit_JObject_0();
      jfields_Basket();
      {
      }
      return this;
   }
   virtual void addItem(JString id, JString num)
   {
        if (this.items.containsKey(id)) {
            JString oldNumStr;
            Integer oldNumInt;
            Integer numInt;
            Integer newNumInt;
            oldNumStr = JString_copy(((JString)(this.items.get_(id))));
            oldNumInt = Integer_valueOfString(oldNumStr);
            numInt = Integer_valueOfString(num);
            newNumInt = (Integer { }).jinit_Integer_1(oldNumInt.intValue() + numInt.intValue());
            this.items.put(id, newNumInt.toString());
        } else {
            this.items.put(id, num);
        }
   }
   virtual void removeItem(JString id)
   {
        this.items.remove(id);
   }
   virtual void adjustItem(JString id, JString num)
   {
      Integer jtemp2;
        jtemp2 = Integer_valueOfString(num);
        if (jtemp2.intValue() > 0) {
            this.items.put(id, num);
        } else {
            this.items.remove(id);
        }
   }
   virtual JString getTotalWeight()
   {
      InventoryEntity jtemp3;
      Integer jtemp4;
        HashMap itemsAndNumberInBasket;
        Money totalWeight;
        itemsAndNumberInBasket = this.getItems();
        totalWeight = (Money { }).jinit_Money_0();
        if (itemsAndNumberInBasket.size() > 0) {
            JObject items;
            JString product;
            Float weightFloat;
            JObject * itemArray;
            int size;
            items = itemsAndNumberInBasket.keySet();
            product = null;
            weightFloat = null;
            itemArray = ((JObject *)((void * (*)(void *))JR_method(items, "toArray"))(items));
            size = JR_len(itemArray);
            { int index; for (index = 0; index < size; index++) {
                product = JString_copy(((JString)(itemArray[index])));
                jtemp3 = (InventoryEntity { }).jinit_InventoryEntity_0();
                weightFloat = (Float { }).jinit_Float_1_String(jtemp3.getWeight(product));
                jtemp4 = this.getNumberOf(product);
                weightFloat = (Float { }).jinit_Float_1(jtemp4.floatValue() * weightFloat.floatValue());
                totalWeight.add_1_String(weightFloat.toString());
            } }
        }
        return totalWeight.toString();
   }
   virtual Integer getNumberOfItems()
   {
        return (Integer { }).jinit_Integer_1(this.items.size());
   }
   virtual JObject getIds()
   {
        JObject set_;
        set_ = this.items.keySet();
        return set_;
   }
   virtual HashMap getItems()
   {
        return this.items;
   }
   virtual Integer getNumberOf(JString product)
   {
        JString numStr;
        numStr = ((JString)(this.items.get_(product)));
        return Integer_valueOfString(numStr);
   }
   virtual Money getSubTotal()
   {
      Integer jtemp5;
        HashMap itemsAndNumberInBasket;
        Money subTotal;
        itemsAndNumberInBasket = this.getItems();
        subTotal = (Money { }).jinit_Money_0();
        if (itemsAndNumberInBasket.size() > 0) {
            JObject items;
            InventoryEntityFactory inventoryEntityFactory;
            InventoryEntity inventoryEntity;
            JObject * itemArray;
            int size;
            items = itemsAndNumberInBasket.keySet();
            inventoryEntityFactory = InventoryEntityFactory_getInstance();
            inventoryEntity = ((InventoryEntity)(inventoryEntityFactory.getInventoryEntityInstance()));
            itemArray = ((JObject *)((void * (*)(void *))JR_method(items, "toArray"))(items));
            size = JR_len(itemArray);
            { int index; for (index = 0; index < size; index++) {
                JString product;
                JObject itemInterface;
                Money productTotal;
                product = JString_copy(((JString)(itemArray[index])));
                itemInterface = inventoryEntity.getItem(product);
                productTotal = ((Money)((void * (*)(void *))JR_method(itemInterface, "getPrice"))(itemInterface));
                jtemp5 = this.getNumberOf(product);
                productTotal.multiply_1_Float(jtemp5.intValue());
                subTotal.add_1_String(productTotal.toString());
            } }
        }
        return subTotal;
   }
};


void Basket_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


