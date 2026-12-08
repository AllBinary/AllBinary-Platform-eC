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
import "AbSqlRow"
import "LogUtil"
import "DbConnectionInfo"
import "StringMaker"
import "ResultSet"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Set"
import "HashMap"
import "GLOBALS2"

public class AbSqlBean : AbSqlRow
{
public:
   LogUtil logUtil;
   JString METHOD_GET_FIELD;
   JString METHOD_IS_SUBSET_OF_ENTRY;

   void jfields_AbSqlBean()
   {
    this.logUtil = LogUtil_getInstance();
    this.METHOD_GET_FIELD = JR_lit("getField");
    this.METHOD_IS_SUBSET_OF_ENTRY = JR_lit("isSubsetOfEntry");
   }
   AbSqlBean jinit_AbSqlBean_1(DbConnectionInfo databaseConnectionInfoInterface)
   {
      {
        jinit_AbSqlRow_1(databaseConnectionInfoInterface);
        jfields_AbSqlBean();
      }
      return this;
   }
   virtual JString getField_3(JString key, JString value, JString requestedField)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        StringMaker stringBuffer;
        JString sqlStatement;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.SELECT);
        stringBuffer.append(requestedField);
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
            JString field;
            ResultSet rset;
            field = this.stringUtil.EMPTY_STRING;
            rset = this.executeSQLStatement(sqlStatement);
            while (rset.next()) {
                field = rset.getString(requestedField);
                jtemp1 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SQLLOGGING)) {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append(this.sqlStrings.SQL_STATEMENT_LABEL);
                    stringBuffer.append(sqlStatement);
                    stringBuffer.append(this.sqlStrings.FIELD_VALUE);
                    stringBuffer.append(field);
                    this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_GET_FIELD);
                }
                { JString jreturnValue = field; JR_pop(&jtry1); return jreturnValue; }
            }
            { JString jreturnValue = null; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_concat(JR_ofObject(this.FAILED_SQL_STATEMENT), JR_ofString(sqlStatement)), this, this.METHOD_GET_FIELD, e);
            }
            return JR_concat(JR_ofObject(this.FAILED_SQL_STATEMENT), JR_ofString(sqlStatement));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString getField_2(HashMap keysAndValues, JString requestedField)
   {
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.SELECT);
        stringBuffer.append(requestedField);
        stringBuffer.append(this.sqlStrings.FROM);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.WHERE);
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString field;
            JObject set_;
            JObject * keyArray;
            int size;
            JString key;
            JString value;
            JString sqlStatement;
            ResultSet rset;
            field = this.stringUtil.EMPTY_STRING;
            set_ = keysAndValues.keySet();
            keyArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
            size = JR_len(keyArray);
            key = null;
            value = null;
            { int i; for (i = 0; i < size; i++) {
                key = ((JString)(keyArray[i]));
                value = JString_copy(((JString)(keysAndValues.get_(key))));
                stringBuffer.append(key);
                stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append(value);
                stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
                if (i < size - 1) {
                    stringBuffer.append(this.sqlStrings.AND);
                }
            } }
            sqlStatement = stringBuffer.toString();
            rset = this.executeSQLStatement(sqlStatement);
            while (rset.next()) {
                field = rset.getString(requestedField);
                jtemp3 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLLOGGING)) {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append(this.sqlStrings.SQL_STATEMENT_LABEL);
                    stringBuffer.append(sqlStatement);
                    stringBuffer.append(this.sqlStrings.FIELD_VALUE);
                    stringBuffer.append(field);
                    this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_GET_FIELD);
                }
                { JString jreturnValue = field; JR_pop(&jtry2); return jreturnValue; }
            }
            { JString jreturnValue = null; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString sqlStatement;
            sqlStatement = stringBuffer.toString();
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_concat(JR_ofObject(this.FAILED_SQL_STATEMENT), JR_ofString(sqlStatement)), this, this.METHOD_GET_FIELD, e);
            }
            return JR_concat(JR_ofObject(this.FAILED_SQL_STATEMENT), JR_ofString(sqlStatement));
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString isSubsetOfEntry(JString key, JString value, HashMap columnsAndValues)
   {
      JObject jtemp6;
      JObject jtemp8;
      LogConfigTypeFactory jtemp10;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.SELECT);
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject * keyArray;
            int size;
            JString sqlStatement;
            ResultSet rset;
            JString columnName;
            JString field;
            
            keyArray = ((JObject *)((void * (*)(void *))JR_method(columnsAndValues.keySet(), "toArray"))(columnsAndValues.keySet()));
            size = JR_len(keyArray);
            stringBuffer.append(this.commonSeps.SPACE);
            stringBuffer.append(key);
            { int i; for (i = 0; i < size; i++) {
                stringBuffer.append(this.commonSeps.SPACE);
                jtemp6 = keyArray[i];
                stringBuffer.append(jtemp6.toString());
            } }
            stringBuffer.append(this.sqlStrings.FROM);
            stringBuffer.append(this.getTableName());
            stringBuffer.append(this.sqlStrings.WHERE);
            stringBuffer.append(key);
            stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
            stringBuffer.append(value);
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
            sqlStatement = stringBuffer.toString();
            rset = this.executeSQLStatement(sqlStatement);
            columnName = null;
            field = null;
            while (rset.next()) {
                JObject * keyArray2;
                int size2;
                
                keyArray2 = ((JObject *)((void * (*)(void *))JR_method(columnsAndValues.keySet(), "toArray"))(columnsAndValues.keySet()));
                size2 = JR_len(keyArray2);
                { int i; for (i = 0; i < size2; i++) {
                    jtemp8 = keyArray2[i];
                    columnName = jtemp8.toString();
                    
                    field = rset.getObject(columnName).toString();
                    if (field.compareTo(((JString)(columnsAndValues.get_(columnName)))) != 0) {
                        { JString jreturnValue = (GLOBALS2_jclinit(), GLOBALS2_NOTASUBSET); JR_pop(&jtry3); return jreturnValue; }
                    }
                } }
            }
            if (rset.getRow() != 1) {
                { JString jreturnValue = (GLOBALS2_jclinit(), GLOBALS2_NOTASUBSET); JR_pop(&jtry3); return jreturnValue; }
            } else {
                { JString jreturnValue = (GLOBALS2_jclinit(), GLOBALS2_ISASUBSET); JR_pop(&jtry3); return jreturnValue; }
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString sqlStatement;
            sqlStatement = stringBuffer.toString();
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_concat(JR_ofObject(this.FAILED_SQL_STATEMENT), JR_ofString(sqlStatement)), this, this.METHOD_IS_SUBSET_OF_ENTRY, e);
            }
            return JR_concat(JR_ofObject(this.FAILED_SQL_STATEMENT), JR_ofString(sqlStatement));
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void AbSqlBean_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


