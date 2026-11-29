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
import "TransactionEntityInterface"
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
import "PaymentTransactionInterface"
import "PaymentTransactionKeysFactory"
import "StringMaker"
import "EntryData"

public class TransactionEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransactionEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_TransactionEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("vtrans");
   }
   TransactionEntity jinit_TransactionEntity_0()
   {
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_TransactionEntity();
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
   virtual void add(JString userName, JString orderNumber, JObject paymentTransactionInterface)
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
            values.addAllList(((BasicArrayList)((void * (*)(void *))JR_method(paymentTransactionInterface, "toVector"))(paymentTransactionInterface)));
            calendar = Calendar_getInstance();
            jtemp4 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
            time = JString_copy(jtemp4.toString());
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
   virtual JString createTableStatement()
   {
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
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
      StringMaker jtemp59;
      StringMaker jtemp60;
      StringMaker jtemp61;
      StringMaker jtemp62;
      StringMaker jtemp63;
      StringMaker jtemp64;
      StringMaker jtemp65;
      StringMaker jtemp66;
      StringMaker jtemp67;
      StringMaker jtemp68;
      StringMaker jtemp69;
      StringMaker jtemp70;
      StringMaker jtemp71;
      StringMaker jtemp72;
      StringMaker jtemp73;
      StringMaker jtemp74;
      StringMaker jtemp75;
      StringMaker jtemp76;
      StringMaker jtemp77;
      StringMaker jtemp78;
      StringMaker jtemp79;
      StringMaker jtemp80;
      StringMaker jtemp81;
      StringMaker jtemp82;
      StringMaker jtemp83;
      StringMaker jtemp84;
      StringMaker jtemp85;
      StringMaker jtemp86;
      StringMaker jtemp87;
      StringMaker jtemp88;
      StringMaker jtemp89;
      StringMaker jtemp90;
      StringMaker jtemp91;
      StringMaker jtemp92;
      StringMaker jtemp93;
      StringMaker jtemp94;
      StringMaker jtemp95;
      StringMaker jtemp96;
      StringMaker jtemp97;
      StringMaker jtemp98;
      StringMaker jtemp99;
      StringMaker jtemp100;
      StringMaker jtemp101;
      StringMaker jtemp102;
      StringMaker jtemp103;
      StringMaker jtemp104;
      StringMaker jtemp105;
      StringMaker jtemp106;
      StringMaker jtemp107;
      StringMaker jtemp108;
      StringMaker jtemp109;
      StringMaker jtemp110;
      StringMaker jtemp111;
      StringMaker jtemp112;
      StringMaker jtemp113;
      StringMaker jtemp114;
      StringMaker jtemp115;
      StringMaker jtemp116;
      StringMaker jtemp117;
      StringMaker jtemp118;
      StringMaker jtemp119;
      StringMaker jtemp120;
      StringMaker jtemp121;
      StringMaker jtemp122;
      StringMaker jtemp123;
      StringMaker jtemp124;
      EntryData jtemp125;
      EntryData jtemp126;
        PaymentTransactionKeysFactory paymentTransactionKeysFactory;
        StringMaker stringBuffer;
        paymentTransactionKeysFactory = PaymentTransactionKeysFactory_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append(this.tableName);
        stringBuffer.append(this.sqlStrings.START);
        jtemp124 = stringBuffer.append((OrderData_jclinit(), OrderData_ID));
        jtemp123 = jtemp124.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp122 = jtemp123.append((UserData_jclinit(), UserData_USERNAME));
        jtemp121 = jtemp122.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp120 = jtemp121.append(paymentTransactionKeysFactory.TRXTYPE.toString());
        jtemp119 = jtemp120.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp118 = jtemp119.append(paymentTransactionKeysFactory.TENDER.toString());
        jtemp117 = jtemp118.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp116 = jtemp117.append(paymentTransactionKeysFactory.ACCT.toString());
        jtemp115 = jtemp116.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp114 = jtemp115.append(paymentTransactionKeysFactory.EXPDATE.toString());
        jtemp113 = jtemp114.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp112 = jtemp113.append(paymentTransactionKeysFactory.AMT.toString());
        jtemp111 = jtemp112.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp110 = jtemp111.append(paymentTransactionKeysFactory.AUTHCODE.toString());
        jtemp109 = jtemp110.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp108 = jtemp109.append(paymentTransactionKeysFactory.MICR.toString());
        jtemp107 = jtemp108.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp106 = jtemp107.append(paymentTransactionKeysFactory.CHECKNUM.toString());
        jtemp105 = jtemp106.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp104 = jtemp105.append(paymentTransactionKeysFactory.NAME.toString());
        jtemp103 = jtemp104.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp102 = jtemp103.append(paymentTransactionKeysFactory.STREET.toString());
        jtemp101 = jtemp102.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp100 = jtemp101.append(paymentTransactionKeysFactory.CITY.toString());
        jtemp99 = jtemp100.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp98 = jtemp99.append(paymentTransactionKeysFactory.STATE.toString());
        jtemp97 = jtemp98.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp96 = jtemp97.append(paymentTransactionKeysFactory.ZIP.toString());
        jtemp95 = jtemp96.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp94 = jtemp95.append(paymentTransactionKeysFactory.DL.toString());
        jtemp93 = jtemp94.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp92 = jtemp93.append(paymentTransactionKeysFactory.EMAIL.toString());
        jtemp91 = jtemp92.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp90 = jtemp91.append(paymentTransactionKeysFactory.COMMENT1.toString());
        jtemp89 = jtemp90.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp88 = jtemp89.append(paymentTransactionKeysFactory.COMMENT2.toString());
        jtemp87 = jtemp88.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp86 = jtemp87.append(paymentTransactionKeysFactory.ORIGID.toString());
        jtemp85 = jtemp86.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp84 = jtemp85.append(paymentTransactionKeysFactory.PONUM.toString());
        jtemp83 = jtemp84.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp82 = jtemp83.append(paymentTransactionKeysFactory.DESC.toString());
        jtemp81 = jtemp82.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp80 = jtemp81.append(paymentTransactionKeysFactory.DESC1TO4.toString());
        jtemp79 = jtemp80.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp78 = jtemp79.append(paymentTransactionKeysFactory.INVNUM.toString());
        jtemp77 = jtemp78.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp76 = jtemp77.append(paymentTransactionKeysFactory.SHIPTOZIP.toString());
        jtemp75 = jtemp76.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp74 = jtemp75.append(paymentTransactionKeysFactory.SWIPE.toString());
        jtemp73 = jtemp74.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp72 = jtemp73.append(paymentTransactionKeysFactory.TAXAMT.toString());
        jtemp71 = jtemp72.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp70 = jtemp71.append(paymentTransactionKeysFactory.COMMCARD.toString());
        jtemp69 = jtemp70.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp68 = jtemp69.append(paymentTransactionKeysFactory.DUTYAMT.toString());
        jtemp67 = jtemp68.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp66 = jtemp67.append(paymentTransactionKeysFactory.FREIGHTAMT.toString());
        jtemp65 = jtemp66.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp64 = jtemp65.append(paymentTransactionKeysFactory.ORDERDATE.toString());
        jtemp63 = jtemp64.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp62 = jtemp63.append(paymentTransactionKeysFactory.TAXEXEMPT.toString());
        jtemp61 = jtemp62.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp60 = jtemp61.append(paymentTransactionKeysFactory.COUNTRYCODE.toString());
        jtemp59 = jtemp60.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp58 = jtemp59.append(paymentTransactionKeysFactory.CUSTCODE.toString());
        jtemp57 = jtemp58.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp56 = jtemp57.append(paymentTransactionKeysFactory.CVV2.toString());
        jtemp55 = jtemp56.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp54 = jtemp55.append(paymentTransactionKeysFactory.ABA.toString());
        jtemp53 = jtemp54.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp52 = jtemp53.append(paymentTransactionKeysFactory.ACCTTYPE.toString());
        jtemp51 = jtemp52.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp50 = jtemp51.append(paymentTransactionKeysFactory.DISCOUNT.toString());
        jtemp49 = jtemp50.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp48 = jtemp49.append(paymentTransactionKeysFactory.FIRSTNAME.toString());
        jtemp47 = jtemp48.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp46 = jtemp47.append(paymentTransactionKeysFactory.LASTNAME.toString());
        jtemp45 = jtemp46.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp44 = jtemp45.append(paymentTransactionKeysFactory.SHIPFROMZIP.toString());
        jtemp43 = jtemp44.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp42 = jtemp43.append(paymentTransactionKeysFactory.PRENOTE.toString());
        jtemp41 = jtemp42.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp40 = jtemp41.append(paymentTransactionKeysFactory.CHKTYPE.toString());
        jtemp39 = jtemp40.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp38 = jtemp39.append(paymentTransactionKeysFactory.DOB.toString());
        jtemp37 = jtemp38.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp36 = jtemp37.append(paymentTransactionKeysFactory.PHONENUM.toString());
        jtemp35 = jtemp36.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp34 = jtemp35.append(paymentTransactionKeysFactory.SS.toString());
        jtemp33 = jtemp34.append(JR_lit(" VARCHAR(30) NOT NULL,"));
        jtemp32 = jtemp33.append(paymentTransactionKeysFactory.COMPANYNAME.toString());
        jtemp31 = jtemp32.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp30 = jtemp31.append(paymentTransactionKeysFactory.COUNTRY.toString());
        jtemp29 = jtemp30.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp28 = jtemp29.append(paymentTransactionKeysFactory.SHIPTOCITY.toString());
        jtemp27 = jtemp28.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp26 = jtemp27.append(paymentTransactionKeysFactory.SHIPTOFIRSTNAME.toString());
        jtemp25 = jtemp26.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp24 = jtemp25.append(paymentTransactionKeysFactory.SHIPTOLASTNAME.toString());
        jtemp23 = jtemp24.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp22 = jtemp23.append(paymentTransactionKeysFactory.SHIPTOSTATE.toString());
        jtemp21 = jtemp22.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp20 = jtemp21.append(paymentTransactionKeysFactory.SHIPTOSTREET.toString());
        jtemp19 = jtemp20.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp18 = jtemp19.append(paymentTransactionKeysFactory.SPECIAL1.toString());
        jtemp17 = jtemp18.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp16 = jtemp17.append(paymentTransactionKeysFactory.SPECIAL2.toString());
        jtemp15 = jtemp16.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp125 = EntryData_getInstance();
        jtemp14 = jtemp15.append(paymentTransactionKeysFactory.SPECIAL3.toString());
        jtemp13 = jtemp14.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp126 = EntryData_getInstance();
        jtemp12 = jtemp13.append(jtemp125.LASTMODIFIED);
        jtemp11 = jtemp12.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp10 = jtemp11.append(jtemp126.TIMECREATED);
        jtemp9 = jtemp10.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp8 = jtemp9.append(this.sqlStrings.PRIMARY_KEY);
        jtemp7 = jtemp8.append((OrderData_jclinit(), OrderData_ID));
        jtemp7.append(this.sqlStrings.END);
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


void TransactionEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


