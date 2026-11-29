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
// package org.allbinary.data.tables.user.commerce.inventory.item.groups
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "BasicGroupItemsEntityInterface"
import "LogUtil"
import "BasicItemData"
import "InventoryDbInitInfo"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayList"
import "StringMaker"
import "BasicGroupItemData"
import "EntryData"
import "HashMap"

public class BasicGroupItemsEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BasicGroupItemsEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_BasicGroupItemsEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
    this.tableName = JR_lit("basicgroupeditems");
   }
   BasicGroupItemsEntity jinit_BasicGroupItemsEntity_0()
   {
      {
        jinit_AbSqlBean_1((InventoryDbInitInfo { }).jinit_InventoryDbInitInfo_0());
        jfields_BasicGroupItemsEntity();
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
      StringMaker jtemp26;
      StringMaker jtemp27;
      StringMaker jtemp28;
      StringMaker jtemp29;
      StringMaker jtemp30;
      StringMaker jtemp31;
      StringMaker jtemp32;
      StringMaker jtemp33;
      StringMaker jtemp34;
      StringMaker jtemp35;
      EntryData jtemp36;
      EntryData jtemp37;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp35 = stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        jtemp34 = jtemp35.append(this.tableName);
        jtemp33 = jtemp34.append(this.sqlStrings.START);
        jtemp32 = jtemp33.append(this.basicItemData.ID);
        jtemp31 = jtemp32.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp30 = jtemp31.append((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_ONE));
        jtemp29 = jtemp30.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp28 = jtemp29.append((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_TWO));
        jtemp27 = jtemp28.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp26 = jtemp27.append((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_THREE));
        jtemp25 = jtemp26.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp24 = jtemp25.append((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_FOUR));
        jtemp23 = jtemp24.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp22 = jtemp23.append((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_FIVE));
        jtemp21 = jtemp22.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp20 = jtemp21.append((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_SIX));
        jtemp19 = jtemp20.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp18 = jtemp19.append((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_SEVEN));
        jtemp17 = jtemp18.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp16 = jtemp17.append((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_EIGHT));
        jtemp15 = jtemp16.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp14 = jtemp15.append((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_NINE));
        jtemp13 = jtemp14.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp36 = EntryData_getInstance();
        jtemp12 = jtemp13.append((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_TEN));
        jtemp11 = jtemp12.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp37 = EntryData_getInstance();
        jtemp10 = jtemp11.append(jtemp36.TIMECREATED);
        jtemp9 = jtemp10.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp8 = jtemp9.append(jtemp37.LASTMODIFIED);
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


void BasicGroupItemsEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


