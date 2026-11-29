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
import "LicensingException"
import "DbConnectionInfo"
import "Method"

//Warning you must have sql root access
public class InitDb : JObject
{
public:
   JObject anyType;
   JString METHOD_CALL_GET_HOST_NAME;
   JString METHOD_CALL_ADD_USERS;
   JString METHOD_CALL_ADD_DATABASES;
   JString METHOD_CALL_ADD_TABLES;
   JString METHOD_CALL_TEMP_MAIN_PATH;
   JString METHOD_CALL_MAIN_PATH;

   void jfields_InitDb()
   {
    this.METHOD_CALL_GET_HOST_NAME = JR_lit("getHostName");
    this.METHOD_CALL_ADD_USERS = JR_lit("addUsers");
    this.METHOD_CALL_ADD_DATABASES = JR_lit("addDatabases");
    this.METHOD_CALL_ADD_TABLES = JR_lit("addTables");
    this.METHOD_CALL_TEMP_MAIN_PATH = JR_lit("useTemporaryMainPath");
    this.METHOD_CALL_MAIN_PATH = JR_lit("useNormalMainPath");
   }
   InitDb jinit_InitDb_0()
   {
      jinit_JObject_0();
      jfields_InitDb();
      {
      }
      return this;
   }
   InitDb jinit_InitDb_1(DbConnectionInfo dbConnectionInfo)
   {
      jinit_JObject_0();
      jfields_InitDb();
      {
      }
      return this;
   }
   virtual void setHelper(JObject anyType)
   {
        this.anyType = anyType;
   }
   virtual JObject getHelper()
   {
        return this.anyType;
   }
   JString getHostName()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JClass dynamicClass;
            Method method;
            JString result;
            dynamicClass = JR_getClass(this.anyType);
            method = dynamicClass.getMethod(this.METHOD_CALL_GET_HOST_NAME, null);
            result = ((JString)(method.invoke(this.anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual bool addUsers()
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JClass dynamicClass;
            Method method;
            Boolean result;
            dynamicClass = JR_getClass(this.anyType);
            method = dynamicClass.getMethod(this.METHOD_CALL_ADD_USERS, null);
            result = ((Boolean)(method.invoke(this.anyType, null)));
            { bool jreturnValue = result.booleanValue(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual bool addDatabases()
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JClass dynamicClass;
            Method method;
            Boolean result;
            dynamicClass = JR_getClass(this.anyType);
            method = dynamicClass.getMethod(this.METHOD_CALL_ADD_DATABASES, null);
            result = ((Boolean)(method.invoke(this.anyType, null)));
            { bool jreturnValue = result.booleanValue(); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual bool addTables()
   {
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JClass dynamicClass;
            Method method;
            Boolean result;
            dynamicClass = JR_getClass(this.anyType);
            method = dynamicClass.getMethod(this.METHOD_CALL_ADD_TABLES, null);
            result = ((Boolean)(method.invoke(this.anyType, null)));
            { bool jreturnValue = result.booleanValue(); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            return false;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual bool useTemporaryMainPath()
   {
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JClass dynamicClass;
            Method method;
            Boolean result;
            dynamicClass = JR_getClass(this.anyType);
            method = dynamicClass.getMethod(this.METHOD_CALL_TEMP_MAIN_PATH, null);
            result = ((Boolean)(method.invoke(this.anyType, null)));
            { bool jreturnValue = result.booleanValue(); JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            return false;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual bool useNormalMainPath()
   {
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            JClass dynamicClass;
            Method method;
            Boolean result;
            dynamicClass = JR_getClass(this.anyType);
            method = dynamicClass.getMethod(this.METHOD_CALL_MAIN_PATH, null);
            result = ((Boolean)(method.invoke(this.anyType, null)));
            { bool jreturnValue = result.booleanValue(); JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            return false;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
};


void InitDb_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


