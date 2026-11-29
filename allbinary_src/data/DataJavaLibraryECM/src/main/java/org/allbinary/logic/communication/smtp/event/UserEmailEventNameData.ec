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
// package org.allbinary.logic.communication.smtp.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StdUtil"
import "HashMap"
import "OrderHistoryData"

public class UserEmailEventNameData : JObject
{
public:
   int eventNameId;
   JString eventHandlerName;
   UserEmailEventNameData jinit_UserEmailEventNameData_1(JString eventHandlerName)
   {
      jinit_JObject_0();
      {
        this.eventHandlerName = eventHandlerName;
        this.initNextId();
        (UserEmailEventNameData_jclinit(), UserEmailEventNameData_userNameEvenNameHashMap).put(this.eventHandlerName, this);
      }
      return this;
   }
   void initNextId()
   {
        this.eventNameId = UserEmailEventNameData_nextId;
        UserEmailEventNameData_nextId++;
   }
   virtual bool isEvent(JString userEmailEventNameString)
   {
        return (UserEmailEventNameData_jclinit(), UserEmailEventNameData_userNameEvenNameHashMap).containsKey(userEmailEventNameString);
   }
   virtual JString toString()
   {
        return this.eventHandlerName;
   }
};

HashMap UserEmailEventNameData_userNameEvenNameHashMap;
int UserEmailEventNameData_nextId = 0;
UserEmailEventNameData UserEmailEventNameData_INSTALLER;
UserEmailEventNameData UserEmailEventNameData_EXCEPTION;
UserEmailEventNameData UserEmailEventNameData_LOGGEDEXCEPTION;
UserEmailEventNameData UserEmailEventNameData_ERROR;
UserEmailEventNameData UserEmailEventNameData_OUTOFMEMORY;
UserEmailEventNameData UserEmailEventNameData_ADMINGENERATINGSTATICPAGES;
UserEmailEventNameData UserEmailEventNameData_STOREERROROCCURRED;
UserEmailEventNameData UserEmailEventNameData_STOREOUTOFMEMORY;
UserEmailEventNameData UserEmailEventNameData_STORECREATED;
UserEmailEventNameData UserEmailEventNameData_STOREOPENED;
UserEmailEventNameData UserEmailEventNameData_STORECLOSED;
UserEmailEventNameData UserEmailEventNameData_STOREGENERATINGSTATICPAGES;
UserEmailEventNameData UserEmailEventNameData_PRODUCTISOUT;
UserEmailEventNameData UserEmailEventNameData_PRODUCTISAVAILABLE;
UserEmailEventNameData UserEmailEventNameData_PRODUCTISOLD;
UserEmailEventNameData UserEmailEventNameData_PRODUCTISONSALE;
UserEmailEventNameData UserEmailEventNameData_PRODUCTSALEISOVER;
UserEmailEventNameData UserEmailEventNameData_ORDERPREPROCESSING;
UserEmailEventNameData UserEmailEventNameData_ORDERPROCESSING;
UserEmailEventNameData UserEmailEventNameData_ORDERCANCELLED;
UserEmailEventNameData UserEmailEventNameData_ORDERPARTIALLYSHIPPED;
UserEmailEventNameData UserEmailEventNameData_ORDERSHIPPED;
UserEmailEventNameData UserEmailEventNameData_QUOTEREQUEST;
UserEmailEventNameData UserEmailEventNameData_NEWPASSWORD;

void UserEmailEventNameData_jclinit()
{
   static bool jdone = false;
      StdUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StdUtil_getInstance();
    
   UserEmailEventNameData_userNameEvenNameHashMap = jtemp1.createHashMap();
   
   UserEmailEventNameData_INSTALLER = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Installer"));
   
   UserEmailEventNameData_EXCEPTION = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Exception"));
   
   UserEmailEventNameData_LOGGEDEXCEPTION = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Logged Exception"));
   
   UserEmailEventNameData_ERROR = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Error"));
   
   UserEmailEventNameData_OUTOFMEMORY = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Out Of Memory Error"));
   
   UserEmailEventNameData_ADMINGENERATINGSTATICPAGES = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Admin Generating Static Pages"));
   
   UserEmailEventNameData_STOREERROROCCURRED = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Store Error Occurred"));
   
   UserEmailEventNameData_STOREOUTOFMEMORY = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Store Out Of Memory Error"));
   
   UserEmailEventNameData_STORECREATED = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Store Created"));
   
   UserEmailEventNameData_STOREOPENED = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Store Opened"));
   
   UserEmailEventNameData_STORECLOSED = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Store Closed"));
   
   UserEmailEventNameData_STOREGENERATINGSTATICPAGES = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Store Generating Static Pages"));
   
   UserEmailEventNameData_PRODUCTISOUT = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Product Is Out"));
   
   UserEmailEventNameData_PRODUCTISAVAILABLE = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Product Is Available"));
   
   UserEmailEventNameData_PRODUCTISOLD = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Product Is Old"));
   
   UserEmailEventNameData_PRODUCTISONSALE = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Product Is On Sale"));
   
   UserEmailEventNameData_PRODUCTSALEISOVER = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Product Sale Is Over"));
   
   UserEmailEventNameData_ORDERPREPROCESSING = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1((OrderHistoryData_jclinit(), OrderHistoryData_PREPROCESSING));
   
   UserEmailEventNameData_ORDERPROCESSING = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1((OrderHistoryData_jclinit(), OrderHistoryData_PROCESSING));
   
   UserEmailEventNameData_ORDERCANCELLED = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1((OrderHistoryData_jclinit(), OrderHistoryData_CANCELLED));
   
   UserEmailEventNameData_ORDERPARTIALLYSHIPPED = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1((OrderHistoryData_jclinit(), OrderHistoryData_PARTIALLYSHIPPED));
   
   UserEmailEventNameData_ORDERSHIPPED = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPED));
   
   UserEmailEventNameData_QUOTEREQUEST = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("Quote Request"));
   
   UserEmailEventNameData_NEWPASSWORD = (UserEmailEventNameData { }).jinit_UserEmailEventNameData_1(JR_lit("New Password"));
}

// synchronized
UserEmailEventNameData UserEmailEventNameData_getInstance1(JString userEmailEventNameString)
{
        UserEmailEventNameData userEmailEventNameData;
        userEmailEventNameData = ((UserEmailEventNameData)((UserEmailEventNameData_jclinit(), UserEmailEventNameData_userNameEvenNameHashMap).get_(userEmailEventNameString)));
        if (userEmailEventNameData == null) {
            JR_throw((Exception { }).jinit_Exception_0());
        } else {
            return userEmailEventNameData;
        }
}


