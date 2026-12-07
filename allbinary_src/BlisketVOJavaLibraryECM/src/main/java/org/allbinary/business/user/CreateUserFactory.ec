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
// package org.allbinary.business.user
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UserRoleData"
import "StringValidationUtil"
import "UserRoleB"
import "UserRole"
import "UserInterface"
import "HashMap"

public class CreateUserFactory : JObject
{
public:
   CreateUserFactory jinit_CreateUserFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void CreateUserFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject CreateUserFactory_getInstance1(HashMap hashMap)
{
      StringValidationUtil jtemp1;
      JObject jtemp2;
        if (hashMap != null) {
            JString roleString;
            roleString = ((JString)(hashMap.get_((UserRoleData_jclinit(), UserRoleData_NAME).toString())));
            jtemp1 = StringValidationUtil_getInstance();
            if (!jtemp1.isEmpty(roleString)) {
                UserRole role;
                role = UserRoleB_getRole(roleString);
                jtemp2 = role.getUserFactory();
                return ((JObject)((void * (*)(void *, void *))JR_method(jtemp2, "getInstance1"))(jtemp2, hashMap));
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Role Specified")));
            }
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Null HashMap")));
        }
}


