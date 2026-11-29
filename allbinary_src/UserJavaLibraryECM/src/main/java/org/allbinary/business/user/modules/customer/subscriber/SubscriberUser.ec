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
// package org.allbinary.business.user.modules.customer.subscriber
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "User"
import "Subscription"
import "HashMap"
import "WeblisketSessionInterface"

public class SubscriberUser : User
{
public:
   Subscription subscription;
   SubscriberUser jinit_SubscriberUser_0()
   {
      {
        jinit_User_0();
        this.subscription = (Subscription { }).jinit_Subscription_0();
      }
      return this;
   }
   SubscriberUser jinit_SubscriberUser_1(HashMap userHashMap)
   {
      {
        jinit_User_1_HashMap(userHashMap);
        this.subscription = (Subscription { }).jinit_Subscription_0();
      }
      return this;
   }
   virtual void validateSession(JObject weblisketSession)
   {
        User::validateSession(weblisketSession);
        this.updateSession(weblisketSession);
   }
   virtual void updateSession(JObject weblisketSession)
   {
        ((void (*)(void *, void *))JR_method(weblisketSession, "setStoreName"))(weblisketSession, this.getPermissions());
   }
   virtual Boolean isSessionValid()
   {
        return this.subscription.isSubscribed();
   }
};


void SubscriberUser_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


