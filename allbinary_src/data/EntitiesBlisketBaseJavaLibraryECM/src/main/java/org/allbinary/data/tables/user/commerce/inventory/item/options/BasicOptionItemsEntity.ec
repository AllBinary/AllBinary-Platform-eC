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
// package org.allbinary.data.tables.user.commerce.inventory.item.options
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "BasicOptionItemsEntityInterface"
import "LogUtil"
import "BasicItemData"
import "InventoryDbInitInfo"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayList"
import "StringMaker"
import "BasicOptionItemData"
import "EntryData"
import "HashMap"

public class BasicOptionItemsEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BasicOptionItemsEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_BasicOptionItemsEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
    this.tableName = JR_lit("basicoptionitems");
   }
   BasicOptionItemsEntity jinit_BasicOptionItemsEntity_0()
   {
      {
        jinit_AbSqlBean_1((InventoryDbInitInfo { }).jinit_InventoryDbInitInfo_0());
        jfields_BasicOptionItemsEntity();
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
      StringMaker jtemp36;
      StringMaker jtemp37;
      StringMaker jtemp38;
      StringMaker jtemp39;
      StringMaker jtemp40;
      StringMaker jtemp41;
      StringMaker jtemp42;
      StringMaker jtemp43;
      StringMaker jtemp44;
      StringMaker jtemp45;
      StringMaker jtemp46;
      StringMaker jtemp47;
      StringMaker jtemp48;
      StringMaker jtemp49;
      StringMaker jtemp50;
      StringMaker jtemp51;
      StringMaker jtemp52;
      StringMaker jtemp53;
      StringMaker jtemp54;
      StringMaker jtemp55;
      EntryData jtemp56;
      EntryData jtemp57;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp8 = stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        jtemp7 = jtemp8.append(this.tableName);
        jtemp6 = jtemp7.append(this.sqlStrings.START);
        jtemp5 = jtemp6.append(this.basicItemData.ID);
        jtemp5.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp13 = stringBuffer.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_TITLE));
        jtemp12 = jtemp13.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp11 = jtemp12.append((BasicOptionItemData_jclinit(), BasicOptionItemData_DEFAULT_OPTION_ITEM));
        jtemp10 = jtemp11.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp9 = jtemp10.append((BasicOptionItemData_jclinit(), BasicOptionItemData_DEFAULT_OPTION_VALUE));
        jtemp9.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp55 = stringBuffer.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_ONE_ITEM));
        jtemp54 = jtemp55.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp53 = jtemp54.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_ONE_VALUE));
        jtemp52 = jtemp53.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp51 = jtemp52.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_TWO_ITEM));
        jtemp50 = jtemp51.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp49 = jtemp50.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_TWO_VALUE));
        jtemp48 = jtemp49.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp47 = jtemp48.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_THREE_ITEM));
        jtemp46 = jtemp47.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp45 = jtemp46.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_THREE_VALUE));
        jtemp44 = jtemp45.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp43 = jtemp44.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_FOUR_ITEM));
        jtemp42 = jtemp43.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp41 = jtemp42.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_FOUR_VALUE));
        jtemp40 = jtemp41.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp39 = jtemp40.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_FIVE_ITEM));
        jtemp38 = jtemp39.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp37 = jtemp38.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_FIVE_VALUE));
        jtemp36 = jtemp37.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp35 = jtemp36.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_SIX_ITEM));
        jtemp34 = jtemp35.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp33 = jtemp34.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_SIX_VALUE));
        jtemp32 = jtemp33.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp31 = jtemp32.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_SEVEN_ITEM));
        jtemp30 = jtemp31.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp29 = jtemp30.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_SEVEN_VALUE));
        jtemp28 = jtemp29.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp27 = jtemp28.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_EIGHT_ITEM));
        jtemp26 = jtemp27.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp25 = jtemp26.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_EIGHT_VALUE));
        jtemp24 = jtemp25.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp23 = jtemp24.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_NINE_ITEM));
        jtemp22 = jtemp23.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp56 = EntryData_getInstance();
        jtemp21 = jtemp22.append((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_NINE_VALUE));
        jtemp20 = jtemp21.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp57 = EntryData_getInstance();
        jtemp19 = jtemp20.append(jtemp56.TIMECREATED);
        jtemp18 = jtemp19.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp17 = jtemp18.append(jtemp57.LASTMODIFIED);
        jtemp16 = jtemp17.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp15 = jtemp16.append(this.sqlStrings.PRIMARY_KEY);
        jtemp14 = jtemp15.append(this.basicItemData.ID);
        jtemp14.append(this.sqlStrings.END);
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


void BasicOptionItemsEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


