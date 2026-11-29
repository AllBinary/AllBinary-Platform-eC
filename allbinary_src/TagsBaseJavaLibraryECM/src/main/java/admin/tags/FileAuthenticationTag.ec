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
// package admin.tags
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CustomTagSupport"
import "LogUtil"
import "BasicWeblisketSession"
import "HttpServletRequest"
import "BasicUserRole"
import "BasicArrayList"
import "WeblisketSessionData"
import "InstallerInfo"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TagSupport"
import "Calendar"
import "StringMaker"
import "BasicUserRoleFactory"
import "BooleanUtil"
import "StringUtil"
import "GLOBALS2"
import "BooleanFactory"
import "AbResponseHandler"
import "JspTagException"

public class FileAuthenticationTag : CustomTagSupport
{
public:
   LogUtil logUtil;
   Integer attemptsInteger;
   BasicWeblisketSession weblisketSession;
   HttpServletRequest request;
   JString command;
   JString userName;
   JString password;
   JString newPassword;
   JString authenticated;
   JString sessionUserName;
   BasicUserRole role;
   JString timeout;
   BasicArrayList roles;

   void jfields_FileAuthenticationTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   FileAuthenticationTag jinit_FileAuthenticationTag_0()
   {
      jinit_CustomTagSupport_0();
      jfields_FileAuthenticationTag();
      {
      }
      return this;
   }
   virtual void setCommand(JString command)
   {
        this.command = command;
   }
   virtual void setUserName(JString userName)
   {
        this.userName = userName;
   }
   virtual void setPassword(JString value)
   {
        this.password = value;
   }
   virtual void setNewPassword(JString value)
   {
        this.newPassword = value;
   }
   virtual void setRoles(BasicArrayList values)
   {
        this.roles = values;
   }
   void makeSessionValid(BasicUserRole storedRole, JString userName)
   {
        this.weblisketSession.setAuthenticated_0();
        this.weblisketSession.setRole(storedRole);
        this.weblisketSession.setUserName(userName);
        this.request.removeAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEUSERNAME));
        this.request.removeAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEPASSWORD));
   }
   void getFormData()
   {
        this.authenticated = this.weblisketSession.getAuthentication();
        this.sessionUserName = this.weblisketSession.getUserName();
        this.role = this.weblisketSession.getRole();
        this.attemptsInteger = this.weblisketSession.getAttempts();
        this.timeout = this.weblisketSession.getTimeout();
   }
   virtual void nextAttempt()
   {
        if (this.attemptsInteger != null && this.attemptsInteger.intValue() > 0) {
            this.weblisketSession.setAttempts((Integer { }).jinit_Integer_1(this.attemptsInteger.intValue() + 1));
        } else {
            this.weblisketSession.setAttempts((Integer { }).jinit_Integer_1(1));
        }
   }
   bool changePassword()
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString userName;
            JString password;
            JString newPassword;
            JString newReenteredPassword;
            InstallerInfo installerInfo;
            userName = this.request.getParameter((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEUSERNAME));
            password = this.request.getParameter((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEPASSWORD));
            newPassword = this.request.getParameter((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLENEWPASSWORD));
            newReenteredPassword = this.request.getParameter((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEREENTERNEWPASSWORD));
            if (newPassword.compareTo(newReenteredPassword) != 0) {
                { bool jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            installerInfo = (InstallerInfo { }).jinit_InstallerInfo_0();
            if (installerInfo.isValid(userName, password)) {
                installerInfo.setPassword(newPassword);
                installerInfo.write();
                this.weblisketSession.setUserName(userName);
                this.weblisketSession.setPassword(newPassword);
                { bool jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            }
            { bool jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("invalidateSession()"), e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   int invalidateSession()
   {
      Integer jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            this.weblisketSession.clear();
            jtemp2 = (Integer { }).jinit_Integer_1(TagSupport_EVAL_BODY_INCLUDE);
            { int jreturnValue = jtemp2.intValue(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("invalidateSession()"), e);
            }
            return TagSupport_SKIP_BODY;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   bool isSessionOld()
   {
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
      Boolean jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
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
                    jtemp5 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.AUTHENTICATION)) {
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
                    { bool jreturnValue = true.booleanValue(); JR_pop(&jtry3); return jreturnValue; }
                }
            } else {
                jtemp4 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.AUTHENTICATION)) {
                    this.logUtil.putF(JR_lit("Role Is Not In Session"), this, JR_lit("isSessionOld()"));
                }
            }
            jtemp6 = this.isRarelyUsedSession();
            { bool jreturnValue = jtemp6.booleanValue(); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("isSessionOld()"), e);
            }
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   Boolean isRarelyUsedSession()
   {
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
        if (this.role != null) {
            int64 timeCreated;
            int64 lastAccess;
            int64 timePassed;
            Calendar calendar;
            int64 timeFirst;
            timeCreated = this.weblisketSession.getCreationTime();
            lastAccess = this.weblisketSession.getLastAccessedTime();
            timePassed = this.role.getSessionInactivityTimeout();
            calendar = Calendar_getInstance();
            timeFirst = calendar.getTimeInMillis() - lastAccess;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.AUTHENTICATION)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Session Is Rarely Used - Timeout: "));
                stringBuffer.appendlong(lastAccess);
                stringBuffer.append(JR_lit(" Eval: "));
                stringBuffer.appendlong(timeFirst);
                stringBuffer.append(JR_lit(" > "));
                stringBuffer.appendlong(timePassed);
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("isRarelyUsedSession()"));
            }
        } else {
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.AUTHENTICATION)) {
                this.logUtil.putF(JR_lit("Role Is Not In Session"), this, JR_lit("isRarelyUsedSession()"));
            }
        }
        return false;
   }
   bool isRoleValid()
   {
      BasicUserRoleFactory jtemp10;
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            jtemp10 = BasicUserRoleFactory_getInstance();
            this.makeSessionValid(jtemp10.INSTALLER, this.userName);
            { bool jreturnValue = true.booleanValue(); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("isRoleValid()"), e);
            }
            return false;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   JString validRole()
   {
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Trying New login<p>"));
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            JString error;
            error = JR_lit("Failed to set valid role");
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("validRole()"), e);
            }
            return error;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   JString invalidRole()
   {
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            StringMaker stringBuffer;
            this.weblisketSession.setAuthenticated_1(false);
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Sorry your username and password is invalid on this page."));
            stringBuffer.append(JR_lit("Trying New login<p>"));
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            JString error;
            error = JR_lit("Failed to set role invalid");
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("invalidRole()"), e);
            }
            return error;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   bool isAuthenticationSessionValid()
   {
      BooleanUtil jtemp14;
      LogConfigTypeFactory jtemp15;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            jtemp14 = BooleanUtil_getInstance();
            if (jtemp14.getFromString(this.authenticated)) {
                int size;
                size = this.roles.size();
                { int index; for (index = 0; index < size; index++) {
                    BasicUserRole mustBeOfRole;
                    mustBeOfRole = ((BasicUserRole)(this.roles.get_(index)));
                    if (this.sessionUserName != null && this.role.equals(mustBeOfRole)) {
                        { bool jreturnValue = true.booleanValue(); JR_pop(&jtry7); return jreturnValue; }
                    }
                } }
                { bool jreturnValue = false.booleanValue(); JR_pop(&jtry7); return jreturnValue; }
            }
            { bool jreturnValue = false.booleanValue(); JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("isAuthenticationSessionValid()"), e);
            }
            return false;
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   bool processIfNewLogin()
   {
      LogConfigTypeFactory jtemp16;
      StringUtil jtemp17;
      StringUtil jtemp18;
      LogConfigTypeFactory jtemp19;
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.TAGHELPERERROR)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Starting for User: ")), JR_ofString(this.userName))), JR_ofString(JR_lit(" Attempt: ")))), JR_ofObject(this.weblisketSession.getAttempts())), this, JR_lit("processIfNewLogin()"));
            }
            jtemp17 = StringUtil_getInstance();
            jtemp18 = StringUtil_getInstance();
            if (this.userName != null && this.userName.compareTo(jtemp17.EMPTY_STRING) != 0 && this.password != null && this.password.compareTo(jtemp18.EMPTY_STRING) != 0) {
                JString login;
                InstallerInfo installerInfo;
                login = null;
                installerInfo = (InstallerInfo { }).jinit_InstallerInfo_0();
                if (installerInfo.isValid(this.userName, this.password)) {
                    login = (GLOBALS2_jclinit(), GLOBALS2_LOGINSUCCESS);
                } else {
                    login = (GLOBALS2_jclinit(), GLOBALS2_LOGINFAILED);
                }
                if (login.compareTo((GLOBALS2_jclinit(), GLOBALS2_LOGINSUCCESS)) == 0) {
                    this.weblisketSession.setAttempts((Integer { }).jinit_Integer_1(0));
                    { bool jreturnValue = true.booleanValue(); JR_pop(&jtry8); return jreturnValue; }
                }
                this.nextAttempt();
                { bool jreturnValue = false.booleanValue(); JR_pop(&jtry8); return jreturnValue; }
            }
            this.nextAttempt();
            { bool jreturnValue = false.booleanValue(); JR_pop(&jtry8); return jreturnValue; }
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("processIfNewLogin()"), e);
            }
            return false;
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   bool processInvalidation()
   {
      BooleanUtil jtemp20;
      BooleanFactory jtemp21;
      LogConfigTypeFactory jtemp22;
        {
            JR_Frame jtry9;
            Throwable jrethrow9 = null;
            JR_push(&jtry9);
            if (setjmp(jtry9.buf) == 0) {
            jtemp20 = BooleanUtil_getInstance();
            if (jtemp20.getFromString(this.timeout)) {
                this.invalidateSession();
                { bool jreturnValue = true.booleanValue(); JR_pop(&jtry9); return jreturnValue; }
            }
            {
                jtemp21 = BooleanFactory_getInstance();
                this.weblisketSession.setTimeout(jtemp21.TRUE_STRING);
                { bool jreturnValue = false.booleanValue(); JR_pop(&jtry9); return jreturnValue; }
            }
            JR_pop(&jtry9);
            } else {
            Throwable jcaught9 = jtry9.exception;
            if (JR_isA(jcaught9, class(Exception))) {
            Exception e = (Exception)jcaught9;
            jtemp22 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp22.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("isSetToInvalidate()"), e);
            }
            return false;
            }
            else jrethrow9 = jcaught9;
            }
            if (jrethrow9 != null) JR_throw(jrethrow9);
        }
   }
   virtual int doStartTag()
   {
      LogConfigTypeFactory jtemp23;
      LogConfigTypeFactory jtemp24;
      LogConfigTypeFactory jtemp25;
      LogConfigTypeFactory jtemp27;
      LogConfigTypeFactory jtemp28;
      StringUtil jtemp29;
      StringUtil jtemp30;
      LogConfigTypeFactory jtemp32;
      LogConfigTypeFactory jtemp33;
      LogConfigTypeFactory jtemp35;
      LogConfigTypeFactory jtemp37;
      LogConfigTypeFactory jtemp38;
      LogConfigTypeFactory jtemp39;
        {
            JR_Frame jtry10;
            Throwable jrethrow10 = null;
            JR_push(&jtry10);
            if (setjmp(jtry10.buf) == 0) {
            StringUtil stringUtil;
            stringUtil = StringUtil_getInstance();
            this.request = ((HttpServletRequest)(this.pageContext.getRequest()));
            this.weblisketSession = (BasicWeblisketSession { }).jinit_BasicWeblisketSession_1(this.pageContext);
            this.getFormData();
            jtemp23 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.JSPTAG)) {
                this.logUtil.putF(JR_lit("Started"), this, this.tagStrings.DO_START_TAG);
            }
            if (this.command != null) {
                if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_CHANGEPASSWORD)) == 0) {
                    jtemp39 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp39.JSPTAG)) {
                        this.logUtil.putF(JR_lit("Change Password"), this, this.tagStrings.DO_START_TAG);
                    }
                    if (!this.changePassword()) {
                        
                        this.pageContext.getOut().print(JR_lit("Password Change Attempt Failed.<p>"));
                        { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_EVAL_BODY_INCLUDE); JR_pop(&jtry10); return jreturnValue; }
                    } else {
                        
                        this.pageContext.getOut().print(JR_lit("Password Changed Successfully.<p>"));
                        { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry10); return jreturnValue; }
                    }
                } else if (this.command.compareTo((WeblisketSessionData_jclinit(), WeblisketSessionData_INVALIDATESESSION)) == 0) {
                    jtemp38 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp38.JSPTAG)) {
                        this.logUtil.putF(JR_lit("INVALIDATESESSION"), this, this.tagStrings.DO_START_TAG);
                    }
                    { int jreturnValue = this.invalidateSession(); JR_pop(&jtry10); return jreturnValue; }
                } else {
                    if (this.isSessionOld()) {
                        if (this.processInvalidation()) {
                            jtemp25 = LogConfigTypeFactory_getInstance();
                            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp25.JSPTAG)) {
                                this.logUtil.putF(JR_lit("Processing Invalidation"), this, this.tagStrings.DO_START_TAG);
                            }
                            
                            this.pageContext.getOut().print(JR_lit("Please login again.<p>"));
                            if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_PROCESSBODYIFAUTHENTICATED)) == 0) {
                                { int jreturnValue = TagSupport_SKIP_BODY; JR_pop(&jtry10); return jreturnValue; }
                            } else {
                                { int jreturnValue = TagSupport_EVAL_BODY_INCLUDE; JR_pop(&jtry10); return jreturnValue; }
                            }
                        } else {
                            jtemp24 = LogConfigTypeFactory_getInstance();
                            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp24.JSPTAG)) {
                                this.logUtil.putF(JR_lit("Preparing session for invalidation"), this, this.tagStrings.DO_START_TAG);
                            }
                            if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_PROCESSBODYIFAUTHENTICATED)) == 0) {
                                { int jreturnValue = TagSupport_SKIP_BODY; JR_pop(&jtry10); return jreturnValue; }
                            } else {
                                { int jreturnValue = TagSupport_EVAL_BODY_INCLUDE; JR_pop(&jtry10); return jreturnValue; }
                            }
                        }
                    }
                    if ((this.userName == null || this.userName.compareTo(stringUtil.EMPTY_STRING) == 0) && (this.password == null || this.password.compareTo(stringUtil.EMPTY_STRING) == 0) && this.roles != null && this.isAuthenticationSessionValid()) {
                        jtemp27 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp27.JSPTAG)) {
                            this.logUtil.putF(JR_lit("Authenticated session is valid"), this, this.tagStrings.DO_START_TAG);
                        }
                        if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_PROCESSBODYIFAUTHENTICATED)) == 0) {
                            { int jreturnValue = TagSupport_EVAL_BODY_INCLUDE; JR_pop(&jtry10); return jreturnValue; }
                        } else {
                            { int jreturnValue = TagSupport_SKIP_BODY; JR_pop(&jtry10); return jreturnValue; }
                        }
                    }
                    if (this.userName != null && this.password != null && this.processIfNewLogin()) {
                        jtemp32 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp32.JSPTAG)) {
                            this.logUtil.putF(JR_lit("Processing new login."), this, this.tagStrings.DO_START_TAG);
                        }
                        if (this.isRoleValid()) {
                            jtemp35 = LogConfigTypeFactory_getInstance();
                            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp35.JSPTAG)) {
                                this.logUtil.putF(JR_lit("Role is valid - Processing new login"), this, this.tagStrings.DO_START_TAG);
                            }
                            
                            this.pageContext.getOut().print(this.validRole());
                            if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_PROCESSBODYIFAUTHENTICATED)) == 0) {
                                { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_EVAL_BODY_INCLUDE); JR_pop(&jtry10); return jreturnValue; }
                            } else {
                                { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry10); return jreturnValue; }
                            }
                        } else {
                            jtemp33 = LogConfigTypeFactory_getInstance();
                            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp33.JSPTAG)) {
                                this.logUtil.putF(JR_lit("Role is not valid - Processing new login"), this, this.tagStrings.DO_START_TAG);
                            }
                            
                            this.pageContext.getOut().print(this.invalidRole());
                            if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_PROCESSBODYIFAUTHENTICATED)) == 0) {
                                { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry10); return jreturnValue; }
                            } else {
                                { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_EVAL_BODY_INCLUDE); JR_pop(&jtry10); return jreturnValue; }
                            }
                        }
                    } else {
                        jtemp28 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp28.JSPTAG)) {
                            this.logUtil.putF(JR_lit("Invalid Login"), this, this.tagStrings.DO_START_TAG);
                        }
                        jtemp29 = StringUtil_getInstance();
                        jtemp30 = StringUtil_getInstance();
                        if (this.userName != null && this.userName.compareTo(jtemp29.EMPTY_STRING) != 0 && this.password != null && this.password.compareTo(jtemp30.EMPTY_STRING) != 0) {
                            
                            this.pageContext.getOut().print(JR_lit("Sorry your username and/or password is invalid.<p>"));
                        }
                    }
                    jtemp37 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp37.JSPTAG)) {
                        StringMaker stringBuffer;
                        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                        stringBuffer.append(JR_lit("Major authentication error - userName: "));
                        stringBuffer.append(this.userName);
                        stringBuffer.append(JR_lit(" Password: "));
                        stringBuffer.append(this.password);
                        stringBuffer.append(JR_lit(" Command: "));
                        stringBuffer.append(this.command);
                        this.logUtil.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG);
                    }
                    if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_PROCESSBODYIFAUTHENTICATED)) == 0) {
                        { int jreturnValue = TagSupport_SKIP_BODY; JR_pop(&jtry10); return jreturnValue; }
                    } else {
                        { int jreturnValue = TagSupport_EVAL_BODY_INCLUDE; JR_pop(&jtry10); return jreturnValue; }
                    }
                }
            }
            { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry10); return jreturnValue; }
            JR_pop(&jtry10);
            } else {
            Throwable jcaught10 = jtry10.exception;
            if (JR_isA(jcaught10, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught10;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY);
            }
            else if (JR_isA(jcaught10, class(Exception))) {
            Exception e = (Exception)jcaught10;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY);
            }
            else jrethrow10 = jcaught10;
            }
            if (jrethrow10 != null) JR_throw(jrethrow10);
        }
   }
};


void FileAuthenticationTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


