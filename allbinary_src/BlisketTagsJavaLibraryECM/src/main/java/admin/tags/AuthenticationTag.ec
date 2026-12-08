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
import "BasicArrayList"
import "HashMap"
import "StringUtil"
import "AuthenticationRequestHelperFactory"
import "Method"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AuthenticationHelperFactory"
import "TagSupport"
import "HttpServletRequest"
import "StringMaker"
import "StdUtil"
import "GLOBALS2"
import "WeblisketSessionData"
import "AbResponseHandler"
import "JspTagException"

public class AuthenticationTag : CustomTagSupport
{
public:
   LogUtil logUtil;
   JString command;
   JString userName;
   JString password;
   JString newPassword;
   BasicArrayList roles;
   HashMap propertiesHashMap;

   void jfields_AuthenticationTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AuthenticationTag jinit_AuthenticationTag_0()
   {
      jinit_CustomTagSupport_0();
      jfields_AuthenticationTag();
      {
        StringUtil stringUtil;
        stringUtil = StringUtil_getInstance();
        this.userName = stringUtil.EMPTY_STRING;
        this.password = stringUtil.EMPTY_STRING;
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
   bool changePassword()
   {
      AuthenticationRequestHelperFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            Method method;
            Boolean result;
            jtemp1 = (AuthenticationRequestHelperFactory { }).jinit_AuthenticationRequestHelperFactory_0();
            anyType = jtemp1.getInstance2(this.propertiesHashMap, this.pageContext);
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("changePassword"), null);
            result = ((Boolean)(method.invoke(anyType, null)));
            { bool jreturnValue = result.booleanValue(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("changePassword()"), e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   bool newPassword()
   {
      AuthenticationRequestHelperFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            Method method;
            Boolean result;
            jtemp3 = (AuthenticationRequestHelperFactory { }).jinit_AuthenticationRequestHelperFactory_0();
            anyType = jtemp3.getInstance2(this.propertiesHashMap, this.pageContext);
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("newPassword"), null);
            result = ((Boolean)(method.invoke(anyType, null)));
            { bool jreturnValue = result.booleanValue(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught2;
            JR_throw(e);
            }
            else if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("newPassword()"), e);
            }
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   int invalidateSession()
   {
      AuthenticationHelperFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            Method method;
            Integer resultInteger;
            jtemp5 = (AuthenticationHelperFactory { }).jinit_AuthenticationHelperFactory_0();
            anyType = jtemp5.getInstance2(this.propertiesHashMap, this.pageContext);
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("invalidateSession"), null);
            resultInteger = ((Integer)(method.invoke(anyType, null)));
            { int jreturnValue = resultInteger.intValue(); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught3;
            JR_throw(e);
            }
            else if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("invalidateSession()"), e);
            }
            return TagSupport_SKIP_BODY;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   bool isSessionOld()
   {
      AuthenticationHelperFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JObject anyType;
            JClass helperClass;
            Method method;
            Boolean resultBoolean;
            jtemp7 = (AuthenticationHelperFactory { }).jinit_AuthenticationHelperFactory_0();
            anyType = jtemp7.getInstance2(this.propertiesHashMap, this.pageContext);
            helperClass = JR_getClass(anyType);
            method = helperClass.getMethod(JR_lit("isSessionOld"), null);
            resultBoolean = ((Boolean)(method.invoke(anyType, null)));
            { bool jreturnValue = resultBoolean.booleanValue(); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught4;
            JR_throw(e);
            }
            else if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("isSessionOld()"), e);
            }
            return false;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   bool isRoleValid()
   {
      AuthenticationRequestHelperFactory jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            JClass * methodParams;
            Method method;
            JObject * methodArgs;
            Boolean resultBoolean;
            jtemp9 = (AuthenticationRequestHelperFactory { }).jinit_AuthenticationRequestHelperFactory_0();
            anyType = jtemp9.getInstance2(this.propertiesHashMap, this.pageContext);
            addressHelperClass = JR_getClass(anyType);
            methodParams = ((JClass *) JR_arrayOfRef(3, JR_getClass(this.userName), JR_getClass(this.password), JR_getClass(this.roles)));
            method = addressHelperClass.getMethod(JR_lit("isRoleValid"), (void *)(methodParams));
            methodArgs = ((JObject *) JR_arrayOfRef(3, this.userName, this.password, this.roles));
            resultBoolean = ((Boolean)(method.invoke(anyType, (void *)(methodArgs))));
            { bool jreturnValue = resultBoolean.booleanValue(); JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught5;
            JR_throw(e);
            }
            else if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("isRoleValid()"), e);
            }
            return false;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   JString validRole()
   {
      AuthenticationHelperFactory jtemp11;
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            Method method;
            JString result;
            jtemp11 = (AuthenticationHelperFactory { }).jinit_AuthenticationHelperFactory_0();
            anyType = jtemp11.getInstance2(this.propertiesHashMap, this.pageContext);
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("validRole"), null);
            result = ((JString)(method.invoke(anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught6;
            JR_throw(e);
            }
            else if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            JString error;
            error = JR_lit("Failed to set valid role");
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("validRole()"), e);
            }
            return error;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   JString invalidRole()
   {
      AuthenticationHelperFactory jtemp13;
      LogConfigTypeFactory jtemp14;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            Method method;
            JString result;
            jtemp13 = (AuthenticationHelperFactory { }).jinit_AuthenticationHelperFactory_0();
            anyType = jtemp13.getInstance2(this.propertiesHashMap, this.pageContext);
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("invalidRole"), null);
            result = ((JString)(method.invoke(anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught7;
            JR_throw(e);
            }
            else if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            JString error;
            error = JR_lit("Failed to set role invalid");
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("invalidRole()"), e);
            }
            return error;
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   bool isAuthenticationSessionValid()
   {
      AuthenticationHelperFactory jtemp15;
      LogConfigTypeFactory jtemp16;
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            JClass * methodParams;
            Method method;
            JObject * methodArgs;
            Boolean resultBoolean;
            jtemp15 = (AuthenticationHelperFactory { }).jinit_AuthenticationHelperFactory_0();
            anyType = jtemp15.getInstance2(this.propertiesHashMap, this.pageContext);
            addressHelperClass = JR_getClass(anyType);
            methodParams = ((JClass *) JR_arrayOfRef(1, JR_getClass(this.roles)));
            method = addressHelperClass.getMethod(JR_lit("isAuthenticationSessionValid"), (void *)(methodParams));
            methodArgs = ((JObject *) JR_arrayOfRef(1, this.roles));
            resultBoolean = ((Boolean)(method.invoke(anyType, (void *)(methodArgs))));
            { bool jreturnValue = resultBoolean.booleanValue(); JR_pop(&jtry8); return jreturnValue; }
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught8;
            JR_throw(e);
            }
            else if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("isAuthenticationSessionValid()"), e);
            }
            return false;
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   bool processIfNewLogin()
   {
      AuthenticationHelperFactory jtemp17;
      LogConfigTypeFactory jtemp18;
        {
            JR_Frame jtry9;
            Throwable jrethrow9 = null;
            JR_push(&jtry9);
            if (setjmp(jtry9.buf) == 0) {
            JObject anyType;
            JClass helperClass;
            JClass * methodParams;
            Method method;
            JObject * methodArgs;
            Boolean resultBoolean;
            jtemp17 = (AuthenticationHelperFactory { }).jinit_AuthenticationHelperFactory_0();
            anyType = jtemp17.getInstance2(this.propertiesHashMap, this.pageContext);
            helperClass = JR_getClass(anyType);
            methodParams = ((JClass *) JR_arrayOfRef(2, JR_getClass(this.userName), JR_getClass(this.password)));
            method = helperClass.getMethod(JR_lit("processIfNewLogin"), (void *)(methodParams));
            methodArgs = ((JObject *) JR_arrayOfRef(2, this.userName, this.password));
            resultBoolean = ((Boolean)(method.invoke(anyType, (void *)(methodArgs))));
            { bool jreturnValue = resultBoolean.booleanValue(); JR_pop(&jtry9); return jreturnValue; }
            JR_pop(&jtry9);
            } else {
            Throwable jcaught9 = jtry9.exception;
            if (JR_isA(jcaught9, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught9;
            JR_throw(e);
            }
            else if (JR_isA(jcaught9, class(Exception))) {
            Exception e = (Exception)jcaught9;
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("processIfNewLogin()"), e);
            }
            return false;
            }
            else jrethrow9 = jcaught9;
            }
            if (jrethrow9 != null) JR_throw(jrethrow9);
        }
   }
   bool processInvalidation()
   {
      AuthenticationHelperFactory jtemp19;
      LogConfigTypeFactory jtemp20;
        {
            JR_Frame jtry10;
            Throwable jrethrow10 = null;
            JR_push(&jtry10);
            if (setjmp(jtry10.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            Method method;
            Boolean resultBoolean;
            jtemp19 = (AuthenticationHelperFactory { }).jinit_AuthenticationHelperFactory_0();
            anyType = jtemp19.getInstance2(this.propertiesHashMap, this.pageContext);
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("processInvalidation"), null);
            resultBoolean = ((Boolean)(method.invoke(anyType, null)));
            { bool jreturnValue = resultBoolean.booleanValue(); JR_pop(&jtry10); return jreturnValue; }
            JR_pop(&jtry10);
            } else {
            Throwable jcaught10 = jtry10.exception;
            if (JR_isA(jcaught10, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught10;
            JR_throw(e);
            }
            else if (JR_isA(jcaught10, class(Exception))) {
            Exception e = (Exception)jcaught10;
            jtemp20 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("isSetToInvalidate()"), e);
            }
            return false;
            }
            else jrethrow10 = jcaught10;
            }
            if (jrethrow10 != null) JR_throw(jrethrow10);
        }
   }
   virtual int doStartTag()
   {
      LogConfigTypeFactory jtemp21;
      StdUtil jtemp22;
      LogConfigTypeFactory jtemp23;
      LogConfigTypeFactory jtemp24;
      LogConfigTypeFactory jtemp26;
      LogConfigTypeFactory jtemp27;
      LogConfigTypeFactory jtemp29;
      LogConfigTypeFactory jtemp30;
      LogConfigTypeFactory jtemp32;
      LogConfigTypeFactory jtemp34;
      StringMaker jtemp35;
      StringMaker jtemp36;
      StringMaker jtemp37;
      StringMaker jtemp38;
      StringMaker jtemp39;
      StringMaker jtemp40;
      StringMaker jtemp41;
      LogConfigTypeFactory jtemp42;
      LogConfigTypeFactory jtemp43;
      LogConfigTypeFactory jtemp46;
        {
            JR_Frame jtry11;
            Throwable jrethrow11 = null;
            JR_push(&jtry11);
            if (setjmp(jtry11.buf) == 0) {
            StringUtil stringUtil;
            stringUtil = StringUtil_getInstance();
            jtemp21 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.JSPTAG)) {
                HttpServletRequest request;
                StringMaker stringBuffer;
                request = ((HttpServletRequest)(this.pageContext.getRequest()));
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit(" Request URI: "));
                stringBuffer.append(request.getRequestURI());
                this.logUtil.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG);
            }
            if (this.command != null) {
                jtemp22 = StdUtil_getInstance();
                this.propertiesHashMap = jtemp22.createHashMap();
                if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_NEWPASSWORD)) == 0) {
                    jtemp46 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp46.JSPTAG)) {
                        this.logUtil.putF(JR_lit("New Password"), this, this.tagStrings.DO_START_TAG);
                    }
                    if (!this.newPassword()) {
                        
                        this.pageContext.getOut().print(JR_lit("New Password Request Failed.<p/>"));
                        { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_EVAL_BODY_INCLUDE); JR_pop(&jtry11); return jreturnValue; }
                    } else {
                        
                        this.pageContext.getOut().print(JR_lit("New Password Was Sent.<p/>"));
                        { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry11); return jreturnValue; }
                    }
                } else if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_CHANGEPASSWORD)) == 0) {
                    jtemp43 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp43.JSPTAG)) {
                        this.logUtil.putF(JR_lit("Change Password"), this, this.tagStrings.DO_START_TAG);
                    }
                    if (!this.changePassword()) {
                        
                        this.pageContext.getOut().print(JR_lit("Password Change Attempt Failed.<p/>"));
                        { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_EVAL_BODY_INCLUDE); JR_pop(&jtry11); return jreturnValue; }
                    } else {
                        
                        this.pageContext.getOut().print(JR_lit("Password Changed Successfully.<p/>"));
                        { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry11); return jreturnValue; }
                    }
                } else if (this.command.compareTo((WeblisketSessionData_jclinit(), WeblisketSessionData_INVALIDATESESSION)) == 0) {
                    jtemp42 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp42.JSPTAG)) {
                        this.logUtil.putF(JR_lit("INVALIDATESESSION"), this, this.tagStrings.DO_START_TAG);
                    }
                    { int jreturnValue = this.invalidateSession(); JR_pop(&jtry11); return jreturnValue; }
                } else {
                    if (this.isSessionOld()) {
                        if (this.processInvalidation()) {
                            jtemp24 = LogConfigTypeFactory_getInstance();
                            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp24.JSPTAG)) {
                                this.logUtil.putF(JR_lit("Processing Invalidation"), this, this.tagStrings.DO_START_TAG);
                            }
                            
                            this.pageContext.getOut().print(JR_lit("Please login again.<p>"));
                            if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_PROCESSBODYIFAUTHENTICATED)) == 0) {
                                { int jreturnValue = TagSupport_SKIP_BODY; JR_pop(&jtry11); return jreturnValue; }
                            } else {
                                { int jreturnValue = TagSupport_EVAL_BODY_INCLUDE; JR_pop(&jtry11); return jreturnValue; }
                            }
                        } else {
                            jtemp23 = LogConfigTypeFactory_getInstance();
                            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.JSPTAG)) {
                                this.logUtil.putF(JR_lit("Preparing session for invalidation"), this, this.tagStrings.DO_START_TAG);
                            }
                            if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_PROCESSBODYIFAUTHENTICATED)) == 0) {
                                { int jreturnValue = TagSupport_SKIP_BODY; JR_pop(&jtry11); return jreturnValue; }
                            } else {
                                { int jreturnValue = TagSupport_EVAL_BODY_INCLUDE; JR_pop(&jtry11); return jreturnValue; }
                            }
                        }
                    }
                    if ((this.userName == null || this.userName.compareTo(stringUtil.EMPTY_STRING) == 0) && (this.password == null || this.password.compareTo(stringUtil.EMPTY_STRING) == 0) && this.roles != null && this.isAuthenticationSessionValid()) {
                        jtemp26 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp26.JSPTAG)) {
                            this.logUtil.putF(JR_lit("Authenticated session is valid"), this, this.tagStrings.DO_START_TAG);
                        }
                        if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_PROCESSBODYIFAUTHENTICATED)) == 0) {
                            { int jreturnValue = TagSupport_EVAL_BODY_INCLUDE; JR_pop(&jtry11); return jreturnValue; }
                        } else {
                            { int jreturnValue = TagSupport_SKIP_BODY; JR_pop(&jtry11); return jreturnValue; }
                        }
                    }
                    if (this.userName != null && this.password != null && this.processIfNewLogin()) {
                        jtemp29 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp29.JSPTAG)) {
                            this.logUtil.putF(JR_lit("Processing new login."), this, this.tagStrings.DO_START_TAG);
                        }
                        if (this.isRoleValid()) {
                            jtemp32 = LogConfigTypeFactory_getInstance();
                            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp32.JSPTAG)) {
                                this.logUtil.putF(JR_lit("Role is valid - Processing new login"), this, this.tagStrings.DO_START_TAG);
                            }
                            
                            this.pageContext.getOut().print(this.validRole());
                            if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_PROCESSBODYIFAUTHENTICATED)) == 0) {
                                { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_EVAL_BODY_INCLUDE); JR_pop(&jtry11); return jreturnValue; }
                            } else {
                                { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry11); return jreturnValue; }
                            }
                        } else {
                            jtemp30 = LogConfigTypeFactory_getInstance();
                            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp30.JSPTAG)) {
                                this.logUtil.putF(JR_lit("Role is not valid - Processing new login"), this, this.tagStrings.DO_START_TAG);
                            }
                            
                            this.pageContext.getOut().print(this.invalidRole());
                            if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_PROCESSBODYIFAUTHENTICATED)) == 0) {
                                { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry11); return jreturnValue; }
                            } else {
                                { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_EVAL_BODY_INCLUDE); JR_pop(&jtry11); return jreturnValue; }
                            }
                        }
                    } else {
                        jtemp27 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp27.JSPTAG)) {
                            this.logUtil.putF(JR_lit("Invalid Login"), this, this.tagStrings.DO_START_TAG);
                        }
                        if (this.userName != null && this.userName.compareTo(stringUtil.EMPTY_STRING) != 0 && this.password != null && this.password.compareTo(stringUtil.EMPTY_STRING) != 0) {
                            
                            this.pageContext.getOut().print(JR_lit("Sorry your username and/or password is invalid.<p/>"));
                        }
                    }
                    jtemp34 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp34.JSPTAG)) {
                        jtemp41 = (StringMaker { }).jinit_StringMaker_0();
                        jtemp40 = jtemp41.append(JR_lit("Major authentication error - userName: "));
                        jtemp39 = jtemp40.append(this.userName);
                        jtemp38 = jtemp39.append(JR_lit(" Password: "));
                        jtemp37 = jtemp38.append(this.password);
                        jtemp36 = jtemp37.append(JR_lit(" Command: "));
                        jtemp35 = jtemp36.append(this.command);
                        this.logUtil.putF(jtemp35.toString(), this, this.tagStrings.DO_START_TAG);
                    }
                    if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_PROCESSBODYIFAUTHENTICATED)) == 0) {
                        { int jreturnValue = TagSupport_SKIP_BODY; JR_pop(&jtry11); return jreturnValue; }
                    } else {
                        { int jreturnValue = TagSupport_EVAL_BODY_INCLUDE; JR_pop(&jtry11); return jreturnValue; }
                    }
                }
            }
            { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry11); return jreturnValue; }
            JR_pop(&jtry11);
            } else {
            Throwable jcaught11 = jtry11.exception;
            if (JR_isA(jcaught11, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught11;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY);
            }
            else if (JR_isA(jcaught11, class(Exception))) {
            Exception e = (Exception)jcaught11;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY);
            }
            else jrethrow11 = jcaught11;
            }
            if (jrethrow11 != null) JR_throw(jrethrow11);
        }
   }
};


void AuthenticationTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


