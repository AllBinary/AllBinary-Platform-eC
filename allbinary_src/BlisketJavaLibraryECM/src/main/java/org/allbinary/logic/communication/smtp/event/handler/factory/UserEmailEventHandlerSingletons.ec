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
import "EmailEventHandlerUtil"
import "BasicArrayList"
import "LogUserEmailEventListenerModule"
import "AbeClientInformationInterface"
import "UserEmailEventNameData"
import "UserInterface"

public class UserEmailEventHandlerSingletons : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   HashMap userEmailEventHandlerHashMap;

   void jfields_UserEmailEventHandlerSingletons()
   {
      StdUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    jtemp1 = StdUtil_getInstance();
    this.userEmailEventHandlerHashMap = jtemp1.createHashMap();
   }
   UserEmailEventHandlerSingletons jinit_UserEmailEventHandlerSingletons_0()
   {
      LogConfigTypeFactory jtemp2;
      jinit_JObject_0();
      jfields_UserEmailEventHandlerSingletons();
      {
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.EMAILLOGGING)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual UserEmailEventHandler getInstance3(JObject abeClientInformation, UserEmailEventNameData userEmailEventNameData, JObject userInterface)
   {
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        UserEmailEventHandler userEmailEventHandler;
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.EMAILLOGGING)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET_INSTANCE);
        }
        userEmailEventHandler = ((UserEmailEventHandler)(this.userEmailEventHandlerHashMap.get_(userEmailEventNameData)));
        if (userEmailEventHandler == null) {
            UserEmailEventHandler newUserEmailEventHandler;
            BasicArrayList vector;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.EMAILLOGGING)) {
                this.logUtil.putF(JR_lit("Creating New Named UserEmailEventHandler"), this, this.commonStrings.GET_INSTANCE);
            }
            newUserEmailEventHandler = (UserEmailEventHandler { }).jinit_UserEmailEventHandler_0();
            vector = EmailEventHandlerUtil_getUserEmailEventListenerVector(abeClientInformation, userEmailEventNameData, userInterface);
            newUserEmailEventHandler.addListener_1_BasicArrayList(vector);
            newUserEmailEventHandler.addListener_1_UserEmailEventListenerInterface((LogUserEmailEventListenerModule { }).jinit_LogUserEmailEventListenerModule_0());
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

UserEmailEventHandlerSingletons UserEmailEventHandlerSingletons_instance;

void UserEmailEventHandlerSingletons_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UserEmailEventHandlerSingletons_instance = (UserEmailEventHandlerSingletons { }).jinit_UserEmailEventHandlerSingletons_0();
}

UserEmailEventHandlerSingletons UserEmailEventHandlerSingletons_getInstance()
{
        return (UserEmailEventHandlerSingletons_jclinit(), UserEmailEventHandlerSingletons_instance);
}


