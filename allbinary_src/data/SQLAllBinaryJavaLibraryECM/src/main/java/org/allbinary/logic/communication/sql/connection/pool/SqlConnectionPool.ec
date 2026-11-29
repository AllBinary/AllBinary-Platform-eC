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
// package org.allbinary.logic.communication.sql.connection.pool
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "StdUtil"
import "HashMap"
import "BasicArrayList"
import "StringMaker"
import "Connection"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "DriverManager"
import "BasicArrayListD"
import "SQLException"

public class SqlConnectionPool : JObject
{
public:
   LogUtil logUtil;
   StdUtil stdUtil;
   HashMap connectionHashMap;
   JString FIRST_NEW_CONNECTION_CREATED;
   JString FIRST;
   JString NEW_CONNECTION_FOR;
   JString CREATED;
   JString NUMBER_OF_SQL_CONNECTIONS_FOR;
   JString NUMBER_OF_SQL_CONNECTION_VECTORS;
   JString IS;
   JString CONNECTION_ALLREADY_CLOSED;
   JString METHOD_GET;
   JString METHOD_ADD;

   void jfields_SqlConnectionPool()
   {
    this.logUtil = LogUtil_getInstance();
    this.stdUtil = StdUtil_getInstance();
    this.connectionHashMap = null;
    this.FIRST_NEW_CONNECTION_CREATED = JR_lit("First New Connection Created: ");
    this.FIRST = JR_lit("First ");
    this.NEW_CONNECTION_FOR = JR_lit("New Connection For ");
    this.CREATED = JR_lit(" Created");
    this.NUMBER_OF_SQL_CONNECTIONS_FOR = JR_lit("Number Of Sql Connections for: ");
    this.NUMBER_OF_SQL_CONNECTION_VECTORS = JR_lit("Number Of Sql Connection Vectors: ");
    this.IS = JR_lit(" is ");
    this.CONNECTION_ALLREADY_CLOSED = JR_lit("Connection AllReady Closed");
    this.METHOD_GET = JR_lit("get()");
    this.METHOD_ADD = JR_lit("add()");
   }
   SqlConnectionPool jinit_SqlConnectionPool_0()
   {
      jinit_JObject_0();
      jfields_SqlConnectionPool();
      {
      }
      return this;
   }
   virtual JObject get_(JString url)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
        if (this.connectionHashMap == null) {
            this.connectionHashMap = this.stdUtil.createHashMap();
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLLOGGINGPOOL)) {
                this.logUtil.putF(JR_concat(JR_ofString(this.FIRST_NEW_CONNECTION_CREATED), JR_ofString(url)), this, this.METHOD_GET);
            }
            return DriverManager_getConnection(url);
        } else {
            BasicArrayList connectionVector;
            connectionVector = ((BasicArrayList)(this.connectionHashMap.get_(url)));
            if (connectionVector == null) {
                connectionVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
                jtemp7 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLLOGGINGPOOL)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(this.FIRST);
                    stringBuffer.append(this.NEW_CONNECTION_FOR);
                    stringBuffer.append(url);
                    stringBuffer.append(this.CREATED);
                    this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_GET);
                }
                return DriverManager_getConnection(url);
            } else if (connectionVector.size() == 0) {
                jtemp2 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGINGPOOL)) {
                    jtemp6 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp5 = jtemp6.append(this.NEW_CONNECTION_FOR);
                    jtemp4 = jtemp5.append(url);
                    jtemp3 = jtemp4.append(this.CREATED);
                    this.logUtil.putF(jtemp3.toString(), this, this.METHOD_GET);
                }
                return DriverManager_getConnection(url);
            } else {
                StringMaker stringBuffer;
                int size;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                size = connectionVector.size();
                { int i; for (i = 0; i < size; i++) {
                    JObject sqlConnection;
                    sqlConnection = ((JObject)(connectionVector.get_(i)));
                    if (!((void (*)(void *))JR_method(sqlConnection, "isClosed"))(sqlConnection)) {
                        connectionVector.remove(sqlConnection);
                        this.connectionHashMap.put(url, connectionVector);
                        jtemp1 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SQLLOGGINGPOOL)) {
                            stringBuffer.delete_(0, stringBuffer.length());
                            stringBuffer.append(this.NUMBER_OF_SQL_CONNECTIONS_FOR);
                            stringBuffer.append(url);
                            stringBuffer.append(this.IS);
                            stringBuffer.appendint(connectionVector.size());
                            this.logUtil.putF(JR_concat(JR_ofString(this.NUMBER_OF_SQL_CONNECTION_VECTORS), JR_ofInt(this.connectionHashMap.size())), this, this.METHOD_GET);
                            this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_GET);
                        }
                        return ((JObject)(sqlConnection));
                    }
                } }
            }
        }
        jtemp9 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLLOGGINGPOOL)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(this.NEW_CONNECTION_FOR);
            stringBuffer.append(url);
            stringBuffer.append(this.CREATED);
            this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_GET);
        }
        return DriverManager_getConnection(url);
   }
   virtual void add(JString url, JObject sqlConnection)
   {
      LogConfigTypeFactory jtemp10;
      LogConfigTypeFactory jtemp11;
        if (!((void (*)(void *))JR_method(sqlConnection, "isClosed"))(sqlConnection)) {
            BasicArrayList connectionVector;
            connectionVector = null;
            if (this.connectionHashMap == null) {
                this.connectionHashMap = this.stdUtil.createHashMap();
                connectionVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
                connectionVector.add(sqlConnection);
            } else {
                connectionVector = ((BasicArrayList)(this.connectionHashMap.get_(url)));
                if (connectionVector == null) {
                    connectionVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
                }
                connectionVector.add(sqlConnection);
                this.connectionHashMap.put(url, connectionVector);
            }
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLLOGGINGPOOL)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(this.NUMBER_OF_SQL_CONNECTIONS_FOR);
                stringBuffer.append(url);
                stringBuffer.append(this.IS);
                stringBuffer.appendint(connectionVector.size());
                this.logUtil.putF(JR_concat(JR_ofString(this.NUMBER_OF_SQL_CONNECTION_VECTORS), JR_ofInt(this.connectionHashMap.size())), this, this.METHOD_ADD);
                this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_ADD);
            }
        }
        jtemp11 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLLOGGINGPOOL)) {
            this.logUtil.putF(this.CONNECTION_ALLREADY_CLOSED, this, this.METHOD_ADD);
        }
   }
};

SqlConnectionPool SqlConnectionPool_instance;

void SqlConnectionPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SqlConnectionPool_instance = (SqlConnectionPool { }).jinit_SqlConnectionPool_0();
}

SqlConnectionPool SqlConnectionPool_getInstance()
{
        return (SqlConnectionPool_jclinit(), SqlConnectionPool_instance);
}


