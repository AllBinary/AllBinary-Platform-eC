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
// package org.allbinary.logic.communication.smtp.email
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "AbeClientInformationInterface"
import "UserInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AdminEmailInfo"
import "BasicEmailInfo"
import "EmailInfo"
import "AdminUserEmailEventHandlerSingletons"
import "UserEmailEventNameData"
import "UserEmailEventHandler"
import "UserEmailEventHandlerSingletons"

public class NewPasswordEmail : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject abeClientInformation;
   JObject userInterface;
   JString newPassword;

   void jfields_NewPasswordEmail()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   NewPasswordEmail jinit_NewPasswordEmail_3(JObject abeClientInformation, JObject userInterface, JString newPassword)
   {
      jinit_JObject_0();
      jfields_NewPasswordEmail();
      {
        this.abeClientInformation = abeClientInformation;
        this.userInterface = userInterface;
        this.newPassword = newPassword;
      }
      return this;
   }
   virtual void process()
   {
        this.notifyStoreAdmin();
        this.notifyUser();
   }
   void notifyStoreAdmin()
   {
      LogConfigTypeFactory jtemp1;
      AdminUserEmailEventHandlerSingletons jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString emailSubject;
            JString emailBody;
            BasicEmailInfo basicEmailInfo;
            EmailInfo emailInfo;
            UserEmailEventHandler adminUserEmailEventHandler;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.EMAILLOGGING)) {
                this.logUtil.putF(JR_lit("notifyStoreAdmin"), this, JR_lit("notifyStoreAdmin"));
            }
            emailSubject = JR_concat(JR_ofString(JR_lit("New Password For User: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(this.userInterface, "getUserName"))(this.userInterface))));
            emailBody = JR_concat(JR_ofString(JR_lit("New Password: ")), JR_ofString(this.newPassword));
            basicEmailInfo = ((BasicEmailInfo)((AdminEmailInfo { }).jinit_AdminEmailInfo_2(emailSubject, emailBody)));
            emailInfo = (EmailInfo { }).jinit_EmailInfo_1(basicEmailInfo);
            jtemp2 = AdminUserEmailEventHandlerSingletons_getInstance();
            adminUserEmailEventHandler = jtemp2.getInstance2(this.abeClientInformation, (UserEmailEventNameData_jclinit(), UserEmailEventNameData_NEWPASSWORD));
            adminUserEmailEventHandler.receiveEmailInfo((UserEmailEventNameData_jclinit(), UserEmailEventNameData_NEWPASSWORD), emailInfo);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.EMAILLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("emailAdmin"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void notifyUser()
   {
      LogConfigTypeFactory jtemp4;
      UserEmailEventHandlerSingletons jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString subject;
            JString body;
            BasicEmailInfo basicEmailInfo;
            EmailInfo emailInfo;
            UserEmailEventHandler userEmailEventHandler;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.EMAILLOGGING)) {
                this.logUtil.putF(JR_lit("Email User"), this, JR_lit("notifyUser()"));
            }
            subject = JR_lit("New Password");
            body = JR_concat(JR_ofString(JR_lit("New Password: ")), JR_ofString(this.newPassword));
            basicEmailInfo = ((BasicEmailInfo)((AdminEmailInfo { }).jinit_AdminEmailInfo_2(subject, body)));
            emailInfo = (EmailInfo { }).jinit_EmailInfo_1(basicEmailInfo);
            jtemp5 = UserEmailEventHandlerSingletons_getInstance();
            userEmailEventHandler = jtemp5.getInstance3(this.abeClientInformation, (UserEmailEventNameData_jclinit(), UserEmailEventNameData_NEWPASSWORD), this.userInterface);
            userEmailEventHandler.receiveEmailInfo((UserEmailEventNameData_jclinit(), UserEmailEventNameData_NEWPASSWORD), emailInfo);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.EMAILLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("notifyUser"), e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void NewPasswordEmail_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


