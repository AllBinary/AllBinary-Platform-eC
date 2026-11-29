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
// package org.allbinary.data.tables.advertisement.areas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "AdvertisementAreasEntityInterface"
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
import "AdvertisementArea"
import "AdvertisementAreaInterface"
import "AdvertisementAreaData"
import "StringMaker"
import "AdvertisementCampaignData"

public class AdvertisementAreasEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AdvertisementAreasEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_AdvertisementAreasEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("advertisements");
   }
   AdvertisementAreasEntity jinit_AdvertisementAreasEntity_0()
   {
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_AdvertisementAreasEntity();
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
            if (hashMap != null) {
                vector.add(((JObject)((AdvertisementArea { }).jinit_AdvertisementArea_1(hashMap))));
            }
        } }
        return vector;
   }
   virtual JObject get__2(JString storeName, JString advertisementAreaName)
   {
      StdUtil jtemp6;
      StoreFrontData jtemp7;
      AdvertisementAreaData jtemp8;
        HashMap keysAndValues;
        HashMap hashMap;
        jtemp6 = StdUtil_getInstance();
        keysAndValues = jtemp6.createHashMap();
        jtemp7 = StoreFrontData_getInstance();
        keysAndValues.put(jtemp7.NAME, storeName);
        jtemp8 = AdvertisementAreaData_getInstance();
        keysAndValues.put(jtemp8.NAME, advertisementAreaName);
        hashMap = AbSqlBean::getRow(keysAndValues);
        if (hashMap != null) {
            return ((JObject)((AdvertisementArea { }).jinit_AdvertisementArea_1(hashMap)));
        } else {
            return null;
        }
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
      StoreFrontData jtemp25;
      AdvertisementCampaignData jtemp26;
      EntryData jtemp27;
      EntryData jtemp28;
        AdvertisementAreaData advertisementAreaData;
        StringMaker stringBuffer;
        advertisementAreaData = AdvertisementAreaData_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.START);
        jtemp25 = StoreFrontData_getInstance();
        jtemp24 = stringBuffer.append(advertisementAreaData.NAME);
        jtemp23 = jtemp24.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp22 = jtemp23.append(jtemp25.NAME);
        jtemp21 = jtemp22.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp20 = jtemp21.append(advertisementAreaData.DESCRIPTION);
        jtemp19 = jtemp20.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp26 = AdvertisementCampaignData_getInstance();
        jtemp18 = jtemp19.append(advertisementAreaData.CONSTRAINTS);
        jtemp17 = jtemp18.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        jtemp27 = EntryData_getInstance();
        jtemp16 = jtemp17.append(jtemp26.NAME);
        jtemp15 = jtemp16.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp28 = EntryData_getInstance();
        jtemp14 = jtemp15.append(jtemp27.TIMECREATED);
        jtemp13 = jtemp14.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp12 = jtemp13.append(jtemp28.LASTMODIFIED);
        jtemp11 = jtemp12.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp10 = jtemp11.append(this.sqlStrings.PRIMARY_KEY);
        jtemp9 = jtemp10.append(advertisementAreaData.NAME);
        jtemp9.append(this.sqlStrings.END);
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
      AdvertisementAreaData jtemp29;
      AdvertisementAreaData jtemp30;
        jtemp30 = AdvertisementAreaData_getInstance();
        jtemp29 = AdvertisementAreaData_getInstance();
        AbSqlBean::updateWhere_3(jtemp29.NAME, ((JString)(updatedValues.get_(jtemp30.NAME))), updatedValues);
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


void AdvertisementAreasEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


