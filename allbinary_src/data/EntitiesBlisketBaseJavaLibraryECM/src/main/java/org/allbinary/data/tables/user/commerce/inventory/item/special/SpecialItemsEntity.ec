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
// package org.allbinary.data.tables.user.commerce.inventory.item.special
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "SpecialItemsEntityInterface"
import "LogUtil"
import "BasicItemData"
import "InventoryDbInitInfo"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayList"
import "StringMaker"
import "EntryData"
import "SpecialItemData"
import "HashMap"

public class SpecialItemsEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "SpecialItemsEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_SpecialItemsEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
    this.tableName = JR_lit("specialitems");
   }
   SpecialItemsEntity jinit_SpecialItemsEntity_0()
   {
      {
        jinit_AbSqlBean_1((InventoryDbInitInfo { }).jinit_InventoryDbInitInfo_0());
        jfields_SpecialItemsEntity();
        this.setTableName(this.tableName);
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
   virtual void delete_(JString value)
   {
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            AbSqlBean::deleteWhere_2(this.basicItemData.ID, value);
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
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
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
      StringMaker jtemp22;
      StringMaker jtemp23;
      StringMaker jtemp24;
      StringMaker jtemp25;
      EntryData jtemp26;
      EntryData jtemp27;
      EntryData jtemp28;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp25 = stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        jtemp24 = jtemp25.append(this.tableName);
        jtemp23 = jtemp24.append(this.sqlStrings.START);
        jtemp22 = jtemp23.append(this.basicItemData.ID);
        jtemp21 = jtemp22.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp26 = EntryData_getInstance();
        jtemp20 = jtemp21.append(this.basicItemData.NUMBER);
        jtemp19 = jtemp20.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp18 = jtemp19.append(jtemp26.ENABLE);
        jtemp17 = jtemp18.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp16 = jtemp17.append((SpecialItemData_jclinit(), SpecialItemData_START_TIME));
        jtemp15 = jtemp16.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp14 = jtemp15.append((SpecialItemData_jclinit(), SpecialItemData_END_TIME));
        jtemp13 = jtemp14.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp27 = EntryData_getInstance();
        jtemp12 = jtemp13.append(this.basicItemData.PRICE);
        jtemp11 = jtemp12.append(JR_lit(" DECIMAL (11,2) NOT NULL,"));
        jtemp28 = EntryData_getInstance();
        jtemp10 = jtemp11.append(jtemp27.TIMECREATED);
        jtemp9 = jtemp10.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp8 = jtemp9.append(jtemp28.LASTMODIFIED);
        jtemp7 = jtemp8.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp6 = jtemp7.append(this.sqlStrings.PRIMARY_KEY);
        jtemp5 = jtemp6.append(this.basicItemData.ID);
        jtemp5.append(this.sqlStrings.END);
        return stringBuffer.toString();
   }
   virtual JString createTable()
   {
        return AbSqlBean::createTable(this.createTableStatement());
   }
   virtual void update(HashMap updatedValues)
   {
        AbSqlBean::updateWhere_3(this.basicItemData.ID, ((JString)(updatedValues.get_(this.basicItemData.ID))), updatedValues);
   }
   virtual JString dropTable()
   {
        return AbSqlBean::dropTable();
   }
};


void SpecialItemsEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


