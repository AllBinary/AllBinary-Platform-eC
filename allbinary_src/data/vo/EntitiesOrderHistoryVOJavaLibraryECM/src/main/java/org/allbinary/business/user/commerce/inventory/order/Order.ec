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
import "OrderInterface"
import "Serializable"
import "BasketInterface"
import "StringUtil"
import "OrderHistoryData"
import "StringValidationUtil"
import "StoreFrontInterface"
import "StdUtil"
import "HashMap"
import "PaymentData"
import "ShippingMethodData"
import "StoreFrontData"
import "EntryData"
import "OrderData"
import "Set"
import "Node"
import "ModDomHelper"
import "Document"

public class Order : JObject
{
public:
   JObject basket;
   JString paymentMethod;
   JString shippingType;
   JString storeName;
   JString special;
   JString id;
   JString userComment;
   JString userCancelComment;
   JString storeComment;
   JString storeCancelComment;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "OrderInterface") || !strcmp(jname, "Serializable") || JObject::jimplements(jname);
   }
   Order jinit_Order_1(JObject basket)
   {
      StringUtil jtemp1;
      jinit_JObject_0();
      {
        this.basket = basket;
        this.id = null;
        jtemp1 = StringUtil_getInstance();
        this.shippingType = jtemp1.EMPTY_STRING;
      }
      return this;
   }
   Order jinit_Order_6(JString storeName, JObject basket, JString id, JString shippingType, JString special, JString paymentMethod)
   {
      jinit_JObject_0();
      {
        this.storeName = storeName;
        this.basket = basket;
        this.id = id;
        this.shippingType = shippingType;
        this.special = special;
        this.paymentMethod = paymentMethod;
      }
      return this;
   }
   virtual Boolean isIdValid()
   {
      JString jtemp2;
      StringUtil jtemp3;
      JString jtemp4;
      StringValidationUtil jtemp5;
        jtemp3 = StringUtil_getInstance();
        jtemp2 = this.getId();
        jtemp4 = this.getId();
        jtemp5 = StringValidationUtil_getInstance();
        if (this.getId() == null || jtemp2.compareTo(jtemp3.EMPTY_STRING) == 0 || jtemp4.length() > (OrderHistoryData_jclinit(), OrderHistoryData_MAXIDLEN) || !jtemp5.isNumber(this.getId())) {
            return false;
        }
        return true;
   }
   virtual Boolean isValid()
   {
        return true;
   }
   virtual JString getIdValidationInfo()
   {
      StringUtil jtemp6;
      JString jtemp7;
      JString jtemp8;
      StringValidationUtil jtemp9;
        JString EMPTY_STRING;
        jtemp6 = StringUtil_getInstance();
        EMPTY_STRING = jtemp6.EMPTY_STRING;
        jtemp7 = this.getId();
        jtemp8 = this.getId();
        jtemp9 = StringValidationUtil_getInstance();
        if (this.getId() == null || jtemp7.compareTo(EMPTY_STRING) == 0 || jtemp8.length() > (OrderHistoryData_jclinit(), OrderHistoryData_MAXIDLEN) || !jtemp9.isNumber(this.getId())) {
            return JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Please enter a valid order Id < ")), JR_ofInt((OrderHistoryData_jclinit(), OrderHistoryData_MAXIDLEN)))), JR_ofString(JR_lit(" digits in length.<br>")));
        }
        return EMPTY_STRING;
   }
   virtual void setShippingMethod(JString shippingType)
   {
        this.shippingType = shippingType;
   }
   virtual void setPaymentMethod(JString value)
   {
        this.paymentMethod = value;
   }
   virtual void setSpecial(JString special)
   {
        this.special = special;
   }
   virtual void setId(JString value)
   {
        this.id = value;
   }
   virtual void setStoreName(JString value)
   {
        this.storeName = value;
   }
   virtual void setUserComments(JString value)
   {
        this.userComment = value;
   }
   virtual void setUserCancelComments(JString value)
   {
        this.userCancelComment = value;
   }
   virtual void setStoreComments(JString value)
   {
        this.storeComment = value;
   }
   virtual void setStoreCancelComments(JString value)
   {
        this.storeCancelComment = value;
   }
   virtual JObject getBasket()
   {
        return this.basket;
   }
   virtual JString getShippingMethod()
   {
        return this.shippingType;
   }
   virtual JString getPaymentMethod()
   {
        return this.paymentMethod;
   }
   virtual JString getSpecial()
   {
        return this.special;
   }
   virtual JString getId()
   {
        return this.id;
   }
   virtual JString getStoreName()
   {
        return this.storeName;
   }
   virtual JString getUserComments()
   {
        return this.userComment;
   }
   virtual JString getUserCancelComments()
   {
        return this.userCancelComment;
   }
   virtual JString getStoreComments()
   {
        return this.storeComment;
   }
   virtual JString getStoreCancelComments()
   {
        return this.storeCancelComment;
   }
   virtual JString reviewOrder(JString paymentMethod)
   {
        return JR_lit("Create your own Order.reviewOrder");
   }
   virtual JString viewOrder(JString paymentMethod)
   {
        return JR_lit("Create your own Order.viewOrder");
   }
   virtual JString emailOrder(JString userName, JString paymentMethod, JObject storeFrontInterface)
   {
        return JR_lit("Create your own Order.emailOrder");
   }
   virtual HashMap toHashMapOrder()
   {
      StdUtil jtemp10;
      StoreFrontData jtemp11;
      EntryData jtemp12;
        HashMap hashMap;
        jtemp10 = StdUtil_getInstance();
        hashMap = jtemp10.createHashMap();
        hashMap.put((PaymentData_jclinit(), PaymentData_METHOD), this.paymentMethod);
        hashMap.put((ShippingMethodData_jclinit(), ShippingMethodData_NAME), this.shippingType);
        jtemp11 = StoreFrontData_getInstance();
        hashMap.put(jtemp11.NAME, this.storeName);
        jtemp12 = EntryData_getInstance();
        hashMap.put(jtemp12.SPECIAL, this.special);
        hashMap.put((OrderData_jclinit(), OrderData_ID), this.id);
        hashMap.put((OrderData_jclinit(), OrderData_CUSTOMERCOMMENT), this.userComment);
        hashMap.put((OrderData_jclinit(), OrderData_CUSTOMERCANCELCOMMENT), this.userCancelComment);
        hashMap.put((OrderData_jclinit(), OrderData_STORECOMMENT), this.storeComment);
        hashMap.put((OrderData_jclinit(), OrderData_STORECANCELCOMMENT), this.storeCancelComment);
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      StringUtil jtemp13;
        HashMap hashMap;
        JObject keySet;
        JObject * keyArray;
        int size;
        Node node;
        hashMap = this.toHashMapOrder();
        keySet = hashMap.keySet();
        keyArray = ((JObject *)((void * (*)(void *))JR_method(keySet, "toArray"))(keySet));
        size = JR_len(keyArray);
        node = document.createElement((OrderData_jclinit(), OrderData_ORDER));
        { int i; for (i = 0; i < size; i++) {
            JString name;
            JString value;
            name = ((JString)(keyArray[i]));
            value = ((JString)(hashMap.get_(name)));
            jtemp13 = StringUtil_getInstance();
            value = jtemp13.getNonNull(value);
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, name, value));
        } }
        return node;
   }
};


void Order_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


