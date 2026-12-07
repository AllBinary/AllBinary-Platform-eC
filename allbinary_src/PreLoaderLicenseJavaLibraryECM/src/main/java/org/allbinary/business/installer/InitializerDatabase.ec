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
import "DynamicInitDb"
import "StringMaker"
import "StdUtil"
import "HashMap"
import "Set"
import "AbeClientInformationInterface"
import "Map"
import "InitializerData"
import "DbConnectionInfo"
import "StringUtil"
import "DatabaseConnectionInfoInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "StringValidationUtil"

public class InitializerDatabase : JObject
{
public:
   LogUtil logUtil;
   JString adminDbUserName;
   JString adminDbPassword;
   JString adminJdbcDriver;
   JString adminSchema;
   JString adminServer;
   JString adminPort;
   DynamicInitDb initDb;

   void jfields_InitializerDatabase()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InitializerDatabase jinit_InitializerDatabase_2_AbeClientInformationInterfaceMap(JObject abeClientInformation, JObject map)
   {
      StdUtil jtemp1;
      jinit_JObject_0();
      jfields_InitializerDatabase();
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
        this.getFormData(abeClientInformation, hashMap);
      }
      return this;
   }
   InitializerDatabase jinit_InitializerDatabase_2_AbeClientInformationInterfaceHashMap(JObject abeClientInformation, HashMap initHashMap)
   {
      jinit_JObject_0();
      jfields_InitializerDatabase();
      {
        this.getFormData(abeClientInformation, initHashMap);
      }
      return this;
   }
   virtual void getFormData(JObject abeClientInformation, HashMap hashMap)
   {
      StringUtil jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            InitializerData initializerData;
            DbConnectionInfo dbConnectionInfo;
            JString adminDbName;
            initializerData = InitializerData_getInstance();
            this.setAdminDbUserName(((JString)(hashMap.get_(initializerData.DBUSER))));
            this.setAdminDbPassword(((JString)(hashMap.get_(initializerData.DBPASSWORD))));
            this.setAdminJdbcDriver(((JString)(hashMap.get_(initializerData.ADMINJDBCDRIVER))));
            this.setAdminSchema(((JString)(hashMap.get_(initializerData.ADMINSCHEMA))));
            this.setAdminServer(((JString)(hashMap.get_(initializerData.ADMINSERVER))));
            this.setAdminPort(((JString)(hashMap.get_(initializerData.ADMINPORT))));
            dbConnectionInfo = (DbConnectionInfo { }).jinit_DbConnectionInfo_0();
            jtemp2 = StringUtil_getInstance();
            adminDbName = jtemp2.EMPTY_STRING;
            dbConnectionInfo.setJdbcDriver(this.getAdminJdbcDriver());
            dbConnectionInfo.setName(adminDbName);
            dbConnectionInfo.setUserName(this.getAdminDbUserName());
            dbConnectionInfo.setPassword(this.getAdminDbPassword());
            dbConnectionInfo.setSchema(this.getAdminSchema());
            dbConnectionInfo.setServer(this.getAdminServer());
            dbConnectionInfo.setPort(this.getAdminPort());
            this.initDb = (DynamicInitDb { }).jinit_DynamicInitDb_2(abeClientInformation, ((JObject)(dbConnectionInfo)));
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
      LogConfigTypeFactory jtemp4;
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
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.PRELOADERERROR)) {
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
        if (!this.isJdbcDriverValid(this.adminJdbcDriver)) {
            isValid = false;
        }
        stringValidationUtil = StringValidationUtil_getInstance();
        if (!stringValidationUtil.isValidRequired(this.adminDbUserName, InitializerDatabase_MIN, InitializerDatabase_MAX)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.adminDbPassword, InitializerDatabase_MINPASSWORD, InitializerDatabase_MAX)) {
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
   virtual JString getInvalidInfo()
   {
      InitializerData jtemp5;
        bool isValid;
        bool isJdbcDriversValid;
        StringMaker stringBuffer;
        StringValidationUtil stringValidationUtil;
        isValid = true;
        isJdbcDriversValid = true;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        if (!this.isJdbcDriverValid(this.adminJdbcDriver)) {
            isJdbcDriversValid = false;
            stringBuffer.append(this.getJdbcDriverValidationInfo(this.getAdminJdbcDriver()));
        }
        stringValidationUtil = StringValidationUtil_getInstance();
        if (!stringValidationUtil.isValidRequired(this.adminDbUserName, InitializerDatabase_MIN, InitializerDatabase_MAX)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Admin username should be < ")), JR_ofInt(InitializerDatabase_MAX))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(InitializerDatabase_MIN))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!stringValidationUtil.isValidNotRequired(this.adminDbPassword, InitializerDatabase_MINPASSWORD, InitializerDatabase_MAX)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Admin password should be < ")), JR_ofInt(InitializerDatabase_MAX))), JR_ofString(JR_lit(" and > ")))), JR_ofInt(InitializerDatabase_MINPASSWORD))), JR_ofString(JR_lit(" characters in length.<br />"))));
        }
        if (!isJdbcDriversValid) {
            jtemp5 = InitializerData_getInstance();
            stringBuffer.append(jtemp5.getJdbcDriverSolutionInfo());
        }
        return stringBuffer.toString();
   }
   virtual bool createUsers()
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            this.initDb.addUsers();
            { bool jreturnValue = true; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(JR_lit("Unable to Create Users"), this, JR_lit("createUsers()"), e);
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual bool createDatabases()
   {
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            this.initDb.addDatabases();
            { bool jreturnValue = true; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(JR_lit("Unable to Create Databases"), this, JR_lit("createDatabases()"), e);
            return false;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual bool createTables()
   {
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            this.initDb.addTables();
            { bool jreturnValue = true; JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            this.logUtil.put(JR_lit("Unable to Create Tables"), this, JR_lit("createTables()"), e);
            return false;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString getAdminDbUserName()
   {
        return this.adminDbUserName;
   }
   virtual void setAdminDbUserName(JString adminDbUserName)
   {
        this.adminDbUserName = adminDbUserName;
   }
   virtual JString getAdminDbPassword()
   {
        return this.adminDbPassword;
   }
   virtual void setAdminDbPassword(JString adminDbPassword)
   {
        this.adminDbPassword = adminDbPassword;
   }
   virtual JString getAdminJdbcDriver()
   {
        return this.adminJdbcDriver;
   }
   virtual void setAdminJdbcDriver(JString adminJdbcDriver)
   {
        this.adminJdbcDriver = adminJdbcDriver;
   }
   virtual JString getAdminSchema()
   {
        return this.adminSchema;
   }
   virtual void setAdminSchema(JString adminSchema)
   {
        this.adminSchema = adminSchema;
   }
   virtual JString getAdminServer()
   {
        return this.adminServer;
   }
   virtual void setAdminServer(JString adminServer)
   {
        this.adminServer = adminServer;
   }
   virtual JString getAdminPort()
   {
        return this.adminPort;
   }
   virtual void setAdminPort(JString adminPort)
   {
        this.adminPort = adminPort;
   }
};

int InitializerDatabase_MAXDB = 30;
int InitializerDatabase_MAX = 16;
int InitializerDatabase_MIN = 4;
int InitializerDatabase_MINPASSWORD = 0;

void InitializerDatabase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


