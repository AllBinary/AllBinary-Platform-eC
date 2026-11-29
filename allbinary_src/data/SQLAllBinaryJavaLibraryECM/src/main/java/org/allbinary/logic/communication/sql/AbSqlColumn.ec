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
import "AbSqlTable"
import "LogUtil"
import "DbConnectionInfo"
import "StringMaker"
import "ResultSet"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayListD"
import "BasicArrayList"

public class AbSqlColumn : AbSqlTable
{
public:
   LogUtil logUtil;
   JString LARGEST_INT_VALUE_IN_COLUMN;
   JString METHOD_GET_LARGETS_INTEGER_IN_COLUMN;
   JString METHOD_GET_COLUMN;
   JString METHOD_GET_COLUMN_WHERE;
   JString INVALID_RESULT;

   void jfields_AbSqlColumn()
   {
    this.logUtil = LogUtil_getInstance();
    this.LARGEST_INT_VALUE_IN_COLUMN = JR_lit("\nLargest Int Value in column: ");
    this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN = JR_lit("getLargestIntegerInColumn");
    this.METHOD_GET_COLUMN = JR_lit("getColumn");
    this.METHOD_GET_COLUMN_WHERE = JR_lit("getColumnWhere");
    this.INVALID_RESULT = JR_lit("-1");
   }
   AbSqlColumn jinit_AbSqlColumn_1(DbConnectionInfo databaseConnectionInfoInterface)
   {
      {
        jinit_AbSqlTable_1(databaseConnectionInfoInterface);
        jfields_AbSqlColumn();
      }
      return this;
   }
   virtual JString getLargestIntegerInColumnWhere(JString columnName, JString key, JString value)
   {
      Integer jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        StringMaker stringBuffer;
        JString sqlStatement;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.SELECT);
        stringBuffer.append(columnName);
        stringBuffer.append(this.sqlStrings.FROM);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.WHERE);
        stringBuffer.append(key);
        stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
        stringBuffer.append(value);
        stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
        sqlStatement = stringBuffer.toString();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            int largest;
            ResultSet rset;
            JString largestAsString;
            largest = 0;
            rset = this.executeSQLStatement(sqlStatement);
            while (rset.next()) {
                int intValue;
                intValue = rset.getInt(columnName);
                if (intValue > largest) {
                    largest = intValue;
                }
            }
            jtemp1 = (Integer { }).jinit_Integer_1(largest);
            largestAsString = jtemp1.toString();
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGING)) {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(this.sqlStrings.SQL_STATEMENT_LABEL);
                stringBuffer.append(sqlStatement);
                stringBuffer.append(this.LARGEST_INT_VALUE_IN_COLUMN);
                stringBuffer.append(largestAsString);
                this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN);
            }
            { JString jreturnValue = largestAsString; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_concat(JR_ofObject(this.FAILED_SQL_STATEMENT), JR_ofString(sqlStatement)), this, this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN, e);
            }
            return this.INVALID_RESULT;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual BasicArrayList getColumn(JString columnName)
   {
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        BasicArrayList column;
        StringMaker stringBuffer;
        JString sqlStatement;
        column = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.SELECT);
        stringBuffer.append(columnName);
        stringBuffer.append(this.sqlStrings.FROM);
        stringBuffer.append(this.getTableName());
        sqlStatement = stringBuffer.toString();
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            ResultSet rset;
            rset = this.executeSQLStatement(sqlStatement);
            while (rset.next()) {
                JString field;
                
                field = rset.getObject(columnName).toString();
                column.add(field);
            }
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLLOGGING)) {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(this.sqlStrings.SQL_STATEMENT_LABEL);
                stringBuffer.append(sqlStatement);
                stringBuffer.append(this.sqlStrings.COLUMN_VALUE);
                stringBuffer.append(column.toString());
                this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_GET_COLUMN);
            }
            { BasicArrayList jreturnValue = column; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_concat(JR_ofObject(this.FAILED_SQL_STATEMENT), JR_ofString(sqlStatement)), this, this.METHOD_GET_COLUMN, e);
            }
            return column;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual BasicArrayList getColumnWhere(JString columnName, JString key, JString value)
   {
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
        StringMaker stringBuffer;
        JString sqlStatement;
        BasicArrayList column;
        ResultSet rset;
        JString field;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.SELECT);
        stringBuffer.append(columnName);
        stringBuffer.append(this.sqlStrings.FROM);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.WHERE);
        stringBuffer.append(key);
        stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
        stringBuffer.append(value);
        stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
        sqlStatement = stringBuffer.toString();
        column = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        rset = null;
        field = null;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            rset = this.executeSQLStatement(sqlStatement);
            while (rset.next()) {
                
                field = rset.getObject(columnName).toString();
                column.add(field);
            }
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLLOGGING)) {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(this.sqlStrings.SQL_STATEMENT_LABEL);
                stringBuffer.append(sqlStatement);
                stringBuffer.append(this.sqlStrings.COLUMN_VALUE);
                stringBuffer.append(column.toString());
                this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_GET_COLUMN_WHERE);
            }
            { BasicArrayList jreturnValue = column; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_concat(JR_ofObject(this.FAILED_SQL_STATEMENT), JR_ofString(sqlStatement)), this, this.METHOD_GET_COLUMN_WHERE, e);
            }
            return column;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void AbSqlColumn_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


