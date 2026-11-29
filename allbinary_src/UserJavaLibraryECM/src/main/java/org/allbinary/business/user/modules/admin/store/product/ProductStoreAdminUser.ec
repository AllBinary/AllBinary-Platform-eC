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
// package org.allbinary.business.user.modules.admin.store.product
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "User"
import "HashMap"
import "WeblisketSessionInterface"

public class ProductStoreAdminUser : User
{
public:
   ProductStoreAdminUser jinit_ProductStoreAdminUser_0()
   {
      {
        jinit_User_0();
      }
      return this;
   }
   ProductStoreAdminUser jinit_ProductStoreAdminUser_1(HashMap userHashMap)
   {
      {
        jinit_User_1_HashMap(userHashMap);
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
};


void ProductStoreAdminUser_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


