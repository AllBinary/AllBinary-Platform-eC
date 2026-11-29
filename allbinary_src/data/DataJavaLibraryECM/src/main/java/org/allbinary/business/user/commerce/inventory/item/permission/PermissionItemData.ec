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
// package org.allbinary.business.user.commerce.inventory.item.permission
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class PermissionItemData : JObject
{
public:

   PermissionItemData jinit_PermissionItemData_0()
   {
      jinit_JObject_0();
      return this;
   }
};

JString PermissionItemData_WHO;
JString PermissionItemData_WHAT;
JString PermissionItemData_TYPE;
JString PermissionItemData_START_TIME;
JString PermissionItemData_END_TIME;
JString PermissionItemData_REMOTE_ADDR;

void PermissionItemData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PermissionItemData_WHO = JR_lit("PERMISSIONSITEM_WHO");
   
   PermissionItemData_WHAT = JR_lit("PERMISSIONSITEM_WHAT");
   
   PermissionItemData_TYPE = JR_lit("PERMISSIONSITEM_TYPE");
   
   PermissionItemData_START_TIME = JR_lit("PERMISSIONSITEM_START_TIME");
   
   PermissionItemData_END_TIME = JR_lit("PERMISSIONSITEM_END_TIME");
   
   PermissionItemData_REMOTE_ADDR = JR_lit("PERMISSIONSITEM_REMOTE_ADDR");
}


