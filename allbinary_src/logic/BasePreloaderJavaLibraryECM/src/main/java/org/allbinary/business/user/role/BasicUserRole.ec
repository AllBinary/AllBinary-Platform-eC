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
import "BasicUserRoles"

public class BasicUserRole : JObject
{
public:
   int m_int_RoleId;
   JString role;
   JString displayValue;
   int64 sessionTimeout;
   int64 sessionInactivityTimeout;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Serializable") || JObject::jimplements(jname);
   }
   BasicUserRole jinit_BasicUserRole_4(JString aRole, int a_int_RoleId, int64 aSessionTimeout, int64 aSessionInactivityTimeout)
   {
      {
        jinit_BasicUserRole_5(aRole, aRole, a_int_RoleId, aSessionTimeout, aSessionInactivityTimeout);
      }
      return this;
   }
   BasicUserRole jinit_BasicUserRole_5(JString aRole, JString aDisplayValue, int a_int_RoleId, int64 aSessionTimeout, int64 aSessionInactivityTimeout)
   {
      BasicUserRoles jtemp1;
      jinit_JObject_0();
      {
        this.m_int_RoleId = a_int_RoleId;
        this.role = aRole;
        this.displayValue = aDisplayValue;
        this.sessionTimeout = aSessionTimeout;
        this.sessionInactivityTimeout = aSessionInactivityTimeout;
        jtemp1 = BasicUserRoles_getInstance();
        jtemp1.roleVector.add(this);
      }
      return this;
   }
   int getRoleId()
   {
        return this.m_int_RoleId;
   }
   virtual JString getRole()
   {
        return this.role;
   }
   virtual int64 getSessionTimeout()
   {
        return this.sessionTimeout;
   }
   virtual int64 getSessionInactivityTimeout()
   {
        return this.sessionInactivityTimeout;
   }
   virtual bool equals(BasicUserRole basicUserRole)
   {
        if (this.getRoleId() == basicUserRole.getRoleId()) {
            return true;
        }
        return false;
   }
   virtual JString toString()
   {
        return this.getRole();
   }
};


void BasicUserRole_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


