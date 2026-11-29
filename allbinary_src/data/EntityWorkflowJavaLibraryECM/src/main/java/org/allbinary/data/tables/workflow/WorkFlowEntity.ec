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
// package org.allbinary.data.tables.workflow
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "WorkFlowEntityInterface"
import "LogUtil"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "UserDbInitInfo"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayList"
import "StdUtil"
import "HashMap"
import "WorkFlowData"
import "StoreFrontData"
import "DbWorkFlowFactory"
import "WorkFlowInterface"
import "LicensingException"
import "BasicArrayListD"
import "StringMaker"
import "DynamicObjectData"
import "EntryData"

public class WorkFlowEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;
   JString tableName;
   JString METHOD_GET;
   JString METHOD_UPDATE;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "WorkFlowEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_WorkFlowEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
    this.tableName = JR_lit("workflows");
    this.METHOD_GET = JR_lit("get()");
    this.METHOD_UPDATE = JR_lit("update");
   }
   WorkFlowEntity jinit_WorkFlowEntity_0()
   {
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_WorkFlowEntity();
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
   virtual void delete_(JString name, JString storeName)
   {
      StdUtil jtemp3;
      WorkFlowData jtemp4;
      StoreFrontData jtemp5;
      LogConfigTypeFactory jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            HashMap keysAndValues;
            jtemp3 = StdUtil_getInstance();
            keysAndValues = jtemp3.createHashMap();
            jtemp4 = WorkFlowData_getInstance();
            keysAndValues.put(jtemp4.NAME, name);
            jtemp5 = StoreFrontData_getInstance();
            keysAndValues.put(jtemp5.NAME, storeName);
            AbSqlBean::deleteWhere_1(keysAndValues);
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JObject get__2(JString name, JString storeName)
   {
      StdUtil jtemp8;
      WorkFlowData jtemp9;
      StoreFrontData jtemp10;
      DbWorkFlowFactory jtemp11;
      LogConfigTypeFactory jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            HashMap keysAndValues;
            HashMap hashMap;
            jtemp8 = StdUtil_getInstance();
            keysAndValues = jtemp8.createHashMap();
            jtemp9 = WorkFlowData_getInstance();
            keysAndValues.put(jtemp9.NAME, name);
            jtemp10 = StoreFrontData_getInstance();
            keysAndValues.put(jtemp10.NAME, storeName);
            hashMap = AbSqlBean::getRow(keysAndValues);
            jtemp11 = DbWorkFlowFactory_getInstance();
            { JObject jreturnValue = ((JObject)(jtemp11.getInstance2(this.abeClientInformation, hashMap))); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught3;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.METHOD_GET, e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.METHOD_GET, e);
            }
            JR_throw(e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual BasicArrayList get__1(JString storeName)
   {
      StdUtil jtemp14;
      StoreFrontData jtemp15;
      DbWorkFlowFactory jtemp16;
      LogConfigTypeFactory jtemp17;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            BasicArrayList workFlowsVector;
            HashMap keysAndValues;
            BasicArrayList hashMapVector;
            int size;
            workFlowsVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            jtemp14 = StdUtil_getInstance();
            keysAndValues = jtemp14.createHashMap();
            jtemp15 = StoreFrontData_getInstance();
            keysAndValues.put(jtemp15.NAME, storeName);
            hashMapVector = AbSqlBean::getRows_1(keysAndValues);
            size = hashMapVector.size();
            { int i; for (i = 0; i < size; i++) {
                HashMap workFlowHashMap;
                workFlowHashMap = ((HashMap)(hashMapVector.get_(i)));
                if (workFlowHashMap != null) {
                    jtemp16 = DbWorkFlowFactory_getInstance();
                    workFlowsVector.add(jtemp16.getInstance2(this.abeClientInformation, workFlowHashMap));
                }
            } }
            { BasicArrayList jreturnValue = workFlowsVector; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp17 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.METHOD_GET, e);
            }
            return null;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void update(HashMap updatedValues)
   {
      StdUtil jtemp18;
      WorkFlowData jtemp19;
      WorkFlowData jtemp20;
      StoreFrontData jtemp21;
      StoreFrontData jtemp22;
      LogConfigTypeFactory jtemp23;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            HashMap wherekeysAndValues;
            jtemp18 = StdUtil_getInstance();
            wherekeysAndValues = jtemp18.createHashMap();
            jtemp20 = WorkFlowData_getInstance();
            jtemp19 = WorkFlowData_getInstance();
            wherekeysAndValues.put(jtemp19.NAME, ((JString)(updatedValues.get_(jtemp20.NAME))));
            jtemp22 = StoreFrontData_getInstance();
            jtemp21 = StoreFrontData_getInstance();
            wherekeysAndValues.put(jtemp21.NAME, ((JString)(updatedValues.get_(jtemp22.NAME))));
            AbSqlBean::updateWhere_2(wherekeysAndValues, updatedValues);
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp23 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.METHOD_UPDATE, e);
            }
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString createTableStatement()
   {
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
      StoreFrontData jtemp41;
      EntryData jtemp42;
      EntryData jtemp43;
        WorkFlowData workFlowData;
        StringMaker stringBuffer;
        workFlowData = WorkFlowData_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp40 = stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        jtemp39 = jtemp40.append(this.tableName);
        jtemp38 = jtemp39.append(this.sqlStrings.START);
        jtemp41 = StoreFrontData_getInstance();
        jtemp37 = jtemp38.append(workFlowData.NAME);
        jtemp36 = jtemp37.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp35 = jtemp36.append(jtemp41.NAME);
        jtemp34 = jtemp35.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp33 = jtemp34.append((DynamicObjectData_jclinit(), DynamicObjectData_NAME));
        jtemp32 = jtemp33.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp42 = EntryData_getInstance();
        jtemp31 = jtemp32.append(workFlowData.DATA);
        jtemp30 = jtemp31.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        jtemp43 = EntryData_getInstance();
        jtemp29 = jtemp30.append(jtemp42.TIMECREATED);
        jtemp28 = jtemp29.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp27 = jtemp28.append(jtemp43.LASTMODIFIED);
        jtemp26 = jtemp27.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp25 = jtemp26.append(this.sqlStrings.PRIMARY_KEY);
        jtemp24 = jtemp25.append(workFlowData.NAME);
        jtemp24.append(this.sqlStrings.END);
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


void WorkFlowEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


