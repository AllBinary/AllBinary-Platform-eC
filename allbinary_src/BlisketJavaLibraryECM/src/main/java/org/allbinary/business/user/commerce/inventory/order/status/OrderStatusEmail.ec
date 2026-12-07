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
// package org.allbinary.business.user.commerce.inventory.order.status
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
import "OrderHistory"
import "StoreFrontInterface"
import "UserInterface"
import "StoreFrontFactory"
import "UserEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AdminEmailInfo"
import "BasicEmailInfo"
import "StoreEmailInfo"
import "EmailInfo"
import "UserEmailEventNameData"
import "AdminUserEmailEventHandlerSingletons"
import "UserEmailEventHandler"
import "StoreAdminUserEmailEventHandlerSingletons"
import "UserEmailEventHandlerSingletons"

public class OrderStatusEmail : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject abeClientInformation;
   OrderHistory orderHistory;
   JObject storeFrontInterface;
   JObject user;

   void jfields_OrderStatusEmail()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   OrderStatusEmail jinit_OrderStatusEmail_2(JObject abeClientInformation, OrderHistory orderHistory)
   {
      UserEntity jtemp1;
      jinit_JObject_0();
      jfields_OrderStatusEmail();
      {
        JString storeName;
        this.abeClientInformation = abeClientInformation;
        this.orderHistory = orderHistory;
        storeName = orderHistory.getStoreName();
        this.storeFrontInterface = StoreFrontFactory_getInstance1(storeName);
        jtemp1 = UserEntityFactory_getInstance();
        this.user = jtemp1.getUser(orderHistory.getUserName());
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
      LogConfigTypeFactory jtemp2;
      AdminUserEmailEventHandlerSingletons jtemp3;
      StoreAdminUserEmailEventHandlerSingletons jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString adminEmailSubject;
            JString adminEmailTextBody;
            BasicEmailInfo adminBasicEmailInfo;
            BasicEmailInfo storeAdminBasicEmailInfo;
            EmailInfo storeAdminEmailInfo;
            EmailInfo adminEmailInfo;
            UserEmailEventNameData userEmailEventNameData;
            UserEmailEventHandler adminUserEmailEventHandler;
            UserEmailEventHandler storeAdminUserEmailEventHandler;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.EMAILLOGGING)) {
                this.logUtil.putF(JR_lit("Order Email"), this, JR_lit("emailStoreAdmin"));
            }
            adminEmailSubject = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Order ")), JR_ofString(this.orderHistory.getStatus()))), JR_ofString(JR_lit(" Attempt")));
            adminEmailTextBody = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Order attempt: ")), JR_ofObject(this.orderHistory.getId()))), JR_ofString(JR_lit(" Preprocessing by: ")))), JR_ofString(((JString)((void * (*)(void *))JR_method(this.user, "getUserName"))(this.user))));
            adminBasicEmailInfo = ((BasicEmailInfo)((AdminEmailInfo { }).jinit_AdminEmailInfo_2(adminEmailSubject, adminEmailTextBody)));
            storeAdminBasicEmailInfo = ((BasicEmailInfo)((StoreEmailInfo { }).jinit_StoreEmailInfo_3(this.storeFrontInterface, adminEmailSubject, adminEmailTextBody)));
            storeAdminEmailInfo = (EmailInfo { }).jinit_EmailInfo_1(storeAdminBasicEmailInfo);
            adminEmailInfo = (EmailInfo { }).jinit_EmailInfo_1(adminBasicEmailInfo);
            userEmailEventNameData = UserEmailEventNameData_getInstance1(this.orderHistory.getStatus());
            jtemp3 = AdminUserEmailEventHandlerSingletons_getInstance();
            adminUserEmailEventHandler = jtemp3.getInstance2(this.abeClientInformation, userEmailEventNameData);
            jtemp4 = StoreAdminUserEmailEventHandlerSingletons_getInstance();
            storeAdminUserEmailEventHandler = jtemp4.getInstance3(userEmailEventNameData, this.abeClientInformation, this.storeFrontInterface);
            storeAdminUserEmailEventHandler.receiveEmailInfo(userEmailEventNameData, storeAdminEmailInfo);
            adminUserEmailEventHandler.receiveEmailInfo(userEmailEventNameData, adminEmailInfo);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.EMAILLOGGINGERROR)) {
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
      LogConfigTypeFactory jtemp6;
      UserEmailEventHandlerSingletons jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString subject;
            JString textBody;
            BasicEmailInfo basicEmailInfo;
            EmailInfo emailInfo;
            UserEmailEventNameData userEmailEventNameData;
            UserEmailEventHandler userEmailEventHandler;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.EMAILLOGGING)) {
                this.logUtil.putF(JR_lit("Email User"), this, JR_lit("notifyUser()"));
            }
            subject = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Order ")), JR_ofString(this.orderHistory.getStatus()))), JR_ofString(JR_lit(" Attempt")));
            textBody = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Order attempt: ")), JR_ofObject(this.orderHistory.getId()))), JR_ofString(JR_lit(" Preprocessing by: ")))), JR_ofString(((JString)((void * (*)(void *))JR_method(this.user, "getUserName"))(this.user))));
            basicEmailInfo = ((BasicEmailInfo)((StoreEmailInfo { }).jinit_StoreEmailInfo_3(this.storeFrontInterface, subject, textBody)));
            emailInfo = (EmailInfo { }).jinit_EmailInfo_1(basicEmailInfo);
            userEmailEventNameData = UserEmailEventNameData_getInstance1(this.orderHistory.getStatus());
            jtemp7 = UserEmailEventHandlerSingletons_getInstance();
            userEmailEventHandler = jtemp7.getInstance3(this.abeClientInformation, userEmailEventNameData, this.user);
            userEmailEventHandler.receiveEmailInfo(userEmailEventNameData, emailInfo);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.EMAILLOGGINGERROR)) {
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


void OrderStatusEmail_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


