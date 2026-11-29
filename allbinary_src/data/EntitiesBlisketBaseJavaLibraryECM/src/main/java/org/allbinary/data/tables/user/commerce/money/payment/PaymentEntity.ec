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
// package org.allbinary.data.tables.user.commerce.money.payment
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "PaymentEntityInterface"
import "LogUtil"
import "UserDbInitInfo"
import "PaymentData"
import "UserData"
import "StdUtil"
import "HashMap"
import "PaymentInterface"
import "EntryData"
import "StringUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayListD"
import "BasicArrayList"
import "Payment"
import "PaymentIdGenerator"
import "Random"
import "SuperCrypt"
import "Calendar"
import "StringMaker"

public class PaymentEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PaymentEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_PaymentEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("payment");
   }
   PaymentEntity jinit_PaymentEntity_0()
   {
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_PaymentEntity();
        this.setTableName(this.tableName);
      }
      return this;
   }
   virtual JString getLastId(JString userName)
   {
        return AbSqlBean::getLargestIntegerInColumnWhere((PaymentData_jclinit(), PaymentData_ID), (UserData_jclinit(), UserData_USERNAME), userName);
   }
   virtual void setDefault(JString userName, Integer index)
   {
      StdUtil jtemp1;
      StdUtil jtemp2;
      EntryData jtemp3;
      StringUtil jtemp4;
      EntryData jtemp5;
      EntryData jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HashMap updateKeyAndValue;
            HashMap whereKeyAndValue;
            JObject paymentInterface;
            jtemp1 = StdUtil_getInstance();
            updateKeyAndValue = jtemp1.createHashMap();
            jtemp2 = StdUtil_getInstance();
            whereKeyAndValue = jtemp2.createHashMap();
            whereKeyAndValue.put((UserData_jclinit(), UserData_USERNAME), userName);
            paymentInterface = this.getDefault(userName);
            if (paymentInterface != null) {
                jtemp3 = EntryData_getInstance();
                jtemp4 = StringUtil_getInstance();
                updateKeyAndValue.put(jtemp3.DEFAULT, jtemp4.EMPTY_STRING);
                whereKeyAndValue.put((PaymentData_jclinit(), PaymentData_ID), ((JString)((void * (*)(void *))JR_method(paymentInterface, "getId"))(paymentInterface)));
                AbSqlBean::updateWhere_2(whereKeyAndValue, updateKeyAndValue);
            }
            jtemp5 = EntryData_getInstance();
            jtemp6 = EntryData_getInstance();
            updateKeyAndValue.put(jtemp5.DEFAULT, jtemp6.DEFAULT);
            whereKeyAndValue.put((PaymentData_jclinit(), PaymentData_ID), index.toString());
            AbSqlBean::updateWhere_2(whereKeyAndValue, updateKeyAndValue);
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("setDefault"));
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("setDefault"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual BasicArrayList get_(JString userName)
   {
      StdUtil jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            BasicArrayList paymentVector;
            HashMap keyAndValue;
            BasicArrayList paymentList;
            int size;
            paymentVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            jtemp9 = StdUtil_getInstance();
            keyAndValue = jtemp9.createHashMap();
            keyAndValue.put((UserData_jclinit(), UserData_USERNAME), userName);
            paymentList = AbSqlBean::getRows_1(keyAndValue);
            size = paymentList.size();
            { int index; for (index = 0; index < size; index++) {
                HashMap paymentHashMap;
                Payment payment;
                paymentHashMap = ((HashMap)(paymentList.get_(index)));
                payment = (Payment { }).jinit_Payment_1_HashMap(paymentHashMap);
                if (payment != null) {
                    paymentVector.add(payment);
                }
            } }
            { BasicArrayList jreturnValue = paymentVector; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JObject getDefault(JString userName)
   {
      StdUtil jtemp11;
      StdUtil jtemp12;
      EntryData jtemp13;
      EntryData jtemp14;
      LogConfigTypeFactory jtemp15;
      LogConfigTypeFactory jtemp16;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            HashMap paymentHashMap;
            HashMap updateKeyAndValue;
            jtemp11 = StdUtil_getInstance();
            paymentHashMap = jtemp11.createHashMap();
            jtemp12 = StdUtil_getInstance();
            updateKeyAndValue = jtemp12.createHashMap();
            jtemp13 = EntryData_getInstance();
            jtemp14 = EntryData_getInstance();
            updateKeyAndValue.put(jtemp13.DEFAULT, jtemp14.DEFAULT);
            updateKeyAndValue.put((UserData_jclinit(), UserData_USERNAME), userName);
            paymentHashMap = AbSqlBean::getRow(updateKeyAndValue);
            if (paymentHashMap != null) {
                Payment payment;
                payment = (Payment { }).jinit_Payment_1_HashMap(paymentHashMap);
                jtemp15 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLLOGGING)) {
                    this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("getDefault"));
                }
                { JObject jreturnValue = ((JObject)(payment)); JR_pop(&jtry3); return jreturnValue; }
            } else {
                { JObject jreturnValue = null; JR_pop(&jtry3); return jreturnValue; }
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("getDefault"), e);
            }
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void remove(JString userName, Integer index)
   {
      StdUtil jtemp17;
      LogConfigTypeFactory jtemp18;
      LogConfigTypeFactory jtemp19;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            HashMap whereHashMap;
            jtemp17 = StdUtil_getInstance();
            whereHashMap = jtemp17.createHashMap();
            whereHashMap.put((UserData_jclinit(), UserData_USERNAME), userName);
            whereHashMap.put((PaymentData_jclinit(), PaymentData_ID), ((JString)(index.toString())));
            AbSqlBean::deleteWhere_1(whereHashMap);
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("remove"));
            }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("remove"), e);
            }
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void add(JString userName, JObject paymentInterface)
   {
      PaymentIdGenerator jtemp20;
      StringUtil jtemp21;
      Random jtemp22;
      SuperCrypt jtemp23;
      Integer jtemp24;
      Long jtemp25;
      LogConfigTypeFactory jtemp26;
      LogConfigTypeFactory jtemp27;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            BasicArrayList vector;
            int random;
            Calendar calendar;
            JString time;
            vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            jtemp20 = (PaymentIdGenerator { }).jinit_PaymentIdGenerator_0();
            vector.add(jtemp20.getNext());
            vector.add(userName);
            jtemp21 = StringUtil_getInstance();
            vector.add(jtemp21.EMPTY_STRING);
            vector.add(((JString)((void * (*)(void *))JR_method(paymentInterface, "getName"))(paymentInterface)));
            vector.add(((JString)((void * (*)(void *))JR_method(paymentInterface, "getType"))(paymentInterface)));
            vector.add(((JString)((void * (*)(void *))JR_method(paymentInterface, "getExpiration"))(paymentInterface)));
            jtemp22 = (Random { }).jinit_Random_0();
            random = jtemp22.nextInt_1((SuperCrypt_jclinit(), SuperCrypt_KEYMAX));
            jtemp23 = (SuperCrypt { }).jinit_SuperCrypt_1(random);
            vector.add(jtemp23.encrypt(((JString)((void * (*)(void *))JR_method(paymentInterface, "getNumber"))(paymentInterface))));
            jtemp24 = (Integer { }).jinit_Integer_1(random);
            vector.add(jtemp24.toString());
            calendar = Calendar_getInstance();
            jtemp25 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
            time = JString_copy(jtemp25.toString());
            vector.add(time);
            AbSqlBean::insert(vector);
            jtemp26 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp26.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("add"));
            }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp27 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp27.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("add"), e);
            }
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString createTableStatement()
   {
      StringMaker jtemp28;
      StringMaker jtemp29;
      StringMaker jtemp30;
      StringMaker jtemp31;
      StringMaker jtemp32;
      StringMaker jtemp33;
      StringMaker jtemp34;
      StringMaker jtemp35;
      StringMaker jtemp36;
      StringMaker jtemp37;
      StringMaker jtemp38;
      StringMaker jtemp39;
      StringMaker jtemp40;
      StringMaker jtemp41;
      StringMaker jtemp42;
      StringMaker jtemp43;
      StringMaker jtemp44;
      StringMaker jtemp45;
      StringMaker jtemp46;
      StringMaker jtemp47;
      StringMaker jtemp48;
      StringMaker jtemp49;
      StringMaker jtemp50;
        EntryData entryData;
        StringMaker stringBuffer;
        entryData = EntryData_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp50 = stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        jtemp49 = jtemp50.append(this.tableName);
        jtemp48 = jtemp49.append(this.sqlStrings.START);
        jtemp47 = jtemp48.append((PaymentData_jclinit(), PaymentData_ID));
        jtemp46 = jtemp47.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL);
        jtemp45 = jtemp46.append((UserData_jclinit(), UserData_USERNAME));
        jtemp44 = jtemp45.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp43 = jtemp44.append(entryData.DEFAULT);
        jtemp42 = jtemp43.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp41 = jtemp42.append((PaymentData_jclinit(), PaymentData_NAME));
        jtemp40 = jtemp41.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp39 = jtemp40.append((PaymentData_jclinit(), PaymentData_TYPE));
        jtemp38 = jtemp39.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp37 = jtemp38.append((PaymentData_jclinit(), PaymentData_EXPIRATION));
        jtemp36 = jtemp37.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp35 = jtemp36.append((PaymentData_jclinit(), PaymentData_NUMBER));
        jtemp34 = jtemp35.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp33 = jtemp34.append(entryData.ENCRYPTION);
        jtemp32 = jtemp33.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp31 = jtemp32.append(entryData.TIMECREATED);
        jtemp30 = jtemp31.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp29 = jtemp30.append(this.sqlStrings.PRIMARY_KEY);
        jtemp28 = jtemp29.append((PaymentData_jclinit(), PaymentData_ID));
        jtemp28.append(this.sqlStrings.END);
        return stringBuffer.toString();
   }
   virtual JString createTable()
   {
        return AbSqlBean::createTable(this.createTableStatement());
   }
   virtual JString drop()
   {
        return AbSqlBean::dropTable();
   }
   virtual void insert(BasicArrayList values)
   {
        AbSqlBean::insert(values);
   }
   virtual JString dropTable()
   {
        return AbSqlBean::dropTable();
   }
};


void PaymentEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


