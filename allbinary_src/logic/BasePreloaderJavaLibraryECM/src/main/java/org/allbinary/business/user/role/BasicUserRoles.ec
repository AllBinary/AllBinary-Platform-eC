/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
import "BasicUserRole"

public class BasicUserRoles : JObject
{
public:
   BasicArrayList roleVector;

   void jfields_BasicUserRoles()
   {
    this.roleVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   BasicUserRoles jinit_BasicUserRoles_0()
   {
      jinit_JObject_0();
      jfields_BasicUserRoles();
      return this;
   }
   virtual BasicUserRole getRole(JString role)
   {
        BasicArrayList roleVector;
        int size;
        roleVector = this.getAll();
        size = roleVector.size();
        { int index; for (index = 0; index < size; index++) {
            BasicUserRole userRole;
            userRole = ((BasicUserRole)(roleVector.get_(index)));
            if (role.compareTo(userRole.toString()) == 0) {
                return userRole;
            }
        } }
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("Unable to get role - Unknown Role")));
   }
   virtual BasicArrayList getAll()
   {
        return this.roleVector;
   }
};

BasicUserRoles BasicUserRoles_instance;

void BasicUserRoles_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicUserRoles_instance = (BasicUserRoles { }).jinit_BasicUserRoles_0();
}

BasicUserRoles BasicUserRoles_getInstance()
{
        return (BasicUserRoles_jclinit(), BasicUserRoles_instance);
}


