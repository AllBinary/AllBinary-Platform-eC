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
// package org.allbinary.business.init
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "CommonSeps"
import "SqlTypeStrings"
import "SqlStrings"
import "StdUtil"
import "DbConnectionInfo"
import "Connection"
import "CommonStrings"
import "StringMaker"
import "PreLogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HashMap"
import "Set"
import "ResultSet"
import "ResultSetMetaData"
import "BasicArrayList"
import "StringValidationUtil"
import "Statement"
import "SQLException"
import "DriverManager"
import "DatabaseConnectionInfoInterface"

public class InitSql : JObject
{
public:
   StringUtil stringUtil;
   CommonSeps commonSeps;
   SqlTypeStrings sqlTypeStrings;
   SqlStrings sqlStrings;
   StdUtil stdUtil;
   JString INSERT;
   JString UPDATE;
   DbConnectionInfo databaseConnectionInfoInterface;
   JString userid;
   JString password;
   JString tableName;
   JObject conn;
   bool useridAndPassword;
   JString SUCCESS_SQL_STATEMENT;
   JString FAILED_SQL_STATEMENT;
   JString INIT_SQL;
   CommonStrings commonStrings;
   JString EQUAL_QUOTE;
   JString METHOD_GET_ROW;
   JString METHOD_UPDATE_WHERE;
   JString ROW_VALUE_LABEL;
   JString NO_RESULTS_IN_RESULT_SET;
   JString INSERT_END;

   void jfields_InitSql()
   {
    this.stringUtil = StringUtil_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.sqlTypeStrings = SqlTypeStrings_getInstance();
    this.sqlStrings = SqlStrings_getInstance();
    this.stdUtil = StdUtil_getInstance();
    this.INSERT = JR_lit("insert");
    this.UPDATE = JR_lit("update");
    this.SUCCESS_SQL_STATEMENT = JR_lit("Success\nSQL Statement: ");
    this.FAILED_SQL_STATEMENT = JR_lit("Failed\nSQL Statement: ");
    this.INIT_SQL = JR_lit("InitSql");
    this.commonStrings = CommonStrings_getInstance();
    this.EQUAL_QUOTE = JR_lit("=\"");
    this.METHOD_GET_ROW = JR_lit("getRow()");
    this.METHOD_UPDATE_WHERE = JR_lit("updateWhere()");
    this.ROW_VALUE_LABEL = JR_lit("Row Value: ");
    this.NO_RESULTS_IN_RESULT_SET = JR_lit("No Results in ResultSet");
    this.INSERT_END = JR_lit("')");
   }
   InitSql jinit_InitSql_1(DbConnectionInfo databaseConnectionInfoInterface)
   {
      jinit_JObject_0();
      jfields_InitSql();
      {
        this.setDatabaseConnectionInfoInterface(databaseConnectionInfoInterface);
      }
      return this;
   }
   virtual void setTable(JString tableName)
   {
        this.tableName = tableName;
   }
   virtual void setDatabaseConnectionInfoInterface(DbConnectionInfo databaseConnectionInfoInterface)
   {
        this.databaseConnectionInfoInterface = databaseConnectionInfoInterface;
   }
   virtual bool createTable(JString tableData)
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Creating Table: "));
            stringBuffer.append(tableData);
            PreLogUtil_put(stringBuffer.toString(), this.INIT_SQL, JR_lit("createTable()"));
            this.executeSQLStatement(tableData);
            { bool jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SQLLOGGINGERROR)) {
                PreLogUtil_putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, JR_lit("createTable()"), e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual bool dropTable()
   {
      LogConfigTypeFactory jtemp2;
        JString sqlStatement;
        sqlStatement = JR_concat(JR_ofString(this.sqlStrings.DROP_TABLE), JR_ofString(this.tableName));
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            this.executeSQLStatement(sqlStatement);
            { bool jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGINGERROR)) {
                PreLogUtil_putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, JR_lit("dropTables()"), e);
            }
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual HashMap getRow(HashMap keysAndValues)
   {
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append(this.tableName);
        stringBuffer.append(this.sqlStrings.WHERE);
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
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
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLLOGGING)) {
                PreLogUtil_put(JR_concat(JR_ofString(this.sqlStrings.SQL_STATEMENT_LABEL), JR_ofString(sqlStatement)), this.INIT_SQL, this.METHOD_GET_ROW);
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
                jtemp4 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLLOGGING)) {
                    PreLogUtil_put(JR_concat(JR_ofString(this.ROW_VALUE_LABEL), JR_ofString(result.toString())), this.INIT_SQL, this.METHOD_GET_ROW);
                }
                { HashMap jreturnValue = result; JR_pop(&jtry3); return jreturnValue; }
            }
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLLOGGINGERROR)) {
                PreLogUtil_put(this.NO_RESULTS_IN_RESULT_SET, this.INIT_SQL, this.METHOD_GET_ROW);
            }
            { HashMap jreturnValue = null; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLLOGGINGERROR)) {
                PreLogUtil_putOE(JR_concat(JR_ofString(this.FAILED_SQL_STATEMENT), JR_ofObject(stringBuffer)), this.INIT_SQL, this.METHOD_GET_ROW, e);
            }
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void updateWhere(JString key, JString value, HashMap updatedKeyValuePairs)
   {
      JObject jtemp8;
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp10;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.UPDATE);
        stringBuffer.append(this.tableName);
        stringBuffer.append(this.sqlStrings.SET);
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JObject * columnArray;
            int size;
            JString sqlStatement;
            
            columnArray = ((JObject *)((void * (*)(void *))JR_method(updatedKeyValuePairs.keySet(), "toArray"))(updatedKeyValuePairs.keySet()));
            size = JR_len(columnArray);
            { int i; for (i = 0; i < size; i++) {
                JString columnName;
                JString columnValue;
                jtemp8 = columnArray[i];
                columnName = jtemp8.toString();
                stringBuffer.append(this.commonSeps.SPACE);
                stringBuffer.append(columnName);
                stringBuffer.append(this.EQUAL_QUOTE);
                columnValue = ((JString)(updatedKeyValuePairs.get_(columnName)));
                if (columnValue == null) {
                    columnValue = this.stringUtil.EMPTY_STRING;
                } else {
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
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLLOGGING)) {
                PreLogUtil_put(JR_concat(JR_ofString(this.SUCCESS_SQL_STATEMENT), JR_ofString(sqlStatement)), this.INIT_SQL, this.METHOD_UPDATE_WHERE);
            }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLLOGGINGERROR)) {
                PreLogUtil_putOE(JR_concat(JR_ofString(this.FAILED_SQL_STATEMENT), JR_ofObject(stringBuffer)), this.INIT_SQL, this.METHOD_UPDATE_WHERE, e);
            }
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void insert(BasicArrayList values)
   {
      LogConfigTypeFactory jtemp11;
      LogConfigTypeFactory jtemp12;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.INSERT_INTO);
        stringBuffer.append(this.tableName);
        stringBuffer.append(this.sqlStrings.VALUES);
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            int size;
            JString value;
            JString sqlStatement;
            size = values.size();
            { int i; for (i = 0; i < size - 1; i++) {
                JString value;
                value = this.getValue(((JString)(values.get_(i))));
                stringBuffer.append(value);
                stringBuffer.append(this.sqlStrings.SINGLE_QUOTE_COMMA_SEP);
            } }
            value = this.getValue(((JString)(values.get_(values.size() - 1))));
            stringBuffer.append(value);
            stringBuffer.append(this.INSERT_END);
            sqlStatement = stringBuffer.toString();
            this.executeSQLStatement(sqlStatement);
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLLOGGING)) {
                PreLogUtil_put(JR_concat(JR_ofString(this.SUCCESS_SQL_STATEMENT), JR_ofString(sqlStatement)), this.INIT_SQL, this.INSERT);
            }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLLOGGINGERROR)) {
                PreLogUtil_putOE(JR_concat(JR_ofString(this.FAILED_SQL_STATEMENT), JR_ofString(stringBuffer.toString())), this.INIT_SQL, this.INSERT, e);
            }
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   JString getValue(JString value)
   {
      StringValidationUtil jtemp13;
        jtemp13 = StringValidationUtil_getInstance();
        if (jtemp13.isEmpty(value)) {
            return this.stringUtil.EMPTY_STRING;
        } else {
            return value;
        }
   }
   virtual ResultSet executeSQLStatement(JString statement)
   {
      LogConfigTypeFactory jtemp14;
      LogConfigTypeFactory jtemp15;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            Statement stmt;
            ResultSet rset;
            if (this.conn == null) {
                this.initialize();
            }
            stmt = ((void (*)(void *))JR_method(this.conn, "createStatement"))(this.conn);
            stmt.execute(statement);
            rset = stmt.getResultSet();
            stmt.close();
            { ResultSet jreturnValue = rset; JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(SQLException))) {
            SQLException e = (SQLException)jcaught6;
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.SQLLOGGINGERROR)) {
                PreLogUtil_putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, JR_lit("executeSQLStatement()"), e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLLOGGINGERROR)) {
                PreLogUtil_putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, JR_lit("executeSQLStatement()"), e);
            }
            JR_throw(e);
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   void createConnection()
   {
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            if (this.useridAndPassword == true) {
                this.conn = DriverManager_getConnection(this.databaseConnectionInfoInterface.getUrl(), this.userid, this.password);
            } else {
                this.conn = DriverManager_getConnection(this.databaseConnectionInfoInterface.getUrl());
            }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(SQLException))) {
            SQLException se = (SQLException)jcaught7;
            PreLogUtil_putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, JR_lit("createConnection()"), se);
            JR_throw(se);
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   void initialize()
   {
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      LogConfigTypeFactory jtemp23;
      LogConfigTypeFactory jtemp24;
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            {
                JR_Frame jtry9;
                Throwable jrethrow9 = null;
                JR_push(&jtry9);
                if (setjmp(jtry9.buf) == 0) {
                JString jdbcDriver;
                jdbcDriver = this.databaseConnectionInfoInterface.getJdbcDriver();
                
                jtemp20 = (StringMaker { }).jinit_StringMaker_0();
                jtemp19 = jtemp20.append(JR_lit("Loading DbConnnectionInfo: "));
                jtemp18 = jtemp19.append(JR_getClass(this.databaseConnectionInfoInterface).getName());
                jtemp17 = jtemp18.append(JR_lit(" Driver: "));
                jtemp16 = jtemp17.append(jdbcDriver);
                PreLogUtil_put(jtemp16.toString(), this.INIT_SQL, JR_lit("initialize()"));
                
                Class__forName(jdbcDriver).newInstance();
                JR_pop(&jtry9);
                } else {
                Throwable jcaught9 = jtry9.exception;
                if (JR_isA(jcaught9, class(Exception))) {
                Exception e = (Exception)jcaught9;
                jtemp23 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.SQLLOGGINGERROR)) {
                    PreLogUtil_putOE(JR_concat(JR_ofString(JR_lit("LoadDriver Failed: ")), JR_ofString(this.databaseConnectionInfoInterface.getJdbcDriver())), this.INIT_SQL, JR_lit("initialize()"), e);
                }
                JR_throw(e);
                }
                else jrethrow9 = jcaught9;
                }
                if (jrethrow9 != null) JR_throw(jrethrow9);
            }
            if (this.userid == null && this.password == null) {
                this.useridAndPassword = true;
            }
            this.createConnection();
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception se = (Exception)jcaught8;
            jtemp24 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp24.SQLLOGGINGERROR)) {
                PreLogUtil_putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, JR_lit("initialize()"), se);
            }
            JR_throw(se);
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   virtual JObject getDatabaseConnectionInfoInterface()
   {
        return this.databaseConnectionInfoInterface;
   }
};


void InitSql_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


