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
// package org.allbinary.data.tables.user.commerce.inventory.item.downloads
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "DownloadItemsEntityInterface"
import "LogUtil"
import "BasicItemData"
import "InventoryDbInitInfo"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayList"
import "DownloadItemData"
import "HashMap"
import "BasicArrayListD"
import "StdUtil"
import "DownloadableItem"
import "StringMaker"
import "EntryData"

public class DownloadItemsEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DownloadItemsEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_DownloadItemsEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
    this.tableName = JR_lit("downloaditems");
   }
   DownloadItemsEntity jinit_DownloadItemsEntity_0()
   {
      {
        jinit_AbSqlBean_1((InventoryDbInitInfo { }).jinit_InventoryDbInitInfo_0());
        jfields_DownloadItemsEntity();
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
            AbSqlBean::deleteWhere_2((DownloadItemData_jclinit(), DownloadItemData_ID), value);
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
   virtual void update(HashMap updatedValues)
   {
        AbSqlBean::updateWhere_3((DownloadItemData_jclinit(), DownloadItemData_ID), ((JString)(updatedValues.get_((DownloadItemData_jclinit(), DownloadItemData_ID)))), updatedValues);
   }
   virtual BasicArrayList getForItem_1(JString id)
   {
      StdUtil jtemp5;
      LogConfigTypeFactory jtemp6;
        BasicArrayList returnVector;
        HashMap keysAndValues;
        BasicArrayList vector;
        int size;
        returnVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp5 = StdUtil_getInstance();
        keysAndValues = jtemp5.createHashMap();
        keysAndValues.put(this.basicItemData.ID, id);
        vector = AbSqlBean::getRows_1(keysAndValues);
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            HashMap hashMap;
            hashMap = ((HashMap)(vector.get_(index)));
            returnVector.add((DownloadableItem { }).jinit_DownloadableItem_1_HashMap(hashMap));
        } }
        jtemp6 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLLOGGING)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Found: ")), JR_ofInt(size)), this, JR_lit("getForItem"));
        }
        return returnVector;
   }
   virtual BasicArrayList getForItem_2(JString id, JString downloadItemId)
   {
      StdUtil jtemp7;
      LogConfigTypeFactory jtemp8;
        BasicArrayList returnVector;
        HashMap keysAndValues;
        BasicArrayList vector;
        int size;
        returnVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp7 = StdUtil_getInstance();
        keysAndValues = jtemp7.createHashMap();
        keysAndValues.put(this.basicItemData.ID, id);
        keysAndValues.put((DownloadItemData_jclinit(), DownloadItemData_ID), downloadItemId);
        vector = AbSqlBean::getRows_1(keysAndValues);
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            HashMap hashMap;
            hashMap = ((HashMap)(vector.get_(index)));
            returnVector.add((DownloadableItem { }).jinit_DownloadableItem_1_HashMap(hashMap));
        } }
        jtemp8 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLLOGGING)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Found: ")), JR_ofInt(size)), this, JR_lit("getForItem"));
        }
        return returnVector;
   }
   virtual JString createTableStatement()
   {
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
      EntryData jtemp29;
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
      EntryData jtemp44;
      EntryData jtemp45;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp28 = stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        jtemp27 = jtemp28.append(this.tableName);
        jtemp26 = jtemp27.append(this.sqlStrings.START);
        jtemp25 = jtemp26.append((DownloadItemData_jclinit(), DownloadItemData_ID));
        jtemp24 = jtemp25.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp29 = EntryData_getInstance();
        jtemp23 = jtemp24.append(this.basicItemData.ID);
        jtemp22 = jtemp23.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp21 = jtemp22.append(jtemp29.ENABLE);
        jtemp20 = jtemp21.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp19 = jtemp20.append((DownloadItemData_jclinit(), DownloadItemData_SPECIAL_NAME));
        jtemp18 = jtemp19.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp17 = jtemp18.append((DownloadItemData_jclinit(), DownloadItemData_VERSION));
        jtemp16 = jtemp17.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp15 = jtemp16.append((DownloadItemData_jclinit(), DownloadItemData_CHANGES));
        jtemp14 = jtemp15.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        jtemp13 = jtemp14.append((DownloadItemData_jclinit(), DownloadItemData_SYSTEM));
        jtemp12 = jtemp13.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp11 = jtemp12.append((DownloadItemData_jclinit(), DownloadItemData_PLATFORM));
        jtemp10 = jtemp11.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp9 = jtemp10.append((DownloadItemData_jclinit(), DownloadItemData_LICENSE_FILE));
        jtemp9.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp43 = stringBuffer.append((DownloadItemData_jclinit(), DownloadItemData_FILE_));
        jtemp42 = jtemp43.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp41 = jtemp42.append((DownloadItemData_jclinit(), DownloadItemData_SIZE));
        jtemp40 = jtemp41.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp39 = jtemp40.append((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME));
        jtemp38 = jtemp39.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp44 = EntryData_getInstance();
        jtemp37 = jtemp38.append((DownloadItemData_jclinit(), DownloadItemData_RETRIES));
        jtemp36 = jtemp37.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp45 = EntryData_getInstance();
        jtemp35 = jtemp36.append(jtemp44.TIMECREATED);
        jtemp34 = jtemp35.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp33 = jtemp34.append(jtemp45.LASTMODIFIED);
        jtemp32 = jtemp33.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp31 = jtemp32.append(this.sqlStrings.PRIMARY_KEY);
        jtemp30 = jtemp31.append((DownloadItemData_jclinit(), DownloadItemData_ID));
        jtemp30.append(this.sqlStrings.END);
        return stringBuffer.toString();
   }
   virtual JString createTable()
   {
        return AbSqlBean::createTable(this.createTableStatement());
   }
   virtual JString dropTable()
   {
        return AbSqlBean::dropTable();
   }
};


void DownloadItemsEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


