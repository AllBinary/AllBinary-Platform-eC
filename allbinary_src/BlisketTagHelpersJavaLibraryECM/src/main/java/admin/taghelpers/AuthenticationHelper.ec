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
import "TagHelper"
import "LogUtil"
import "WeblisketSession"
import "UserRole"
import "HttpServletRequest"
import "HashMap"
import "PageContext"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TagSupport"
import "Calendar"
import "StringMaker"
import "BooleanUtil"
import "BasicUserRole"
import "UserRoleFactory"
import "UserEntityFactory"
import "UserEntityInterface"
import "UserInterface"
import "BasicArrayList"
import "StringUtil"
import "GLOBALS2"
import "BooleanFactory"

public class AuthenticationHelper : TagHelper
{
public:
   LogUtil logUtil;
   WeblisketSession weblisketSession;
   JString authenticated;
   JString sessionUserName;
   UserRole role;
   JString timeout;
   Integer attemptsInteger;

   void jfields_AuthenticationHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AuthenticationHelper jinit_AuthenticationHelper_2_HashMapPageContext(HashMap hashMap, PageContext pageContext)
   {
      {
        jinit_AuthenticationHelper_2_HashMapHttpServletRequest(hashMap, ((HttpServletRequest)(pageContext.getRequest())));
      }
      return this;
   }
   AuthenticationHelper jinit_AuthenticationHelper_2_HashMapHttpServletRequest(HashMap hashMap, HttpServletRequest httpServletRequest)
   {
      LogConfigTypeFactory jtemp1;
      jinit_TagHelper_0();
      jfields_AuthenticationHelper();
      {
        this.weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapHttpServletRequest(hashMap, httpServletRequest);
        this.getFormData();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.AUTHENTICATION)) {
            this.logUtil.putF(this.outputSessionInfo(), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   void getFormData()
   {
        this.authenticated = this.weblisketSession.getAuthentication();
        this.sessionUserName = this.weblisketSession.getUserName();
        this.role = this.weblisketSession.getRole();
        this.attemptsInteger = this.weblisketSession.getAttempts();
        this.timeout = this.weblisketSession.getTimeout();
   }
   virtual Integer invalidateSession()
   {
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.weblisketSession.clear();
            { Integer jreturnValue = (Integer { }).jinit_Integer_1(TagSupport_EVAL_BODY_INCLUDE); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.AUTHENTICATIONERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("invalidateSession()"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Boolean isSessionOld()
   {
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        if (this.role != null) {
            int64 timeCreated;
            int64 sessionTimout;
            Calendar calendar;
            int64 timeFirst;
            timeCreated = this.weblisketSession.getCreationTime();
            sessionTimout = this.role.getSessionTimeout();
            calendar = Calendar_getInstance();
            timeFirst = calendar.getTimeInMillis() - sessionTimout;
            if (timeFirst > timeCreated) {
                jtemp4 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.AUTHENTICATION)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("Session Is Old - Timeout: "));
                    stringBuffer.appendlong(sessionTimout);
                    stringBuffer.append(JR_lit(" Eval: "));
                    stringBuffer.appendlong(timeFirst);
                    stringBuffer.append(JR_lit(" > "));
                    stringBuffer.appendlong(timeCreated);
                    this.logUtil.putF(stringBuffer.toString(), this, JR_lit("isSessionOld()"));
                }
                return true;
            }
        } else {
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.AUTHENTICATION)) {
                this.logUtil.putF(JR_lit("Role Is Not In Session"), this, JR_lit("isSessionOld()"));
            }
        }
        return this.isRarelyUsedSession();
   }
   Boolean isRarelyUsedSession()
   {
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        if (this.role != null) {
            int64 timeCreated;
            int64 lastAccess;
            int64 inactivityAllowed;
            Calendar calendar;
            int64 timeFirst;
            timeCreated = this.weblisketSession.getCreationTime();
            lastAccess = this.weblisketSession.getLastAccessedTime();
            inactivityAllowed = this.role.getSessionInactivityTimeout();
            calendar = Calendar_getInstance();
            timeFirst = calendar.getTimeInMillis() - lastAccess;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.AUTHENTICATION)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Session Is Rarely Used - Timeout: "));
                stringBuffer.appendlong(lastAccess);
                stringBuffer.append(JR_lit(" Eval: "));
                stringBuffer.appendlong(timeFirst);
                stringBuffer.append(JR_lit(" > "));
                stringBuffer.appendlong(inactivityAllowed);
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("isRarelyUsedSession()"));
            }
        } else {
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.AUTHENTICATION)) {
                this.logUtil.putF(JR_lit("Role Is Not In Session"), this, JR_lit("isRarelyUsedSession()"));
            }
        }
        return false;
   }
   virtual JString validRole()
   {
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Trying New login<p/>"));
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to set valid role");
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.AUTHENTICATIONERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("validRole()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString invalidRole()
   {
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            StringMaker stringBuffer;
            this.weblisketSession.setAuthenticated_1(false);
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Sorry your username and password is invalid on this page. "));
            stringBuffer.append(JR_lit("Trying New login<p/>"));
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to set role invalid");
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.AUTHENTICATIONERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("invalidRole()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual bool isAuthenticated()
   {
      BooleanUtil jtemp9;
        jtemp9 = BooleanUtil_getInstance();
        if (jtemp9.getFromString(this.authenticated)) {
            return true;
        } else {
            return false;
        }
   }
   virtual Boolean isAuthenticationSessionValid(BasicArrayList roles)
   {
      LogConfigTypeFactory jtemp10;
      UserRoleFactory jtemp11;
      Boolean jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            if (this.role != null) {
                if (this.isAuthenticated()) {
                    if (this.sessionUserName != null) {
                        BasicUserRole basicUserRole;
                        JObject * basicUserRoleArray;
                        int size;
                        basicUserRole = this.role.getBasicUserRole();
                        basicUserRoleArray = roles.toArray();
                        size = JR_len(basicUserRoleArray);
                        { int index; for (index = 0; index < size; index++) {
                            BasicUserRole mustBeOfRole;
                            mustBeOfRole = ((BasicUserRole)(basicUserRoleArray[index]));
                            if (basicUserRole.equals(mustBeOfRole)) {
                                jtemp11 = UserRoleFactory_getInstance();
                                if (basicUserRole.equals(jtemp11.CUSTOMER)) {
                                    JObject userEntityInterface;
                                    JObject userInterface;
                                    userEntityInterface = UserEntityFactory_getInstance();
                                    userInterface = ((JObject)((void * (*)(void *, void *))JR_method(userEntityInterface, "getUser"))(userEntityInterface, this.sessionUserName));
                                    jtemp12 = ((Boolean)((void * (*)(void *))JR_method(userInterface, "isSessionValid"))(userInterface));
                                    if (!jtemp12.booleanValue()) {
                                        { Boolean jreturnValue = false; JR_pop(&jtry4); return jreturnValue; }
                                    }
                                }
                                { Boolean jreturnValue = true; JR_pop(&jtry4); return jreturnValue; }
                            }
                        } }
                    }
                    { Boolean jreturnValue = false; JR_pop(&jtry4); return jreturnValue; }
                }
            } else {
                jtemp10 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.AUTHENTICATION)) {
                    this.logUtil.putF(JR_lit("Role Is Not In Session"), this, JR_lit("isAuthenticationSessionValid()"));
                }
            }
            { Boolean jreturnValue = false; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.AUTHENTICATIONERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("isAuthenticatedSessionValid()"), e);
            }
            return false;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void nextAttempt()
   {
        if (this.attemptsInteger != null && this.attemptsInteger.intValue() > 0) {
            this.weblisketSession.setAttempts((Integer { }).jinit_Integer_1(this.attemptsInteger.intValue() + 1));
        } else {
            this.weblisketSession.setAttempts((Integer { }).jinit_Integer_1(1));
        }
   }
   virtual Boolean processIfNewLogin(JString userName, JString password)
   {
      LogConfigTypeFactory jtemp14;
      StringUtil jtemp15;
      StringUtil jtemp16;
      Boolean jtemp17;
      LogConfigTypeFactory jtemp18;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.AUTHENTICATIONERROR)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Starting: ")), JR_ofString(userName)), this, JR_lit("processIfNewLogin()"));
            }
            jtemp15 = StringUtil_getInstance();
            jtemp16 = StringUtil_getInstance();
            if (userName != null && userName.compareTo(jtemp15.EMPTY_STRING) != 0 && password != null && password.compareTo(jtemp16.EMPTY_STRING) != 0) {
                JString login;
                JObject userEntityInterface;
                login = null;
                userEntityInterface = UserEntityFactory_getInstance();
                login = ((JString)((void * (*)(void *, void *, void *))JR_method(userEntityInterface, "login"))(userEntityInterface, userName, password));
                if (login.compareTo((GLOBALS2_jclinit(), GLOBALS2_LOGINSUCCESS)) == 0) {
                    JObject userInterface;
                    userInterface = ((JObject)((void * (*)(void *, void *))JR_method(userEntityInterface, "getUser"))(userEntityInterface, userName));
                    jtemp17 = ((Boolean)((void * (*)(void *))JR_method(userInterface, "isSessionValid"))(userInterface));
                    if (jtemp17.booleanValue()) {
                        this.weblisketSession.setAttempts((Integer { }).jinit_Integer_1(0));
                        { Boolean jreturnValue = true; JR_pop(&jtry5); return jreturnValue; }
                    }
                }
                this.nextAttempt();
                { Boolean jreturnValue = false; JR_pop(&jtry5); return jreturnValue; }
            }
            this.nextAttempt();
            { Boolean jreturnValue = false; JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.AUTHENTICATIONERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("processIfNewLogin()"), e);
            }
            return false;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual Boolean processInvalidation()
   {
      BooleanUtil jtemp19;
      BooleanFactory jtemp20;
      LogConfigTypeFactory jtemp21;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            jtemp19 = BooleanUtil_getInstance();
            if (jtemp19.getFromString(this.timeout)) {
                this.invalidateSession();
                { Boolean jreturnValue = true; JR_pop(&jtry6); return jreturnValue; }
            }
            {
                jtemp20 = BooleanFactory_getInstance();
                this.weblisketSession.setTimeout(jtemp20.TRUE_STRING);
                { Boolean jreturnValue = false; JR_pop(&jtry6); return jreturnValue; }
            }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            jtemp21 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.AUTHENTICATIONERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("processInvalidation()"), e);
            }
            return false;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual JString outputSessionInfo()
   {
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            Calendar calendar;
            int64 timeCreated;
            StringMaker stringBuffer;
            int64 lastAccess;
            calendar = Calendar_getInstance();
            timeCreated = this.weblisketSession.getCreationTime();
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            lastAccess = this.weblisketSession.getLastAccessedTime();
            stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Time Since Last Access: ")), JR_ofObject((calendar.getTimeInMillis() - lastAccess)))), JR_ofString(JR_lit("<br/>\n"))));
            if (this.role != null) {
                stringBuffer.append(JR_lit("Auth: "));
                stringBuffer.append(this.authenticated);
                stringBuffer.append(JR_lit(" UserName: "));
                stringBuffer.append(this.sessionUserName);
                stringBuffer.append(JR_lit(" Role: "));
                stringBuffer.append(this.role.toString());
                stringBuffer.append(JR_lit("<br/>\n"));
                stringBuffer.append(JR_lit("Time Left: "));
                stringBuffer.appendlong(((int64) (this.role.getSessionTimeout() - (calendar.getTimeInMillis() - timeCreated))));
                stringBuffer.append(JR_lit("<br/>\n"));
                stringBuffer.append(JR_lit("Inactivity Time Allowed: "));
                stringBuffer.appendlong(this.role.getSessionTimeout());
                stringBuffer.append(JR_lit("<br/>\n"));
                stringBuffer.append(JR_lit("Inactivity Time Allowed: "));
                stringBuffer.appendlong(this.role.getSessionInactivityTimeout());
                stringBuffer.append(JR_lit("<br/>\n"));
            } else {
                stringBuffer.append(JR_lit("Role Is Not Set<br/>\n"));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            return JR_lit("Error");
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual UserRole getRole()
   {
        return this.role;
   }
};


void AuthenticationHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


