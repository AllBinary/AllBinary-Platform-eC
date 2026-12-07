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
// package org.allbinary.business.installer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "StringMaker"
import "StdUtil"
import "HashMap"
import "Set"
import "Map"
import "InitializerData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "StringValidationUtil"
import "UserDbInitInfo"
import "HistoryDbInitInfo"
import "LogDbInitInfo"
import "StaticPagesDbInitInfo"
import "InventoryDbInitInfo"

public class Initializer : JObject
{
public:
   LogUtil logUtil;
   JString userJdbcDriver;
   JString userName;
   JString userUserName;
   JString userPassword;
   JString userSchema;
   JString userServer;
   JString userPort;
   JString historyJdbcDriver;
   JString historyName;
   JString historyUserName;
   JString historyPassword;
   JString historySchema;
   JString historyServer;
   JString historyPort;
   JString logJdbcDriver;
   JString logName;
   JString logUserName;
   JString logPassword;
   JString logSchema;
   JString logServer;
   JString logPort;
   JString inventoryJdbcDriver;
   JString inventoryName;
   JString inventoryUserName;
   JString inventoryPassword;
   JString inventorySchema;
   JString inventoryServer;
   JString inventoryPort;
   JString staticPagesJdbcDriver;
   JString staticPagesName;
   JString staticPagesUserName;
   JString staticPagesPassword;
   JString staticPagesSchema;
   JString staticPagesServer;
   JString staticPagesPort;

   void jfields_Initializer()
   {
    this.logUtil = LogUtil_getInstance();
   }
   Initializer jinit_Initializer_1_Map(JObject map)
   {
      StdUtil jtemp1;
      jinit_JObject_0();
      jfields_Initializer();
      {
        StringMaker stringBuffer;
        HashMap hashMap;
        JObject keys;
        JObject * keyArray;
        int size;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        keys = ((JObject)((void * (*)(void *))JR_method(map, "keySet"))(map));
        keyArray = ((JObject *)((void * (*)(void *))JR_method(keys, "toArray"))(keys));
        size = JR_len(keyArray);
        { int index; for (index = 0; index < size; index++) {
            JString key;
            JString * values;
            key = ((JString)(keyArray[index]));
            values = ((JString *)(((JObject)((void * (*)(void *, int))JR_method(map, "get_"))(map, key))));
            hashMap.put(JString_copy(key), JString_copy(values[0]));
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(JR_lit("key: "));
            stringBuffer.append(key);
            stringBuffer.append(JR_lit(" Value: "));
            stringBuffer.append(values[0]);
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("getFormData()"));
        } }
        this.getFormData(hashMap);
      }
      return this;
   }
   Initializer jinit_Initializer_1_HashMap(HashMap initHashMap)
   {
      jinit_JObject_0();
      jfields_Initializer();
      {
        this.getFormData(initHashMap);
      }
      return this;
   }
   virtual void getFormData(HashMap hashMap)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            InitializerData initializerData;
            initializerData = InitializerData_getInstance();
            this.userJdbcDriver = ((JString)(hashMap.get_(initializerData.CUSTOMERJDBCDRIVER)));
            this.userName = ((JString)(hashMap.get_(initializerData.CUSTOMERNAME)));
            this.userUserName = ((JString)(hashMap.get_(initializerData.CUSTOMERUSERNAME)));
            this.userPassword = ((JString)(hashMap.get_(initializerData.CUSTOMERPASSWORD)));
            this.userSchema = ((JString)(hashMap.get_(initializerData.CUSTOMERSCHEMA)));
            this.userServer = ((JString)(hashMap.get_(initializerData.CUSTOMERSERVER)));
            this.userPort = ((JString)(hashMap.get_(initializerData.CUSTOMERPORT)));
            this.historyJdbcDriver = ((JString)(hashMap.get_(initializerData.HISTORYJDBCDRIVER)));
            this.historyName = ((JString)(hashMap.get_(initializerData.HISTORYNAME)));
            this.historyUserName = ((JString)(hashMap.get_(initializerData.HISTORYUSERNAME)));
            this.historyPassword = ((JString)(hashMap.get_(initializerData.HISTORYPASSWORD)));
            this.historySchema = ((JString)(hashMap.get_(initializerData.HISTORYSCHEMA)));
            this.historyServer = ((JString)(hashMap.get_(initializerData.HISTORYSERVER)));
            this.historyPort = ((JString)(hashMap.get_(initializerData.HISTORYPORT)));
            this.logJdbcDriver = ((JString)(hashMap.get_(initializerData.LOGJDBCDRIVER)));
            this.logName = ((JString)(hashMap.get_(initializerData.LOGNAME)));
            this.logUserName = ((JString)(hashMap.get_(initializerData.LOGUSERNAME)));
            this.logPassword = ((JString)(hashMap.get_(initializerData.LOGPASSWORD)));
            this.logSchema = ((JString)(hashMap.get_(initializerData.LOGSCHEMA)));
            this.logServer = ((JString)(hashMap.get_(initializerData.LOGSERVER)));
            this.logPort = ((JString)(hashMap.get_(initializerData.LOGPORT)));
            this.inventoryJdbcDriver = ((JString)(hashMap.get_(initializerData.INVENTORYJDBCDRIVER)));
            this.inventoryName = ((JString)(hashMap.get_(initializerData.INVENTORYNAME)));
            this.inventoryUserName = ((JString)(hashMap.get_(initializerData.INVENTORYUSERNAME)));
            this.inventoryPassword = ((JString)(hashMap.get_(initializerData.INVENTORYPASSWORD)));
            this.inventorySchema = ((JString)(hashMap.get_(initializerData.INVENTORYSCHEMA)));
            this.inventoryServer = ((JString)(hashMap.get_(initializerData.INVENTORYSERVER)));
            this.inventoryPort = ((JString)(hashMap.get_(initializerData.INVENTORYPORT)));
            this.staticPagesJdbcDriver = ((JString)(hashMap.get_(initializerData.STATICPAGESJDBCDRIVER)));
            this.staticPagesName = ((JString)(hashMap.get_(initializerData.STATICPAGESNAME)));
            this.staticPagesUserName = ((JString)(hashMap.get_(initializerData.STATICPAGESUSERNAME)));
            this.staticPagesPassword = ((JString)(hashMap.get_(initializerData.STATICPAGESPASSWORD)));
            this.staticPagesSchema = ((JString)(hashMap.get_(initializerData.STATICPAGESSCHEMA)));
            this.staticPagesServer = ((JString)(hashMap.get_(initializerData.STATICPAGESSERVER)));
            this.staticPagesPort = ((JString)(hashMap.get_(initializerData.STATICPAGESPORT)));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(JR_lit("Unable to get form data"), this, JR_lit("getFormData()"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   bool isJdbcDriverValid(JString jdbcDriverClassPathString)
   {
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            
            Class__forName(jdbcDriverClassPathString).newInstance();
            { bool jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.PRELOADERERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual bool isValid()
   {
        bool isValid;
        StringValidationUtil stringValidationUtil;
        isValid = true;
        if (!this.isJdbcDriverValid(this.userJdbcDriver)) {
            isValid = false;
        }
        stringValidationUtil = StringValidationUtil_getInstance();
        if (!stringValidationUtil.isValidRequired(this.userName, Initializer_MIN, Initializer_MAXDB)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.userUserName, Initializer_MIN, Initializer_MAX)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.userPassword, Initializer_MINPASSWORD, Initializer_MAX)) {
            isValid = false;
        }
        if (!this.isJdbcDriverValid(this.historyJdbcDriver)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.historyName, Initializer_MIN, Initializer_MAXDB)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.historyUserName, Initializer_MIN, Initializer_MAX)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.historyPassword, Initializer_MINPASSWORD, Initializer_MAX)) {
            isValid = false;
        }
        if (!this.isJdbcDriverValid(this.logJdbcDriver)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.logName, Initializer_MIN, Initializer_MAXDB)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.logUserName, Initializer_MIN, Initializer_MAX)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.logPassword, Initializer_MINPASSWORD, Initializer_MAX)) {
            isValid = false;
        }
        if (!this.isJdbcDriverValid(this.inventoryJdbcDriver)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.inventoryName, Initializer_MIN, Initializer_MAXDB)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.inventoryUserName, Initializer_MIN, Initializer_MAX)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.inventoryPassword, Initializer_MINPASSWORD, Initializer_MAX)) {
            isValid = false;
        }
        if (!this.isJdbcDriverValid(this.staticPagesJdbcDriver)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.staticPagesName, Initializer_MIN, Initializer_MAXDB)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.staticPagesUserName, Initializer_MIN, Initializer_MAX)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.staticPagesPassword, Initializer_MINPASSWORD, Initializer_MAX)) {
            isValid = false;
        }
        return isValid;
   }
   JString getJdbcDriverValidationInfo(JString jdbcDriver)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("The JDBC driver ("));
        stringBuffer.append(jdbcDriver);
        stringBuffer.append(JR_lit(") you have provided is not valid.<br/>"));
        return stringBuffer.toString();
   }
   JString getJdbcDriverSolutionInfo()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>"));
        stringBuffer.append(JR_lit("1. A JDBC driver you specified is not in your classpath.<br/>"));
        stringBuffer.append(JR_lit("Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>"));
        stringBuffer.append(JR_lit("Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>"));
        stringBuffer.append(JR_lit("Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>"));
        stringBuffer.append(JR_lit("2. The JDBC driver you specified does not exit.<br/>"));
        stringBuffer.append(JR_lit("Solution: Get a JDBC driver. <br/>"));
        stringBuffer.append(JR_lit("3. The JDBC driver you specified is not valid.<br/>"));
        stringBuffer.append(JR_lit("Solution: Use a valid JDBC driver.<p/>"));
        return stringBuffer.toString();
   }
   virtual JString getInvalidInfo()
   {
        bool isJdbcDriversValid;
        StringMaker stringBuffer;
        StringValidationUtil stringValidationUtil;
        isJdbcDriversValid = true;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        if (!this.isJdbcDriverValid(this.userJdbcDriver)) {
            isJdbcDriversValid = false;
            stringBuffer.append(this.getJdbcDriverValidationInfo(this.userJdbcDriver));
        }
        stringValidationUtil = StringValidationUtil_getInstance();
        if (!stringValidationUtil.isValidRequired(this.userName, Initializer_MIN, Initializer_MAXDB)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("User db name should be < ")), JR_ofInt(Initializer_MAXDB))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MIN))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!stringValidationUtil.isValidRequired(this.userUserName, Initializer_MIN, Initializer_MAX)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("User db username should be < ")), JR_ofInt(Initializer_MAX))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MIN))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!stringValidationUtil.isValidNotRequired(this.userPassword, Initializer_MINPASSWORD, Initializer_MAX)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("User DB password should be < ")), JR_ofInt(Initializer_MAX))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MINPASSWORD))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!this.isJdbcDriverValid(this.historyJdbcDriver)) {
            isJdbcDriversValid = false;
            stringBuffer.append(this.getJdbcDriverValidationInfo(this.historyJdbcDriver));
        }
        if (!stringValidationUtil.isValidRequired(this.historyName, Initializer_MIN, Initializer_MAXDB)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("History db should be < ")), JR_ofInt(Initializer_MAXDB))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MIN))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!stringValidationUtil.isValidRequired(this.historyUserName, Initializer_MIN, Initializer_MAX)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("History db username should be < ")), JR_ofInt(Initializer_MAX))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MIN))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!stringValidationUtil.isValidNotRequired(this.historyPassword, Initializer_MINPASSWORD, Initializer_MAX)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("History db password should be < ")), JR_ofInt(Initializer_MAX))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MINPASSWORD))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!this.isJdbcDriverValid(this.logJdbcDriver)) {
            isJdbcDriversValid = false;
            stringBuffer.append(this.getJdbcDriverValidationInfo(this.logJdbcDriver));
        }
        if (!stringValidationUtil.isValidRequired(this.logName, Initializer_MIN, Initializer_MAXDB)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Log db should be < ")), JR_ofInt(Initializer_MAXDB))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MIN))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!stringValidationUtil.isValidRequired(this.logUserName, Initializer_MIN, Initializer_MAX)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Log db username should be < ")), JR_ofInt(Initializer_MAX))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MIN))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!stringValidationUtil.isValidNotRequired(this.logPassword, Initializer_MINPASSWORD, Initializer_MAX)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Log db password should be < ")), JR_ofInt(Initializer_MAX))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MINPASSWORD))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!this.isJdbcDriverValid(this.inventoryJdbcDriver)) {
            isJdbcDriversValid = false;
            stringBuffer.append(this.getJdbcDriverValidationInfo(this.inventoryJdbcDriver));
        }
        if (!stringValidationUtil.isValidRequired(this.inventoryName, Initializer_MIN, Initializer_MAXDB)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Inventory db should be < ")), JR_ofInt(Initializer_MAXDB))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MIN))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!stringValidationUtil.isValidRequired(this.inventoryUserName, Initializer_MIN, Initializer_MAX)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Inventory db username should be < ")), JR_ofInt(Initializer_MAX))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MIN))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!stringValidationUtil.isValidNotRequired(this.inventoryPassword, Initializer_MINPASSWORD, Initializer_MAX)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Inventory DB password should be < ")), JR_ofInt(Initializer_MAX))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MINPASSWORD))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!this.isJdbcDriverValid(this.staticPagesJdbcDriver)) {
            isJdbcDriversValid = false;
            stringBuffer.append(this.getJdbcDriverValidationInfo(this.staticPagesJdbcDriver));
        }
        if (!stringValidationUtil.isValidRequired(this.staticPagesName, Initializer_MIN, Initializer_MAXDB)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Static Pages db should be < ")), JR_ofInt(Initializer_MAXDB))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MIN))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!stringValidationUtil.isValidRequired(this.staticPagesUserName, Initializer_MIN, Initializer_MAX)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Static Pages db username should be < ")), JR_ofInt(Initializer_MAX))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MIN))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!stringValidationUtil.isValidNotRequired(this.staticPagesPassword, Initializer_MINPASSWORD, Initializer_MAX)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Static Pages DB password should be < ")), JR_ofInt(Initializer_MAX))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(Initializer_MINPASSWORD))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!isJdbcDriversValid) {
            stringBuffer.append(this.getJdbcDriverSolutionInfo());
        }
        return stringBuffer.toString();
   }
   virtual void set_()
   {
        UserDbInitInfo userDbInitInfo;
        HistoryDbInitInfo historyDbInitInfo;
        LogDbInitInfo logDbInitInfo;
        StaticPagesDbInitInfo staticPagesDbInitInfo;
        InventoryDbInitInfo inventoryDbInitInfo;
        this.logUtil.putF(JR_lit("Creating DB connection files"), this, JR_lit("set()"));
        userDbInitInfo = (UserDbInitInfo { }).jinit_UserDbInitInfo_1(false);
        userDbInitInfo.setJdbcDriver(this.userJdbcDriver);
        userDbInitInfo.setName(this.userName);
        userDbInitInfo.setUserName(this.userUserName);
        userDbInitInfo.setPassword(this.userPassword);
        userDbInitInfo.setSchema(this.userSchema);
        userDbInitInfo.setServer(this.userServer);
        userDbInitInfo.setPort(this.userPort);
        userDbInitInfo.setHasRead(true);
        userDbInitInfo.write();
        historyDbInitInfo = (HistoryDbInitInfo { }).jinit_HistoryDbInitInfo_1(false);
        historyDbInitInfo.setJdbcDriver(this.historyJdbcDriver);
        historyDbInitInfo.setName(this.historyName);
        historyDbInitInfo.setUserName(this.historyUserName);
        historyDbInitInfo.setPassword(this.historyPassword);
        historyDbInitInfo.setSchema(this.historySchema);
        historyDbInitInfo.setServer(this.historyServer);
        historyDbInitInfo.setPort(this.historyPort);
        historyDbInitInfo.setHasRead(true);
        historyDbInitInfo.write();
        logDbInitInfo = (LogDbInitInfo { }).jinit_LogDbInitInfo_1(false);
        logDbInitInfo.setJdbcDriver(this.logJdbcDriver);
        logDbInitInfo.setName(this.logName);
        logDbInitInfo.setUserName(this.logUserName);
        logDbInitInfo.setPassword(this.logPassword);
        logDbInitInfo.setSchema(this.logSchema);
        logDbInitInfo.setServer(this.logServer);
        logDbInitInfo.setPort(this.logPort);
        logDbInitInfo.setHasRead(true);
        logDbInitInfo.write();
        staticPagesDbInitInfo = (StaticPagesDbInitInfo { }).jinit_StaticPagesDbInitInfo_1(false);
        staticPagesDbInitInfo.setJdbcDriver(this.staticPagesJdbcDriver);
        staticPagesDbInitInfo.setName(this.staticPagesName);
        staticPagesDbInitInfo.setUserName(this.staticPagesUserName);
        staticPagesDbInitInfo.setPassword(this.staticPagesPassword);
        staticPagesDbInitInfo.setSchema(this.staticPagesSchema);
        staticPagesDbInitInfo.setServer(this.staticPagesServer);
        staticPagesDbInitInfo.setPort(this.staticPagesPort);
        staticPagesDbInitInfo.setHasRead(true);
        staticPagesDbInitInfo.write();
        inventoryDbInitInfo = (InventoryDbInitInfo { }).jinit_InventoryDbInitInfo_1(false);
        inventoryDbInitInfo.setJdbcDriver(this.inventoryJdbcDriver);
        inventoryDbInitInfo.setName(this.inventoryName);
        inventoryDbInitInfo.setUserName(this.inventoryUserName);
        inventoryDbInitInfo.setPassword(this.inventoryPassword);
        inventoryDbInitInfo.setSchema(this.inventorySchema);
        inventoryDbInitInfo.setServer(this.inventoryServer);
        inventoryDbInitInfo.setPort(this.inventoryPort);
        inventoryDbInitInfo.setHasRead(true);
        inventoryDbInitInfo.write();
        this.logUtil.putF(JR_lit("Created DB connection files"), this, JR_lit("set()"));
   }
};

int Initializer_MAXDB = 30;
int Initializer_MAX = 16;
int Initializer_MIN = 4;
int Initializer_MINPASSWORD = 0;

void Initializer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


