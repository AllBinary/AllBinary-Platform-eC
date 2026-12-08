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
import "AbSqlColumn"
import "LogUtil"
import "DbConnectionInfo"
import "StringValidationUtil"
import "StringMaker"
import "Replace"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HashMap"
import "Set"
import "BasicArrayList"
import "ResultSet"
import "ResultSetMetaData"
import "StringUtil"
import "BasicArrayListD"

public class AbSqlRow : AbSqlColumn
{
public:
   LogUtil logUtil;
   JString EQUAL_QUOTE;
   JString ESCAPE_QUOTES;
   JString GET_ROW;
   JString METHOD_GET_ROW;
   JString METHOD_GET_ROWS;
   JString METHOD_GET_ALL_ROWS;
   JString METHOD_UPDATE_WHERE;
   JString METHOD_GET_ROWS_WHERE_BETWEEN;
   JString METHOD_DELETE_WHERE;
   JString ROW_VALUE_LABEL;
   JString ROW_VALUES_LABEL;
   JString NO_RESULTS_IN_RESULT_SET;
   JString COLUMN_NAME_LABEL;
   JString INSERT_END;

   void jfields_AbSqlRow()
   {
    this.logUtil = LogUtil_getInstance();
    this.EQUAL_QUOTE = JR_lit("=\"");
    this.ESCAPE_QUOTES = JR_lit("\\\"");
    this.GET_ROW = JR_lit("Row Value: ");
    this.METHOD_GET_ROW = JR_lit("getRow()");
    this.METHOD_GET_ROWS = JR_lit("getRows()");
    this.METHOD_GET_ALL_ROWS = JR_lit("getAllRows()");
    this.METHOD_UPDATE_WHERE = JR_lit("updateWhere()");
    this.METHOD_GET_ROWS_WHERE_BETWEEN = JR_lit("getRowsWhereBetween()");
    this.METHOD_DELETE_WHERE = JR_lit("deleteWhere()");
    this.ROW_VALUE_LABEL = JR_lit("Row Value: ");
    this.ROW_VALUES_LABEL = JR_lit("Row Values: ");
    this.NO_RESULTS_IN_RESULT_SET = JR_lit("No Results in ResultSet");
    this.COLUMN_NAME_LABEL = JR_lit("columnName: ");
    this.INSERT_END = JR_lit("')");
   }
   AbSqlRow jinit_AbSqlRow_1(DbConnectionInfo databaseConnectionInfoInterface)
   {
      {
        jinit_AbSqlColumn_1(databaseConnectionInfoInterface);
        jfields_AbSqlRow();
      }
      return this;
   }
   JString getValue(JString value)
   {
      StringValidationUtil jtemp1;
        jtemp1 = StringValidationUtil_getInstance();
        if (jtemp1.isEmpty(value)) {
            return this.stringUtil.EMPTY_STRING;
        } else {
            return value;
        }
   }
   virtual void updateWhere_3(JString key, JString value, HashMap updatedKeyValuePairs)
   {
      JObject jtemp3;
      Replace jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.UPDATE);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.SET);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject * keyArray;
            int size;
            JString sqlStatement;
            
            keyArray = ((JObject *)((void * (*)(void *))JR_method(updatedKeyValuePairs.keySet(), "toArray"))(updatedKeyValuePairs.keySet()));
            size = JR_len(keyArray);
            { int i; for (i = 0; i < size; i++) {
                JString columnName;
                JString columnValue;
                jtemp3 = keyArray[i];
                columnName = jtemp3.toString();
                stringBuffer.append(this.commonSeps.SPACE);
                stringBuffer.append(columnName);
                stringBuffer.append(this.EQUAL_QUOTE);
                columnValue = ((JString)(updatedKeyValuePairs.get_(columnName)));
                if (columnValue == null) {
                    columnValue = this.stringUtil.EMPTY_STRING;
                } else {
                    jtemp4 = (Replace { }).jinit_Replace_2_StringString(this.sqlStrings.CLOSE_QUOTE, this.ESCAPE_QUOTES);
                    columnValue = jtemp4.all(columnValue);
                }
                stringBuffer.append(this.getValue(columnValue));
                stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
                if (i < size - 1) {
                    stringBuffer.append(this.commonSeps.COMMA);
                }
            } }
            stringBuffer.append(this.sqlStrings.WHERE);
            stringBuffer.append(key);
            stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
            stringBuffer.append(this.getValue(value));
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
            sqlStatement = stringBuffer.toString();
            this.executeSQLStatement(sqlStatement);
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.SUCCESS_SQL_STATEMENT), JR_ofString(sqlStatement)), this, this.METHOD_UPDATE_WHERE);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLLOGGINGERROR)) {
                this.logUtil.put(this.FAILED_SQL_STATEMENT + stringBuffer, this, this.METHOD_UPDATE_WHERE, e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void updateWhere_2(HashMap whereKeyValuePairs, HashMap updatedKeyValuePairs)
   {
      JObject jtemp8;
      LogConfigTypeFactory jtemp9;
      Replace jtemp10;
      LogConfigTypeFactory jtemp11;
      LogConfigTypeFactory jtemp12;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.UPDATE);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.SET);
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject * keyArray;
            int size;
            JObject set_;
            JObject * keyArray2;
            int size2;
            JString sqlStatement;
            
            keyArray = ((JObject *)((void * (*)(void *))JR_method(updatedKeyValuePairs.keySet(), "toArray"))(updatedKeyValuePairs.keySet()));
            size = JR_len(keyArray);
            { int i; for (i = 0; i < size; i++) {
                JString columnName;
                JString columnValue;
                jtemp8 = keyArray[i];
                columnName = jtemp8.toString();
                stringBuffer.append(this.commonSeps.SPACE);
                stringBuffer.append(columnName);
                stringBuffer.append(this.EQUAL_QUOTE);
                jtemp9 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLLOGGING)) {
                    this.logUtil.putF(JR_concat(JR_ofString(this.COLUMN_NAME_LABEL), JR_ofString(columnName)), this, this.METHOD_UPDATE_WHERE);
                }
                columnValue = ((JString)(updatedKeyValuePairs.get_(columnName)));
                if (columnValue == null) {
                    columnValue = this.stringUtil.EMPTY_STRING;
                } else {
                    jtemp10 = (Replace { }).jinit_Replace_2_StringString(this.sqlStrings.CLOSE_QUOTE, this.ESCAPE_QUOTES);
                    columnValue = jtemp10.all(columnValue);
                }
                stringBuffer.append(this.getValue(columnValue));
                stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
                if (i < size - 1) {
                    stringBuffer.append(this.commonSeps.COMMA);
                }
            } }
            stringBuffer.append(this.sqlStrings.WHERE);
            set_ = whereKeyValuePairs.keySet();
            keyArray2 = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
            size2 = JR_len(keyArray2);
            { int i; for (i = 0; i < size2; i++) {
                JString key;
                JString value;
                key = ((JString)(keyArray2[i]));
                value = ((JString)(whereKeyValuePairs.get_(key)));
                {
                    stringBuffer.append(key);
                    stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
                    stringBuffer.append(this.getValue(value));
                    stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
                    if (i < size2 - 1) {
                        stringBuffer.append(this.sqlStrings.AND);
                    }
                }
            } }
            sqlStatement = stringBuffer.toString();
            this.executeSQLStatement(sqlStatement);
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.SUCCESS_SQL_STATEMENT), JR_ofString(sqlStatement)), this, this.METHOD_UPDATE_WHERE);
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLLOGGINGERROR)) {
                this.logUtil.put(this.FAILED_SQL_STATEMENT + stringBuffer, this, this.METHOD_UPDATE_WHERE, e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void deleteWhere_2(JString key, JString value)
   {
      LogConfigTypeFactory jtemp13;
      LogConfigTypeFactory jtemp14;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.DELETE);
        stringBuffer.append(this.sqlStrings.FROM);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.WHERE);
        stringBuffer.append(key);
        stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
        stringBuffer.append(value);
        stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString sqlStatement;
            sqlStatement = stringBuffer.toString();
            this.executeSQLStatement(sqlStatement);
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.SUCCESS_SQL_STATEMENT), JR_ofString(sqlStatement)), this, this.METHOD_DELETE_WHERE);
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_concat(JR_ofObject(this.FAILED_SQL_STATEMENT), JR_ofString(stringBuffer.toString())), this, this.METHOD_DELETE_WHERE, e);
            }
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void deleteWhere_1(HashMap keysAndValues)
   {
      LogConfigTypeFactory jtemp15;
      LogConfigTypeFactory jtemp16;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.DELETE);
        stringBuffer.append(this.sqlStrings.FROM);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.WHERE);
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JObject set_;
            JObject * keyArray;
            int size;
            JString sqlStatement;
            set_ = keysAndValues.keySet();
            keyArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
            size = JR_len(keyArray);
            { int i; for (i = 0; i < size; i++) {
                JString key;
                JString value;
                key = ((JString)(keyArray[i]));
                value = JString_copy(((JString)(keysAndValues.get_(key))));
                stringBuffer.append(key);
                stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append(this.getValue(value));
                stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
                if (i < size - 1) {
                    stringBuffer.append(this.sqlStrings.AND);
                }
            } }
            sqlStatement = stringBuffer.toString();
            this.executeSQLStatement(sqlStatement);
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.SUCCESS_SQL_STATEMENT), JR_ofString(sqlStatement)), this, this.METHOD_DELETE_WHERE);
            }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_concat(JR_ofObject(this.FAILED_SQL_STATEMENT), JR_ofString(stringBuffer.toString())), this, this.METHOD_DELETE_WHERE, e);
            }
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void insert(BasicArrayList values)
   {
      Replace jtemp17;
      Replace jtemp18;
      LogConfigTypeFactory jtemp19;
      LogConfigTypeFactory jtemp20;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.INSERT_INTO);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.VALUES);
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JString value;
            JString sqlStatement;
            { int i; for (i = 0; i < values.size() - 1; i++) {
                JString value;
                value = this.getValue(((JString)(values.get_(i))));
                jtemp17 = (Replace { }).jinit_Replace_2_StringString(this.sqlStrings.ESCAPE, this.sqlStrings.DOUBLE_ESCAPE);
                value = jtemp17.all(value);
                stringBuffer.append(value);
                stringBuffer.append(this.sqlStrings.SINGLE_QUOTE_COMMA_SEP);
            } }
            value = this.getValue(((JString)(values.get_(values.size() - 1))));
            jtemp18 = (Replace { }).jinit_Replace_2_StringString(this.sqlStrings.ESCAPE, this.sqlStrings.DOUBLE_ESCAPE);
            value = jtemp18.all(value);
            stringBuffer.append(value);
            stringBuffer.append(this.INSERT_END);
            sqlStatement = stringBuffer.toString();
            this.executeSQLStatement(sqlStatement);
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofObject(this.SUCCESS_SQL_STATEMENT), JR_ofString(sqlStatement)), this, this.INSERT);
            }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp20 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_concat(JR_ofObject(this.FAILED_SQL_STATEMENT), JR_ofString(stringBuffer.toString())), this, this.INSERT, e);
            }
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual HashMap getRow(HashMap keysAndValues)
   {
      LogConfigTypeFactory jtemp21;
      LogConfigTypeFactory jtemp22;
      LogConfigTypeFactory jtemp23;
      LogConfigTypeFactory jtemp24;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.WHERE);
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            HashMap result;
            JObject set_;
            JObject * keyArray;
            int size;
            JString sqlStatement;
            ResultSet rset;
            ResultSetMetaData resultSetMetaData;
            result = null;
            set_ = keysAndValues.keySet();
            keyArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
            size = JR_len(keyArray);
            { int index; for (index = 0; index < size; index++) {
                JString key;
                JString value;
                key = ((JString)(keyArray[index]));
                value = JString_copy(((JString)(keysAndValues.get_(key))));
                stringBuffer.append(key);
                stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append(this.getValue(value));
                stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
                if (index < size - 1) {
                    stringBuffer.append(this.sqlStrings.AND);
                }
            } }
            sqlStatement = stringBuffer.toString();
            jtemp21 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(this.sqlStrings.SQL_STATEMENT_LABEL), JR_ofString(sqlStatement)), this, this.METHOD_GET_ROW);
            }
            rset = this.executeSQLStatement(sqlStatement);
            resultSetMetaData = rset.getMetaData();
            while (rset.next()) {
                int columnCount;
                result = this.stdUtil.createHashMap();
                columnCount = resultSetMetaData.getColumnCount();
                { int index; for (index = 1; index <= columnCount; index++) {
                    JString columnName;
                    JString field;
                    columnName = resultSetMetaData.getColumnName(index);
                    field = rset.getString(columnName);
                    result.put(columnName, field);
                } }
                jtemp22 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp22.SQLLOGGING)) {
                    this.logUtil.putF(JR_concat(JR_ofString(this.ROW_VALUE_LABEL), JR_ofString(result.toString())), this, this.METHOD_GET_ROW);
                }
                { HashMap jreturnValue = result; JR_pop(&jtry6); return jreturnValue; }
            }
            jtemp23 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.SQLLOGGINGERROR)) {
                this.logUtil.putF(this.NO_RESULTS_IN_RESULT_SET, this, this.METHOD_GET_ROW);
            }
            { HashMap jreturnValue = null; JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            jtemp24 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp24.SQLLOGGINGERROR)) {
                this.logUtil.put(this.FAILED_SQL_STATEMENT + stringBuffer, this, this.METHOD_GET_ROW, e);
            }
            return null;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual BasicArrayList getRows_1(HashMap keysAndValues)
   {
      StringUtil jtemp25;
        jtemp25 = StringUtil_getInstance();
        return this.getRows_2(keysAndValues, jtemp25.EMPTY_STRING);
   }
   virtual BasicArrayList getRows_2(HashMap keysAndValues, JString more)
   {
      LogConfigTypeFactory jtemp26;
      LogConfigTypeFactory jtemp27;
      LogConfigTypeFactory jtemp28;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.WHERE);
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            BasicArrayList rows;
            JObject set_;
            JObject * keyArray;
            int size;
            JString sqlStatement;
            ResultSet rset;
            ResultSetMetaData resultSetMetaData;
            rows = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            set_ = keysAndValues.keySet();
            keyArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
            size = JR_len(keyArray);
            { int index; for (index = 0; index < size; index++) {
                JString key;
                JString value;
                key = ((JString)(keyArray[index]));
                value = JString_copy(((JString)(keysAndValues.get_(key))));
                stringBuffer.append(key);
                stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append(this.getValue(value));
                stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
                if (index < size - 1) {
                    stringBuffer.append(this.sqlStrings.AND);
                }
            } }
            jtemp26 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp26.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(this.sqlStrings.SQL_STATEMENT_LABEL), JR_ofObject(stringBuffer)), this, this.METHOD_GET_ROWS);
            }
            stringBuffer.append(more);
            sqlStatement = stringBuffer.toString();
            rset = this.executeSQLStatement(sqlStatement);
            resultSetMetaData = rset.getMetaData();
            while (rset.next()) {
                HashMap result;
                int columnCount;
                JString resultAsString;
                result = this.stdUtil.createHashMap();
                columnCount = resultSetMetaData.getColumnCount();
                { int index; for (index = 1; index <= columnCount; index++) {
                    JString columnName;
                    JString field;
                    columnName = resultSetMetaData.getColumnName(index);
                    field = rset.getString(columnName);
                    result.put(columnName, field);
                } }
                resultAsString = result.toString();
                jtemp27 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp27.SQLLOGGING)) {
                    this.logUtil.putF(JR_concat(JR_ofString(this.GET_ROW), JR_ofString(resultAsString)), this, this.METHOD_GET_ROWS);
                }
                rows.add(result);
            }
            { BasicArrayList jreturnValue = rows; JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            jtemp28 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp28.SQLLOGGINGERROR)) {
                this.logUtil.put(this.FAILED_SQL_STATEMENT + stringBuffer, this, this.METHOD_GET_ROWS, e);
            }
            return null;
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual BasicArrayList getAllRows()
   {
      LogConfigTypeFactory jtemp29;
      LogConfigTypeFactory jtemp30;
      LogConfigTypeFactory jtemp31;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append(this.getTableName());
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            BasicArrayList rows;
            JString sqlStatement;
            ResultSet rset;
            ResultSetMetaData resultSetMetaData;
            jtemp29 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp29.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(this.sqlStrings.SQL_STATEMENT_LABEL), JR_ofObject(stringBuffer)), this, this.METHOD_GET_ALL_ROWS);
            }
            rows = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            sqlStatement = stringBuffer.toString();
            rset = this.executeSQLStatement(sqlStatement);
            resultSetMetaData = rset.getMetaData();
            while (rset.next()) {
                HashMap result;
                int columnCount;
                result = this.stdUtil.createHashMap();
                columnCount = resultSetMetaData.getColumnCount();
                { int index; for (index = 1; index <= columnCount; index++) {
                    JString columnName;
                    JString field;
                    columnName = resultSetMetaData.getColumnName(index);
                    field = rset.getString(columnName);
                    result.put(columnName, field);
                } }
                jtemp30 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp30.SQLLOGGING)) {
                    this.logUtil.putF(JR_concat(JR_ofString(this.ROW_VALUES_LABEL), JR_ofString(result.toString())), this, this.METHOD_GET_ALL_ROWS);
                }
                rows.add(result);
            }
            { BasicArrayList jreturnValue = rows; JR_pop(&jtry8); return jreturnValue; }
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            jtemp31 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp31.SQLLOGGINGERROR)) {
                this.logUtil.put(this.FAILED_SQL_STATEMENT + stringBuffer, this, this.METHOD_GET_ALL_ROWS, e);
            }
            return null;
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   virtual BasicArrayList getRowsWhereBetween_4(HashMap whereKeyValuePairs, JString betweenColumn, JString smallest, JString largest)
   {
      LogConfigTypeFactory jtemp32;
      LogConfigTypeFactory jtemp33;
      LogConfigTypeFactory jtemp34;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append(this.getTableName());
        {
            JR_Frame jtry9;
            Throwable jrethrow9 = null;
            JR_push(&jtry9);
            if (setjmp(jtry9.buf) == 0) {
            BasicArrayList rows;
            JObject set_;
            JString key;
            JString value;
            JObject * keyArray;
            int size;
            JString sqlStatement;
            ResultSet rset;
            ResultSetMetaData resultSetMetaData;
            HashMap result;
            BasicArrayList columnNames;
            int columnCount;
            JString columnName;
            JString field;
            rows = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            stringBuffer.append(this.sqlStrings.WHERE);
            set_ = whereKeyValuePairs.keySet();
            key = null;
            value = null;
            keyArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
            size = JR_len(keyArray);
            { int index; for (index = 0; index < size; index++) {
                key = ((JString)(keyArray[index]));
                value = ((JString)(whereKeyValuePairs.get_(key)));
                stringBuffer.append(key);
                stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append(this.getValue(value));
                stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
                stringBuffer.append(this.sqlStrings.AND);
            } }
            stringBuffer.append(betweenColumn);
            stringBuffer.append(this.sqlStrings.MORE_THAN_QUOTE);
            stringBuffer.append(smallest);
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
            stringBuffer.append(this.sqlStrings.AND);
            stringBuffer.append(betweenColumn);
            stringBuffer.append(this.sqlStrings.LESS_THAN_QUOTE);
            stringBuffer.append(largest);
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
            sqlStatement = stringBuffer.toString();
            jtemp32 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp32.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(this.sqlStrings.SQL_STATEMENT_LABEL), JR_ofString(sqlStatement)), this, this.METHOD_GET_ROWS_WHERE_BETWEEN);
            }
            rset = this.executeSQLStatement(sqlStatement);
            resultSetMetaData = rset.getMetaData();
            result = null;
            columnNames = null;
            columnCount = 0;
            columnName = null;
            field = null;
            while (rset.next()) {
                result = this.stdUtil.createHashMap();
                columnNames = (BasicArrayListD { }).jinit_BasicArrayListD_0();
                columnCount = resultSetMetaData.getColumnCount();
                { int index; for (index = 1; index <= columnCount; index++) {
                    columnName = resultSetMetaData.getColumnName(index);
                    field = rset.getString(columnName);
                    result.put(columnName, field);
                } }
                jtemp33 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp33.SQLLOGGING)) {
                    this.logUtil.putF(JR_concat(JR_ofString(this.ROW_VALUE_LABEL), JR_ofString(result.toString())), this, this.METHOD_GET_ROWS_WHERE_BETWEEN);
                }
                rows.add(result);
            }
            { BasicArrayList jreturnValue = rows; JR_pop(&jtry9); return jreturnValue; }
            JR_pop(&jtry9);
            } else {
            Throwable jcaught9 = jtry9.exception;
            if (JR_isA(jcaught9, class(Exception))) {
            Exception e = (Exception)jcaught9;
            jtemp34 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp34.SQLLOGGINGERROR)) {
                this.logUtil.put(this.FAILED_SQL_STATEMENT + stringBuffer, this, this.METHOD_GET_ROWS_WHERE_BETWEEN, e);
            }
            return null;
            }
            else jrethrow9 = jcaught9;
            }
            if (jrethrow9 != null) JR_throw(jrethrow9);
        }
   }
   virtual BasicArrayList getRowsWhereBetween_3(JString betweenColumn, JString smallest, JString largest)
   {
      LogConfigTypeFactory jtemp35;
      LogConfigTypeFactory jtemp36;
      LogConfigTypeFactory jtemp37;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append(this.getTableName());
        {
            JR_Frame jtry10;
            Throwable jrethrow10 = null;
            JR_push(&jtry10);
            if (setjmp(jtry10.buf) == 0) {
            BasicArrayList rows;
            JString sqlStatement;
            ResultSet rset;
            ResultSetMetaData resultSetMetaData;
            JString columnName;
            JString field;
            HashMap result;
            BasicArrayList columnNames;
            int columnCount;
            rows = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            stringBuffer.append(this.sqlStrings.WHERE);
            stringBuffer.append(betweenColumn);
            stringBuffer.append(this.sqlStrings.MORE_THAN_QUOTE);
            stringBuffer.append(smallest);
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
            stringBuffer.append(this.sqlStrings.AND);
            stringBuffer.append(betweenColumn);
            stringBuffer.append(this.sqlStrings.LESS_THAN_QUOTE);
            stringBuffer.append(largest);
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
            sqlStatement = stringBuffer.toString();
            jtemp35 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp35.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(this.sqlStrings.SQL_STATEMENT_LABEL), JR_ofString(sqlStatement)), this, this.METHOD_GET_ROWS_WHERE_BETWEEN);
            }
            rset = this.executeSQLStatement(sqlStatement);
            resultSetMetaData = rset.getMetaData();
            columnName = null;
            field = null;
            result = null;
            columnNames = null;
            columnCount = 0;
            while (rset.next()) {
                result = this.stdUtil.createHashMap();
                columnNames = (BasicArrayListD { }).jinit_BasicArrayListD_0();
                columnCount = resultSetMetaData.getColumnCount();
                { int index; for (index = 1; index <= columnCount; index++) {
                    columnName = resultSetMetaData.getColumnName(index);
                    field = rset.getString(columnName);
                    result.put(columnName, field);
                } }
                jtemp36 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp36.SQLLOGGING)) {
                    this.logUtil.putF(JR_concat(JR_ofString(this.ROW_VALUE_LABEL), JR_ofString(result.toString())), this, this.METHOD_GET_ROWS_WHERE_BETWEEN);
                }
                rows.add(result);
            }
            { BasicArrayList jreturnValue = rows; JR_pop(&jtry10); return jreturnValue; }
            JR_pop(&jtry10);
            } else {
            Throwable jcaught10 = jtry10.exception;
            if (JR_isA(jcaught10, class(Exception))) {
            Exception e = (Exception)jcaught10;
            jtemp37 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp37.SQLLOGGINGERROR)) {
                this.logUtil.put(this.FAILED_SQL_STATEMENT + stringBuffer, this, this.METHOD_GET_ROWS_WHERE_BETWEEN, e);
            }
            return null;
            }
            else jrethrow10 = jcaught10;
            }
            if (jrethrow10 != null) JR_throw(jrethrow10);
        }
   }
};


void AbSqlRow_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


