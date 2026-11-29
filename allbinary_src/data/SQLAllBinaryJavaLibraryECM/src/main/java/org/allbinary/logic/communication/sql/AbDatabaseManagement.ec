/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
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
import "AbSqlBean"
import "LogUtil"
import "CommonStrings"
import "StringMaker"
import "DbConnectionInfo"
import "DatabaseConnectionInfoInterface"
import "InetAddress"

public class AbDatabaseManagement : AbSqlBean
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   StringMaker sqlCommandLog;
   JString GRANT_ALL;
   JString DOT_STAR;
   JString TO;
   JString AT_LOCALHOST;
   JString IDENTIFIED_BY;
   JString WITH_GRANT_OPTION;
   JString FAILED;
   JString GET_HOST_NAME;
   JString METHOD_ADD_USER;
   JString METHOD_ADD_USERS;
   JString METHOD_ADD_DB;
   JString METHOD_ADD_DATABASES;
   JString METHOD_ADD_TABLES;
   JString UNABLE_TO_CREATE_USER;
   JString UNABLE_TO_CREATE_DATABASE;
   JString UNABLE_TO_CREATE_TABLES;
   JString ADD_TABLES_RESULTS_LABEL;

   void jfields_AbDatabaseManagement()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.sqlCommandLog = (StringMaker { }).jinit_StringMaker_0();
    this.GRANT_ALL = JR_lit("GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ");
    this.DOT_STAR = JR_lit(".*");
    this.TO = JR_lit(" TO ");
    this.AT_LOCALHOST = JR_lit("@localhost");
    this.IDENTIFIED_BY = JR_lit(" IDENTIFIED BY '");
    this.WITH_GRANT_OPTION = JR_lit("' WITH GRANT OPTION");
    this.FAILED = JR_lit("Failed");
    this.GET_HOST_NAME = JR_lit("getHostName()");
    this.METHOD_ADD_USER = JR_lit("addUser()");
    this.METHOD_ADD_USERS = JR_lit("addUsers()");
    this.METHOD_ADD_DB = JR_lit("addDb()");
    this.METHOD_ADD_DATABASES = JR_lit("addDatabases()");
    this.METHOD_ADD_TABLES = JR_lit("addTables()");
    this.UNABLE_TO_CREATE_USER = JR_lit("Unable to Create User: ");
    this.UNABLE_TO_CREATE_DATABASE = JR_lit("Unable to Create Database: ");
    this.UNABLE_TO_CREATE_TABLES = JR_lit("Unable to Create Tables");
    this.ADD_TABLES_RESULTS_LABEL = JR_lit("Add Table Results: ");
   }
   AbDatabaseManagement jinit_AbDatabaseManagement_1_DatabaseConnectionInfoInterface(JObject databaseConnectionInfoInterface)
   {
      {
        jinit_AbSqlBean_1(((DbConnectionInfo)(databaseConnectionInfoInterface)));
        jfields_AbDatabaseManagement();
      }
      return this;
   }
   AbDatabaseManagement jinit_AbDatabaseManagement_1_DbConnectionInfo(DbConnectionInfo connectionInfo)
   {
      {
        jinit_AbSqlBean_1(connectionInfo);
        jfields_AbDatabaseManagement();
      }
      return this;
   }
   JString getHostName()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            InetAddress addr;
            addr = InetAddress_getLocalHost();
            { JString jreturnValue = addr.getHostName(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.FAILED, this, this.GET_HOST_NAME, e);
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual bool addDbUser_4(JString hostName, JString db, JString userName, JString password)
   {
        StringMaker stringBuffer;
        JString sqlStatement;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.GRANT_ALL);
        stringBuffer.append(db);
        stringBuffer.append(this.DOT_STAR);
        stringBuffer.append(this.TO);
        stringBuffer.append(userName);
        stringBuffer.append(hostName);
        stringBuffer.append(this.IDENTIFIED_BY);
        stringBuffer.append(password);
        stringBuffer.append(this.WITH_GRANT_OPTION);
        sqlStatement = stringBuffer.toString();
        this.sqlCommandLog.append(sqlStatement);
        this.sqlCommandLog.append(this.commonSeps.NEW_LINE);
        AbSqlBean::executeSQLStatement(sqlStatement);
        return true;
   }
   virtual bool addDbUser_3(JString db, JString userName, JString password)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString hostName;
            this.addDbUser_4(this.AT_LOCALHOST, db, userName, password);
            hostName = this.getHostName();
            if (hostName != null) {
                this.addDbUser_4(hostName, db, userName, password);
            }
            { bool jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(JR_concat(JR_ofString(this.UNABLE_TO_CREATE_USER), JR_ofString(userName)), this, this.METHOD_ADD_USER, e);
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Boolean addDb(JString db)
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString sqlStatement;
            sqlStatement = JR_concat(JR_ofString(this.sqlStrings.CREATE_DATABASE), JR_ofString(db));
            this.sqlCommandLog.append(sqlStatement);
            this.sqlCommandLog.append(this.commonSeps.NEW_LINE);
            AbSqlBean::executeSQLStatement(sqlStatement);
            { Boolean jreturnValue = true; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(JR_concat(JR_ofString(this.UNABLE_TO_CREATE_DATABASE), JR_ofString(db)), this, this.METHOD_ADD_DB, e);
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void AbDatabaseManagement_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


