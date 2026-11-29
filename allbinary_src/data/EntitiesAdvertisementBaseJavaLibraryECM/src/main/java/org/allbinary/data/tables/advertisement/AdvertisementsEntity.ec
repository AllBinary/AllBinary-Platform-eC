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
// package org.allbinary.data.tables.advertisement
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "AdvertisementsEntityInterface"
import "LogUtil"
import "UserDbInitInfo"
import "EntryData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StdUtil"
import "HashMap"
import "StoreFrontData"
import "BasicArrayList"
import "BasicArrayListD"
import "AdvertisementData"
import "AdvertisementInterface"
import "StringMaker"
import "DynamicObjectData"

public class AdvertisementsEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;
   JString _INDEX_;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AdvertisementsEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_AdvertisementsEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("advertisements");
    this._INDEX_ = JR_lit("_index");
   }
   AdvertisementsEntity jinit_AdvertisementsEntity_0()
   {
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_AdvertisementsEntity();
        this.setTableName(this.tableName);
      }
      return this;
   }
   virtual void delete_(JString value)
   {
      EntryData jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = EntryData_getInstance();
            AbSqlBean::deleteWhere_2(jtemp1.ID, value);
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual BasicArrayList get__1(JString storeName)
   {
      StdUtil jtemp4;
      StoreFrontData jtemp5;
        HashMap keysAndValues;
        BasicArrayList hashMapVector;
        BasicArrayList vector;
        int size;
        jtemp4 = StdUtil_getInstance();
        keysAndValues = jtemp4.createHashMap();
        jtemp5 = StoreFrontData_getInstance();
        keysAndValues.put(jtemp5.NAME, storeName);
        hashMapVector = AbSqlBean::getRows_1(keysAndValues);
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = hashMapVector.size();
        { int index; for (index = 0; index < size; index++) {
            HashMap hashMap;
            hashMap = ((HashMap)(hashMapVector.get_(index)));
        } }
        return vector;
   }
   virtual JObject get__2(JString storeName, JString advertismentName)
   {
      StdUtil jtemp6;
      StoreFrontData jtemp7;
      AdvertisementData jtemp8;
        HashMap keysAndValues;
        HashMap hashMap;
        jtemp6 = StdUtil_getInstance();
        keysAndValues = jtemp6.createHashMap();
        jtemp7 = StoreFrontData_getInstance();
        keysAndValues.put(jtemp7.NAME, storeName);
        jtemp8 = AdvertisementData_getInstance();
        keysAndValues.put(jtemp8.NAME, advertismentName);
        hashMap = AbSqlBean::getRow(keysAndValues);
        return null;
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
      StoreFrontData jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
      StringMaker jtemp22;
      StringMaker jtemp23;
      StringMaker jtemp24;
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringMaker jtemp27;
      EntryData jtemp28;
      EntryData jtemp29;
        AdvertisementData advertisementData;
        StringMaker stringBuffer;
        advertisementData = AdvertisementData_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        jtemp18 = stringBuffer.append(this.getTableName());
        jtemp17 = jtemp18.append(this.sqlStrings.START);
        jtemp16 = jtemp17.append(advertisementData.NAME);
        jtemp15 = jtemp16.append(this._INDEX_);
        jtemp14 = jtemp15.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp19 = StoreFrontData_getInstance();
        jtemp13 = jtemp14.append(advertisementData.NAME);
        jtemp12 = jtemp13.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp11 = jtemp12.append(jtemp19.NAME);
        jtemp10 = jtemp11.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp9 = jtemp10.append(advertisementData.DESCRIPTION);
        jtemp9.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp28 = EntryData_getInstance();
        jtemp27 = stringBuffer.append((DynamicObjectData_jclinit(), DynamicObjectData_NAME));
        jtemp26 = jtemp27.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp29 = EntryData_getInstance();
        jtemp25 = jtemp26.append(jtemp28.TIMECREATED);
        jtemp24 = jtemp25.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp23 = jtemp24.append(jtemp29.LASTMODIFIED);
        jtemp22 = jtemp23.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp21 = jtemp22.append(this.sqlStrings.PRIMARY_KEY);
        jtemp20 = jtemp21.append(advertisementData.NAME);
        jtemp20.append(this.sqlStrings.END);
        return stringBuffer.toString();
   }
   virtual JString createTable()
   {
        JString returnStr;
        returnStr = AbSqlBean::createTable(this.createTableStatement());
        return returnStr;
   }
   virtual void update(HashMap updatedValues)
   {
      EntryData jtemp30;
      EntryData jtemp31;
        jtemp31 = EntryData_getInstance();
        jtemp30 = EntryData_getInstance();
        AbSqlBean::updateWhere_3(jtemp30.ID, ((JString)(updatedValues.get_(jtemp31.ID))), updatedValues);
   }
   virtual JString dropTable()
   {
        return AbSqlBean::dropTable();
   }
   virtual void insert(BasicArrayList values)
   {
        AbSqlBean::insert(values);
   }
};


void AdvertisementsEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


