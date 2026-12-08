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
// package org.allbinary.data.tables.transform.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "TransformInfoEntityInterface"
import "LogUtil"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "TransformInfoFactoryInterface"
import "TransformInfoObjectConfigAndManipulatorFactoryBase"
import "TransformInfoObjectConfigGeneratorFactoryInterface"
import "UserDbInitInfo"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayList"
import "TransformInfoData"
import "StdUtil"
import "HashMap"
import "Encoder"
import "TransformInfoInterface"
import "PageContext"
import "BasicArrayListD"
import "StoreFrontData"
import "DomDocumentHelper"
import "StringMaker"
import "EntryData"

public class TransformInfoEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;
   JObject abeClientInformation;
   JObject transformInfoFactoryInterface;
   TransformInfoObjectConfigAndManipulatorFactoryBase transformInfoObjectConfigAndManipulatorFactoryInterface;
   JObject transformInfoObjectConfigGeneratorFactoryInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInfoEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_TransformInfoEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("transforminfo");
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
   }
   TransformInfoEntity jinit_TransformInfoEntity_3(JObject transformInfoObjectConfigGeneratorFactoryInterface, TransformInfoObjectConfigAndManipulatorFactoryBase transformInfoObjectConfigAndManipulatorFactoryInterface, JObject transformInfoFactoryInterface)
   {
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_TransformInfoEntity();
        this.setTableName(this.tableName);
        this.transformInfoObjectConfigGeneratorFactoryInterface = transformInfoObjectConfigGeneratorFactoryInterface;
        this.transformInfoObjectConfigAndManipulatorFactoryInterface = transformInfoObjectConfigAndManipulatorFactoryInterface;
        this.transformInfoFactoryInterface = transformInfoFactoryInterface;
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
      TransformInfoData jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp3 = TransformInfoData_getInstance();
            AbSqlBean::deleteWhere_2(jtemp3.NAME, value);
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JObject get_(JString name, HashMap propertiesHashMap, PageContext pageContext)
   {
      StdUtil jtemp6;
        TransformInfoData transformInfoData;
        HashMap keysAndValues;
        HashMap hashMap;
        transformInfoData = TransformInfoData_getInstance();
        jtemp6 = StdUtil_getInstance();
        keysAndValues = jtemp6.createHashMap();
        keysAndValues.put(transformInfoData.NAME, name);
        hashMap = AbSqlBean::getRow(keysAndValues);
        if (hashMap != null) {
            JObject anyType;
            JObject objectData;
            anyType = hashMap.get_(transformInfoData.OBJECTCONFIG);
            if (anyType != null) {
                JString string;
                string = ((JString)(anyType));
                hashMap.put(transformInfoData.OBJECTCONFIG, JString_fromBytes((void *)(Encoder_decode(string)), 0, JR_len((void *)(Encoder_decode(string)))));
            }
            objectData = hashMap.get_(transformInfoData.DATA);
            if (objectData != null) {
                JString string;
                string = ((JString)(objectData));
                hashMap.put(transformInfoData.DATA, JString_fromBytes((void *)(Encoder_decode(string)), 0, JR_len((void *)(Encoder_decode(string)))));
            }
            return ((JObject)((void * (*)(void *, void *, void *, void *))JR_method(this.transformInfoFactoryInterface, "getInstance3"))(this.transformInfoFactoryInterface, hashMap, propertiesHashMap, pageContext));
        } else {
            return null;
        }
   }
   virtual BasicArrayList getObjectConfigs(JString storeName)
   {
      TransformInfoData jtemp7;
      StoreFrontData jtemp8;
        BasicArrayList objectConfigVector;
        BasicArrayList objectConfigColumnVector;
        int size;
        objectConfigVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp7 = TransformInfoData_getInstance();
        jtemp8 = StoreFrontData_getInstance();
        objectConfigColumnVector = this.getColumnWhere(jtemp7.OBJECTCONFIG, jtemp8.NAME, storeName);
        size = objectConfigColumnVector.size();
        { int i; for (i = 0; i < size; i++) {
            JString objectConfigString;
            objectConfigString = ((JString)(objectConfigColumnVector.get_(i)));
            objectConfigString = JString_fromBytes((void *)(Encoder_decode(objectConfigString)), 0, JR_len((void *)(Encoder_decode(objectConfigString))));
            objectConfigVector.add(this.transformInfoObjectConfigAndManipulatorFactoryInterface.getInstance3(this.abeClientInformation, ((JObject)(this)), DomDocumentHelper_create_1_String(objectConfigString)));
        } }
        return objectConfigVector;
   }
   virtual BasicArrayList getNames(JString storeName)
   {
      TransformInfoData jtemp9;
      StoreFrontData jtemp10;
        BasicArrayList viewNameVector;
        BasicArrayList columnVector;
        int size;
        viewNameVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp9 = TransformInfoData_getInstance();
        jtemp10 = StoreFrontData_getInstance();
        columnVector = this.getColumnWhere(jtemp9.NAME, jtemp10.NAME, storeName);
        size = columnVector.size();
        { int i; for (i = 0; i < size; i++) {
            JString viewNameString;
            viewNameString = ((JString)(columnVector.get_(i)));
            viewNameVector.add(viewNameString);
        } }
        return viewNameVector;
   }
   virtual JString createTableStatement()
   {
      StoreFrontData jtemp11;
      EntryData jtemp12;
      EntryData jtemp13;
        TransformInfoData transformInfoData;
        StringMaker stringBuffer;
        transformInfoData = TransformInfoData_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append(this.tableName);
        stringBuffer.append(this.sqlStrings.START);
        stringBuffer.append(transformInfoData.NAME);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp11 = StoreFrontData_getInstance();
        stringBuffer.append(jtemp11.NAME);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(transformInfoData.OBJECTFILENAME);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(transformInfoData.OBJECT);
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append(transformInfoData.OBJECTCONFIGFILENAME);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(transformInfoData.OBJECTCONFIG);
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append(transformInfoData.TEMPLATEFILENAME);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(transformInfoData.TEMPLATE);
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append(transformInfoData.DATAFILENAME);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(transformInfoData.DATA);
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        jtemp12 = EntryData_getInstance();
        stringBuffer.append(jtemp12.LASTMODIFIED);
        jtemp13 = EntryData_getInstance();
        stringBuffer.append(jtemp13.TIMECREATED);
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append(transformInfoData.NAME);
        stringBuffer.append(this.sqlStrings.END);
        return stringBuffer.toString();
   }
   virtual JString createTable()
   {
        return AbSqlBean::createTable(this.createTableStatement());
   }
   virtual void update(HashMap updatedValues)
   {
      TransformInfoData jtemp14;
      TransformInfoData jtemp15;
        jtemp15 = TransformInfoData_getInstance();
        jtemp14 = TransformInfoData_getInstance();
        AbSqlBean::updateWhere_3(jtemp14.NAME, ((JString)(updatedValues.get_(jtemp15.NAME))), updatedValues);
   }
   virtual JString dropTable()
   {
        return AbSqlBean::dropTable();
   }
};


void TransformInfoEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


