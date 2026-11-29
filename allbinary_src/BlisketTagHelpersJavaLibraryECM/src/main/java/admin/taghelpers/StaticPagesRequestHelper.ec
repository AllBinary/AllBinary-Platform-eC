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
import "AbContext"
import "TagHelperInterface"
import "LogUtil"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "HttpServletRequest"
import "SearchParams"
import "TransformInfoData"
import "HashMap"
import "PageContext"
import "StoreFrontData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "AdminEmailInfo"
import "BasicEmailInfo"
import "StoreEmailInfo"
import "EmailInfo"
import "AdminUserEmailEventHandlerSingletons"
import "UserEmailEventNameData"
import "UserEmailEventHandler"
import "StoreAdminUserEmailEventHandlerSingletons"
import "AcceptableResponseGenerator"
import "SearchRequest"
import "ProductListingFactory"
import "AbPath"
import "StringUtil"
import "URLGLOBALS"
import "AbPathData"
import "FileUtil"

public class StaticPagesRequestHelper : AbContext
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;
   HttpServletRequest request;
   JString storeName;
   SearchParams searchParams;
   JString xslFile;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TagHelperInterface") || AbContext::jimplements(jname);
   }

   void jfields_StaticPagesRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
   }
   StaticPagesRequestHelper jinit_StaticPagesRequestHelper_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      TransformInfoData jtemp1;
      {
        jinit_AbContext_2(propertiesHashMap, pageContext);
        jfields_StaticPagesRequestHelper();
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        jtemp1 = TransformInfoData_getInstance();
        this.xslFile = ((JString)(propertiesHashMap.get_(jtemp1.TEMPLATEFILENAME)));
        this.getFormData();
      }
      return this;
   }
   void getFormData()
   {
      StoreFrontData jtemp2;
        jtemp2 = StoreFrontData_getInstance();
        this.storeName = this.request.getParameter(jtemp2.NAME);
        this.searchParams = (SearchParams { }).jinit_SearchParams_1(this.request);
   }
   void email()
   {
      LogConfigTypeFactory jtemp3;
      AdminUserEmailEventHandlerSingletons jtemp4;
      StoreAdminUserEmailEventHandlerSingletons jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject storeFrontInterface;
            JString adminEmailSubject;
            JString adminEmailTextBody;
            BasicEmailInfo adminBasicEmailInfo;
            BasicEmailInfo storeAdminBasicEmailInfo;
            EmailInfo storeAdminEmailInfo;
            EmailInfo adminEmailInfo;
            UserEmailEventHandler adminUserEmailEventHandler;
            UserEmailEventHandler storeAdminUserEmailEventHandler;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.EMAILLOGGING)) {
                this.logUtil.putF(JR_lit("Generated Static Pages Notification Email"), this, JR_lit("email"));
            }
            storeFrontInterface = StoreFrontFactory_getInstance1(this.storeName);
            adminEmailSubject = JR_lit("Generated Static Pages Email Notification");
            adminEmailTextBody = JR_concat(JR_ofString(JR_lit("Generated static pages for store: ")), JR_ofString(this.storeName));
            adminBasicEmailInfo = ((BasicEmailInfo)((AdminEmailInfo { }).jinit_AdminEmailInfo_2(adminEmailSubject, adminEmailTextBody)));
            storeAdminBasicEmailInfo = ((BasicEmailInfo)((StoreEmailInfo { }).jinit_StoreEmailInfo_3(storeFrontInterface, adminEmailSubject, adminEmailTextBody)));
            storeAdminEmailInfo = (EmailInfo { }).jinit_EmailInfo_1(storeAdminBasicEmailInfo);
            adminEmailInfo = (EmailInfo { }).jinit_EmailInfo_1(adminBasicEmailInfo);
            jtemp4 = AdminUserEmailEventHandlerSingletons_getInstance();
            adminUserEmailEventHandler = jtemp4.getInstance2(this.abeClientInformation, (UserEmailEventNameData_jclinit(), UserEmailEventNameData_STOREGENERATINGSTATICPAGES));
            jtemp5 = StoreAdminUserEmailEventHandlerSingletons_getInstance();
            storeAdminUserEmailEventHandler = jtemp5.getInstance3((UserEmailEventNameData_jclinit(), UserEmailEventNameData_STOREGENERATINGSTATICPAGES), this.abeClientInformation, storeFrontInterface);
            storeAdminUserEmailEventHandler.receiveEmailInfo((UserEmailEventNameData_jclinit(), UserEmailEventNameData_STOREGENERATINGSTATICPAGES), storeAdminEmailInfo);
            adminUserEmailEventHandler.receiveEmailInfo((UserEmailEventNameData_jclinit(), UserEmailEventNameData_STOREGENERATINGSTATICPAGES), adminEmailInfo);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.EMAILLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("email"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString generateStaticPages()
   {
      AcceptableResponseGenerator jtemp7;
      JObject jtemp8;
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString contentType;
            SearchRequest searchRequest;
            JString success;
            jtemp7 = AcceptableResponseGenerator_getInstance();
            contentType = jtemp7.get_(this.request);
            searchRequest = (SearchRequest { }).jinit_SearchRequest_6(null, this.searchParams, this.xslFile, contentType, this.getPropertiesHashMap(), this.getPageContext());
            jtemp8 = ProductListingFactory_getInstance1(searchRequest);
            success = ((JString)((void * (*)(void *, void *))JR_method(jtemp8, "generateAll_1"))(jtemp8, this.storeName));
            this.email();
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("generateStaticPages()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to generate staticpages table");
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("generateStaticPages()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString makePublic()
   {
      StringUtil jtemp11;
      AbPathData jtemp12;
      StringUtil jtemp13;
      FileUtil jtemp14;
      LogConfigTypeFactory jtemp15;
      LogConfigTypeFactory jtemp16;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject storeFrontInterface;
            AbPath fromAbPath;
            AbPath toAbPath;
            JString success;
            storeFrontInterface = StoreFrontFactory_getInstance1(this.storeName);
            jtemp11 = StringUtil_getInstance();
            fromAbPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getTestHtmlPath"))(storeFrontInterface))), JR_ofString(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getStaticPath"))(storeFrontInterface)))), jtemp11.EMPTY_STRING);
            jtemp12 = AbPathData_getInstance();
            jtemp13 = StringUtil_getInstance();
            toAbPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(URLGLOBALS_getWebappPath()), JR_ofString(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getName"))(storeFrontInterface))))), JR_ofString(jtemp12.SEPARATOR))), JR_ofString(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getStaticPath"))(storeFrontInterface)))), jtemp13.EMPTY_STRING);
            jtemp14 = FileUtil_getInstance();
            jtemp14.copy_2_AbPathAbPath(fromAbPath, toAbPath);
            success = JR_lit("Made Public");
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("makePublic()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to makePublic");
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("makePublic()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void StaticPagesRequestHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


