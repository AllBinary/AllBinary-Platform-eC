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
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "WeblisketSession"
import "HttpServletRequest"
import "HashMap"
import "PageContext"
import "WeblisketSessionData"
import "UserData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "UserEntityFactory"
import "UserEntityInterface"
import "UserInterface"
import "NewPasswordEmail"
import "Password"
import "GLOBALS2"
import "BasicUserRole"
import "WeblisketSessionInterface"
import "StringMaker"
import "BasicArrayList"

public class AuthenticationRequestHelper : TagHelper
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;
   WeblisketSession weblisketSession;
   HttpServletRequest request;

   void jfields_AuthenticationRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
   }
   AuthenticationRequestHelper jinit_AuthenticationRequestHelper_2_HashMapPageContext(HashMap hashMap, PageContext pageContext)
   {
      jinit_TagHelper_0();
      jfields_AuthenticationRequestHelper();
      {
        this.weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(hashMap, pageContext);
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
      }
      return this;
   }
   AuthenticationRequestHelper jinit_AuthenticationRequestHelper_2_HashMapHttpServletRequest(HashMap hashMap, HttpServletRequest httpServletRequest)
   {
      jinit_TagHelper_0();
      jfields_AuthenticationRequestHelper();
      {
        this.weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapHttpServletRequest(hashMap, httpServletRequest);
        this.request = httpServletRequest;
      }
      return this;
   }
   JString generateNewPassword()
   {
      JString jtemp1;
      JString jtemp2;
        if (this.weblisketSession != null && this.weblisketSession.getId() != null) {
            int startIndex;
            jtemp1 = this.weblisketSession.getId();
            startIndex = jtemp1.length();
            if (startIndex >= 8) {
                jtemp2 = this.weblisketSession.getId();
                return jtemp2.substring_1(startIndex - 8);
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Error Generating New Password")));
            }
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Session Available For Generating New Password")));
        }
   }
   virtual Boolean newPassword()
   {
      LogConfigTypeFactory jtemp3;
      JString jtemp4;
      JString jtemp5;
      LogConfigTypeFactory jtemp6;
      UserEntity jtemp7;
      NewPasswordEmail jtemp8;
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString userName;
            JString email;
            JObject userEntityInterface;
            JObject userInterface;
            JString newPassword;
            HashMap newPasswordHashMap;
            userName = this.request.getParameter((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEUSERNAME));
            email = this.request.getParameter((UserData_jclinit(), UserData_MAINEMAIL));
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.TAGHELPER)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Generating New Password For: ")), JR_ofString(userName)), this, JR_lit("newPassword()"));
            }
            userEntityInterface = UserEntityFactory_getInstance();
            userInterface = ((JObject)((void * (*)(void *, void *))JR_method(userEntityInterface, "getUser"))(userEntityInterface, userName));
            jtemp4 = ((JString)((void * (*)(void *))JR_method(userInterface, "getMainEmail"))(userInterface));
            if (jtemp4.compareTo(email) != 0) {
                jtemp5 = ((JString)((void * (*)(void *))JR_method(userInterface, "getSecondaryEmail"))(userInterface));
                if (((JString)((void * (*)(void *))JR_method(userInterface, "getSecondaryEmail"))(userInterface)) != null && jtemp5.compareTo(email) != 0) {
                    jtemp6 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.TAGHELPER)) {
                        this.logUtil.putF(JR_lit("Requested Email Is Not In User Profile"), this, JR_lit("newPassword()"));
                    }
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
            }
            newPassword = this.generateNewPassword();
            ((void (*)(void *, void *))JR_method(userInterface, "setPassword"))(userInterface, newPassword);
            newPasswordHashMap = ((HashMap)((void * (*)(void *))JR_method(userInterface, "toPasswordHashMap"))(userInterface));
            jtemp7 = UserEntityFactory_getInstance();
            jtemp7.update(userName, newPasswordHashMap);
            jtemp8 = (NewPasswordEmail { }).jinit_NewPasswordEmail_3(this.abeClientInformation, userInterface, newPassword);
            jtemp8.process();
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.TAGHELPER)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Generated New Password For: ")), JR_ofString(userName)), this, JR_lit("newPassword()"));
            }
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("newPassword()"), e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Boolean changePassword()
   {
      LogConfigTypeFactory jtemp11;
      Boolean jtemp12;
      LogConfigTypeFactory jtemp13;
      LogConfigTypeFactory jtemp14;
      LogConfigTypeFactory jtemp15;
      UserEntity jtemp16;
      NewPasswordEmail jtemp17;
      LogConfigTypeFactory jtemp18;
      LogConfigTypeFactory jtemp19;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString userName;
            JString passwordString;
            JString newPassword;
            JString newReenteredPassword;
            Password password;
            JString sessionPassword;
            JObject userEntityInterface;
            JObject userInterface;
            JString login;
            userName = this.request.getParameter((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEUSERNAME));
            passwordString = this.request.getParameter((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEPASSWORD));
            newPassword = this.request.getParameter((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLENEWPASSWORD));
            newReenteredPassword = this.request.getParameter((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEREENTERNEWPASSWORD));
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.TAGHELPER)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Changing Password For User: ")), JR_ofString(userName)), this, JR_lit("changePassword()"));
            }
            password = (Password { }).jinit_Password_1(newPassword);
            jtemp12 = password.isValid();
            if (!jtemp12.booleanValue()) {
                jtemp13 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.TAGHELPER)) {
                    this.logUtil.putF(JR_lit("New Password Is Not Valid"), this, JR_lit("changePassword()"));
                }
                { Boolean jreturnValue = false; JR_pop(&jtry2); return jreturnValue; }
            }
            if (newPassword.compareTo(newReenteredPassword) != 0) {
                jtemp14 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.TAGHELPER)) {
                    this.logUtil.putF(JR_lit("New Password Fields Do Not Match"), this, JR_lit("changePassword()"));
                }
                { Boolean jreturnValue = false; JR_pop(&jtry2); return jreturnValue; }
            }
            sessionPassword = this.weblisketSession.getPassword();
            userEntityInterface = UserEntityFactory_getInstance();
            userInterface = ((JObject)((void * (*)(void *, void *))JR_method(userEntityInterface, "getUser"))(userEntityInterface, userName));
            login = ((JString)((void * (*)(void *, void *, void *))JR_method(userEntityInterface, "login"))(userEntityInterface, userName, passwordString));
            if (login.compareTo((GLOBALS2_jclinit(), GLOBALS2_LOGINSUCCESS)) == 0) {
                HashMap newPasswordHashMap;
                jtemp15 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.TAGHELPER)) {
                    this.logUtil.putF(JR_lit("Authentication Successful"), this, JR_lit("changePassword()"));
                }
                newPasswordHashMap = password.toHashMap(null);
                jtemp16 = UserEntityFactory_getInstance();
                jtemp16.update(userName, newPasswordHashMap);
                jtemp17 = (NewPasswordEmail { }).jinit_NewPasswordEmail_3(this.abeClientInformation, userInterface, newPassword);
                jtemp17.process();
                { Boolean jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            }
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.TAGHELPER)) {
                this.logUtil.putF(JR_lit("Authentication Failed"), this, JR_lit("changePassword()"));
            }
            { Boolean jreturnValue = false; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.TAGHELPERERROR)) {
                this.logUtil.put(JR_lit("Authentication Failed"), this, JR_lit("changePassword()"), e);
            }
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Boolean isRoleValid(JString userName, JString password, BasicArrayList roles)
   {
      LogConfigTypeFactory jtemp20;
      BasicUserRole jtemp21;
      UserRole jtemp22;
      LogConfigTypeFactory jtemp23;
      UserRole jtemp24;
      LogConfigTypeFactory jtemp25;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject userEntityInterface;
            JObject userInterface;
            JObject * basicUserRoleArray;
            int size;
            userEntityInterface = UserEntityFactory_getInstance();
            userInterface = ((JObject)((void * (*)(void *, void *))JR_method(userEntityInterface, "getUser"))(userEntityInterface, userName));
            if (((UserRole)((void * (*)(void *))JR_method(userInterface, "getRole"))(userInterface)) == null) {
                jtemp20 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.TAGHELPER)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Role is null: ")), JR_ofObject(((UserRole)((void * (*)(void *))JR_method(userInterface, "getRole"))(userInterface))))), JR_ofString(JR_lit(" Valid Roles: ")))), JR_ofString(roles.toString())), this, JR_lit("isRoleValid()"));
                }
                { Boolean jreturnValue = false; JR_pop(&jtry3); return jreturnValue; }
            }
            basicUserRoleArray = roles.toArray();
            size = JR_len(basicUserRoleArray);
            { int index; for (index = 0; index < size; index++) {
                BasicUserRole nextRole;
                nextRole = ((BasicUserRole)(basicUserRoleArray[index]));
                jtemp22 = ((UserRole)((void * (*)(void *))JR_method(userInterface, "getRole"))(userInterface));
                jtemp21 = jtemp22.getBasicUserRole();
                if (jtemp21.equals(nextRole)) {
                    ((void (*)(void *, void *))JR_method(userInterface, "validateSession"))(userInterface, ((JObject)(this.weblisketSession)));
                    this.request.removeAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEUSERNAME));
                    this.request.removeAttribute((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEPASSWORD));
                    { Boolean jreturnValue = true; JR_pop(&jtry3); return jreturnValue; }
                }
            } }
            jtemp23 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.TAGHELPER)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Role is not valid: "));
                jtemp24 = ((UserRole)((void * (*)(void *))JR_method(userInterface, "getRole"))(userInterface));
                stringBuffer.append(jtemp24.toString());
                stringBuffer.append(JR_lit(" Valid Roles: "));
                stringBuffer.append(roles.toString());
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("isRoleValid()"));
            }
            { Boolean jreturnValue = false; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp25 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp25.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("isRoleValid()"), e);
            }
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void AuthenticationRequestHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


