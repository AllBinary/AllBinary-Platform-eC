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
import "OrderItemInterface"
import "BasicArrayList"
import "HashMap"
import "Set"
import "ItemData"
import "Node"
import "BasicItemView"
import "StringUtil"
import "ModDomHelper"
import "StreetAddressData"
import "Document"

public class ItemView : JObject
{
public:
   JObject itemInterface;
   BasicArrayList vector;
   ItemView jinit_ItemView_2(JObject itemInterface, BasicArrayList vector)
   {
      jinit_JObject_0();
      {
        this.itemInterface = itemInterface;
        this.vector = vector;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      StreetAddress jtemp1;
        HashMap hashMap;
        JObject keySet;
        Node node;
        BasicItemView basicItemView;
        StringUtil stringUtil;
        JObject * nameArray;
        int size;
        Node shippingAddressNode;
        hashMap = ((HashMap)((void * (*)(void *))JR_method(this.itemInterface, "toHashMap"))(this.itemInterface));
        keySet = hashMap.keySet();
        node = document.createElement((ItemData_jclinit(), ItemData_ITEM));
        basicItemView = (BasicItemView { }).jinit_BasicItemView_2(this.itemInterface, this.vector);
        node.appendChild(basicItemView.toXmlNode(document));
        stringUtil = StringUtil_getInstance();
        nameArray = ((JObject *)((void * (*)(void *))JR_method(keySet, "toArray"))(keySet));
        size = JR_len(nameArray);
        { int index; for (index = 0; index < size; index++) {
            JString name;
            JString value;
            name = ((JString)(nameArray[index]));
            value = ((JString)(hashMap.get_(name)));
            value = stringUtil.getNonNull(value);
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, name, value));
        } }
        shippingAddressNode = document.createElement((StreetAddressData_jclinit(), StreetAddressData_NAME));
        jtemp1 = ((StreetAddress)((void * (*)(void *))JR_method(this.itemInterface, "getShippingAddress"))(this.itemInterface));
        shippingAddressNode.appendChild(jtemp1.toXmlNode(document));
        return node;
   }
};


void ItemView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


