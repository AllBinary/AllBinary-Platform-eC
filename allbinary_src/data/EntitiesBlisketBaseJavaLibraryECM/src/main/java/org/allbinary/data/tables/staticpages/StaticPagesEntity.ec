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
// package org.allbinary.data.tables.staticpages
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "StaticPagesEntityInterface"
import "LogUtil"
import "BasicItemData"
import "StaticPagesDbInitInfo"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayList"
import "StdUtil"
import "HashMap"
import "StoreFrontData"
import "SearchData"
import "StringMaker"
import "CommonSeps"

public class StaticPagesEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   JString TABLENAME;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "StaticPagesEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_StaticPagesEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
    this.TABLENAME = JR_lit("staticpages");
   }
   StaticPagesEntity jinit_StaticPagesEntity_0()
   {
      {
        jinit_AbSqlBean_1((StaticPagesDbInitInfo { }).jinit_StaticPagesDbInitInfo_0());
        jfields_StaticPagesEntity();
        this.setTableName(this.TABLENAME);
      }
      return this;
   }
   virtual void insert(BasicArrayList values)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbSqlBean::insert(values);
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.INSERT);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.INSERT, e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString getFile(JString store, JString keywords)
   {
      StdUtil jtemp3;
      StoreFrontData jtemp4;
        HashMap whereHashMap;
        JString file;
        jtemp3 = StdUtil_getInstance();
        whereHashMap = jtemp3.createHashMap();
        jtemp4 = StoreFrontData_getInstance();
        whereHashMap.put(jtemp4.NAME, store);
        whereHashMap.put(this.basicItemData.KEYWORDS, keywords);
        file = AbSqlBean::getField_2(whereHashMap, (SearchData_jclinit(), SearchData_PAGE));
        return file;
   }
   virtual void delete_(JString keywords)
   {
        AbSqlBean::deleteWhere_2(this.basicItemData.KEYWORDS, keywords);
   }
   virtual JString dropTable()
   {
        JString returnStr;
        returnStr = AbSqlBean::dropTable();
        return returnStr;
   }
   virtual void update(HashMap updatedValues)
   {
        AbSqlBean::updateWhere_3(this.basicItemData.KEYWORDS, ((JString)(updatedValues.get_(this.basicItemData.KEYWORDS))), updatedValues);
   }
   virtual JString createTableStatement()
   {
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      StoreFrontData jtemp18;
      StoreFrontData jtemp19;
      CommonSeps jtemp20;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp17 = stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        jtemp18 = StoreFrontData_getInstance();
        jtemp16 = jtemp17.append(this.TABLENAME);
        jtemp15 = jtemp16.append(this.sqlStrings.START);
        jtemp14 = jtemp15.append(jtemp18.NAME);
        jtemp13 = jtemp14.append(this.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL);
        jtemp12 = jtemp13.append(this.basicItemData.KEYWORDS);
        jtemp11 = jtemp12.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp10 = jtemp11.append((SearchData_jclinit(), SearchData_PAGE));
        jtemp19 = StoreFrontData_getInstance();
        jtemp9 = jtemp10.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp20 = CommonSeps_getInstance();
        jtemp8 = jtemp9.append(this.sqlStrings.PRIMARY_KEY);
        jtemp7 = jtemp8.append(jtemp19.NAME);
        jtemp6 = jtemp7.append(jtemp20.COMMA_SEP);
        jtemp5 = jtemp6.append(this.basicItemData.KEYWORDS);
        jtemp5.append(this.sqlStrings.END);
        return stringBuffer.toString();
   }
   virtual JString createTable()
   {
        return AbSqlBean::createTable(this.createTableStatement());
   }
};


void StaticPagesEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


