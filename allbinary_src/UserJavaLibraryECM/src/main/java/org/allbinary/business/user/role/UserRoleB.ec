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
import "UserRole"
import "BasicArrayListD"
import "BasicArrayList"
import "BasicUserRole"
import "UserFactoryInterface"
import "UserRoleFactory"
import "StringValidationUtil"

public class UserRoleB : UserRole
{
public:
   UserRoleB jinit_UserRoleB_2(BasicUserRole aBasicUserRole, JObject aUserFactoryInterface)
   {
      {
        jinit_UserRole_2(aBasicUserRole, aUserFactoryInterface);
        (UserRoleB_jclinit(), UserRoleB_roleVector).add(this);
      }
      return this;
   }
};

BasicArrayList UserRoleB_roleVector;

void UserRoleB_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UserRoleB_roleVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
}

// synchronized
UserRole UserRoleB_getRole(JString role)
{
      StringValidationUtil jtemp1;
        UserRoleFactory_getInstance();
        jtemp1 = StringValidationUtil_getInstance();
        if (!jtemp1.isEmpty(role)) {
            BasicArrayList roleVector;
            int size;
            roleVector = UserRoleB_getAll();
            size = roleVector.size();
            { int index; for (index = 0; index < size; index++) {
                UserRole userRole;
                userRole = ((UserRole)(roleVector.get_(index)));
                if (role.compareTo(userRole.toString()) == 0) {
                    return userRole;
                }
            } }
        }
        JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Unable to get role - Unknown Role = ")), JR_ofString(role))));
}

BasicArrayList UserRoleB_getAll()
{
        UserRoleFactory_getInstance();
        return (UserRoleB_jclinit(), UserRoleB_roleVector);
}


