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
// package org.allbinary.data.tables.user.commerce.inventory.order
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "OrderItemsEntityInterface"
import "LogUtil"
import "BasicItemData"
import "HistoryDbInitInfo"
import "BasicArrayListD"
import "BasicArrayList"
import "BasketInterface"
import "Set"
import "TableDataFactory"
import "StringUtil"
import "InventoryEntityFactory"
import "InventoryEntity"
import "ItemInterface"
import "OrderItemIdGenerator"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "OrderInterface"
import "StdUtil"
import "HashMap"
import "OrderData"
import "ShippingMethodData"
import "OrderHistoryData"
import "BasketReview"
import "EntryData"
import "Item"
import "StringMaker"
import "UserData"
import "StoreFrontData"
import "ShippingAddressData"

public class OrderItemsEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "OrderItemsEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_OrderItemsEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
    this.tableName = JR_lit("orderitems");
   }
   OrderItemsEntity jinit_OrderItemsEntity_0()
   {
      {
        jinit_AbSqlBean_1((HistoryDbInitInfo { }).jinit_HistoryDbInitInfo_0());
        jfields_OrderItemsEntity();
        this.setTableName(this.tableName);
      }
      return this;
   }
   virtual void insert_2(JString userName, JObject order)
   {
      TableDataFactory jtemp1;
      StringUtil jtemp2;
      InventoryEntityFactory jtemp3;
      OrderItemIdGenerator jtemp4;
      TableDataFactory jtemp5;
      Integer jtemp6;
      Money jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject basket;
            JObject items;
            JString ZERO_STRING;
            JString EMPTY_STRING;
            InventoryEntity inventoryEntity;
            JObject * itemsArray;
            int itemsSize;
            basket = ((JObject)((void * (*)(void *))JR_method(order, "getBasket"))(order));
            items = ((JObject)((void * (*)(void *))JR_method(basket, "getIds"))(basket));
            jtemp1 = TableDataFactory_getInstance();
            ZERO_STRING = jtemp1.ZERO_STRING;
            jtemp2 = StringUtil_getInstance();
            EMPTY_STRING = jtemp2.EMPTY_STRING;
            jtemp3 = InventoryEntityFactory_getInstance();
            inventoryEntity = jtemp3.getInventoryEntityInstance();
            itemsArray = ((JObject *)((void * (*)(void *))JR_method(items, "toArray"))(items));
            itemsSize = JR_len(itemsArray);
            { int i; for (i = 0; i < itemsSize; i++) {
                JString item;
                JObject itemInterface;
                item = ((JString)(itemsArray[i]));
                itemInterface = inventoryEntity.getItem(item);
                vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
                jtemp4 = (OrderItemIdGenerator { }).jinit_OrderItemIdGenerator_0();
                vector.add(jtemp4.getNext());
                vector.add(((JString)((void * (*)(void *))JR_method(order, "getId"))(order)));
                jtemp5 = TableDataFactory_getInstance();
                vector.add(jtemp5.INTEGER_MAX_VALUE_STRING);
                vector.add(userName);
                vector.add(((JString)((void * (*)(void *))JR_method(order, "getStoreName"))(order)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getId"))(itemInterface)));
                jtemp6 = ((Integer)((void * (*)(void *, void *))JR_method(basket, "getNumberOf"))(basket, item));
                vector.add(jtemp6.toString());
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getNewOrUsed"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getSummary"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getDistributor"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getIdUsedByDistributor"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getProducedBy"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getProductionDate"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getStartProductionDate"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getDescription"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getKeywords"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getCategory"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getType"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getSmallImage"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getMediumImage"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getLargeImage"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getWeight"))(itemInterface)));
                jtemp7 = ((Money)((void * (*)(void *))JR_method(itemInterface, "getPrice"))(itemInterface));
                vector.add(jtemp7.toString());
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getComment"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getCustoms"))(itemInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(itemInterface, "getDownloads"))(itemInterface)));
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(EMPTY_STRING);
                vector.add(ZERO_STRING);
                vector.add(ZERO_STRING);
                vector.add(ZERO_STRING);
                vector.add(ZERO_STRING);
                this.insert(vector);
            } }
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Command Success Added: ")), JR_ofInt(((int (*)(void *))JR_method(items, "size"))(items))), this, this.INSERT);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLLOGGING)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("Command Failed: ")), JR_ofString(vector.toString())), this, this.INSERT, e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void setStatus(JString orderId, JString groupId, JString status)
   {
      StdUtil jtemp10;
      StdUtil jtemp11;
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            HashMap whereHashMap;
            HashMap updateHashMap;
            jtemp10 = StdUtil_getInstance();
            whereHashMap = jtemp10.createHashMap();
            jtemp11 = StdUtil_getInstance();
            updateHashMap = jtemp11.createHashMap();
            whereHashMap.put((OrderData_jclinit(), OrderData_ID), orderId);
            whereHashMap.put((ShippingMethodData_jclinit(), ShippingMethodData_GROUP), groupId);
            updateHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_STATUS), status);
            AbSqlBean::updateWhere_2(whereHashMap, updateHashMap);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("setStatus"), e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual bool isEverythingShipped(JString orderId)
   {
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            BasicArrayList itemStatusVector;
            int size;
            itemStatusVector = AbSqlBean::getColumnWhere((OrderHistoryData_jclinit(), OrderHistoryData_STATUS), (OrderData_jclinit(), OrderData_ID), orderId);
            size = itemStatusVector.size();
            { int index; for (index = 0; index < size; index++) {
                JString status;
                status = ((JString)(itemStatusVector.get_(index)));
                if (status.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPED)) != 0) {
                    { bool jreturnValue = false; JR_pop(&jtry3); return jreturnValue; }
                }
            } }
            { bool jreturnValue = true; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("isEverythingShipped"), e);
            }
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual BasketReview getBasketReview(JString orderId)
   {
      StdUtil jtemp14;
      StringUtil jtemp15;
      LogConfigTypeFactory jtemp16;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            BasketReview basketReview;
            HashMap keyValues;
            BasicArrayList items;
            EntryData entryData;
            basketReview = (BasketReview { }).jinit_BasketReview_0();
            jtemp14 = StdUtil_getInstance();
            keyValues = jtemp14.createHashMap();
            keyValues.put((OrderData_jclinit(), OrderData_ID), orderId);
            items = AbSqlBean::getRows_1(keyValues);
            entryData = EntryData_getInstance();
            if (items != null && items.size() > 0) {
                JString EMPTY_STRING;
                JObject * itemsArray;
                int itemsSize;
                jtemp15 = StringUtil_getInstance();
                EMPTY_STRING = jtemp15.EMPTY_STRING;
                itemsArray = items.toArray();
                itemsSize = JR_len(itemsArray);
                { int i; for (i = 0; i < itemsSize; i++) {
                    HashMap itemHashMap;
                    Item item;
                    itemHashMap = ((HashMap)(itemsArray[i]));
                    itemHashMap.put(this.basicItemData.INBASKETS, EMPTY_STRING);
                    itemHashMap.put(entryData.ENABLE, EMPTY_STRING);
                    itemHashMap.put(entryData.TIMECREATED, EMPTY_STRING);
                    itemHashMap.put(entryData.LASTMODIFIED, EMPTY_STRING);
                    itemHashMap.put(this.basicItemData.GROUPS, EMPTY_STRING);
                    itemHashMap.put(this.basicItemData.OPTIONS, EMPTY_STRING);
                    itemHashMap.put(this.basicItemData.PERMISSIONS, EMPTY_STRING);
                    itemHashMap.put(this.basicItemData.SPECIALS, EMPTY_STRING);
                    item = (Item { }).jinit_Item_1(itemHashMap);
                    basketReview.addItem(item);
                } }
                { BasketReview jreturnValue = basketReview; JR_pop(&jtry4); return jreturnValue; }
            } else {
                { BasketReview jreturnValue = null; JR_pop(&jtry4); return jreturnValue; }
            }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("getBasketReview"), e);
            }
            return null;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JString createTableStatement()
   {
      StoreFrontData jtemp17;
        EntryData entryData;
        StringMaker stringBuffer;
        entryData = EntryData_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("CREATE TABLE "));
        stringBuffer.append(this.tableName);
        stringBuffer.append(JR_lit(" ("));
        stringBuffer.append(entryData.ID);
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append((OrderData_jclinit(), OrderData_ID));
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append((ShippingMethodData_jclinit(), ShippingMethodData_GROUP));
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append((UserData_jclinit(), UserData_USERNAME));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp17 = StoreFrontData_getInstance();
        stringBuffer.append(jtemp17.NAME);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.ID);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.NUMBER);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.NEWORUSED);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.SUMMARY);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.DISTRIBUTOR);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.IDUSEDBYDISTRIBUTOR);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.PRODUCEDBY);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.PRODUCTIONDATE);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.STARTPRODUCTIONDATE);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.DESCRIPTION);
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append(this.basicItemData.KEYWORDS);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.CATEGORY);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.TYPE);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.SMALLIMAGE);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.MEDIUMIMAGE);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.LARGEIMAGE);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.WEIGHT);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.basicItemData.PRICE);
        stringBuffer.append(JR_lit(" VARCHAR(20) NOT NULL,"));
        stringBuffer.append(this.basicItemData.COMMENT);
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append(this.basicItemData.CUSTOMS);
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append(this.basicItemData.DOWNLOADS);
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append((ShippingMethodData_jclinit(), ShippingMethodData_COST));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_TAX));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((ShippingAddressData_jclinit(), ShippingAddressData_NAME));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((ShippingAddressData_jclinit(), ShippingAddressData_STREET));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((ShippingAddressData_jclinit(), ShippingAddressData_CITY));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((ShippingAddressData_jclinit(), ShippingAddressData_STATE));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((ShippingAddressData_jclinit(), ShippingAddressData_CODE));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((ShippingAddressData_jclinit(), ShippingAddressData_COUNTRY));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((ShippingMethodData_jclinit(), ShippingMethodData_NAME));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(entryData.SPECIAL);
        stringBuffer.append(JR_lit(" VARCHAR(255) ,"));
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_STATUS));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_CANCELINFO));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_CANCELTYPE));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDDATE));
        stringBuffer.append(JR_lit(" BIGINT(19) UNSIGNED ,"));
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_ORDERDATE));
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_TRANSDATE));
        stringBuffer.append(JR_lit(" BIGINT(19) UNSIGNED ,"));
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_CANCELDATE));
        stringBuffer.append(JR_lit(" BIGINT(19) UNSIGNED ,"));
        stringBuffer.append(JR_lit("PRIMARY KEY("));
        stringBuffer.append(entryData.ID);
        stringBuffer.append(JR_lit(") )"));
        return stringBuffer.toString();
   }
   virtual JString createTable()
   {
        return AbSqlBean::createTable(this.createTableStatement());
   }
   virtual JString dropTable()
   {
        return AbSqlBean::dropTable();
   }
   virtual void insert(BasicArrayList values)
   {
        AbSqlBean::insert(values);
   }
};


void OrderItemsEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


