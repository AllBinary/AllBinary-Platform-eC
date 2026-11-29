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
import "LogUtil"
import "SqlConnectionPool"
import "DbConnectionInfo"
import "Connection"
import "StringUtil"
import "CommonStrings"
import "CommonSeps"
import "StdUtil"
import "SqlTypeStrings"
import "SqlStrings"
import "Statement"
import "ResultSet"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "SQLException"
import "DatabaseConnectionInfoInterface"

public class AbSqlBasic : JObject
{
public:
   LogUtil logUtil;
   SqlConnectionPool sqlConnectionPool;
   DbConnectionInfo databaseConnectionInfoInterface;
   int connectAttemptCounter;
   JObject conn;
   StringUtil stringUtil;
   CommonStrings commonStrings;
   CommonSeps commonSeps;
   StdUtil stdUtil;
   SqlTypeStrings sqlTypeStrings;
   SqlStrings sqlStrings;
   JString INSERT;
   JString UPDATE;
   JString FAILED_SQL_STATEMENT;
   JString SUCCESS_SQL_STATEMENT;
   JString METHOD_EXECUTED_SQL_STATEMENT;
   JString METHOD_CREATE;
   JString DATABASE_CREATED_LABEL;
   JString DATABASE_CREATION_FAILED_LABEL;
   JString SQL_CONNECTION_FAILED;
   JString SQL_CONNECTION_RETRYING;
   JString SQL_CONNECTION_RETRY;
   JString METHOD_CREATE_CONNECTION;
   JString METHOD_INITIALIZE;
   JString LOAD_JDBC_DRIVER_FAILED_LABEL;

   void jfields_AbSqlBasic()
   {
    this.logUtil = LogUtil_getInstance();
    this.sqlConnectionPool = SqlConnectionPool_getInstance();
    this.stringUtil = StringUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.stdUtil = StdUtil_getInstance();
    this.sqlTypeStrings = SqlTypeStrings_getInstance();
    this.sqlStrings = SqlStrings_getInstance();
    this.INSERT = JR_lit("insert");
    this.UPDATE = JR_lit("update");
    this.FAILED_SQL_STATEMENT = JR_lit("Failed\nSQL Statement: ");
    this.SUCCESS_SQL_STATEMENT = JR_lit("Success\nSQL Statement: ");
    this.METHOD_EXECUTED_SQL_STATEMENT = JR_lit("executedSQLStatement");
    this.METHOD_CREATE = JR_lit("create");
    this.DATABASE_CREATED_LABEL = JR_lit("Database Created: ");
    this.DATABASE_CREATION_FAILED_LABEL = JR_lit("Database Creation Failed: ");
    this.SQL_CONNECTION_FAILED = JR_lit("SQL Connection Failed");
    this.SQL_CONNECTION_RETRYING = JR_lit("SQL Connection Retrying");
    this.SQL_CONNECTION_RETRY = JR_lit("SQL Connection Retry");
    this.METHOD_CREATE_CONNECTION = JR_lit("createConnection()");
    this.METHOD_INITIALIZE = JR_lit("initialize");
    this.LOAD_JDBC_DRIVER_FAILED_LABEL = JR_lit("Load JDBC Driver Failed: ");
   }
   AbSqlBasic jinit_AbSqlBasic_1(DbConnectionInfo databaseConnectionInfoInterface)
   {
      jinit_JObject_0();
      jfields_AbSqlBasic();
      {
        this.databaseConnectionInfoInterface = databaseConnectionInfoInterface;
        this.connectAttemptCounter = 0;
        this.conn = null;
      }
      return this;
   }
   virtual ResultSet executeSQLStatement(JString statement)
   {
      JObject jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Statement stmt;
            ResultSet rset;
            JObject tempConnection;
            this.initialize();
            stmt = ((void (*)(void *))JR_method(this.conn, "createStatement"))(this.conn);
            stmt.execute(statement);
            rset = stmt.getResultSet();
            stmt.close();
            tempConnection = this.conn;
            this.conn = null;
            jtemp1 = this.getDatabaseConnectionInfoInterface();
            this.sqlConnectionPool.add(((JString)((void * (*)(void *))JR_method(jtemp1, "getUrl"))(jtemp1)), tempConnection);
            { ResultSet jreturnValue = rset; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(SQLException))) {
            SQLException e = (SQLException)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_concat(JR_ofString(this.FAILED_SQL_STATEMENT), JR_ofString(statement)), this, this.METHOD_EXECUTED_SQL_STATEMENT, e);
            }
            ((void (*)(void *))JR_method(this.conn, "close"))(this.conn);
            this.conn = null;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString create(JString databaseName)
   {
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            this.executeSQLStatement(JR_concat(JR_ofString(this.sqlStrings.CREATE_DATABASE), JR_ofString(databaseName)));
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(this.DATABASE_CREATED_LABEL), JR_ofString(databaseName)), this, this.METHOD_CREATE);
            }
            { JString jreturnValue = JR_concat(JR_ofString(databaseName), JR_ofString(this.sqlStrings.CREATE_RETURN)); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_concat(JR_ofString(this.DATABASE_CREATION_FAILED_LABEL), JR_ofString(databaseName)), this, this.METHOD_CREATE, e);
            }
            return JR_concat(JR_ofString(this.DATABASE_CREATION_FAILED_LABEL), JR_ofString(databaseName));
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void createConnection()
   {
      JObject jtemp5;
      LogConfigTypeFactory jtemp6;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            jtemp5 = this.getDatabaseConnectionInfoInterface();
            this.conn = this.sqlConnectionPool.get_(((JString)((void * (*)(void *))JR_method(jtemp5, "getUrl"))(jtemp5)));
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(SQLException))) {
            SQLException se = (SQLException)jcaught3;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLLOGGINGERROR)) {
                this.logUtil.put(this.SQL_CONNECTION_RETRYING, this, this.METHOD_CREATE_CONNECTION, se);
            }
            {
                JR_Frame jtry4;
                Throwable jrethrow4 = null;
                JR_push(&jtry4);
                if (setjmp(jtry4.buf) == 0) {
                
                Thread_currentThread().sleep_1(2000);
                if (this.connectAttemptCounter < 10) {
                    this.connectAttemptCounter++;
                    this.initialize();
                }
                JR_pop(&jtry4);
                } else {
                Throwable jcaught4 = jtry4.exception;
                if (JR_isA(jcaught4, class(Exception))) {
                Exception e = (Exception)jcaught4;
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLLOGGINGERROR)) {
                    this.logUtil.put(JR_concat(JR_ofString(this.SQL_CONNECTION_RETRY), JR_ofString(se.getMessage())), this, this.METHOD_CREATE_CONNECTION, e);
                }
                }
                else jrethrow4 = jcaught4;
                }
                if (jrethrow4 != null) JR_throw(jrethrow4);
            }
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   void initialize()
   {
      JObject jtemp10;
      LogConfigTypeFactory jtemp11;
      JObject jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            {
                {
                    JR_Frame jtry6;
                    Throwable jrethrow6 = null;
                    JR_push(&jtry6);
                    if (setjmp(jtry6.buf) == 0) {
                    ClassLoader loader;
                    JClass jdbcDriverClass;
                    
                    loader = Thread_currentThread().getContextClassLoader();
                    jtemp10 = this.getDatabaseConnectionInfoInterface();
                    jdbcDriverClass = loader.loadClass(((JString)((void * (*)(void *))JR_method(jtemp10, "getJdbcDriver"))(jtemp10)));
                    jdbcDriverClass.newInstance();
                    JR_pop(&jtry6);
                    } else {
                    Throwable jcaught6 = jtry6.exception;
                    if (JR_isA(jcaught6, class(Exception))) {
                    Exception e = (Exception)jcaught6;
                    jtemp11 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLLOGGINGERROR)) {
                        jtemp12 = this.getDatabaseConnectionInfoInterface();
                        this.logUtil.put(JR_concat(JR_ofString(this.LOAD_JDBC_DRIVER_FAILED_LABEL), JR_ofString(((JString)((void * (*)(void *))JR_method(jtemp12, "getJdbcDriver"))(jtemp12)))), this, this.METHOD_INITIALIZE, e);
                    }
                    }
                    else jrethrow6 = jcaught6;
                    }
                    if (jrethrow6 != null) JR_throw(jrethrow6);
                }
            }
            this.createConnection();
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception se = (Exception)jcaught5;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLLOGGINGERROR)) {
                this.logUtil.put(this.SQL_CONNECTION_FAILED, this, this.METHOD_INITIALIZE, se);
            }
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JObject getDatabaseConnectionInfoInterface()
   {
        return this.databaseConnectionInfoInterface;
   }
   virtual void setDatabaseConnectionInfoInterface(DbConnectionInfo databaseConnectionInfoInterface)
   {
        this.databaseConnectionInfoInterface = databaseConnectionInfoInterface;
   }
};


void AbSqlBasic_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


