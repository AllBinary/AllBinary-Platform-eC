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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Table"
import "LogUtil"
import "HashMap"
import "PageContext"
import "HttpServletRequest"
import "Portion"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "RequestParams"
import "UserName"
import "UserEntityFactory"
import "UserData"
import "StringMaker"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "NewUserFactory"
import "UserInterface"
import "EntryData"
import "StringValidationUtil"
import "BasicArrayList"
import "AbSqlTableUtil"

public class UserHelper : Table
{
public:
   LogUtil logUtil;
   HashMap hashMap;
   PageContext pageContext;
   HttpServletRequest request;
   JString path;
   Portion portion;

   void jfields_UserHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   UserHelper jinit_UserHelper_2(HashMap hashMap, PageContext pageContext)
   {
      FREEBLISKET_PATH_GLOBALS jtemp1;
      jinit_Table_0();
      jfields_UserHelper();
      {
        this.hashMap = hashMap;
        this.pageContext = pageContext;
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        jtemp1 = FREEBLISKET_PATH_GLOBALS_getInstance();
        this.path = JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp1.XSLPATH));
        this.portion = (Portion { }).jinit_Portion_1(hashMap);
      }
      return this;
   }
   virtual JString delete_()
   {
      RequestParams jtemp2;
      UserEntity jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HashMap requestHashMap;
            UserName userName;
            StringMaker stringBuffer;
            JString success;
            jtemp2 = (RequestParams { }).jinit_RequestParams_1_HttpServletRequest(this.request);
            requestHashMap = jtemp2.toHashMap();
            userName = (UserName { }).jinit_UserName_1(requestHashMap);
            jtemp3 = UserEntityFactory_getInstance();
            jtemp3.deleteWhere_2((UserData_jclinit(), UserData_USERNAME), userName.get_());
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Successfully Removed the user with "));
            stringBuffer.append((UserData_jclinit(), UserData_USERNAME));
            stringBuffer.append(JR_lit("="));
            stringBuffer.append(userName.get_());
            stringBuffer.append(JR_lit(" from to the user table"));
            success = stringBuffer.toString();
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("delete()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed to remove user with ")), JR_ofString((UserData_jclinit(), UserData_USERNAME)))), JR_ofString(JR_lit(" from User table")));
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("delete()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString insert()
   {
      EntryData jtemp6;
      StringValidationUtil jtemp7;
      UserEntity jtemp8;
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject userInterface;
            JString enable;
            BasicArrayList values;
            JString success;
            userInterface = NewUserFactory_getInstance2(this.request, this.hashMap);
            jtemp6 = EntryData_getInstance();
            enable = ((JString)(this.hashMap.get_(jtemp6.ENABLE)));
            jtemp7 = StringValidationUtil_getInstance();
            if (!jtemp7.isEmpty(enable)) {
                ((void (*)(void *, void *))JR_method(userInterface, "setEnable"))(userInterface, enable);
            }
            values = ((BasicArrayList)((void * (*)(void *))JR_method(userInterface, "toVector"))(userInterface));
            jtemp8 = UserEntityFactory_getInstance();
            jtemp8.insert(values);
            success = JR_lit("New User Successfully added to the Users Table");
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("add()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to add User");
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("add()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString update()
   {
      UserEntity jtemp11;
      LogConfigTypeFactory jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject user;
            HashMap values;
            JString success;
            user = NewUserFactory_getInstance2(this.request, this.hashMap);
            values = ((HashMap)((void * (*)(void *))JR_method(user, "toHashMap"))(user));
            jtemp11 = UserEntityFactory_getInstance();
            jtemp11.update(((JString)((void * (*)(void *))JR_method(user, "getUserName"))(user)), values);
            success = JR_lit("New User Successfully added to the Users Table");
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("update()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to add User");
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("update()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString drop()
   {
      UserEntity jtemp14;
      LogConfigTypeFactory jtemp15;
      LogConfigTypeFactory jtemp16;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JString success;
            jtemp14 = UserEntityFactory_getInstance();
            success = jtemp14.dropTable();
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.TAGHELPER)) {
                this.logUtil.putF(success, this, this.commonStrings.DROP);
            }
            { JString jreturnValue = success; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            JString error;
            error = JR_lit("Failed to drop user table");
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JString create()
   {
      UserEntity jtemp17;
      LogConfigTypeFactory jtemp18;
      LogConfigTypeFactory jtemp19;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JString success;
            jtemp17 = UserEntityFactory_getInstance();
            success = jtemp17.createTable();
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.TAGHELPER)) {
                this.logUtil.putF(success, this, JR_lit("create()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            JString error;
            error = JR_lit("Failed to create user table");
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("create()"), e);
            }
            return error;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString restore()
   {
      AbSqlTableUtil jtemp20;
      LogConfigTypeFactory jtemp21;
      LogConfigTypeFactory jtemp22;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            JString success;
            JString result;
            success = JR_lit("Restore Successful");
            jtemp20 = AbSqlTableUtil_getInstance();
            result = jtemp20.restoreTable(UserEntityFactory_getInstance(), this.portion);
            jtemp21 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("restore()"));
            }
            { JString jreturnValue = result; JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            JString error;
            error = JR_lit("Failed to restore backup");
            jtemp22 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp22.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("restore()"), e);
            }
            return error;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual JString backup()
   {
      AbSqlTableUtil jtemp23;
      LogConfigTypeFactory jtemp24;
      LogConfigTypeFactory jtemp25;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            JString success;
            JString result;
            success = JR_lit("Restore Successful");
            jtemp23 = AbSqlTableUtil_getInstance();
            result = jtemp23.backupTable(UserEntityFactory_getInstance());
            jtemp24 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp24.TAGHELPER)) {
                this.logUtil.putF(success, this, JR_lit("backup()"));
            }
            { JString jreturnValue = result; JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            JString error;
            error = JR_lit("Failed to make backup");
            jtemp25 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp25.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("backup()"), e);
            }
            return error;
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
};


void UserHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


