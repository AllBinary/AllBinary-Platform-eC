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
// package org.allbinary.logic.communication.sql
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBasic"
import "LogUtil"
import "DbConnectionInfo"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class AbSqlTable : AbSqlBasic
{
public:
   LogUtil logUtil;
   JString tableName;
   JString METHOD_CREATED_TABLE;
   JString METHOD_DROP_TABLE;
   JString TABLE_CREATION_SUCCESS;
   JString DROPPED_SUCCESS;

   void jfields_AbSqlTable()
   {
    this.logUtil = LogUtil_getInstance();
    this.METHOD_CREATED_TABLE = JR_lit("createTable()");
    this.METHOD_DROP_TABLE = JR_lit("dropTable()");
    this.TABLE_CREATION_SUCCESS = JR_lit("Table Creation Successful: ");
    this.DROPPED_SUCCESS = JR_lit(" Dropped Successfully");
   }
   AbSqlTable jinit_AbSqlTable_1(DbConnectionInfo databaseConnectionInfoInterface)
   {
      {
        jinit_AbSqlBasic_1(databaseConnectionInfoInterface);
        jfields_AbSqlTable();
      }
      return this;
   }
   virtual void setTableName(JString tableName)
   {
        this.tableName = tableName;
   }
   virtual JString getTableName()
   {
        return this.tableName;
   }
   virtual JString createTable(JString data)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.executeSQLStatement(data);
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(this.TABLE_CREATION_SUCCESS), JR_ofString(this.tableName))), JR_ofString(JR_lit(" with statement: ")))), JR_ofString(data)), this, this.METHOD_CREATED_TABLE);
            }
            { JString jreturnValue = JR_concat(JR_ofString(this.tableName), JR_ofString(this.sqlStrings.CREATE_RETURN)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Table Creation Failed: ")), JR_ofString(this.tableName))), JR_ofString(JR_lit(" with statement: ")))), JR_ofString(data)), this, this.METHOD_CREATED_TABLE, e);
            }
            return JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed to Create ")), JR_ofString(this.tableName))), JR_ofString(JR_lit(" table.")));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString dropTable()
   {
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        JString sqlStatement;
        sqlStatement = JR_concat(JR_ofString(this.sqlStrings.DROP_TABLE), JR_ofString(this.tableName));
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            this.executeSQLStatement(sqlStatement);
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.SUCCESS_SQL_STATEMENT), JR_ofString(sqlStatement)), this, this.METHOD_DROP_TABLE);
            }
            { JString jreturnValue = JR_concat(JR_ofString(this.tableName), JR_ofString(this.DROPPED_SUCCESS)); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_concat(JR_ofObject(this.FAILED_SQL_STATEMENT), JR_ofString(sqlStatement)), this, this.METHOD_DROP_TABLE, e);
            }
            return JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed to Drop ")), JR_ofString(this.tableName))), JR_ofString(JR_lit(" table.")));
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void AbSqlTable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


