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
// package org.allbinary.business.user.username
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "UserData"
import "HashMap"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "BooleanFactory"
import "StringValidationUtil"
import "StringUtil"

public class UserName : JObject
{
public:
   LogUtil logUtil;
   JString userName;

   void jfields_UserName()
   {
    this.logUtil = LogUtil_getInstance();
   }
   UserName jinit_UserName_0()
   {
      jinit_JObject_0();
      jfields_UserName();
      {
      }
      return this;
   }
   UserName jinit_UserName_1(HashMap hashMap)
   {
      jinit_JObject_0();
      jfields_UserName();
      {
        this.userName = ((JString)(hashMap.get_((UserData_jclinit(), UserData_USERNAME))));
      }
      return this;
   }
   virtual Boolean isValid_0()
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { Boolean jreturnValue = this.isValid_1(this.userName); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to validate form"), this, JR_lit("isUserNameValid()"), e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString get_()
   {
        return this.userName;
   }
   virtual Boolean isValid_1(JString aUserName)
   {
      LogConfigTypeFactory jtemp2;
      StringValidationUtil jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            BooleanFactory booleanFactory;
            Boolean valid;
            booleanFactory = BooleanFactory_getInstance();
            valid = booleanFactory.TRUE;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VALIDATION)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("UserName: ")), JR_ofString(aUserName)), this, commonStrings.IS_VALID);
            }
            jtemp3 = StringValidationUtil_getInstance();
            if (!jtemp3.isValidRequired(aUserName, 5, (UserData_jclinit(), UserData_MAXLEN))) {
                jtemp4 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VALIDATION)) {
                    this.logUtil.putF(JR_lit("UserName is invalid"), this, commonStrings.IS_VALID);
                }
                valid = booleanFactory.FALSE;
            }
            { Boolean jreturnValue = valid; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to validate form"), this, commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};

UserName UserName_instance;

void UserName_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UserName_instance = (UserName { }).jinit_UserName_0();
}

UserName UserName_getInstance()
{
        return (UserName_jclinit(), UserName_instance);
}

JString UserName_getValidationInfo(JString aUserName)
{
      StringValidationUtil jtemp6;
      StringUtil jtemp7;
        jtemp6 = StringValidationUtil_getInstance();
        if (!jtemp6.isValidRequired(aUserName, 5, (UserData_jclinit(), UserData_MAXLEN))) {
            return JR_lit("Please enter a User Name with more than 5 characters.<br/>");
        }
        jtemp7 = StringUtil_getInstance();
        return jtemp7.EMPTY_STRING;
}


