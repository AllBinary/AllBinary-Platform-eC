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
// package org.allbinary.business.user.role
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "BasicUserRoleFactory"

public class StoreRoleFactory : JObject
{
public:
   BasicArrayList roles;
   BasicArrayList subscriberRoles;
   BasicArrayList wholesaleRoles;

   void jfields_StoreRoleFactory()
   {
    this.roles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.subscriberRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.wholesaleRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   StoreRoleFactory jinit_StoreRoleFactory_0()
   {
      jinit_JObject_0();
      jfields_StoreRoleFactory();
      {
        BasicUserRoleFactory basicUserRoleFactory;
        basicUserRoleFactory = BasicUserRoleFactory_getInstance();
        this.roles.add(basicUserRoleFactory.CUSTOMER);
        this.roles.add(basicUserRoleFactory.SUBSCRIBERCUSTOMER);
        this.roles.add(basicUserRoleFactory.WHOLESALECUSTOMER);
        this.subscriberRoles.add(basicUserRoleFactory.SUBSCRIBERCUSTOMER);
        this.wholesaleRoles.add(basicUserRoleFactory.WHOLESALECUSTOMER);
      }
      return this;
   }
   virtual BasicArrayList getRoles()
   {
        return this.roles;
   }
   virtual BasicArrayList getSubscriberRoles()
   {
        return this.subscriberRoles;
   }
   virtual BasicArrayList getWholesaleRoles()
   {
        return this.wholesaleRoles;
   }
};

StoreRoleFactory StoreRoleFactory_instance;

void StoreRoleFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StoreRoleFactory_instance = (StoreRoleFactory { }).jinit_StoreRoleFactory_0();
}

StoreRoleFactory StoreRoleFactory_getInstance()
{
        return (StoreRoleFactory_jclinit(), StoreRoleFactory_instance);
}


