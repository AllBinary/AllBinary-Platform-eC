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
// package org.allbinary.data.tables.user
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbSqlBean"
import "UserEntityInterface"
import "LogUtil"
import "CommonSeps"
import "UserDbInitInfo"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayList"
import "UserRoleFactory"
import "StdUtil"
import "HashMap"
import "BasicArrayListD"
import "UserRoleData"
import "UserData"
import "User"
import "StoreFrontInterface"
import "UserRole"
import "StoreFrontData"
import "CreateUserFactory"
import "UserInterface"
import "EntryData"
import "GLOBALS2"
import "SuperCrypt"
import "StringMaker"

public class UserEntity : AbSqlBean
{
public:
   LogUtil logUtil;
   JString tableName;
   JString COMMAND_SUCCESS_FOR_USER;
   JString PASSWORD_LABEL;
   JString EQUALS;
   JString COMMAND_SUCCESS_BUT_LOGIN_FAILED;
   JString INVALID_PASSWORD_LABEL;
   JString NOT_EQUAL;
   JString END_QUOTES;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UserEntityInterface") || !strcmp(jname, "BasicDataTableInterface") || AbSqlBean::jimplements(jname);
   }

   void jfields_UserEntity()
   {
      CommonSeps jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("user");
    this.COMMAND_SUCCESS_FOR_USER = JR_lit("Command Success for user: ");
    this.PASSWORD_LABEL = JR_lit(" Password: ");
    this.EQUALS = JR_lit("==");
    this.COMMAND_SUCCESS_BUT_LOGIN_FAILED = JR_lit("Command Success but login failed for user: ");
    this.INVALID_PASSWORD_LABEL = JR_lit(" Password: \n\"");
    this.NOT_EQUAL = JR_lit("\"!=\"");
    jtemp1 = CommonSeps_getInstance();
    this.END_QUOTES = jtemp1.QUOTE;
   }
   UserEntity jinit_UserEntity_0()
   {
      {
        jinit_AbSqlBean_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_UserEntity();
        this.setTableName(this.tableName);
      }
      return this;
   }
   virtual void insert(BasicArrayList values)
   {
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbSqlBean::insert(values);
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, this.INSERT);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.INSERT, e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual BasicArrayList getAdministrators()
   {
      UserRoleFactory jtemp4;
        jtemp4 = UserRoleFactory_getInstance();
        return this.getUsersWithRole(jtemp4.ADMINISTRATOR);
   }
   virtual BasicArrayList getStoreManagers(JObject storeFrontInterface)
   {
      StdUtil jtemp5;
      UserRoleFactory jtemp6;
        HashMap keysAndValues;
        BasicArrayList usersVector;
        BasicArrayList usersHashMapVector;
        int size;
        jtemp5 = StdUtil_getInstance();
        keysAndValues = jtemp5.createHashMap();
        usersVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp6 = UserRoleFactory_getInstance();
        keysAndValues.put((UserRoleData_jclinit(), UserRoleData_NAME).toString(), jtemp6.STOREMANAGER.toString());
        keysAndValues.put((UserData_jclinit(), UserData_PERMISSIONS), ((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getName"))(storeFrontInterface)));
        usersHashMapVector = AbSqlBean::getRows_1(keysAndValues);
        size = usersHashMapVector.size();
        { int i; for (i = 0; i < size; i++) {
            HashMap userHashMap;
            userHashMap = ((HashMap)(usersHashMapVector.get_(i)));
            if (userHashMap != null) {
                usersVector.add((User { }).jinit_User_1_HashMap(userHashMap));
            }
        } }
        return usersVector;
   }
   virtual BasicArrayList getCustomers()
   {
      UserRoleFactory jtemp7;
        jtemp7 = UserRoleFactory_getInstance();
        return this.getUsersWithRole(jtemp7.CUSTOMER);
   }
   virtual BasicArrayList getUsersWithRole(UserRole userRole)
   {
      StdUtil jtemp8;
        HashMap keysAndValues;
        BasicArrayList usersVector;
        BasicArrayList usersHashMapVector;
        int size;
        jtemp8 = StdUtil_getInstance();
        keysAndValues = jtemp8.createHashMap();
        usersVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        keysAndValues.put((UserRoleData_jclinit(), UserRoleData_NAME).toString(), userRole.toString());
        usersHashMapVector = AbSqlBean::getRows_1(keysAndValues);
        size = usersHashMapVector.size();
        { int index; for (index = 0; index < size; index++) {
            HashMap userHashMap;
            userHashMap = ((HashMap)(usersHashMapVector.get_(index)));
            if (userHashMap != null) {
                usersVector.add((User { }).jinit_User_1_HashMap(userHashMap));
            }
        } }
        return usersVector;
   }
   virtual BasicArrayList getUsers(JObject storeFrontInterface)
   {
      StdUtil jtemp9;
      StoreFrontData jtemp10;
        HashMap keysAndValues;
        BasicArrayList usersVector;
        BasicArrayList usersHashMapVector;
        int size;
        jtemp9 = StdUtil_getInstance();
        keysAndValues = jtemp9.createHashMap();
        usersVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp10 = StoreFrontData_getInstance();
        keysAndValues.put(jtemp10.NAME, ((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getName"))(storeFrontInterface)));
        usersHashMapVector = AbSqlBean::getRows_1(keysAndValues);
        size = usersHashMapVector.size();
        { int index; for (index = 0; index < size; index++) {
            HashMap userHashMap;
            userHashMap = ((HashMap)(usersHashMapVector.get_(index)));
            if (userHashMap != null) {
                usersVector.add((User { }).jinit_User_1_HashMap(userHashMap));
            }
        } }
        return usersVector;
   }
   virtual JObject getUser(JString userName)
   {
      StdUtil jtemp11;
        HashMap row;
        HashMap userHashMap;
        jtemp11 = StdUtil_getInstance();
        row = jtemp11.createHashMap();
        row.put((UserData_jclinit(), UserData_USERNAME), userName);
        userHashMap = AbSqlBean::getRow(row);
        if (userHashMap != null) {
            return CreateUserFactory_getInstance1(userHashMap);
        } else {
            return null;
        }
   }
   virtual void deleteWhere_2(JString key, JString value)
   {
      LogConfigTypeFactory jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            AbSqlBean::deleteWhere_2(key, value);
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLLOGGING)) {
                this.logUtil.putF(this.commonStrings.SUCCESS, this, JR_lit("deleteWhere"));
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("deleteWhere"), e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString login(JString userName, JString password)
   {
      EntryData jtemp14;
      LogConfigTypeFactory jtemp15;
      SuperCrypt jtemp16;
      Integer jtemp17;
      LogConfigTypeFactory jtemp18;
      SuperCrypt jtemp19;
      Integer jtemp20;
      LogConfigTypeFactory jtemp21;
      LogConfigTypeFactory jtemp22;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            int isUserNameAndPasswordCorrect;
            JString result;
            JString encryption;
            isUserNameAndPasswordCorrect = 0;
            result = AbSqlBean::getField_3((UserData_jclinit(), UserData_USERNAME), userName, (UserData_jclinit(), UserData_PASSWORD));
            jtemp14 = EntryData_getInstance();
            encryption = AbSqlBean::getField_3((UserData_jclinit(), UserData_USERNAME), userName, jtemp14.ENCRYPTION);
            if (encryption != null && encryption.compareTo(this.stringUtil.EMPTY_STRING) != 0) {
                jtemp17 = (Integer { }).jinit_Integer_1_String(encryption);
            jtemp16 = (SuperCrypt { }).jinit_SuperCrypt_1(jtemp17.intValue());
            isUserNameAndPasswordCorrect = result.compareTo(jtemp16.encrypt(password));
            } else {
                jtemp15 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLLOGGING)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Command Success but login failed for user: ")), JR_ofString(userName))), JR_ofString(JR_lit(" because user did not exist"))), this, JR_lit("login"));
                }
                { JString jreturnValue = (GLOBALS2_jclinit(), GLOBALS2_LOGINFAILED); JR_pop(&jtry3); return jreturnValue; }
            }
            if (isUserNameAndPasswordCorrect == 0) {
                jtemp21 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.SQLLOGGING)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(this.COMMAND_SUCCESS_FOR_USER);
                    stringBuffer.append(userName);
                    stringBuffer.append(this.PASSWORD_LABEL);
                    stringBuffer.append(password);
                    stringBuffer.append(this.EQUALS);
                    stringBuffer.append(result);
                    this.logUtil.putF(stringBuffer.toString(), this, JR_lit("login"));
                }
                { JString jreturnValue = (GLOBALS2_jclinit(), GLOBALS2_LOGINSUCCESS); JR_pop(&jtry3); return jreturnValue; }
            } else {
                jtemp18 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.SQLLOGGING)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(this.COMMAND_SUCCESS_BUT_LOGIN_FAILED);
                    stringBuffer.append(userName);
                    stringBuffer.append(this.INVALID_PASSWORD_LABEL);
                    jtemp20 = (Integer { }).jinit_Integer_1_String(encryption);
                    jtemp19 = (SuperCrypt { }).jinit_SuperCrypt_1(jtemp20.intValue());
                    stringBuffer.append(jtemp19.encrypt(password));
                    stringBuffer.append(this.NOT_EQUAL);
                    stringBuffer.append(result);
                    stringBuffer.append(this.END_QUOTES);
                    this.logUtil.putF(stringBuffer.toString(), this, JR_lit("login"));
                }
                { JString jreturnValue = (GLOBALS2_jclinit(), GLOBALS2_LOGINFAILED); JR_pop(&jtry3); return jreturnValue; }
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp22 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp22.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("login"), e);
            }
            return JR_lit("Error");
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void update(JString userName, HashMap updatedValues)
   {
        AbSqlBean::updateWhere_3((UserData_jclinit(), UserData_USERNAME), userName, updatedValues);
   }
   virtual JString dropTables()
   {
        return AbSqlBean::dropTable();
   }
   virtual JString createTableStatement()
   {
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
      StringMaker jtemp56;
      StringMaker jtemp57;
      StringMaker jtemp58;
      StringMaker jtemp59;
      StringMaker jtemp60;
      StringMaker jtemp61;
      StringMaker jtemp62;
      StringMaker jtemp63;
      StringMaker jtemp64;
      StringMaker jtemp65;
      StringMaker jtemp66;
      StringMaker jtemp67;
      StringMaker jtemp68;
      StringMaker jtemp69;
      StringMaker jtemp70;
      StringMaker jtemp71;
      StringMaker jtemp72;
      StringMaker jtemp73;
      StringMaker jtemp74;
      StringMaker jtemp75;
      StringMaker jtemp76;
      StringMaker jtemp77;
        EntryData entryData;
        StringMaker stringBuffer;
        entryData = EntryData_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp77 = stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        jtemp76 = jtemp77.append(this.tableName);
        jtemp75 = jtemp76.append(this.sqlStrings.START);
        jtemp74 = jtemp75.append((UserData_jclinit(), UserData_USERNAME));
        jtemp73 = jtemp74.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp72 = jtemp73.append((UserData_jclinit(), UserData_PREFIXNAME));
        jtemp71 = jtemp72.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp70 = jtemp71.append((UserData_jclinit(), UserData_FIRSTNAME));
        jtemp69 = jtemp70.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp68 = jtemp69.append((UserData_jclinit(), UserData_LASTNAME));
        jtemp67 = jtemp68.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp66 = jtemp67.append((UserData_jclinit(), UserData_MIDDLENAME));
        jtemp65 = jtemp66.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp64 = jtemp65.append((UserData_jclinit(), UserData_SUFFIXNAME));
        jtemp63 = jtemp64.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp62 = jtemp63.append((UserData_jclinit(), UserData_COMPANY));
        jtemp61 = jtemp62.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp60 = jtemp61.append((UserData_jclinit(), UserData_POSITIONATCOMPANY));
        jtemp59 = jtemp60.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp58 = jtemp59.append((UserData_jclinit(), UserData_MAINEMAIL));
        jtemp57 = jtemp58.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp56 = jtemp57.append((UserData_jclinit(), UserData_SECONDARYEMAIL));
        jtemp55 = jtemp56.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp54 = jtemp55.append((UserData_jclinit(), UserData_HOMEPHONE));
        jtemp53 = jtemp54.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp52 = jtemp53.append((UserData_jclinit(), UserData_CELLPHONE));
        jtemp51 = jtemp52.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp50 = jtemp51.append((UserData_jclinit(), UserData_WORKPHONE));
        jtemp49 = jtemp50.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp48 = jtemp49.append((UserData_jclinit(), UserData_OTHERCONTACT));
        jtemp47 = jtemp48.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp46 = jtemp47.append((UserData_jclinit(), UserData_ELECTRONICDEVICE));
        jtemp45 = jtemp46.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp44 = jtemp45.append((UserData_jclinit(), UserData_FAX));
        jtemp43 = jtemp44.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp42 = jtemp43.append((UserRoleData_jclinit(), UserRoleData_NAME).toString());
        jtemp41 = jtemp42.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp40 = jtemp41.append((UserData_jclinit(), UserData_CONFIGURATION));
        jtemp39 = jtemp40.append(this.sqlTypeStrings.BLOB_NOT_NULL);
        jtemp38 = jtemp39.append((UserData_jclinit(), UserData_PERMISSIONS));
        jtemp37 = jtemp38.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp36 = jtemp37.append(entryData.ENCRYPTION);
        jtemp35 = jtemp36.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp34 = jtemp35.append((UserData_jclinit(), UserData_SECRET));
        jtemp33 = jtemp34.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp32 = jtemp33.append((UserData_jclinit(), UserData_PASSWORD));
        jtemp31 = jtemp32.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        jtemp30 = jtemp31.append(entryData.ENABLE);
        jtemp29 = jtemp30.append(this.sqlTypeStrings.MAX_CHAR_COLUMN);
        jtemp28 = jtemp29.append(entryData.TIMECREATED);
        jtemp27 = jtemp28.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp26 = jtemp27.append(entryData.LASTMODIFIED);
        jtemp25 = jtemp26.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        jtemp24 = jtemp25.append(this.sqlStrings.PRIMARY_KEY);
        jtemp23 = jtemp24.append((UserData_jclinit(), UserData_USERNAME));
        jtemp23.append(this.sqlStrings.END);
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


void UserEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


