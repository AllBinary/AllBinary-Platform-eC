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
import "InitSql"
import "UserDbInitInfo"
import "StringMaker"
import "InitInfo"
import "StdUtil"
import "HashMap"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "PreLogUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "AbPathData"

public class InitInfoEntity : InitSql
{
public:
   JString NAME;
   JString NOTHING;
   JString tableName;
   JString tableData;
   JString NOT_IN_DB;
   JString METHOD_GET;
   JString METHOD_IS;
   JString METHOD_ADD;
   JString CREATED_SUCCESS;
   JString FAILED_TO_CREATE;

   void jfields_InitInfoEntity()
   {
    this.NAME = JR_lit("InitInfoEntity");
    this.NOTHING = JR_lit("NOTHING");
    this.tableName = JR_lit("initdata");
    this.NOT_IN_DB = JR_lit("Not In DB");
    this.METHOD_GET = JR_lit("get()");
    this.METHOD_IS = JR_lit("is()");
    this.METHOD_ADD = JR_lit("add()");
    this.CREATED_SUCCESS = JR_lit(" Created Successfully");
    this.FAILED_TO_CREATE = JR_lit("Failed to create ");
   }
   InitInfoEntity jinit_InitInfoEntity_0()
   {
      InitInfo jtemp1;
      InitInfo jtemp2;
      InitInfo jtemp3;
      {
        StringMaker stringBuffer;
        jinit_InitSql_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_InitInfoEntity();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append(this.tableName);
        stringBuffer.append(this.sqlStrings.START);
        stringBuffer.append(this.NOTHING);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp1 = InitInfo_getInstance();
        stringBuffer.append(jtemp1.TESTING);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp2 = InitInfo_getInstance();
        stringBuffer.append(jtemp2.TESTHTMLPATH);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp3 = InitInfo_getInstance();
        stringBuffer.append(jtemp3.MAINPATH);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append(this.NOTHING);
        stringBuffer.append(this.sqlStrings.END);
        this.tableData = stringBuffer.toString();
        this.setTable(this.tableName);
      }
      return this;
   }
   virtual bool get_()
   {
      StdUtil jtemp4;
      LogConfigTypeFactory jtemp5;
      InitInfo jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HashMap keyAndValue;
            HashMap hashMap;
            jtemp4 = StdUtil_getInstance();
            keyAndValue = jtemp4.createHashMap();
            keyAndValue.put(this.NOTHING, this.NOTHING);
            hashMap = this.getRow(keyAndValue);
            if (hashMap != null) {
                jtemp6 = InitInfo_getInstance();
                jtemp6.set__1(hashMap);
                { bool jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            } else {
                jtemp5 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.PRELOADER)) {
                    PreLogUtil_put(this.NOT_IN_DB, this.NAME, this.METHOD_GET);
                }
                { bool jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.PRELOADERERROR)) {
                PreLogUtil_putOE(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_GET, e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual bool is()
   {
      StdUtil jtemp8;
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            HashMap keyAndValue;
            HashMap hashMap;
            jtemp8 = StdUtil_getInstance();
            keyAndValue = jtemp8.createHashMap();
            keyAndValue.put(this.NOTHING, this.NOTHING);
            hashMap = this.getRow(keyAndValue);
            if (hashMap != null) {
                { bool jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            } else {
                jtemp9 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.PRELOADER)) {
                    PreLogUtil_put(this.NOT_IN_DB, this.NAME, this.METHOD_IS);
                }
                { bool jreturnValue = false; JR_pop(&jtry2); return jreturnValue; }
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.PRELOADERERROR)) {
                PreLogUtil_putOE(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_IS, e);
            }
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void update()
   {
      InitInfo jtemp11;
        jtemp11 = InitInfo_getInstance();
        this.updateWhere(this.NOTHING, this.NOTHING, jtemp11.toHashMap());
   }
   virtual void add()
   {
      InitInfo jtemp12;
      InitInfo jtemp13;
      InitInfo jtemp14;
      LogConfigTypeFactory jtemp15;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            BasicArrayList values;
            values = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            values.add(this.NOTHING);
            jtemp12 = InitInfo_getInstance();
            values.add(jtemp12.getTesting());
            jtemp13 = InitInfo_getInstance();
            values.add(jtemp13.getTestHtmlPath());
            jtemp14 = InitInfo_getInstance();
            values.add(jtemp14.getMainPath());
            this.insert(values);
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.PRELOADERERROR)) {
                PreLogUtil_putOE(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_ADD, e);
            }
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString createTable_0()
   {
      AbPathData jtemp16;
        if (InitSql::createTable(this.tableData)) {
            return JR_concat(JR_ofString(this.tableName), JR_ofString(this.CREATED_SUCCESS));
        } else {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(this.FAILED_TO_CREATE);
            stringBuffer.append(this.tableData);
            jtemp16 = AbPathData_getInstance();
            stringBuffer.append(jtemp16.EXTENSION_SEP);
            return stringBuffer.toString();
        }
   }
};


void InitInfoEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


