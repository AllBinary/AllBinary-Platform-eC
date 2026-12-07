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
import "OrderHistoryEntityInterface"
import "LogUtil"
import "HistoryDbInitInfo"
import "BasicArrayListD"
import "BasicArrayList"
import "PaymentEntity"
import "PaymentInterface"
import "BillingAddressesEntity"
import "StreetAddress"
import "ShippingAddressesEntity"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "ShippingMethods"
import "ShippingInterface"
import "Money"
import "BasketInterface"
import "TaxFactory"
import "StringUtil"
import "OrderHistoryIdGenerator"
import "TableDataFactory"
import "Calendar"
import "OrderHistoryData"
import "Random"
import "SuperCrypt"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Order"
import "StdUtil"
import "HashMap"
import "OrderData"
import "PaymentData"
import "StoreFrontData"
import "OrderHistory"
import "Basket"
import "UserData"
import "EntryData"
import "StringMaker"
import "BillingAddressData"
import "ShippingAddressData"
import "ShippingMethodData"

public class OrderHistoryEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "OrderHistoryEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_OrderHistoryEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("orderhistory");
   }
   OrderHistoryEntity jinit_OrderHistoryEntity_0()
   {
      {
        jinit_AbSqlBean_1((HistoryDbInitInfo { }).jinit_HistoryDbInitInfo_0());
        jfields_OrderHistoryEntity();
        this.setTableName(this.tableName);
      }
      return this;
   }
   virtual void insert(JString userName, Order order)
   {
      PaymentEntity jtemp1;
      BillingAddressesEntity jtemp2;
      ShippingAddressesEntity jtemp3;
      ShippingMethods jtemp4;
      TaxFactory jtemp5;
      TaxFactory jtemp6;
      StringUtil jtemp7;
      OrderHistoryIdGenerator jtemp8;
      TableDataFactory jtemp9;
      Long jtemp10;
      Random jtemp11;
      SuperCrypt jtemp12;
      Integer jtemp13;
      LogConfigTypeFactory jtemp14;
      LogConfigTypeFactory jtemp15;
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject paymentInterface;
            StreetAddress billingAddress;
            StreetAddress shippingAddress;
            JObject abeClientInformation;
            JObject storeFrontInterface;
            JObject shippingInterface;
            Money shippingCost;
            JObject basketInterface;
            Money subTotal;
            Float taxRate;
            Money tax;
            Money total;
            JString empty;
            JString ZERO;
            Calendar calendar;
            JString time;
            jtemp1 = (PaymentEntity { }).jinit_PaymentEntity_0();
            paymentInterface = jtemp1.getDefault(userName);
            jtemp2 = (BillingAddressesEntity { }).jinit_BillingAddressesEntity_1(userName);
            billingAddress = jtemp2.getDefault();
            jtemp3 = (ShippingAddressesEntity { }).jinit_ShippingAddressesEntity_1(userName);
            shippingAddress = jtemp3.getDefault();
            abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
            storeFrontInterface = StoreFrontFactory_getInstance1(order.getStoreName());
            jtemp4 = (ShippingMethods { }).jinit_ShippingMethods_2(abeClientInformation, storeFrontInterface);
            shippingInterface = jtemp4.getShippingInterface(order.getShippingMethod());
            shippingCost = ((Money)((void * (*)(void *, void *))JR_method(shippingInterface, "getCost"))(shippingInterface, order));
            basketInterface = order.getBasket();
            subTotal = ((Money)((void * (*)(void *))JR_method(basketInterface, "getSubTotal"))(basketInterface));
            jtemp6 = TaxFactory_getInstance();
            jtemp5 = jtemp6.getInstance2(abeClientInformation, storeFrontInterface);
            taxRate = jtemp5.getTaxRate(shippingAddress, storeFrontInterface);
            tax = (Money { }).jinit_Money_0();
            total = (Money { }).jinit_Money_0();
            total.add_1_String(shippingCost.toString());
            total.add_1_String(subTotal.toString());
            tax.add_1_String(total.toString());
            tax.multiply_1_Float(taxRate);
            total.add_1_String(tax.toString());
            jtemp7 = StringUtil_getInstance();
            empty = jtemp7.EMPTY_STRING;
            jtemp8 = (OrderHistoryIdGenerator { }).jinit_OrderHistoryIdGenerator_0();
            vector.add(jtemp8.getNext());
            jtemp9 = TableDataFactory_getInstance();
            ZERO = jtemp9.ZERO_STRING;
            vector.add(order.getId());
            vector.add(userName);
            vector.add(order.getStoreName());
            calendar = Calendar_getInstance();
            jtemp10 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
            time = JString_copy(jtemp10.toString());
            vector.add(ZERO);
            vector.add(time);
            vector.add(ZERO);
            vector.add(ZERO);
            vector.add((OrderHistoryData_jclinit(), OrderHistoryData_PREPROCESSING));
            vector.add(order.getPaymentMethod());
            if (paymentInterface != null) {
                int random;
                vector.add(((JString)((void * (*)(void *))JR_method(paymentInterface, "getName"))(paymentInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(paymentInterface, "getType"))(paymentInterface)));
                vector.add(((JString)((void * (*)(void *))JR_method(paymentInterface, "getExpiration"))(paymentInterface)));
                jtemp11 = (Random { }).jinit_Random_0();
                random = jtemp11.nextInt((SuperCrypt_jclinit(), SuperCrypt_KEYMAX));
                jtemp12 = (SuperCrypt { }).jinit_SuperCrypt_1(random);
                vector.add(jtemp12.encrypt(((JString)((void * (*)(void *))JR_method(paymentInterface, "getNumber"))(paymentInterface))));
                jtemp13 = (Integer { }).jinit_Integer_1(random);
                vector.add(jtemp13.toString());
            } else {
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(ZERO);
            }
            if (billingAddress != null) {
                vector.add(billingAddress.getName());
                vector.add(billingAddress.getStreet());
                vector.add(billingAddress.getCity());
                vector.add(billingAddress.getState());
                vector.add(billingAddress.getCode());
                vector.add(billingAddress.getCountry());
            } else {
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
            }
            if (shippingAddress != null) {
                vector.add(shippingAddress.getName());
                vector.add(shippingAddress.getStreet());
                vector.add(shippingAddress.getCity());
                vector.add(shippingAddress.getState());
                vector.add(shippingAddress.getCode());
                vector.add(shippingAddress.getCountry());
            } else {
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
                vector.add(empty);
            }
            vector.add(order.getShippingMethod());
            vector.add(subTotal.toString());
            vector.add(shippingCost.toString());
            vector.add(tax.toString());
            vector.add(total.toString());
            vector.add(order.getSpecial());
            vector.add(order.getUserComments());
            vector.add(order.getUserCancelComments());
            vector.add(order.getStoreComments());
            vector.add(order.getStoreCancelComments());
            this.insert(vector);
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.INSERT);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLLOGGING)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("Command Failed: ")), JR_ofObject(vector)), this, this.INSERT, e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void insert(BasicArrayList values)
   {
      LogConfigTypeFactory jtemp16;
      LogConfigTypeFactory jtemp17;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            AbSqlBean::insert(values);
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.INSERT);
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp17 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.INSERT, e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void setStatus(JString orderId, JString status)
   {
      Long jtemp18;
      StdUtil jtemp19;
      LogConfigTypeFactory jtemp20;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            Calendar calendar;
            JString time;
            HashMap updateHashMap;
            calendar = Calendar_getInstance();
            jtemp18 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
            time = JString_copy(jtemp18.toString());
            jtemp19 = StdUtil_getInstance();
            updateHashMap = jtemp19.createHashMap();
            updateHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_STATUS), status);
            if (status.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_CANCELLED)) == 0) {
                updateHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_CANCELDATE), time);
            } else if (status.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPED)) == 0) {
                updateHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDDATE), time);
            }
            AbSqlBean::updateWhere_3((OrderData_jclinit(), OrderData_ID), orderId, updateHashMap);
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp20 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("setStatus"), e);
            }
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void setPaymentMethod(JString orderId, JString paymentMethod)
   {
      Long jtemp21;
      StdUtil jtemp22;
      LogConfigTypeFactory jtemp23;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            Calendar calendar;
            JString time;
            HashMap updateHashMap;
            calendar = Calendar_getInstance();
            jtemp21 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
            time = JString_copy(jtemp21.toString());
            jtemp22 = StdUtil_getInstance();
            updateHashMap = jtemp22.createHashMap();
            updateHashMap.put((PaymentData_jclinit(), PaymentData_METHOD), paymentMethod);
            updateHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_TRANSDATE), time);
            AbSqlBean::updateWhere_3((OrderData_jclinit(), OrderData_ID), orderId, updateHashMap);
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp23 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("setPaymentMethod"), e);
            }
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual BasicArrayList getStoreOrders(JObject storeFrontInterface)
   {
      StdUtil jtemp24;
      StoreFrontData jtemp25;
        BasicArrayList orderReviewVector;
        HashMap whereHashMap;
        BasicArrayList orderHashMapVector;
        int size;
        orderReviewVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp24 = StdUtil_getInstance();
        whereHashMap = jtemp24.createHashMap();
        jtemp25 = StoreFrontData_getInstance();
        whereHashMap.put(jtemp25.NAME, ((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getName"))(storeFrontInterface)));
        orderHashMapVector = AbSqlBean::getRows_1(whereHashMap);
        size = orderHashMapVector.size();
        { int i; for (i = 0; i < size; i++) {
            HashMap orderReviewHashMap;
            OrderHistory orderReview;
            orderReviewHashMap = ((HashMap)(orderHashMapVector.get_(i)));
            orderReview = (OrderHistory { }).jinit_OrderHistory_2_BasketInterfaceHashMap((Basket { }).jinit_Basket_0(), orderReviewHashMap);
            orderReviewVector.add(orderReview);
        } }
        return orderReviewVector;
   }
   virtual BasicArrayList getOrders_1(JString userName)
   {
      StdUtil jtemp26;
        BasicArrayList orderReviewVector;
        HashMap whereHashMap;
        BasicArrayList orderHashMapVector;
        int size;
        orderReviewVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp26 = StdUtil_getInstance();
        whereHashMap = jtemp26.createHashMap();
        whereHashMap.put((UserData_jclinit(), UserData_USERNAME), userName);
        orderHashMapVector = AbSqlBean::getRows_1(whereHashMap);
        size = orderHashMapVector.size();
        { int index; for (index = 0; index < size; index++) {
            HashMap orderReviewHashMap;
            OrderHistory orderReview;
            orderReviewHashMap = ((HashMap)(orderHashMapVector.get_(index)));
            orderReview = (OrderHistory { }).jinit_OrderHistory_2_BasketInterfaceHashMap((Basket { }).jinit_Basket_0(), orderReviewHashMap);
            orderReviewVector.add(orderReview);
        } }
        return orderReviewVector;
   }
   virtual BasicArrayList getOrders_3(JString status, JString fromDate, JString toDate)
   {
      StdUtil jtemp27;
        BasicArrayList orderReviewVector;
        HashMap whereHashMap;
        BasicArrayList orderHashMapVector;
        int size;
        orderReviewVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp27 = StdUtil_getInstance();
        whereHashMap = jtemp27.createHashMap();
        whereHashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_STATUS), status);
        orderHashMapVector = AbSqlBean::getRowsWhereBetween_4(whereHashMap, (OrderHistoryData_jclinit(), OrderHistoryData_ORDERDATE), fromDate, toDate);
        size = orderHashMapVector.size();
        { int index; for (index = 0; index < size; index++) {
            HashMap orderReviewHashMap;
            OrderHistory orderReview;
            orderReviewHashMap = ((HashMap)(orderHashMapVector.get_(index)));
            orderReview = (OrderHistory { }).jinit_OrderHistory_2_BasketInterfaceHashMap((Basket { }).jinit_Basket_0(), orderReviewHashMap);
            orderReviewVector.add(orderReview);
        } }
        return orderReviewVector;
   }
   virtual BasicArrayList getOrders_2(JString fromDate, JString toDate)
   {
        BasicArrayList orderReviewVector;
        BasicArrayList orderHashMapVector;
        int size;
        orderReviewVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        orderHashMapVector = AbSqlBean::getRowsWhereBetween_3((OrderHistoryData_jclinit(), OrderHistoryData_ORDERDATE), fromDate, toDate);
        size = orderHashMapVector.size();
        { int index; for (index = 0; index < size; index++) {
            HashMap orderReviewHashMap;
            OrderHistory orderReview;
            orderReviewHashMap = ((HashMap)(orderHashMapVector.get_(index)));
            orderReview = (OrderHistory { }).jinit_OrderHistory_2_BasketInterfaceHashMap((Basket { }).jinit_Basket_0(), orderReviewHashMap);
            orderReviewVector.add(orderReview);
        } }
        return orderReviewVector;
   }
   virtual OrderHistory getOrder(JString id)
   {
      StdUtil jtemp28;
        HashMap whereHashMap;
        HashMap orderReviewHashMap;
        jtemp28 = StdUtil_getInstance();
        whereHashMap = jtemp28.createHashMap();
        whereHashMap.put((OrderData_jclinit(), OrderData_ID), id);
        orderReviewHashMap = AbSqlBean::getRow(whereHashMap);
        if (orderReviewHashMap != null) {
            OrderHistory orderHistory;
            orderHistory = (OrderHistory { }).jinit_OrderHistory_2_BasketInterfaceHashMap((Basket { }).jinit_Basket_0(), orderReviewHashMap);
            return orderHistory;
        } else {
            return null;
        }
   }
   virtual JString createTableStatement()
   {
      StoreFrontData jtemp29;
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
        stringBuffer.append((UserData_jclinit(), UserData_USERNAME));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp29 = StoreFrontData_getInstance();
        stringBuffer.append(jtemp29.NAME);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDDATE));
        stringBuffer.append(JR_lit(" BIGINT(19) UNSIGNED ,"));
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_ORDERDATE));
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_TRANSDATE));
        stringBuffer.append(JR_lit(" BIGINT(19) UNSIGNED ,"));
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_CANCELDATE));
        stringBuffer.append(JR_lit(" BIGINT(19) UNSIGNED ,"));
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_STATUS));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentData_jclinit(), PaymentData_METHOD));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentData_jclinit(), PaymentData_NAME));
        stringBuffer.append(JR_lit(" VARCHAR(255) ,"));
        stringBuffer.append((PaymentData_jclinit(), PaymentData_TYPE));
        stringBuffer.append(JR_lit(" VARCHAR(255) ,"));
        stringBuffer.append((PaymentData_jclinit(), PaymentData_EXPIRATION));
        stringBuffer.append(JR_lit(" VARCHAR(255) ,"));
        stringBuffer.append((PaymentData_jclinit(), PaymentData_NUMBER));
        stringBuffer.append(JR_lit(" VARCHAR(255) ,"));
        stringBuffer.append(entryData.ENCRYPTION);
        stringBuffer.append(JR_lit(" BIGINT(19) UNSIGNED ,"));
        stringBuffer.append((BillingAddressData_jclinit(), BillingAddressData_NAME));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((BillingAddressData_jclinit(), BillingAddressData_STREET));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((BillingAddressData_jclinit(), BillingAddressData_CITY));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((BillingAddressData_jclinit(), BillingAddressData_STATE));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((BillingAddressData_jclinit(), BillingAddressData_CODE));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((BillingAddressData_jclinit(), BillingAddressData_COUNTRY));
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
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_SUBTOTAL));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPINGCOST));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_TAX));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((OrderHistoryData_jclinit(), OrderHistoryData_TOTAL));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(entryData.SPECIAL);
        stringBuffer.append(JR_lit(" VARCHAR(255) ,"));
        stringBuffer.append((OrderData_jclinit(), OrderData_CUSTOMERCOMMENT));
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append((OrderData_jclinit(), OrderData_CUSTOMERCANCELCOMMENT));
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append((OrderData_jclinit(), OrderData_STORECOMMENT));
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append((OrderData_jclinit(), OrderData_STORECANCELCOMMENT));
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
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
   virtual void update(HashMap whereHashMap, HashMap orderHashMap)
   {
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            this.updateWhere_2(whereHashMap, orderHashMap);
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            JR_throw(e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
};


void OrderHistoryEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


