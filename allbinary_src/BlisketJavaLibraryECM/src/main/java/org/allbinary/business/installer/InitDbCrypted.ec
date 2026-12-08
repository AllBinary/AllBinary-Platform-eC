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
// package org.allbinary.business.installer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbDatabaseManagement"
import "LogUtil"
import "UserDbInitInfo"
import "InventoryDbInitInfo"
import "HistoryDbInitInfo"
import "StaticPagesDbInitInfo"
import "LogDbInitInfo"
import "DbConnectionInfo"
import "DatabaseConnectionInfoInterface"
import "FileFactory"
import "AbFile"
import "DataOutputStreamFactory"
import "AbDataOutputStream"
import "StringMaker"
import "UserEntityFactory"
import "StoreFrontsEntityFactory"
import "BillingAddressesEntityFactory"
import "ShippingAddressesEntityFactory"
import "PaymentEntityFactory"
import "QuoteRequestEntityFactory"
import "OrderHistoryEntityFactory"
import "OrderItemsEntityFactory"
import "TransactionEntityFactory"
import "TransactionResultEntityFactory"
import "PaymentGatewayEntityFactory"
import "InventoryEntityFactory"
import "InitInfoEntity"
import "LogTableEntityFactory"
import "StaticPagesEntityFactory"
import "TransformInfoEntityBuilder"

//Warning you must have sql root access
public class InitDbCrypted : AbDatabaseManagement
{
public:
   LogUtil logUtil;
   UserDbInitInfo userDbInitInfo;
   InventoryDbInitInfo inventoryDbInitInfo;
   HistoryDbInitInfo historyDbInitInfo;
   StaticPagesDbInitInfo staticpagesDbInitInfo;
   LogDbInitInfo logDbInitInfo;
   JString SQL_FILE;

   void jfields_InitDbCrypted()
   {
    this.logUtil = LogUtil_getInstance();
    this.SQL_FILE = JR_lit("initWeblisket.sql");
   }
   InitDbCrypted jinit_InitDbCrypted_1(JObject databaseConnectionInfoInterface)
   {
      {
        jinit_AbDatabaseManagement_1_DbConnectionInfo(((DbConnectionInfo)(databaseConnectionInfoInterface)));
        jfields_InitDbCrypted();
      }
      return this;
   }
   virtual Boolean addUsers()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString CUSTOMERDB;
            JString CUSTOMERDBUSER;
            JString CUSTOMERDBPASSWORD;
            JString INVENTORYDB;
            JString INVENTORYDBUSER;
            JString INVENTORYDBPASSWORD;
            JString HISTORYDB;
            JString HISTORYDBUSER;
            JString HISTORYDBPASSWORD;
            JString STATICPAGESDB;
            JString STATICPAGESDBUSER;
            JString STATICPAGESDBPASSWORD;
            JString LOGDB;
            JString LOGDBUSER;
            JString LOGDBPASSWORD;
            this.logUtil.putF(this.commonStrings.START, this, this.METHOD_ADD_USERS);
            this.userDbInitInfo = (UserDbInitInfo { }).jinit_UserDbInitInfo_0();
            this.inventoryDbInitInfo = (InventoryDbInitInfo { }).jinit_InventoryDbInitInfo_0();
            this.historyDbInitInfo = (HistoryDbInitInfo { }).jinit_HistoryDbInitInfo_0();
            this.staticpagesDbInitInfo = (StaticPagesDbInitInfo { }).jinit_StaticPagesDbInitInfo_0();
            this.logDbInitInfo = (LogDbInitInfo { }).jinit_LogDbInitInfo_0();
            CUSTOMERDB = this.userDbInitInfo.getName();
            CUSTOMERDBUSER = this.userDbInitInfo.getUserName();
            CUSTOMERDBPASSWORD = this.userDbInitInfo.getPassword();
            if (!this.addDbUser_3(CUSTOMERDB, CUSTOMERDBUSER, CUSTOMERDBPASSWORD)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.UNABLE_TO_CREATE_USER), JR_ofString(CUSTOMERDBUSER)), this, this.METHOD_ADD_USERS);
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            INVENTORYDB = this.inventoryDbInitInfo.getName();
            INVENTORYDBUSER = this.inventoryDbInitInfo.getUserName();
            INVENTORYDBPASSWORD = this.inventoryDbInitInfo.getPassword();
            if (!this.addDbUser_3(INVENTORYDB, INVENTORYDBUSER, INVENTORYDBPASSWORD)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.UNABLE_TO_CREATE_USER), JR_ofString(INVENTORYDBUSER)), this, this.METHOD_ADD_USERS);
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            HISTORYDB = this.historyDbInitInfo.getName();
            HISTORYDBUSER = this.historyDbInitInfo.getUserName();
            HISTORYDBPASSWORD = this.historyDbInitInfo.getPassword();
            if (!this.addDbUser_3(HISTORYDB, HISTORYDBUSER, HISTORYDBPASSWORD)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.UNABLE_TO_CREATE_USER), JR_ofString(HISTORYDBUSER)), this, this.METHOD_ADD_USERS);
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            STATICPAGESDB = this.staticpagesDbInitInfo.getName();
            STATICPAGESDBUSER = this.staticpagesDbInitInfo.getUserName();
            STATICPAGESDBPASSWORD = this.staticpagesDbInitInfo.getPassword();
            if (!this.addDbUser_3(STATICPAGESDB, STATICPAGESDBUSER, STATICPAGESDBPASSWORD)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.UNABLE_TO_CREATE_USER), JR_ofString(STATICPAGESDBUSER)), this, this.METHOD_ADD_USERS);
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            LOGDB = this.logDbInitInfo.getName();
            LOGDBUSER = this.logDbInitInfo.getUserName();
            LOGDBPASSWORD = this.logDbInitInfo.getPassword();
            if (!this.addDbUser_3(LOGDB, LOGDBUSER, LOGDBPASSWORD)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.UNABLE_TO_CREATE_USER), JR_ofString(LOGDBUSER)), this, this.METHOD_ADD_USERS);
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            this.logUtil.putF(this.commonStrings.END, this, this.METHOD_ADD_USERS);
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.METHOD_ADD_USERS, e);
            return true;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Boolean addDatabases()
   {
      FileFactory jtemp1;
      DataOutputStreamFactory jtemp2;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString CUSTOMERDB;
            JString INVENTORYDB;
            JString HISTORYDB;
            JString STATICPAGESDB;
            JString LOGDB;
            AbFile file;
            AbDataOutputStream idOutData;
            this.logUtil.putF(this.commonStrings.START, this, this.METHOD_ADD_DATABASES);
            this.userDbInitInfo = (UserDbInitInfo { }).jinit_UserDbInitInfo_0();
            this.inventoryDbInitInfo = (InventoryDbInitInfo { }).jinit_InventoryDbInitInfo_0();
            this.historyDbInitInfo = (HistoryDbInitInfo { }).jinit_HistoryDbInitInfo_0();
            this.staticpagesDbInitInfo = (StaticPagesDbInitInfo { }).jinit_StaticPagesDbInitInfo_0();
            this.logDbInitInfo = (LogDbInitInfo { }).jinit_LogDbInitInfo_0();
            CUSTOMERDB = this.userDbInitInfo.getName();
            if (!this.addDb(CUSTOMERDB)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.UNABLE_TO_CREATE_DATABASE), JR_ofString(CUSTOMERDB)), this, this.METHOD_ADD_DATABASES);
                { Boolean jreturnValue = false; JR_pop(&jtry2); return jreturnValue; }
            }
            INVENTORYDB = this.inventoryDbInitInfo.getName();
            if (!this.addDb(INVENTORYDB)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.UNABLE_TO_CREATE_DATABASE), JR_ofString(INVENTORYDB)), this, this.METHOD_ADD_DATABASES);
                { Boolean jreturnValue = false; JR_pop(&jtry2); return jreturnValue; }
            }
            HISTORYDB = this.historyDbInitInfo.getName();
            if (!this.addDb(HISTORYDB)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.UNABLE_TO_CREATE_DATABASE), JR_ofString(HISTORYDB)), this, this.METHOD_ADD_DATABASES);
                { Boolean jreturnValue = false; JR_pop(&jtry2); return jreturnValue; }
            }
            STATICPAGESDB = this.staticpagesDbInitInfo.getName();
            if (!this.addDb(STATICPAGESDB)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.UNABLE_TO_CREATE_DATABASE), JR_ofString(STATICPAGESDB)), this, this.METHOD_ADD_DATABASES);
                { Boolean jreturnValue = false; JR_pop(&jtry2); return jreturnValue; }
            }
            LOGDB = this.logDbInitInfo.getName();
            if (!this.addDb(LOGDB)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.UNABLE_TO_CREATE_DATABASE), JR_ofString(LOGDB)), this, this.METHOD_ADD_DATABASES);
                { Boolean jreturnValue = false; JR_pop(&jtry2); return jreturnValue; }
            }
            jtemp1 = FileFactory_getInstance();
            file = jtemp1.getInstance1(this.SQL_FILE);
            file.createNewFile();
            jtemp2 = DataOutputStreamFactory_getInstance();
            idOutData = jtemp2.getInstanceForAbFile(file);
            idOutData.writeBytes(this.sqlCommandLog.toString());
            { Boolean jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.METHOD_ADD_DATABASES, e);
            return true;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Boolean addTables()
   {
      UserEntity jtemp3;
      StoreFrontsEntity jtemp4;
      StoreFrontsEntityFactory jtemp5;
      BillingAddressesEntityFactory jtemp6;
      BillingAddressesEntityFactory jtemp7;
      ShippingAddressesEntityFactory jtemp8;
      ShippingAddressesEntityFactory jtemp9;
      PaymentEntity jtemp10;
      PaymentEntityFactory jtemp11;
      QuoteRequestEntity jtemp12;
      QuoteRequestEntityFactory jtemp13;
      OrderHistoryEntity jtemp14;
      OrderItemsEntity jtemp15;
      TransactionEntity jtemp16;
      TransactionEntityFactory jtemp17;
      TransactionResultEntity jtemp18;
      TransactionResultEntityFactory jtemp19;
      PaymentGatewayEntity jtemp20;
      InventoryEntity jtemp21;
      InventoryEntityFactory jtemp22;
      InitInfoEntity jtemp23;
      LogTableEntity jtemp24;
      LogTableEntityFactory jtemp25;
      StaticPagesEntity jtemp26;
      StaticPagesEntityFactory jtemp27;
      TransformInfoEntity jtemp28;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            this.logUtil.putF(this.commonStrings.START, this, this.METHOD_ADD_TABLES);
            jtemp3 = UserEntityFactory_getInstance();
            stringBuffer.append(jtemp3.createTable());
            jtemp5 = StoreFrontsEntityFactory_getInstance();
            jtemp4 = jtemp5.getStoreFrontsEntityInstance();
            stringBuffer.append(jtemp4.createTable());
            jtemp7 = BillingAddressesEntityFactory_getInstance();
            jtemp6 = jtemp7.getInstance1(this.stringUtil.EMPTY_STRING);
            stringBuffer.append(jtemp6.createTable());
            jtemp9 = ShippingAddressesEntityFactory_getInstance();
            jtemp8 = jtemp9.getInstance1(this.stringUtil.EMPTY_STRING);
            stringBuffer.append(jtemp8.createTable());
            jtemp11 = PaymentEntityFactory_getInstance();
            jtemp10 = jtemp11.getPaymentEntityInstance();
            stringBuffer.append(jtemp10.createTable());
            jtemp13 = QuoteRequestEntityFactory_getInstance();
            jtemp12 = jtemp13.getQuoteRequestEntityInstance();
            stringBuffer.append(jtemp12.createTable());
            jtemp14 = OrderHistoryEntityFactory_getInstance();
            stringBuffer.append(jtemp14.createTable());
            jtemp15 = OrderItemsEntityFactory_getInstance();
            stringBuffer.append(jtemp15.createTable());
            jtemp17 = TransactionEntityFactory_getInstance();
            jtemp16 = jtemp17.getTransactionEntityInstance();
            stringBuffer.append(jtemp16.createTable());
            jtemp19 = TransactionResultEntityFactory_getInstance();
            jtemp18 = jtemp19.getTransactionResultEntityInstance();
            stringBuffer.append(jtemp18.createTable());
            jtemp20 = PaymentGatewayEntityFactory_getInstance();
            stringBuffer.append(jtemp20.createTable());
            jtemp22 = InventoryEntityFactory_getInstance();
            jtemp21 = jtemp22.getInventoryEntityInstance();
            stringBuffer.append(jtemp21.createTable());
            jtemp23 = (InitInfoEntity { }).jinit_InitInfoEntity_0();
            stringBuffer.append(jtemp23.createTable_0());
            jtemp25 = LogTableEntityFactory_getInstance();
            jtemp24 = jtemp25.getLogTableEntityInstance();
            stringBuffer.append(jtemp24.createTable());
            jtemp27 = StaticPagesEntityFactory_getInstance();
            jtemp26 = jtemp27.getStaticPagesEntityInstance();
            stringBuffer.append(jtemp26.createTable());
            jtemp28 = TransformInfoEntityBuilder_getInstance();
            stringBuffer.append(jtemp28.createTable());
            this.logUtil.putF(JR_concat(JR_ofObject(this.ADD_TABLES_RESULTS_LABEL), JR_ofString(stringBuffer.toString())), this, this.METHOD_ADD_TABLES);
            { Boolean jreturnValue = true; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.METHOD_ADD_TABLES, e);
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void InitDbCrypted_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


