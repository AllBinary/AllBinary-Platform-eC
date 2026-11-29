/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.data.tables.generator
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "IdGeneratorEntityInterface"
import "LogUtil"
import "UserDbInitInfo"
import "StringMaker"
import "StdUtil"
import "HashMap"
import "BasicArrayList"

public class IdGeneratorEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;
   JString tableData;
   JString NAME;
   JString VALUE;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "IdGeneratorEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_IdGeneratorEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("idgenerator");
    this.NAME = JR_lit("NAME");
    this.VALUE = JR_lit("VALUE");
   }
   IdGeneratorEntity jinit_IdGeneratorEntity_0()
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
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_IdGeneratorEntity();
        jtemp11 = (StringMaker { }).jinit_StringMaker_0();
        jtemp10 = jtemp11.append(this.sqlStrings.CREATE_TABLE);
        jtemp9 = jtemp10.append(this.tableName);
        jtemp8 = jtemp9.append(this.sqlStrings.START);
        jtemp7 = jtemp8.append(this.NAME);
        jtemp6 = jtemp7.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp5 = jtemp6.append(this.VALUE);
        jtemp4 = jtemp5.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp3 = jtemp4.append(this.sqlStrings.PRIMARY_KEY);
        jtemp2 = jtemp3.append(this.NAME);
        jtemp1 = jtemp2.append(this.sqlStrings.END);
        this.tableData = jtemp1.toString();
        AbSqlBean::setTableName(this.tableName);
      }
      return this;
   }
   virtual Long get_(JString name)
   {
      StdUtil jtemp12;
        HashMap keysAndValues;
        HashMap hashMap;
        JString value;
        jtemp12 = StdUtil_getInstance();
        keysAndValues = jtemp12.createHashMap();
        keysAndValues.put(this.NAME, name);
        hashMap = AbSqlBean::getRow(keysAndValues);
        if ((((JString)(hashMap.get_(this.NAME)))).compareTo(name) != 0) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("results do not match")));
        }
        value = ((JString)(hashMap.get_(this.VALUE)));
        return Long_parseLong_1(value);
   }
   virtual void insert(BasicArrayList values)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbSqlBean::insert(values);
            this.logUtil.putF(this.commonStrings.SUCCESS, this, this.INSERT);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.FAILURE, this, this.INSERT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void delete_(JString value)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            AbSqlBean::deleteWhere_2(this.NAME, value);
            this.logUtil.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void update_2(JString name, Long value)
   {
      StdUtil jtemp13;
        HashMap map;
        jtemp13 = StdUtil_getInstance();
        map = jtemp13.createHashMap();
        map.put(this.NAME, name);
        map.put(this.VALUE, value.toString());
        this.update(map);
   }
   virtual void update(HashMap hashMap)
   {
        AbSqlBean::updateWhere_3(this.NAME, ((JString)(hashMap.get_(this.NAME))), hashMap);
   }
   virtual JString createTable()
   {
        JString returnStr;
        returnStr = AbSqlBean::createTable(this.tableData);
        return returnStr;
   }
   virtual JString dropTable()
   {
        return AbSqlBean::dropTable();
   }
   virtual void deleteWhere_2(JString key, JString value)
   {
        AbSqlBean::deleteWhere_2(key, value);
   }
};


void IdGeneratorEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


