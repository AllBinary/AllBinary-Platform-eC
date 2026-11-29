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
// package org.allbinary.business.user.modules.customer.affiliate
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "User"
import "AffiliateSales"
import "HashMap"
import "WeblisketSessionInterface"

public class AffiliateUser : User
{
public:
   AffiliateSales affiliateSales;
   AffiliateUser jinit_AffiliateUser_0()
   {
      {
        jinit_User_0();
        this.affiliateSales = (AffiliateSales { }).jinit_AffiliateSales_0();
      }
      return this;
   }
   AffiliateUser jinit_AffiliateUser_1(HashMap userHashMap)
   {
      {
        jinit_User_1_HashMap(userHashMap);
        this.affiliateSales = (AffiliateSales { }).jinit_AffiliateSales_0();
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
        return this.affiliateSales.isValid();
   }
};


void AffiliateUser_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


