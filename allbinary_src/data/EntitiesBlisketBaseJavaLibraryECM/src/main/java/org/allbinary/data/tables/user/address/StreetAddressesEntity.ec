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
// package org.allbinary.data.tables.user.address
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "StreetAddressesEntityInterface"
import "LogUtil"
import "UserDbInitInfo"
import "StdUtil"
import "HashMap"
import "UserData"
import "StreetAddressData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TableDataFactory"
import "StreetAddress"
import "BasicArrayListD"
import "BasicArrayList"
import "StringUtil"
import "Calendar"
import "StringMaker"
import "EntryData"

public class StreetAddressesEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString userName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "StreetAddressesEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_StreetAddressesEntity()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StreetAddressesEntity jinit_StreetAddressesEntity_0()
   {
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_StreetAddressesEntity();
      }
      return this;
   }
   StreetAddressesEntity jinit_StreetAddressesEntity_1(JString userName)
   {
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_StreetAddressesEntity();
        this.userName = userName;
      }
      return this;
   }
   virtual void remove(Integer index)
   {
      StdUtil jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HashMap whereHashMap;
            jtemp1 = StdUtil_getInstance();
            whereHashMap = jtemp1.createHashMap();
            whereHashMap.put((UserData_jclinit(), UserData_USERNAME), this.userName);
            whereHashMap.put((StreetAddressData_jclinit(), StreetAddressData_ID), ((JString)(index.toString())));
            AbSqlBean::deleteWhere_1(whereHashMap);
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("remove"));
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("remove"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void add(StreetAddress address)
   {
      TableDataFactory jtemp4;
        jtemp4 = TableDataFactory_getInstance();
        this.add_2(address, jtemp4.INTEGER_MAX_VALUE_STRING);
   }
   void add_2(StreetAddress address, JString index)
   {
      StringUtil jtemp5;
      Long jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            BasicArrayList values;
            Calendar calendar;
            JString time;
            values = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            values.add(index);
            values.add(this.userName);
            jtemp5 = StringUtil_getInstance();
            values.add(jtemp5.EMPTY_STRING);
            values.add(address.getName());
            values.add(address.getStreet());
            values.add(address.getCity());
            values.add(address.getState());
            values.add(address.getCode());
            values.add(address.getCountry());
            calendar = Calendar_getInstance();
            jtemp6 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
            time = JString_copy(jtemp6.toString());
            values.add(time);
            AbSqlBean::insert(values);
            this.setDefault(this.getLastId());
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("add"));
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("add"), e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void update(StreetAddress address)
   {
      StdUtil jtemp9;
      LogConfigTypeFactory jtemp10;
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            HashMap addressHashMap;
            HashMap whereKeyValuePairs;
            addressHashMap = address.toHashMap();
            jtemp9 = StdUtil_getInstance();
            whereKeyValuePairs = jtemp9.createHashMap();
            whereKeyValuePairs.put((StreetAddressData_jclinit(), StreetAddressData_ID), address.getId());
            whereKeyValuePairs.put((UserData_jclinit(), UserData_USERNAME), this.userName);
            AbSqlBean::updateWhere_2(whereKeyValuePairs, addressHashMap);
            this.setDefault(address.getId());
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("update"));
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("add"), e);
            }
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString getLastId()
   {
        return AbSqlBean::getLargestIntegerInColumnWhere((StreetAddressData_jclinit(), StreetAddressData_ID), (UserData_jclinit(), UserData_USERNAME), this.userName);
   }
   virtual BasicArrayList get__0()
   {
      StdUtil jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            BasicArrayList streetAddressVector;
            HashMap keyAndValue;
            BasicArrayList addressList;
            int size;
            streetAddressVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            jtemp12 = StdUtil_getInstance();
            keyAndValue = jtemp12.createHashMap();
            keyAndValue.put((UserData_jclinit(), UserData_USERNAME), this.userName);
            addressList = AbSqlBean::getRows_1(keyAndValue);
            size = addressList.size();
            { int index; for (index = 0; index < size; index++) {
                HashMap addressHashMap;
                StreetAddress streetAddress;
                addressHashMap = ((HashMap)(addressList.get_(index)));
                streetAddress = (StreetAddress { }).jinit_StreetAddress_1_HashMap(addressHashMap);
                if (streetAddress != null) {
                    streetAddressVector.add(streetAddress);
                }
            } }
            { BasicArrayList jreturnValue = streetAddressVector; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual StreetAddress get__1(Integer index)
   {
      StdUtil jtemp14;
      LogConfigTypeFactory jtemp15;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            HashMap keyAndValue;
            HashMap addressHashMap;
            jtemp14 = StdUtil_getInstance();
            keyAndValue = jtemp14.createHashMap();
            keyAndValue.put((UserData_jclinit(), UserData_USERNAME), this.userName);
            keyAndValue.put((StreetAddressData_jclinit(), StreetAddressData_ID), index.toString());
            addressHashMap = AbSqlBean::getRow(keyAndValue);
            if (addressHashMap != null) {
                { StreetAddress jreturnValue = (StreetAddress { }).jinit_StreetAddress_1_HashMap(addressHashMap); JR_pop(&jtry5); return jreturnValue; }
            } else {
                { StreetAddress jreturnValue = null; JR_pop(&jtry5); return jreturnValue; }
            }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual StreetAddress getDefault()
   {
      StdUtil jtemp16;
      StdUtil jtemp17;
      LogConfigTypeFactory jtemp18;
      LogConfigTypeFactory jtemp19;
      LogConfigTypeFactory jtemp20;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            HashMap addressHashMap;
            HashMap updateKeyAndValue;
            jtemp16 = StdUtil_getInstance();
            addressHashMap = jtemp16.createHashMap();
            jtemp17 = StdUtil_getInstance();
            updateKeyAndValue = jtemp17.createHashMap();
            updateKeyAndValue.put((StreetAddressData_jclinit(), StreetAddressData_DEFAULT), (StreetAddressData_jclinit(), StreetAddressData_DEFAULT));
            updateKeyAndValue.put((UserData_jclinit(), UserData_USERNAME), this.userName);
            addressHashMap = AbSqlBean::getRow(updateKeyAndValue);
            if (addressHashMap != null) {
                StreetAddress streetAddress;
                streetAddress = (StreetAddress { }).jinit_StreetAddress_1_HashMap(addressHashMap);
                jtemp19 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.SQLLOGGING)) {
                    this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("getDefault"));
                }
                { StreetAddress jreturnValue = streetAddress; JR_pop(&jtry6); return jreturnValue; }
            } else {
                jtemp18 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.SQLLOGGING)) {
                    this.logUtil.putF(JR_lit("No Default Address Found"), this, JR_lit("getDefault"));
                }
                { StreetAddress jreturnValue = null; JR_pop(&jtry6); return jreturnValue; }
            }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            jtemp20 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("getDefault"), e);
            }
            return null;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual void setDefault(JString value)
   {
      StdUtil jtemp21;
      StdUtil jtemp22;
      StringUtil jtemp23;
      LogConfigTypeFactory jtemp24;
      LogConfigTypeFactory jtemp25;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            HashMap updateKeyAndValue;
            HashMap whereKeyAndValue;
            StreetAddress streetAddress;
            jtemp21 = StdUtil_getInstance();
            updateKeyAndValue = jtemp21.createHashMap();
            jtemp22 = StdUtil_getInstance();
            whereKeyAndValue = jtemp22.createHashMap();
            whereKeyAndValue.put((UserData_jclinit(), UserData_USERNAME), this.userName);
            streetAddress = this.getDefault();
            if (streetAddress != null) {
                jtemp23 = StringUtil_getInstance();
                updateKeyAndValue.put((StreetAddressData_jclinit(), StreetAddressData_DEFAULT), jtemp23.EMPTY_STRING);
                whereKeyAndValue.put((StreetAddressData_jclinit(), StreetAddressData_ID), streetAddress.getId());
                AbSqlBean::updateWhere_2(whereKeyAndValue, updateKeyAndValue);
            }
            whereKeyAndValue.put((StreetAddressData_jclinit(), StreetAddressData_ID), value);
            updateKeyAndValue.put((StreetAddressData_jclinit(), StreetAddressData_DEFAULT), (StreetAddressData_jclinit(), StreetAddressData_DEFAULT));
            AbSqlBean::updateWhere_2(whereKeyAndValue, updateKeyAndValue);
            jtemp24 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp24.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("setDefault"));
            }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            jtemp25 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp25.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("setShippingAddress"), e);
            }
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual JString getUserName()
   {
        return this.userName;
   }
   virtual JString createTableStatement()
   {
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
      EntryData jtemp51;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp50 = stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        jtemp49 = jtemp50.append(this.getTableName());
        jtemp48 = jtemp49.append(this.sqlStrings.START);
        jtemp47 = jtemp48.append((StreetAddressData_jclinit(), StreetAddressData_ID));
        jtemp46 = jtemp47.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL);
        jtemp45 = jtemp46.append((UserData_jclinit(), UserData_USERNAME));
        jtemp44 = jtemp45.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp43 = jtemp44.append((StreetAddressData_jclinit(), StreetAddressData_DEFAULT));
        jtemp42 = jtemp43.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp41 = jtemp42.append((StreetAddressData_jclinit(), StreetAddressData_NAME));
        jtemp40 = jtemp41.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp39 = jtemp40.append((StreetAddressData_jclinit(), StreetAddressData_STREET));
        jtemp38 = jtemp39.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp37 = jtemp38.append((StreetAddressData_jclinit(), StreetAddressData_CITY));
        jtemp36 = jtemp37.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp35 = jtemp36.append((StreetAddressData_jclinit(), StreetAddressData_STATE));
        jtemp34 = jtemp35.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp33 = jtemp34.append((StreetAddressData_jclinit(), StreetAddressData_CODE));
        jtemp32 = jtemp33.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp51 = EntryData_getInstance();
        jtemp31 = jtemp32.append((StreetAddressData_jclinit(), StreetAddressData_COUNTRY));
        jtemp30 = jtemp31.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp29 = jtemp30.append(jtemp51.TIMECREATED);
        jtemp28 = jtemp29.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp27 = jtemp28.append(this.sqlStrings.PRIMARY_KEY);
        jtemp26 = jtemp27.append((StreetAddressData_jclinit(), StreetAddressData_ID));
        jtemp26.append(this.sqlStrings.END);
        return stringBuffer.toString();
   }
   virtual JString createTable()
   {
        return AbSqlBean::createTable(this.createTableStatement());
   }
   virtual JString drop()
   {
        return AbSqlBean::dropTable();
   }
   virtual JString dropTable()
   {
        return AbSqlBean::dropTable();
   }
};


void StreetAddressesEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


