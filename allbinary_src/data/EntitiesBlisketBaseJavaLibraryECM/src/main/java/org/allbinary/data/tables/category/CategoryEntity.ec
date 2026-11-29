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
// package org.allbinary.data.tables.category
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "CategoryEntityInterface"
import "LogUtil"
import "InventoryDbInitInfo"
import "CategoryFactoryInterface"
import "BasicArrayList"
import "BasicArrayListD"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Category"
import "CategoryData"
import "StringMaker"
import "HashMap"

public class CategoryEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CategoryEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_CategoryEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("categories");
   }
   CategoryEntity jinit_CategoryEntity_1(JObject categoryFactoryInterface)
   {
      {
        jinit_AbSqlBean_1((InventoryDbInitInfo { }).jinit_InventoryDbInitInfo_0());
        jfields_CategoryEntity();
        this.setTableName(this.tableName);
      }
      return this;
   }
   CategoryEntity jinit_CategoryEntity_0()
   {
      {
        jinit_AbSqlBean_1((InventoryDbInitInfo { }).jinit_InventoryDbInitInfo_0());
        jfields_CategoryEntity();
        this.setTableName(this.tableName);
      }
      return this;
   }
   virtual void insert_1_Category(Category category)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList categoryVector;
            BasicArrayList values;
            categoryVector = category.toVector();
            values = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            values.add(categoryVector.get_(0));
            values.add(categoryVector.get_(1));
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
      CategoryData jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp3 = CategoryData_getInstance();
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
   virtual JString createTableStatement()
   {
      CategoryData jtemp6;
      CategoryData jtemp7;
      CategoryData jtemp8;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append(this.tableName);
        stringBuffer.append(this.sqlStrings.START);
        jtemp6 = CategoryData_getInstance();
        stringBuffer.append(jtemp6.NAME);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp7 = CategoryData_getInstance();
        stringBuffer.append(jtemp7.LEVEL);
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY);
        jtemp8 = CategoryData_getInstance();
        stringBuffer.append(jtemp8.NAME);
        stringBuffer.append(this.sqlStrings.END);
        return stringBuffer.toString();
   }
   virtual JString createTable()
   {
        return AbSqlBean::createTable(this.createTableStatement());
   }
   virtual void update(HashMap updatedValues)
   {
      CategoryData jtemp9;
      CategoryData jtemp10;
        jtemp10 = CategoryData_getInstance();
        jtemp9 = CategoryData_getInstance();
        AbSqlBean::updateWhere_3(jtemp9.NAME, ((JString)(updatedValues.get_(jtemp10.NAME))), updatedValues);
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


void CategoryEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


