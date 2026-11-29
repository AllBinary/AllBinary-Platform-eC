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
// package org.allbinary.logic.communication.smtp.event.handler.factory
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "StdUtil"
import "HashMap"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "UserEmailEventHandler"
import "UserEntityFactory"
import "BasicArrayList"
import "EmailEventHandlerUtil"
import "UserEmailEventNameData"
import "AbeClientInformationInterface"
import "StoreFrontInterface"

public class StoreAdminUserEmailEventHandlerSingletons : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   HashMap userEmailEventHandlerHashMap;

   void jfields_StoreAdminUserEmailEventHandlerSingletons()
   {
      StdUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    jtemp1 = StdUtil_getInstance();
    this.userEmailEventHandlerHashMap = jtemp1.createHashMap();
   }
   StoreAdminUserEmailEventHandlerSingletons jinit_StoreAdminUserEmailEventHandlerSingletons_0()
   {
      LogConfigTypeFactory jtemp2;
      jinit_JObject_0();
      jfields_StoreAdminUserEmailEventHandlerSingletons();
      {
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.EMAILLOGGING)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual UserEmailEventHandler getInstance3(UserEmailEventNameData userEmailEventNameData, JObject abeClientInformation, JObject storeFrontInterface)
   {
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
      UserEntity jtemp6;
      EmailEventHandlerUtil jtemp7;
        UserEmailEventHandler userEmailEventHandler;
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.EMAILLOGGING)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET_INSTANCE);
        }
        userEmailEventHandler = ((UserEmailEventHandler)(this.userEmailEventHandlerHashMap.get_(userEmailEventNameData)));
        if (userEmailEventHandler == null) {
            BasicArrayList userVector;
            UserEmailEventHandler newUserEmailEventHandler;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.EMAILLOGGING)) {
                this.logUtil.putF(JR_lit("Creating New Named UserEmailEventHandler"), this, this.commonStrings.GET_INSTANCE);
            }
            jtemp6 = UserEntityFactory_getInstance();
            userVector = jtemp6.getStoreManagers(storeFrontInterface);
            jtemp7 = EmailEventHandlerUtil_getInstance();
            newUserEmailEventHandler = jtemp7.getEventHandler(abeClientInformation, userEmailEventNameData, userVector);
            this.userEmailEventHandlerHashMap.put(userEmailEventNameData, newUserEmailEventHandler);
            return newUserEmailEventHandler;
        } else {
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.EMAILLOGGING)) {
                this.logUtil.putF(JR_lit("Returning existing UserEmailEventHandler"), this, this.commonStrings.GET_INSTANCE);
            }
            return userEmailEventHandler;
        }
   }
};

StoreAdminUserEmailEventHandlerSingletons StoreAdminUserEmailEventHandlerSingletons_instance;

void StoreAdminUserEmailEventHandlerSingletons_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StoreAdminUserEmailEventHandlerSingletons_instance = (StoreAdminUserEmailEventHandlerSingletons { }).jinit_StoreAdminUserEmailEventHandlerSingletons_0();
}

StoreAdminUserEmailEventHandlerSingletons StoreAdminUserEmailEventHandlerSingletons_getInstance()
{
        return (StoreAdminUserEmailEventHandlerSingletons_jclinit(), StoreAdminUserEmailEventHandlerSingletons_instance);
}


