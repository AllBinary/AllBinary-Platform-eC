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
// package org.allbinary.data.tables.advertisement.campaign.internal
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "AdvertisementCampaignInternalEntityInterface"
import "LogUtil"
import "UserDbInitInfo"
import "StoreFrontData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StdUtil"
import "HashMap"
import "BasicArrayList"
import "BasicArrayListD"
import "AdvertisementCampaign"
import "AdvertisementCampaignInterface"
import "AdvertisementCampaigns"
import "AdvertisementCampaignsInterface"
import "AdvertisementCampaignData"
import "EntryData"
import "StringMaker"
import "TimeData"

public class AdvertisementCampaignInternalEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AdvertisementCampaignInternalEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_AdvertisementCampaignInternalEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("adCampaignInternal");
   }
   AdvertisementCampaignInternalEntity jinit_AdvertisementCampaignInternalEntity_0()
   {
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_AdvertisementCampaignInternalEntity();
        this.setTableName(this.tableName);
      }
      return this;
   }
   virtual void delete_(JString value)
   {
      StoreFrontData jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = StoreFrontData_getInstance();
            AbSqlBean::deleteWhere_2(jtemp1.NAME, value);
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
   virtual JObject getCampaignsInStore(JString storeName)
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
                vector.add(((JObject)((AdvertisementCampaign { }).jinit_AdvertisementCampaign_1(hashMap))));
            }
        } }
        return ((JObject)((AdvertisementCampaigns { }).jinit_AdvertisementCampaigns_1(vector)));
   }
   virtual JObject get_(JString storeName, JString name)
   {
      StdUtil jtemp6;
      StoreFrontData jtemp7;
      AdvertisementCampaignData jtemp8;
        HashMap keysAndValues;
        HashMap hashMap;
        jtemp6 = StdUtil_getInstance();
        keysAndValues = jtemp6.createHashMap();
        jtemp7 = StoreFrontData_getInstance();
        keysAndValues.put(jtemp7.NAME, storeName);
        jtemp8 = AdvertisementCampaignData_getInstance();
        keysAndValues.put(jtemp8.NAME, name);
        hashMap = AbSqlBean::getRow(keysAndValues);
        if (hashMap != null) {
            return ((JObject)((AdvertisementCampaign { }).jinit_AdvertisementCampaign_1(hashMap)));
        } else {
            return null;
        }
   }
   virtual void update(HashMap updatedValues)
   {
      EntryData jtemp9;
      EntryData jtemp10;
      EntryData jtemp11;
      EntryData jtemp12;
        jtemp12 = EntryData_getInstance();
        jtemp11 = jtemp12.getInstance();
        jtemp10 = EntryData_getInstance();
        jtemp9 = jtemp10.getInstance();
        AbSqlBean::updateWhere_3(jtemp9.ID, ((JString)(updatedValues.get_(jtemp11.ID))), updatedValues);
   }
   virtual JString createTableStatement()
   {
      EntryData jtemp13;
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
      StoreFrontData jtemp34;
      TimeData jtemp35;
      TimeData jtemp36;
        EntryData entryData;
        AdvertisementCampaignData advertisementCampaignData;
        StringMaker stringBuffer;
        jtemp13 = EntryData_getInstance();
        entryData = jtemp13.getInstance();
        advertisementCampaignData = AdvertisementCampaignData_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.START);
        jtemp34 = StoreFrontData_getInstance();
        jtemp33 = stringBuffer.append(entryData.ID);
        jtemp32 = jtemp33.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp31 = jtemp32.append(jtemp34.NAME);
        jtemp30 = jtemp31.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp29 = jtemp30.append(advertisementCampaignData.NAME);
        jtemp28 = jtemp29.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp27 = jtemp28.append(advertisementCampaignData.DESCRIPTION);
        jtemp26 = jtemp27.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp35 = TimeData_getInstance();
        jtemp25 = jtemp26.append(advertisementCampaignData.CONFIG);
        jtemp24 = jtemp25.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        jtemp36 = TimeData_getInstance();
        jtemp23 = jtemp24.append(jtemp35.START);
        jtemp22 = jtemp23.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp21 = jtemp22.append(jtemp36.END);
        jtemp20 = jtemp21.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp19 = jtemp20.append(entryData.TIMECREATED);
        jtemp18 = jtemp19.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp17 = jtemp18.append(entryData.LASTMODIFIED);
        jtemp16 = jtemp17.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp15 = jtemp16.append(this.sqlStrings.PRIMARY_KEY);
        jtemp14 = jtemp15.append(entryData.ID);
        jtemp14.append(this.sqlStrings.END);
        return stringBuffer.toString();
   }
   virtual JString createTable()
   {
        JString returnStr;
        returnStr = AbSqlBean::createTable(this.createTableStatement());
        return returnStr;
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


void AdvertisementCampaignInternalEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


