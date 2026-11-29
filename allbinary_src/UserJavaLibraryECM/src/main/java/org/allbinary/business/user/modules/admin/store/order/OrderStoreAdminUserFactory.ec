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
// package org.allbinary.business.user.modules.admin.store.order
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UserFactoryInterface"
import "OrderStoreAdminUser"
import "UserInterface"
import "HashMap"

public class OrderStoreAdminUserFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UserFactoryInterface") || !strcmp(jname, "Serializable") || JObject::jimplements(jname);
   }
   OrderStoreAdminUserFactory jinit_OrderStoreAdminUserFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getInstance()
   {
        return (OrderStoreAdminUser { }).jinit_OrderStoreAdminUser_0();
   }
   virtual JObject getInstance1(HashMap hashMap)
   {
        return (OrderStoreAdminUser { }).jinit_OrderStoreAdminUser_1(hashMap);
   }
};


void OrderStoreAdminUserFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


