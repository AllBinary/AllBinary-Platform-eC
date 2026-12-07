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
import "BasicArrayListD"
import "BasicArrayList"
import "Item"
import "HashSet"
import "Set"
import "BasketData"
import "Node"
import "ItemView"
import "Document"

public class BasketReview : JObject
{
public:
   BasicArrayList items;

   void jfields_BasketReview()
   {
    this.items = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   BasketReview jinit_BasketReview_0()
   {
      jinit_JObject_0();
      jfields_BasketReview();
      {
      }
      return this;
   }
   virtual Boolean isValid()
   {
        return true;
   }
   virtual void addItem(Item item)
   {
        this.items.add(item);
   }
   virtual BasicArrayList getItems()
   {
        return this.items;
   }
   virtual void removeItem(JString id)
   {
      JString jtemp1;
        JObject * itemArray;
        int size;
        itemArray = this.items.toArray();
        size = JR_len(itemArray);
        { int index; for (index = 0; index < size; index++) {
            Item item;
            item = ((Item)(itemArray[index]));
            jtemp1 = item.getId();
            if (jtemp1.compareTo(id) == 0) {
                this.items.remove(item);
            }
        } }
   }
   virtual void adjustItem(JString id, JString num)
   {
      JString jtemp2;
        JObject * itemArray;
        int size;
        itemArray = this.items.toArray();
        size = JR_len(itemArray);
        { int index; for (index = 0; index < size; index++) {
            Item item;
            item = ((Item)(itemArray[index]));
            jtemp2 = item.getId();
            if (jtemp2.compareTo(id) == 0) {
                item.setNumber(num);
            }
        } }
   }
   virtual JString getTotalWeight()
   {
      Float jtemp3;
      Float jtemp4;
        float weightFloat;
        JObject * itemArray;
        int size;
        weightFloat = 0.0f;
        itemArray = this.items.toArray();
        size = JR_len(itemArray);
        { int index; for (index = 0; index < size; index++) {
            Item item;
            item = ((Item)(itemArray[index]));
            jtemp3 = (Float { }).jinit_Float_1_String(item.getWeight());
            weightFloat += jtemp3.floatValue();
        } }
        jtemp4 = (Float { }).jinit_Float_1(weightFloat);
        return jtemp4.toString();
   }
   virtual Integer getNumberOfItems()
   {
        return (Integer { }).jinit_Integer_1(this.items.size());
   }
   virtual JObject getIds()
   {
        HashSet idSet;
        JObject * itemArray;
        int size;
        idSet = (HashSet { }).jinit_HashSet_0();
        itemArray = this.items.toArray();
        size = JR_len(itemArray);
        { int index; for (index = 0; index < size; index++) {
            Item item;
            item = ((Item)(itemArray[index]));
            idSet.add(item.getId());
        } }
        return ((JObject)(idSet));
   }
   virtual Integer getNumberOf(JString id)
   {
      JString jtemp5;
        JObject * itemArray;
        int size;
        itemArray = this.items.toArray();
        size = JR_len(itemArray);
        { int index; for (index = 0; index < size; index++) {
            Item item;
            item = ((Item)(itemArray[index]));
            jtemp5 = item.getId();
            if (jtemp5.compareTo(id) == 0) {
                return (Integer { }).jinit_Integer_1_String(item.getNumber());
            }
        } }
        return (Integer { }).jinit_Integer_1(0);
   }
   virtual Node toXmlNode(Document document)
   {
      ItemView jtemp6;
        Node node;
        JObject * itemArray;
        int size;
        node = document.createElement((BasketData_jclinit(), BasketData_BASKET));
        itemArray = this.items.toArray();
        size = JR_len(itemArray);
        { int index; for (index = 0; index < size; index++) {
            Item item;
            item = ((Item)(itemArray[index]));
            jtemp6 = (ItemView { }).jinit_ItemView_2(item, (BasicArrayListD { }).jinit_BasicArrayListD_0());
            node.appendChild(jtemp6.toXmlNode(document));
        } }
        return node;
   }
};


void BasketReview_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


