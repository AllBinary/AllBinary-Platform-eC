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
// package org.allbinary.data.tables.user.quoterequest
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "QuoteRequestEntityInterface"
import "LogUtil"
import "UserDbInitInfo"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayList"
import "StdUtil"
import "HashMap"
import "UserData"
import "QuoteRequestData"
import "QuoteRequest"
import "StringMaker"
import "EntryData"

public class QuoteRequestEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "QuoteRequestEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_QuoteRequestEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("quoterequest");
   }
   QuoteRequestEntity jinit_QuoteRequestEntity_0()
   {
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_QuoteRequestEntity();
        this.setTableName(this.tableName);
      }
      return this;
   }
   virtual void insert(BasicArrayList values)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbSqlBean::insert(values);
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.INSERT);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.INSERT, e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual QuoteRequest get_(JString userName, int id)
   {
      StdUtil jtemp3;
      QuoteRequestData jtemp4;
        HashMap row;
        HashMap quoteRequestHashMap;
        jtemp3 = StdUtil_getInstance();
        row = jtemp3.createHashMap();
        row.put((UserData_jclinit(), UserData_USERNAME), userName);
        jtemp4 = QuoteRequestData_getInstance();
        row.put(jtemp4.ID, JR_ofInt(id));
        quoteRequestHashMap = AbSqlBean::getRow(row);
        if (quoteRequestHashMap != null) {
            return (QuoteRequest { }).jinit_QuoteRequest_1(quoteRequestHashMap);
        } else {
            return null;
        }
   }
   virtual BasicArrayList getIds(JString userName)
   {
      QuoteRequestData jtemp5;
        jtemp5 = QuoteRequestData_getInstance();
        return AbSqlBean::getColumnWhere(jtemp5.ID, (UserData_jclinit(), UserData_USERNAME), userName);
   }
   virtual void deleteWhere_2(JString key, JString value)
   {
      LogConfigTypeFactory jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            AbSqlBean::deleteWhere_2(key, value);
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("deleteWhere"));
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("deleteWhere"), e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString createTableStatement()
   {
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      EntryData jtemp11;
      EntryData jtemp12;
        QuoteRequestData quoteRequestData;
        StringMaker stringBuffer;
        quoteRequestData = QuoteRequestData_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp9 = stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        jtemp8 = jtemp9.append(this.tableName);
        jtemp8.append(this.sqlStrings.START);
        jtemp10 = stringBuffer.append(quoteRequestData.ID);
        jtemp10.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append((UserData_jclinit(), UserData_USERNAME));
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(quoteRequestData.PROJECT_INFO);
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append(quoteRequestData.CUSTOMER_COMMENTS);
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append(quoteRequestData.BUDGET);
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append(quoteRequestData.TIMEFRAME);
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append(quoteRequestData.COMMENTS);
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        jtemp11 = EntryData_getInstance();
        stringBuffer.append(jtemp11.TIMECREATED);
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp12 = EntryData_getInstance();
        stringBuffer.append(jtemp12.LASTMODIFIED);
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append(quoteRequestData.ID);
        stringBuffer.append(this.sqlStrings.END);
        return stringBuffer.toString();
   }
   virtual JString createTable()
   {
        return AbSqlBean::createTable(this.createTableStatement());
   }
   virtual JString dropTable()
   {
        JString result;
        result = JString_copy(AbSqlBean::dropTable());
        return result;
   }
   virtual void update(JString userName, HashMap updatedValues)
   {
        AbSqlBean::updateWhere_3((UserData_jclinit(), UserData_USERNAME), userName, updatedValues);
   }
};


void QuoteRequestEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


