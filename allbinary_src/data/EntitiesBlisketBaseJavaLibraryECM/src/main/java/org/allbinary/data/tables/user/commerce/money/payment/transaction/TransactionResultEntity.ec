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
// package org.allbinary.data.tables.user.commerce.money.payment.transaction
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "TransactionResultEntityInterface"
import "LogUtil"
import "UserDbInitInfo"
import "StdUtil"
import "HashMap"
import "OrderData"
import "UserData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayListD"
import "BasicArrayList"
import "Calendar"
import "TransactionResultInterface"
import "TransactionResult"
import "PaymentTransactionKeysFactory"
import "StringMaker"
import "EntryData"

public class TransactionResultEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransactionResultEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_TransactionResultEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("vresults");
   }
   TransactionResultEntity jinit_TransactionResultEntity_0()
   {
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_TransactionResultEntity();
        this.setTableName(this.tableName);
      }
      return this;
   }
   virtual void remove(JString userName, JString orderNumber)
   {
      StdUtil jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HashMap whereHashMap;
            jtemp1 = StdUtil_getInstance();
            whereHashMap = jtemp1.createHashMap();
            whereHashMap.put((OrderData_jclinit(), OrderData_ID), ((JString)(orderNumber)));
            whereHashMap.put((UserData_jclinit(), UserData_USERNAME), userName);
            AbSqlBean::deleteWhere_1(whereHashMap);
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("remove"));
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("remove"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void add(JString userName, JString orderNumber, JObject transactionResultInterface)
   {
      Long jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            BasicArrayList values;
            Calendar calendar;
            JString time;
            values = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            values.add(orderNumber);
            values.add(userName);
            values.addAllList(((BasicArrayList)((void * (*)(void *))JR_method(transactionResultInterface, "getValues"))(transactionResultInterface)));
            calendar = Calendar_getInstance();
            jtemp4 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
            time = jtemp4.toString();
            values.add(time);
            values.add(time);
            AbSqlBean::insert(values);
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("add"));
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("add"), e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JObject getTransactionResultInterface(JString orderNumber)
   {
      StdUtil jtemp7;
      StdUtil jtemp8;
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            HashMap resultHashMap;
            HashMap updateKeyAndValue;
            jtemp7 = StdUtil_getInstance();
            resultHashMap = jtemp7.createHashMap();
            jtemp8 = StdUtil_getInstance();
            updateKeyAndValue = jtemp8.createHashMap();
            updateKeyAndValue.put((OrderData_jclinit(), OrderData_ID), orderNumber);
            resultHashMap = AbSqlBean::getRow(updateKeyAndValue);
            if (resultHashMap != null) {
                TransactionResult transactionResult;
                transactionResult = (TransactionResult { }).jinit_TransactionResult_1_HashMap(resultHashMap);
                jtemp9 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLLOGGING)) {
                    this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("getTransactionResultInterface"));
                }
                { JObject jreturnValue = ((JObject)(transactionResult)); JR_pop(&jtry3); return jreturnValue; }
            } else {
                { JObject jreturnValue = null; JR_pop(&jtry3); return jreturnValue; }
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("getTransactionResultInterface"), e);
            }
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString createTableStatement()
   {
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
      StringMaker jtemp22;
      StringMaker jtemp23;
      StringMaker jtemp24;
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringMaker jtemp27;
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
      StringMaker jtemp51;
      StringMaker jtemp52;
      StringMaker jtemp53;
      StringMaker jtemp54;
      StringMaker jtemp55;
      StringMaker jtemp56;
      StringMaker jtemp57;
      StringMaker jtemp58;
      EntryData jtemp59;
      EntryData jtemp60;
        PaymentTransactionKeysFactory paymentTransactionKeysFactory;
        StringMaker stringBuffer;
        paymentTransactionKeysFactory = PaymentTransactionKeysFactory_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp16 = stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        jtemp15 = jtemp16.append(this.tableName);
        jtemp14 = jtemp15.append(this.sqlStrings.START);
        jtemp13 = jtemp14.append((OrderData_jclinit(), OrderData_ID));
        jtemp12 = jtemp13.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp11 = jtemp12.append((UserData_jclinit(), UserData_USERNAME));
        jtemp11.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp19 = stringBuffer.append(paymentTransactionKeysFactory.RESULT.toString());
        jtemp18 = jtemp19.append(this.sqlTypeStrings.MAX_INT_NOT_NULL);
        jtemp17 = jtemp18.append(paymentTransactionKeysFactory.PNREF.toString());
        jtemp17.append(this.sqlTypeStrings.TWELVE_CHAR_COLUMN_NOT_NULL);
        jtemp24 = stringBuffer.append(paymentTransactionKeysFactory.RESPMSG.toString());
        jtemp23 = jtemp24.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        jtemp22 = jtemp23.append(paymentTransactionKeysFactory.AUTHCODE.toString());
        jtemp21 = jtemp22.append(this.sqlTypeStrings.SIX_CHAR_COLUMN_NOT_NULL);
        jtemp20 = jtemp21.append(paymentTransactionKeysFactory.AVSADDR.toString());
        jtemp20.append(this.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL);
        jtemp29 = stringBuffer.append(paymentTransactionKeysFactory.AVSZIP.toString());
        jtemp28 = jtemp29.append(this.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL);
        jtemp27 = jtemp28.append(paymentTransactionKeysFactory.ORIGRESULT.toString());
        jtemp26 = jtemp27.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp25 = jtemp26.append(paymentTransactionKeysFactory.STATUS.toString());
        jtemp25.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp30 = stringBuffer.append(paymentTransactionKeysFactory.FRAUDCODE.toString());
        jtemp30.append(this.sqlTypeStrings.TWO_INT_NOT_NULL);
        jtemp31 = stringBuffer.append(paymentTransactionKeysFactory.FRAUDMSG.toString());
        jtemp31.append(this.sqlTypeStrings.MAX_INT_NOT_NULL);
        jtemp32 = stringBuffer.append(paymentTransactionKeysFactory.ERRCODE.toString());
        jtemp32.append(this.sqlTypeStrings.MAX_INT_NOT_NULL);
        jtemp33 = stringBuffer.append(paymentTransactionKeysFactory.SCORE.toString());
        jtemp33.append(this.sqlTypeStrings.THREE_INT_NOT_NULL);
        jtemp37 = stringBuffer.append(paymentTransactionKeysFactory.REASON1.toString());
        jtemp36 = jtemp37.append(this.sqlTypeStrings.FOUR_INT_NOT_NULL);
        jtemp35 = jtemp36.append(paymentTransactionKeysFactory.REASON2.toString());
        jtemp34 = jtemp35.append(this.sqlTypeStrings.FOUR_INT_NOT_NULL);
        jtemp34.append(paymentTransactionKeysFactory.REASON3.toString());
        jtemp58 = stringBuffer.append(this.sqlTypeStrings.FOUR_INT_NOT_NULL);
        jtemp57 = jtemp58.append(paymentTransactionKeysFactory.EXCEPTION1.toString());
        jtemp56 = jtemp57.append(this.sqlTypeStrings.FOUR_INT_NOT_NULL);
        jtemp55 = jtemp56.append(paymentTransactionKeysFactory.EXCEPTION2.toString());
        jtemp54 = jtemp55.append(this.sqlTypeStrings.FOUR_INT_NOT_NULL);
        jtemp53 = jtemp54.append(paymentTransactionKeysFactory.EXCEPTION3.toString());
        jtemp52 = jtemp53.append(this.sqlTypeStrings.FOUR_INT_NOT_NULL);
        jtemp51 = jtemp52.append(paymentTransactionKeysFactory.EXCEPTION4.toString());
        jtemp50 = jtemp51.append(this.sqlTypeStrings.FOUR_INT_NOT_NULL);
        jtemp49 = jtemp50.append(paymentTransactionKeysFactory.EXCEPTION5.toString());
        jtemp48 = jtemp49.append(this.sqlTypeStrings.FOUR_INT_NOT_NULL);
        jtemp47 = jtemp48.append(paymentTransactionKeysFactory.EXCEPTION6.toString());
        jtemp46 = jtemp47.append(this.sqlTypeStrings.FOUR_INT_NOT_NULL);
        jtemp59 = EntryData_getInstance();
        jtemp45 = jtemp46.append(paymentTransactionKeysFactory.EXCEPTION7.toString());
        jtemp44 = jtemp45.append(this.sqlTypeStrings.FOUR_INT_NOT_NULL);
        jtemp60 = EntryData_getInstance();
        jtemp43 = jtemp44.append(jtemp59.LASTMODIFIED);
        jtemp42 = jtemp43.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp41 = jtemp42.append(jtemp60.TIMECREATED);
        jtemp40 = jtemp41.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp39 = jtemp40.append(this.sqlStrings.PRIMARY_KEY);
        jtemp38 = jtemp39.append((OrderData_jclinit(), OrderData_ID));
        jtemp38.append(this.sqlStrings.END);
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
};


void TransactionResultEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


