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
// package org.allbinary.data.tables.log
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "LogTableEntityInterface"
import "LogDbInitInfo"
import "AbeHttpRequestInfoData"
import "StringMaker"
import "EntryData"
import "BasicArrayList"

public class LogTableEntity : AbSqlBean
{
public:
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "LogTableEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_LogTableEntity()
   {
    this.tableName = JR_lit("log");
   }
   LogTableEntity jinit_LogTableEntity_0()
   {
      {
        jinit_AbSqlBean_1((LogDbInitInfo { }).jinit_LogDbInitInfo_0());
        jfields_LogTableEntity();
        this.setTableName(this.tableName);
      }
      return this;
   }
   virtual JString createTableStatement()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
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
      StringMaker jtemp18;
      StringMaker jtemp19;
      EntryData jtemp20;
        AbeHttpRequestInfoData abeHttpRequestInfoData;
        StringMaker stringBuffer;
        abeHttpRequestInfoData = AbeHttpRequestInfoData_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp19 = stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        jtemp18 = jtemp19.append(this.tableName);
        jtemp17 = jtemp18.append(this.sqlStrings.START);
        jtemp16 = jtemp17.append(this.sqlStrings.ID);
        jtemp15 = jtemp16.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp14 = jtemp15.append(abeHttpRequestInfoData.HTTP_USER_AGENT);
        jtemp13 = jtemp14.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp12 = jtemp13.append(abeHttpRequestInfoData.REMOTE_HOST);
        jtemp11 = jtemp12.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp10 = jtemp11.append(abeHttpRequestInfoData.REMOTE_ADDRESS);
        jtemp9 = jtemp10.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp8 = jtemp9.append(abeHttpRequestInfoData.REQUEST_FILE_PATH);
        jtemp7 = jtemp8.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp20 = EntryData_getInstance();
        jtemp6 = jtemp7.append(abeHttpRequestInfoData.REMOTE_PORT);
        jtemp5 = jtemp6.append(this.sqlTypeStrings.MAX_INT_UNSIGNED_NOT_NULL);
        jtemp4 = jtemp5.append(jtemp20.TIMECREATED);
        jtemp3 = jtemp4.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp2 = jtemp3.append(this.sqlStrings.PRIMARY_KEY);
        jtemp1 = jtemp2.append(this.sqlStrings.ID);
        jtemp1.append(this.sqlStrings.END);
        return stringBuffer.toString();
   }
   virtual JString createTable()
   {
        return AbSqlBean::createTable(this.createTableStatement());
   }
   virtual void deleteWhere_2(JString key, JString value)
   {
        AbSqlBean::deleteWhere_2(key, value);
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


void LogTableEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


