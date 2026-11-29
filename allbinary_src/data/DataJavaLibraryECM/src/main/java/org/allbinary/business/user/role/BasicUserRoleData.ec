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

public class BasicUserRoleData : JObject
{
public:
   BasicUserRoleData jinit_BasicUserRoleData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString BasicUserRoleData_NAME;

void BasicUserRoleData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicUserRoleData_NAME = JR_lit("BASIC_USER_ROLE_NAME");
}


