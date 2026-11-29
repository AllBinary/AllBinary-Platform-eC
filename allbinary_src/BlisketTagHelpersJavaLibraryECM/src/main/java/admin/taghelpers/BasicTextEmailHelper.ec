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
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "HashMap"
import "PageContext"
import "AdminEmailInfo"
import "BasicEmailInfo"
import "EmailInfo"
import "AdminUserEmailEventHandlerSingletons"
import "UserEmailEventNameData"
import "UserEmailEventHandler"

public class BasicTextEmailHelper : TagHelper
{
public:
   JObject abeClientInformation;
   HashMap hashMap;
   PageContext pageContext;

   void jfields_BasicTextEmailHelper()
   {
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
   }
   BasicTextEmailHelper jinit_BasicTextEmailHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_TagHelper_0();
      jfields_BasicTextEmailHelper();
      {
        this.pageContext = pageContext;
        this.hashMap = hashMap;
      }
      return this;
   }
   virtual void send()
   {
      AdminUserEmailEventHandlerSingletons jtemp1;
        JString adminEmailSubject;
        JString adminEmailTextBody;
        BasicEmailInfo adminBasicEmailInfo;
        EmailInfo adminEmailInfo;
        UserEmailEventHandler adminUserEmailEventHandler;
        adminEmailSubject = ((JString)(this.hashMap.get_(JR_lit("Subject"))));
        adminEmailTextBody = ((JString)(this.hashMap.get_(JR_lit("Body"))));
        adminBasicEmailInfo = ((BasicEmailInfo)((AdminEmailInfo { }).jinit_AdminEmailInfo_2(adminEmailSubject, adminEmailTextBody)));
        adminEmailInfo = (EmailInfo { }).jinit_EmailInfo_1(adminBasicEmailInfo);
        jtemp1 = AdminUserEmailEventHandlerSingletons_getInstance();
        adminUserEmailEventHandler = jtemp1.getInstance2(this.abeClientInformation, (UserEmailEventNameData_jclinit(), UserEmailEventNameData_INSTALLER));
        adminUserEmailEventHandler.receiveEmailInfo((UserEmailEventNameData_jclinit(), UserEmailEventNameData_INSTALLER), adminEmailInfo);
   }
};


void BasicTextEmailHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


