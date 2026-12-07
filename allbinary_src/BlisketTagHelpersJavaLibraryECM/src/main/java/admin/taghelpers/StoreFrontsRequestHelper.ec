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
import "ModifyTable"
import "LogUtil"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "PageContext"
import "HttpServletRequest"
import "WeblisketSession"
import "StoreFrontInterface"
import "Portion"
import "HashMap"
import "StoreFront"
import "StoreFrontsEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "AdminEmailInfo"
import "BasicEmailInfo"
import "StoreEmailInfo"
import "EmailInfo"
import "AdminUserEmailEventHandlerSingletons"
import "UserEmailEventNameData"
import "UserEmailEventHandler"
import "StoreAdminUserEmailEventHandlerSingletons"
import "BasicArrayList"

public class StoreFrontsRequestHelper : ModifyTable
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;
   PageContext pageContext;
   HttpServletRequest request;
   WeblisketSession weblisketSession;
   JString storeName;
   JObject modifyingStoreFrontInterface;
   Portion portion;

   void jfields_StoreFrontsRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
   }
   StoreFrontsRequestHelper jinit_StoreFrontsRequestHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_ModifyTable_0();
      jfields_StoreFrontsRequestHelper();
      {
        this.pageContext = pageContext;
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        this.weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(hashMap, pageContext);
        this.portion = (Portion { }).jinit_Portion_1(hashMap);
        this.getFormData();
      }
      return this;
   }
   void getFormData()
   {
        this.storeName = this.weblisketSession.getStoreName();
        this.modifyingStoreFrontInterface = ((JObject)((StoreFront { }).jinit_StoreFront_1_HttpServletRequest(this.request)));
   }
   virtual JString update()
   {
      StoreFrontsEntity jtemp1;
      StoreFrontsEntityFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            HashMap hashMapData;
            success = JR_lit("Updated Successfully");
            hashMapData = ((HashMap)((void * (*)(void *))JR_method(this.modifyingStoreFrontInterface, "toHashMap"))(this.modifyingStoreFrontInterface));
            jtemp2 = StoreFrontsEntityFactory_getInstance();
            jtemp1 = jtemp2.getStoreFrontsEntityInstance();
            jtemp1.update(hashMapData);
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("update()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to update storefronts table");
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("update()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void sendStoreCreatedEmails()
   {
      AdminUserEmailEventHandlerSingletons jtemp5;
      StoreAdminUserEmailEventHandlerSingletons jtemp6;
        JString storeManagerEmailSubject;
        JString adminEmailSubject;
        StringMaker stringBuffer;
        JString adminEmailTextBody;
        BasicEmailInfo adminBasicEmailInfo;
        BasicEmailInfo storeAdminBasicEmailInfo;
        EmailInfo storeAdminEmailInfo;
        EmailInfo adminEmailInfo;
        UserEmailEventHandler adminUserEmailEventHandler;
        UserEmailEventHandler storeAdminUserEmailEventHandler;
        storeManagerEmailSubject = JR_concat(JR_ofString(JR_lit("Store Manager Nofification For Store: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(this.modifyingStoreFrontInterface, "getName"))(this.modifyingStoreFrontInterface))));
        adminEmailSubject = JR_concat(JR_ofString(JR_lit("Admin Notification For Store: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(this.modifyingStoreFrontInterface, "getName"))(this.modifyingStoreFrontInterface))));
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Store Created: "));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.modifyingStoreFrontInterface, "getName"))(this.modifyingStoreFrontInterface)));
        stringBuffer.append(JR_lit("\n\n"));
        stringBuffer.append(JR_lit("Click here for the Admin Interface:\n"));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.modifyingStoreFrontInterface, "getCurrentHomeHostName"))(this.modifyingStoreFrontInterface)));
        stringBuffer.append(JR_lit("/admin/login.jsp\n\n"));
        stringBuffer.append(JR_lit("Goto Your Store:\n"));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.modifyingStoreFrontInterface, "getCurrentHomeHostName"))(this.modifyingStoreFrontInterface)));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.modifyingStoreFrontInterface, "getName"))(this.modifyingStoreFrontInterface)));
        stringBuffer.append(JR_lit("/index.jsp"));
        stringBuffer.append(JR_lit("\n\n"));
        stringBuffer.append(JR_lit("UserName: "));
        stringBuffer.append(this.weblisketSession.getUserName());
        adminEmailTextBody = stringBuffer.toString();
        adminBasicEmailInfo = ((BasicEmailInfo)((AdminEmailInfo { }).jinit_AdminEmailInfo_2(adminEmailSubject, adminEmailTextBody)));
        storeAdminBasicEmailInfo = ((BasicEmailInfo)((StoreEmailInfo { }).jinit_StoreEmailInfo_3(this.modifyingStoreFrontInterface, storeManagerEmailSubject, adminEmailTextBody)));
        storeAdminEmailInfo = (EmailInfo { }).jinit_EmailInfo_1(storeAdminBasicEmailInfo);
        adminEmailInfo = (EmailInfo { }).jinit_EmailInfo_1(adminBasicEmailInfo);
        jtemp5 = AdminUserEmailEventHandlerSingletons_getInstance();
        adminUserEmailEventHandler = jtemp5.getInstance2(this.abeClientInformation, (UserEmailEventNameData_jclinit(), UserEmailEventNameData_STORECREATED));
        jtemp6 = StoreAdminUserEmailEventHandlerSingletons_getInstance();
        storeAdminUserEmailEventHandler = jtemp6.getInstance3((UserEmailEventNameData_jclinit(), UserEmailEventNameData_STORECREATED), this.abeClientInformation, this.modifyingStoreFrontInterface);
        storeAdminUserEmailEventHandler.receiveEmailInfo((UserEmailEventNameData_jclinit(), UserEmailEventNameData_STORECREATED), storeAdminEmailInfo);
        adminUserEmailEventHandler.receiveEmailInfo((UserEmailEventNameData_jclinit(), UserEmailEventNameData_STORECREATED), adminEmailInfo);
   }
   virtual JString install()
   {
      Integer jtemp7;
      Integer jtemp8;
      Integer jtemp9;
      Integer jtemp10;
      LogConfigTypeFactory jtemp11;
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            JString success;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Intall StoreFront Successfully: "));
            jtemp7 = this.portion.getCurrent();
            stringBuffer.appendint(((int) jtemp7.intValue()));
            stringBuffer.append(JR_lit(" of "));
            jtemp8 = this.portion.getTotal();
            stringBuffer.appendint(((int) jtemp8.intValue()));
            success = stringBuffer.toString();
            jtemp9 = this.portion.getCurrent();
            jtemp10 = this.portion.getTotal();
            ((void (*)(void *, int, int))JR_method(this.modifyingStoreFrontInterface, "install"))(this.modifyingStoreFrontInterface, jtemp9.intValue(), jtemp10.intValue());
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("install()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to Install storefront");
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("install()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString insert()
   {
      StoreFrontsEntity jtemp13;
      StoreFrontsEntityFactory jtemp14;
      LogConfigTypeFactory jtemp15;
      LogConfigTypeFactory jtemp16;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString success;
            BasicArrayList values;
            success = JR_lit("Added Successfully");
            values = ((BasicArrayList)((void * (*)(void *))JR_method(this.modifyingStoreFrontInterface, "toVector"))(this.modifyingStoreFrontInterface));
            jtemp14 = StoreFrontsEntityFactory_getInstance();
            jtemp13 = jtemp14.getStoreFrontsEntityInstance();
            jtemp13.insert(values);
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("insert()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to add storefront");
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("insert()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString delete_()
   {
      StoreFrontsEntity jtemp17;
      StoreFrontsEntityFactory jtemp18;
      LogConfigTypeFactory jtemp19;
      LogConfigTypeFactory jtemp20;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JString success;
            success = JR_lit("Delete Successfully");
            jtemp18 = StoreFrontsEntityFactory_getInstance();
            jtemp17 = jtemp18.getStoreFrontsEntityInstance();
            jtemp17.delete_(this.storeName);
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("delete()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            JString error;
            error = JR_lit("Failed to delete storefronts table");
            jtemp20 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("delete()"), e);
            }
            return error;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
};


void StoreFrontsRequestHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


