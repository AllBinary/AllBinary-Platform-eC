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
// package org.allbinary.data.tables.user.commerce.money.payment.gateway
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "PaymentGatewayEntityInterface"
import "LogUtil"
import "UserDbInitInfo"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayListD"
import "BasicArrayList"
import "PaymentGatewayIdGenerator"
import "PaymentGatewayEncryptedMapping"
import "Calendar"
import "PaymentGatewayInterface"
import "StdUtil"
import "HashMap"
import "StoreFrontData"
import "PaymentGatewayData"
import "EntryData"
import "PaymentGatewayInterfaceFactory"
import "UserData"
import "SuperCrypt"
import "BasicPaymentType"
import "BasicPaymentTypeUtil"
import "StringMaker"
import "PaymentData"

public class PaymentGatewayEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PaymentGatewayEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_PaymentGatewayEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("paymentgateways");
   }
   PaymentGatewayEntity jinit_PaymentGatewayEntity_0()
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_PaymentGatewayEntity();
        this.setTableName(this.tableName);
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SQLLOGGING)) {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual void add(JObject paymentGatewayInterface)
   {
      LogConfigTypeFactory jtemp2;
      PaymentGatewayIdGenerator jtemp3;
      PaymentGatewayEncryptedMapping jtemp4;
      Long jtemp5;
      LogConfigTypeFactory jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList vector;
            Calendar calendar;
            JString time;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.START, this, JR_lit("add"));
            }
            vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            jtemp3 = (PaymentGatewayIdGenerator { }).jinit_PaymentGatewayIdGenerator_0();
            vector.add(jtemp3.getNext());
            jtemp4 = (PaymentGatewayEncryptedMapping { }).jinit_PaymentGatewayEncryptedMapping_1(paymentGatewayInterface);
            vector.addAllList(jtemp4.toVector());
            calendar = Calendar_getInstance();
            jtemp5 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
            time = JString_copy(jtemp5.toString());
            vector.add(time);
            vector.add(time);
            AbSqlBean::insert(vector);
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.END, this, JR_lit("add"));
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("add"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void update(JObject paymentGatewayInterface)
   {
      Long jtemp8;
      StdUtil jtemp9;
      StoreFrontData jtemp10;
      EntryData jtemp11;
      PaymentGatewayEncryptedMapping jtemp12;
      LogConfigTypeFactory jtemp13;
      LogConfigTypeFactory jtemp14;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Calendar calendar;
            JString time;
            HashMap whereKeyValuePairs;
            HashMap updateHashMap;
            calendar = Calendar_getInstance();
            jtemp8 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
            time = JString_copy(jtemp8.toString());
            ((void (*)(void *, void *))JR_method(paymentGatewayInterface, "setLastModified"))(paymentGatewayInterface, time);
            jtemp9 = StdUtil_getInstance();
            whereKeyValuePairs = jtemp9.createHashMap();
            jtemp10 = StoreFrontData_getInstance();
            whereKeyValuePairs.put(jtemp10.NAME.toString(), ((JString)((void * (*)(void *))JR_method(paymentGatewayInterface, "getStoreName"))(paymentGatewayInterface)));
            whereKeyValuePairs.put((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString(), ((JString)((void * (*)(void *))JR_method(paymentGatewayInterface, "getName"))(paymentGatewayInterface)));
            jtemp11 = EntryData_getInstance();
            if (whereKeyValuePairs.get_(jtemp11.TIMECREATED) != null) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Don't update TimeCreated for update")));
            }
            jtemp12 = (PaymentGatewayEncryptedMapping { }).jinit_PaymentGatewayEncryptedMapping_1(paymentGatewayInterface);
            updateHashMap = jtemp12.toHashMap();
            AbSqlBean::updateWhere_2(whereKeyValuePairs, updateHashMap);
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("update"));
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("update"), e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JObject getPaymentGatewayInterface(JString storeName, BasicPaymentType paymentType)
   {
      StdUtil jtemp15;
      StdUtil jtemp16;
      StoreFrontData jtemp17;
      PaymentGatewayInterfaceFactory jtemp18;
      PaymentGatewayInterfaceFactory jtemp19;
      LogConfigTypeFactory jtemp20;
      LogConfigTypeFactory jtemp21;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            HashMap paymentGatewayHashMap;
            HashMap whereKeyAndValue;
            jtemp15 = StdUtil_getInstance();
            paymentGatewayHashMap = jtemp15.createHashMap();
            jtemp16 = StdUtil_getInstance();
            whereKeyAndValue = jtemp16.createHashMap();
            jtemp17 = StoreFrontData_getInstance();
            whereKeyAndValue.put(jtemp17.NAME.toString(), storeName);
            whereKeyAndValue.put((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString(), paymentType.getName());
            paymentGatewayHashMap = AbSqlBean::getRow(whereKeyAndValue);
            if (paymentGatewayHashMap != null) {
                JString userName;
                JString password;
                JString special1;
                JString special2;
                JString special3;
                JString special4;
                JString special5;
                JString special6;
                JString special7;
                JString special8;
                JString special9;
                SuperCrypt superCrypt;
                JObject paymentGatewayInterface;
                userName = ((JString)(paymentGatewayHashMap.get_((UserData_jclinit(), UserData_USERNAME).toString())));
                password = ((JString)(paymentGatewayHashMap.get_((UserData_jclinit(), UserData_PASSWORD).toString())));
                special1 = ((JString)(paymentGatewayHashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL1).toString())));
                special2 = ((JString)(paymentGatewayHashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL2).toString())));
                special3 = ((JString)(paymentGatewayHashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL3).toString())));
                special4 = ((JString)(paymentGatewayHashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL4).toString())));
                special5 = ((JString)(paymentGatewayHashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL5).toString())));
                special6 = ((JString)(paymentGatewayHashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL6).toString())));
                special7 = ((JString)(paymentGatewayHashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL7).toString())));
                special8 = ((JString)(paymentGatewayHashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL8).toString())));
                special9 = ((JString)(paymentGatewayHashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL9).toString())));
                superCrypt = (SuperCrypt { }).jinit_SuperCrypt_1((PaymentGatewayData_jclinit(), PaymentGatewayData_CRYPTNUM));
                paymentGatewayHashMap.put((UserData_jclinit(), UserData_USERNAME).toString(), superCrypt.decrypt(userName));
                paymentGatewayHashMap.put((UserData_jclinit(), UserData_PASSWORD).toString(), superCrypt.decrypt(password));
                paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL1).toString(), superCrypt.decrypt(special1));
                paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL2).toString(), superCrypt.decrypt(special2));
                paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL3).toString(), superCrypt.decrypt(special3));
                paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL4).toString(), superCrypt.decrypt(special4));
                paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL5).toString(), superCrypt.decrypt(special5));
                paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL6).toString(), superCrypt.decrypt(special6));
                paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL7).toString(), superCrypt.decrypt(special7));
                paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL8).toString(), superCrypt.decrypt(special8));
                paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL9).toString(), superCrypt.decrypt(special9));
                jtemp19 = (PaymentGatewayInterfaceFactory { }).jinit_PaymentGatewayInterfaceFactory_0();
                paymentGatewayInterface = jtemp19.getInstance1(paymentGatewayHashMap);
                jtemp20 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.SQLLOGGING)) {
                    this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("getPaymentGatewayInterface()"));
                }
                { JObject jreturnValue = paymentGatewayInterface; JR_pop(&jtry3); return jreturnValue; }
            } else {
                jtemp18 = (PaymentGatewayInterfaceFactory { }).jinit_PaymentGatewayInterfaceFactory_0();
                { JObject jreturnValue = jtemp18.getInstance1(paymentType); JR_pop(&jtry3); return jreturnValue; }
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp21 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.SQLLOGGING)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("Command Failed for paymentType: ")), JR_ofString(paymentType.getName())), this, JR_lit("getPaymentGatewayInterface"), e);
            }
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual BasicArrayList findPaymentTypeVectorByStore(JString storeName)
   {
      StoreFrontData jtemp22;
      BasicPaymentTypeUtil jtemp23;
      LogConfigTypeFactory jtemp24;
      LogConfigTypeFactory jtemp25;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            BasicArrayList paymentGatewayNameVector;
            paymentGatewayNameVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            jtemp22 = StoreFrontData_getInstance();
            paymentGatewayNameVector = AbSqlBean::getColumnWhere((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString(), jtemp22.NAME.toString(), storeName);
            if (paymentGatewayNameVector != null) {
                BasicArrayList paymentGatewayVector;
                int size;
                paymentGatewayVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
                size = paymentGatewayNameVector.size();
                { int i; for (i = 0; i < size; i++) {
                    JString paymentTypeString;
                    BasicPaymentType paymentType;
                    paymentTypeString = ((JString)(paymentGatewayNameVector.get_(i)));
                    jtemp23 = BasicPaymentTypeUtil_getInstance();
                    paymentType = jtemp23.get_(paymentTypeString);
                    paymentGatewayVector.add(paymentType);
                } }
                jtemp24 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp24.SQLLOGGING)) {
                    this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("findPaymentTypeVectorByStore()"));
                }
                { BasicArrayList jreturnValue = paymentGatewayVector; JR_pop(&jtry4); return jreturnValue; }
            } else {
                { BasicArrayList jreturnValue = (BasicArrayListD { }).jinit_BasicArrayListD_0(); JR_pop(&jtry4); return jreturnValue; }
            }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp25 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp25.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("findPaymentTypeVectorByStore"), e);
            }
            return null;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void remove(JString storeName, BasicPaymentType paymentType)
   {
      StdUtil jtemp26;
      StoreFrontData jtemp27;
      LogConfigTypeFactory jtemp28;
      LogConfigTypeFactory jtemp29;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            HashMap whereHashMap;
            jtemp26 = StdUtil_getInstance();
            whereHashMap = jtemp26.createHashMap();
            jtemp27 = StoreFrontData_getInstance();
            whereHashMap.put(jtemp27.NAME.toString(), storeName);
            whereHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString(), paymentType.getName());
            AbSqlBean::deleteWhere_1(whereHashMap);
            jtemp28 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp28.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("remove"));
            }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp29 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp29.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("remove"), e);
            }
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString createTableStatement()
   {
      EntryData jtemp30;
      StoreFrontData jtemp31;
      EntryData jtemp32;
      EntryData jtemp33;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append(this.tableName);
        stringBuffer.append(this.sqlStrings.START);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_ID).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL);
        jtemp30 = EntryData_getInstance();
        stringBuffer.append(jtemp30.ENABLE);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp31 = StoreFrontData_getInstance();
        stringBuffer.append(jtemp31.NAME);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentData_jclinit(), PaymentData_METHOD));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_MODE).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_TESTPROTOCOL).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_TESTSERVER).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_TESTPORT).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_TESTPATH).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_SERVERPROTOCOL).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_SERVER).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_SERVERPORT).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_SERVERPATH).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((UserData_jclinit(), UserData_USERNAME));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((UserData_jclinit(), UserData_PASSWORD));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_TIMEOUT).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYPROTOCOL).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYSERVER).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYPORT).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYPATH).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYUSERNAME).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYPASSWORD).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYTIMEOUT).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL1).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL2).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL3).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL4).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL5).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL6).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL7).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL8).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL9).toString());
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp32 = EntryData_getInstance();
        stringBuffer.append(jtemp32.LASTMODIFIED);
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp33 = EntryData_getInstance();
        stringBuffer.append(jtemp33.TIMECREATED);
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append((PaymentGatewayData_jclinit(), PaymentGatewayData_ID).toString());
        stringBuffer.append(this.sqlStrings.END);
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


void PaymentGatewayEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


