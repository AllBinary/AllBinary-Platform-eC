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
// package org.allbinary.data.tables.advertisement.sales
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "AffiliateSalesEntityInterface"
import "LogUtil"
import "UserDbInitInfo"
import "StoreFrontData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "EntryData"
import "StringMaker"
import "GroupData"
import "DynamicObjectData"
import "HashMap"
import "BasicArrayList"

public class AffiliateSalesEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AffiliateSalesEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_AffiliateSalesEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("affiliate");
   }
   AffiliateSalesEntity jinit_AffiliateSalesEntity_0()
   {
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_AffiliateSalesEntity();
        this.setTableName(this.tableName);
      }
      return this;
   }
   virtual void delete_(JString value)
   {
      StoreFrontData jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = StoreFrontData_getInstance();
            AbSqlBean::deleteWhere_2(jtemp1.NAME, value);
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString createTableStatement()
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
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
      StoreFrontData jtemp18;
        EntryData entryData;
        StringMaker stringBuffer;
        entryData = EntryData_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.START);
        jtemp18 = StoreFrontData_getInstance();
        jtemp17 = stringBuffer.append(entryData.ID);
        jtemp16 = jtemp17.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp15 = jtemp16.append(jtemp18.NAME);
        jtemp14 = jtemp15.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp13 = jtemp14.append((GroupData_jclinit(), GroupData_NAME));
        jtemp12 = jtemp13.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp11 = jtemp12.append((DynamicObjectData_jclinit(), DynamicObjectData_NAME));
        jtemp10 = jtemp11.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp9 = jtemp10.append(entryData.TIMECREATED);
        jtemp8 = jtemp9.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp7 = jtemp8.append(entryData.LASTMODIFIED);
        jtemp6 = jtemp7.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp5 = jtemp6.append(this.sqlStrings.PRIMARY_KEY);
        jtemp4 = jtemp5.append(entryData.ID);
        jtemp4.append(this.sqlStrings.END);
        return stringBuffer.toString();
   }
   virtual JString createTable()
   {
        JString returnStr;
        returnStr = AbSqlBean::createTable(this.createTableStatement());
        return returnStr;
   }
   virtual void update(HashMap updatedValues)
   {
      EntryData jtemp19;
      EntryData jtemp20;
        jtemp20 = EntryData_getInstance();
        jtemp19 = EntryData_getInstance();
        AbSqlBean::updateWhere_3(jtemp19.ID, ((JString)(updatedValues.get_(jtemp20.ID))), updatedValues);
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


void AffiliateSalesEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


