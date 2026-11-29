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
import "Serializable"
import "BasicUserRole"
import "UserFactoryInterface"

public class UserRole : JObject
{
public:
   BasicUserRole basicUserRole;
   JObject userFactoryInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Serializable") || JObject::jimplements(jname);
   }
   UserRole jinit_UserRole_2(BasicUserRole aBasicUserRole, JObject aUserFactoryInterface)
   {
      jinit_JObject_0();
      {
        this.basicUserRole = aBasicUserRole;
        this.userFactoryInterface = aUserFactoryInterface;
      }
      return this;
   }
   virtual JString toString()
   {
        return this.basicUserRole.toString();
   }
   virtual BasicUserRole getBasicUserRole()
   {
        return this.basicUserRole;
   }
   virtual JObject getUserFactory()
   {
        return this.userFactoryInterface;
   }
   virtual int64 getSessionTimeout()
   {
        return this.basicUserRole.getSessionTimeout();
   }
   virtual int64 getSessionInactivityTimeout()
   {
        return this.basicUserRole.getSessionInactivityTimeout();
   }
};


void UserRole_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


