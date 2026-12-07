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
import "BasicTable"
import "LogUtil"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "WeblisketSession"
import "StoreFrontInterface"
import "Portion"
import "StoreFrontData"
import "StoreFront"
import "StoreFrontFactory"
import "HashMap"
import "PageContext"
import "UserEntityFactory"
import "UserInterface"
import "StringMaker"
import "StoreEmailInfo"
import "BasicEmailInfo"
import "EmailInfo"
import "UserEmailEventHandlerSingletons"
import "UserEmailEventNameData"
import "UserEmailEventHandler"
import "QuoteRequest"
import "AdminUserEmailEventHandlerSingletons"
import "StoreAdminUserEmailEventHandlerSingletons"
import "QuoteRequestEntityFactory"
import "QuoteRequestEntity"
import "BasicArrayList"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbSqlTableUtil"

public class QuoteHelper : BasicTable
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;
   WeblisketSession weblisketSession;
   JObject storeFrontInterface;
   Portion portion;

   void jfields_QuoteHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
   }
   QuoteHelper jinit_QuoteHelper_2(HashMap hashMap, PageContext pageContext)
   {
      StoreFrontData jtemp1;
      jinit_BasicTable_0();
      jfields_QuoteHelper();
      {
        JString storeName;
        jtemp1 = StoreFrontData_getInstance();
        storeName = ((JString)(hashMap.get_(jtemp1.NAME)));
        if (storeName != null) {
            this.storeFrontInterface = StoreFrontFactory_getInstance1(storeName);
        } else {
            this.storeFrontInterface = (StoreFront { }).jinit_StoreFront_0();
        }
        this.weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(hashMap, pageContext);
        this.portion = (Portion { }).jinit_Portion_1(hashMap);
      }
      return this;
   }
   void emailUser(QuoteRequest quoteRequest)
   {
      UserEntity jtemp2;
      UserEmailEventHandlerSingletons jtemp3;
        JObject user;
        JString userEmailSubject;
        StringMaker stringBuffer;
        JString userEmailTextBody;
        BasicEmailInfo basicEmailInfo;
        EmailInfo emailInfo;
        UserEmailEventHandler userEmailEventHandler;
        jtemp2 = UserEntityFactory_getInstance();
        user = jtemp2.getUser(quoteRequest.getUserName());
        userEmailSubject = JR_lit("Quote Request Receipt");
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("This is just a verification email. "));
        stringBuffer.append(JR_lit("We usually respond to quote request within 24 hours."));
        stringBuffer.append(JR_lit("\n\nThank You For Your Business."));
        userEmailTextBody = stringBuffer.toString();
        basicEmailInfo = ((BasicEmailInfo)((StoreEmailInfo { }).jinit_StoreEmailInfo_3(this.storeFrontInterface, userEmailSubject, userEmailTextBody)));
        emailInfo = (EmailInfo { }).jinit_EmailInfo_1(basicEmailInfo);
        jtemp3 = UserEmailEventHandlerSingletons_getInstance();
        userEmailEventHandler = jtemp3.getInstance3(this.abeClientInformation, (UserEmailEventNameData_jclinit(), UserEmailEventNameData_QUOTEREQUEST), user);
        userEmailEventHandler.receiveEmailInfo((UserEmailEventNameData_jclinit(), UserEmailEventNameData_QUOTEREQUEST), emailInfo);
   }
   void emailAdmins(QuoteRequest quoteRequest)
   {
      AdminUserEmailEventHandlerSingletons jtemp4;
      StoreAdminUserEmailEventHandlerSingletons jtemp5;
        JString adminEmailSubject;
        StringMaker stringBuffer;
        JString adminEmailTextBody;
        BasicEmailInfo basicEmailInfo;
        EmailInfo emailInfo;
        UserEmailEventHandler storeAdminUserEmailEventHandler;
        UserEmailEventHandler adminUserEmailEventHandler;
        adminEmailSubject = JR_lit("Quote Request");
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("\nUserName: "));
        stringBuffer.append(quoteRequest.getUserName());
        stringBuffer.append(JR_lit("\nProject Info: \n"));
        stringBuffer.append(quoteRequest.getProjectInfo());
        stringBuffer.append(JR_lit("\nUser Comments: \n"));
        stringBuffer.append(quoteRequest.getUserComments());
        stringBuffer.append(JR_lit("\nBudget: \n"));
        stringBuffer.append(quoteRequest.getBudget());
        stringBuffer.append(JR_lit("\nTime Frame: \n"));
        stringBuffer.append(quoteRequest.getTimeFrame());
        stringBuffer.append(JR_lit("\nComments: \n"));
        stringBuffer.append(quoteRequest.getComments());
        adminEmailTextBody = stringBuffer.toString();
        basicEmailInfo = ((BasicEmailInfo)((StoreEmailInfo { }).jinit_StoreEmailInfo_3(this.storeFrontInterface, adminEmailSubject, adminEmailTextBody)));
        emailInfo = (EmailInfo { }).jinit_EmailInfo_1(basicEmailInfo);
        jtemp4 = AdminUserEmailEventHandlerSingletons_getInstance();
        storeAdminUserEmailEventHandler = jtemp4.getInstance2(this.abeClientInformation, (UserEmailEventNameData_jclinit(), UserEmailEventNameData_QUOTEREQUEST));
        jtemp5 = StoreAdminUserEmailEventHandlerSingletons_getInstance();
        adminUserEmailEventHandler = jtemp5.getInstance3((UserEmailEventNameData_jclinit(), UserEmailEventNameData_QUOTEREQUEST), this.abeClientInformation, this.storeFrontInterface);
        storeAdminUserEmailEventHandler.receiveEmailInfo((UserEmailEventNameData_jclinit(), UserEmailEventNameData_QUOTEREQUEST), emailInfo);
        adminUserEmailEventHandler.receiveEmailInfo((UserEmailEventNameData_jclinit(), UserEmailEventNameData_QUOTEREQUEST), emailInfo);
   }
   virtual JString email()
   {
      QuoteRequestEntityFactory jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            QuoteRequestEntity quoteRequestEntity;
            JString userName;
            BasicArrayList vector;
            int id;
            int size;
            QuoteRequest quoteRequest;
            jtemp6 = QuoteRequestEntityFactory_getInstance();
            quoteRequestEntity = jtemp6.getQuoteRequestEntityInstance();
            userName = this.weblisketSession.getUserName();
            vector = quoteRequestEntity.getIds(userName);
            id = 0;
            size = vector.size();
            { int index; for (index = 0; index < size; index++) {
                int nextId;
                nextId = (((Integer)(vector.get_(index)))).intValue();
                if (id < nextId) {
                    id = nextId;
                }
            } }
            quoteRequest = quoteRequestEntity.get_(userName, id);
            if (quoteRequest != null) {
                this.emailUser(quoteRequest);
                this.emailAdmins(quoteRequest);
                { JString jreturnValue = JR_lit("Thank You For Your Business.<p/>"); JR_pop(&jtry1); return jreturnValue; }
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Quote Request")));
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.EMAILLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("email"), e);
            }
            return JR_lit("Thank You For Your Business.<p>");
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString drop()
   {
      QuoteRequestEntity jtemp8;
      QuoteRequestEntityFactory jtemp9;
      LogConfigTypeFactory jtemp10;
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString success;
            jtemp9 = QuoteRequestEntityFactory_getInstance();
            jtemp8 = jtemp9.getQuoteRequestEntityInstance();
            success = jtemp8.dropTable();
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLTAGS)) {
                this.logUtil.putF(success, this, this.commonStrings.DROP);
            }
            { JString jreturnValue = success; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to drop QuoteRequest table");
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString create()
   {
      QuoteRequestEntity jtemp12;
      QuoteRequestEntityFactory jtemp13;
      LogConfigTypeFactory jtemp14;
      LogConfigTypeFactory jtemp15;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString success;
            jtemp13 = QuoteRequestEntityFactory_getInstance();
            jtemp12 = jtemp13.getQuoteRequestEntityInstance();
            success = jtemp12.createTable();
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("create()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to create new QuoteRequest table");
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("create()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString restore()
   {
      AbSqlTableUtil jtemp16;
      QuoteRequestEntityFactory jtemp17;
      LogConfigTypeFactory jtemp18;
      LogConfigTypeFactory jtemp19;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JString success;
            JString result;
            success = JR_lit("Restore Successful");
            jtemp17 = QuoteRequestEntityFactory_getInstance();
            jtemp16 = AbSqlTableUtil_getInstance();
            result = jtemp16.restoreTable(jtemp17.getQuoteRequestEntityInstance(), this.portion);
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("restore()"));
            }
            { JString jreturnValue = result; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            JString error;
            error = JR_lit("Failed to restore backup");
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("restore()"), e);
            }
            return error;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JString backup()
   {
      AbSqlTableUtil jtemp20;
      QuoteRequestEntityFactory jtemp21;
      LogConfigTypeFactory jtemp22;
      LogConfigTypeFactory jtemp23;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JString success;
            JString result;
            success = JR_lit("Restore Successful");
            jtemp21 = QuoteRequestEntityFactory_getInstance();
            jtemp20 = AbSqlTableUtil_getInstance();
            result = jtemp20.backupTable(jtemp21.getQuoteRequestEntityInstance());
            jtemp22 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp22.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("backup()"));
            }
            { JString jreturnValue = result; JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            JString error;
            error = JR_lit("Failed to make backup");
            jtemp23 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("backup()"), e);
            }
            return error;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
};


void QuoteHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


